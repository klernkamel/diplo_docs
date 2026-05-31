import { serve } from "https://deno.land/std@0.177.0/http/server.ts";
import { createClient } from "npm:@supabase/supabase-js@2";
import Delta from "npm:quill-delta";

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
};

serve(async (req: any) => {
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders });
  }

  try {
    const supabaseClient = createClient(
      Deno.env.get('SUPABASE_URL') ?? '',
      Deno.env.get('SUPABASE_SERVICE_ROLE_KEY') ?? '',
      { auth: { persistSession: false } }
    );

    // diff_deltas — массив массивов операций (пачка дельт)
    const { document_id, diff_delta, diff_deltas } = await req.json();

    if (!document_id) {
      throw new Error("Missing document_id");
    }

    // 1. Fetch current content from database
    const { data: document, error: fetchError } = await supabaseClient
      .from('documents')
      .select('content')
      .eq('id', document_id)
      .maybeSingle();

    if (fetchError) throw fetchError;

    // Получаем author info
    const authHeader = req.headers.get('Authorization');
    let authorId: string | undefined;
    let authorEmail: string | undefined;

    if (authHeader) {
       const userClient = createClient(
          Deno.env.get('SUPABASE_URL') ?? '',
          Deno.env.get('SUPABASE_ANON_KEY') ?? '',
          { global: { headers: { Authorization: authHeader } } }
       );
       const { data: { user } } = await userClient.auth.getUser();
       if (user) {
         authorId = user.id;
         authorEmail = user.email;
       }
    }

    // 2. Build base delta from current DB content
    const rawContent = document?.content;
    const baseContent = Array.isArray(rawContent) 
      ? rawContent 
      : (typeof rawContent === 'string' ? JSON.parse(rawContent) : [{"insert":"\n"}]);
      
    let baseDelta = new Delta(baseContent);

    // Helper: inject author attributes into a single delta ops array
    const attributeOps = (ops: any[]) => {
      return ops.map((op: any) => {
        if (typeof op.insert === 'string' && authorId) {
          return { ...op, attributes: { ...op.attributes, author: authorId, authorEmail: authorEmail } };
        }
        return op;
      });
    };

    // 3. Compose all deltas (support both single and batch)
    const allDeltas: any[][] = [];
    if (diff_deltas && Array.isArray(diff_deltas)) {
      allDeltas.push(...diff_deltas);
    } else if (diff_delta && Array.isArray(diff_delta)) {
      allDeltas.push(diff_delta);
    }

    for (const ops of allDeltas) {
      const attributed = attributeOps(ops);
      baseDelta = baseDelta.compose(new Delta(attributed));
    }

    const finalContent = baseDelta.ops;

    // 4. Update in DB (only if document exists)
    if (document) {
      const { error: updateError } = await supabaseClient
        .from('documents')
        .update({ content: finalContent, updated_at: new Date().toISOString() })
        .eq('id', document_id);
      if (updateError) throw updateError;
    }

    return new Response(JSON.stringify({ success: true, final_content: finalContent }), {
      headers: { ...corsHeaders, "Content-Type": "application/json" },
      status: 200,
    });
  } catch (error: any) {
    return new Response(JSON.stringify({ error: error.message || 'Unknown error' }), {
      headers: { ...corsHeaders, "Content-Type": "application/json" },
      status: 400,
    });
  }
});
