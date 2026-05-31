import { serve } from "https://deno.land/std@0.177.0/http/server.ts";
import { createClient } from "npm:@supabase/supabase-js@2";
import {
  AlignmentType,
  Document,
  HeadingLevel,
  LevelFormat,
  Packer,
  Paragraph,
  TextRun,
} from "npm:docx@9.5.1";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
};

type QuillOp = {
  insert?: string | Record<string, unknown>;
  attributes?: Record<string, unknown>;
};

function normalizeFileName(rawName?: string): string {
  const cleaned = (rawName ?? "document").trim() || "document";
  const safe = cleaned.replace(/[\\/:*?"<>|]/g, "_");
  return safe.toLowerCase().endsWith(".docx") ? safe : `${safe}.docx`;
}

function toBase64(bytes: Uint8Array): string {
  // Avoid call stack limits on large buffers.
  const chunkSize = 0x8000;
  let binary = "";
  for (let i = 0; i < bytes.length; i += chunkSize) {
    const chunk = bytes.subarray(i, Math.min(i + chunkSize, bytes.length));
    binary += String.fromCharCode(...chunk);
  }
  return btoa(binary);
}

function colorHexFromQuill(value: unknown): string | undefined {
  if (typeof value !== "string") return undefined;
  const normalized = value.replace("#", "").trim();
  if (!normalized) return undefined;
  if (normalized.length === 3) {
    return normalized
      .split("")
      .map((part) => `${part}${part}`)
      .join("")
      .toUpperCase();
  }
  return normalized.slice(0, 6).toUpperCase();
}

function mapHeading(value: unknown): HeadingLevel | undefined {
  if (typeof value !== "number") return undefined;
  switch (value) {
    case 1:
      return HeadingLevel.HEADING_1;
    case 2:
      return HeadingLevel.HEADING_2;
    case 3:
      return HeadingLevel.HEADING_3;
    case 4:
      return HeadingLevel.HEADING_4;
    case 5:
      return HeadingLevel.HEADING_5;
    case 6:
      return HeadingLevel.HEADING_6;
    default:
      return undefined;
  }
}

function mapAlignment(value: unknown): AlignmentType | undefined {
  switch (value) {
    case "center":
      return AlignmentType.CENTER;
    case "right":
      return AlignmentType.RIGHT;
    case "justify":
      return AlignmentType.JUSTIFIED;
    default:
      return undefined;
  }
}

function runFromText(text: string, attrs?: Record<string, unknown>): TextRun {
  return new TextRun({
    text,
    bold: attrs?.bold === true,
    italics: attrs?.italic === true,
    underline: attrs?.underline === true ? {} : undefined,
    strike: attrs?.strike === true,
    color: colorHexFromQuill(attrs?.color),
  });
}

function deltaToParagraphs(ops: QuillOp[]): Paragraph[] {
  const paragraphs: Paragraph[] = [];
  let runs: TextRun[] = [];

  const flush = (attrs?: Record<string, unknown>) => {
    const paragraphOptions: ConstructorParameters<typeof Paragraph>[0] = {
      children: runs.length > 0 ? runs : [new TextRun("")],
      heading: mapHeading(attrs?.header),
      alignment: mapAlignment(attrs?.align),
    };

    if (attrs?.list === "bullet") {
      paragraphOptions.bullet = { level: 0 };
    }
    if (attrs?.list === "ordered") {
      paragraphOptions.numbering = {
        reference: "default-numbering",
        level: 0,
      };
    }

    paragraphs.push(new Paragraph(paragraphOptions));
    runs = [];
  };

  for (const op of ops) {
    if (typeof op.insert !== "string") continue;
    const parts = op.insert.split("\n");

    for (let i = 0; i < parts.length; i += 1) {
      const part = parts[i];
      if (part.length > 0) {
        runs.push(runFromText(part, op.attributes));
      }
      const isLineBreak = i < parts.length - 1;
      if (isLineBreak) {
        flush(op.attributes);
      }
    }
  }

  if (runs.length > 0 || paragraphs.length === 0) {
    flush();
  }

  return paragraphs;
}

serve(async (req) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  try {
    const supabaseClient = createClient(
      Deno.env.get("SUPABASE_URL") ?? "",
      Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "",
      { auth: { persistSession: false } },
    );

    const { document_id, file_name } = await req.json();
    if (!document_id) {
      throw new Error("Missing document_id");
    }

    const { data: documentRow, error: fetchError } = await supabaseClient
      .from("documents")
      .select("id,title,content")
      .eq("id", document_id)
      .maybeSingle();

    if (fetchError) throw fetchError;
    if (!documentRow) throw new Error("Document not found");

    const rawContent = documentRow.content;
    const deltaOps: QuillOp[] = Array.isArray(rawContent)
      ? rawContent
      : (typeof rawContent === "string"
          ? JSON.parse(rawContent)
          : [{ insert: "\n" }]);

    const paragraphs = deltaToParagraphs(deltaOps);
    const resolvedFileName = normalizeFileName(file_name ?? documentRow.title ?? "document");

    const doc = new Document({
      numbering: {
        config: [
          {
            reference: "default-numbering",
            levels: [
              {
                level: 0,
                format: LevelFormat.DECIMAL,
                text: "%1.",
                alignment: AlignmentType.START,
              },
            ],
          },
        ],
      },
      sections: [{ children: paragraphs }],
    });

    const buffer = await Packer.toBuffer(doc);
    const base64 = toBase64(new Uint8Array(buffer));

    return new Response(
      JSON.stringify({
        success: true,
        file_name: resolvedFileName,
        file_base64: base64,
      }),
      {
        headers: { ...corsHeaders, "Content-Type": "application/json" },
        status: 200,
      },
    );
  } catch (error) {
    return new Response(
      JSON.stringify({
        error: error instanceof Error ? error.message : "Unknown error",
      }),
      {
        headers: { ...corsHeaders, "Content-Type": "application/json" },
        status: 400,
      },
    );
  }
});
