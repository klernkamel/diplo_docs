param($Path)
Add-Type -AssemblyName System.IO.Compression.FileSystem

try {
    $zip = [System.IO.Compression.ZipFile]::OpenRead($Path)
    $entry = $zip.Entries | Where-Object { $_.FullName -eq 'word/document.xml' }
    $stream = $entry.Open()
    $reader = New-Object System.IO.StreamReader($stream)
    $xmlStr = $reader.ReadToEnd()
    $reader.Close()
    $zip.Dispose()

    $xml = [xml]$xmlStr
    $ns = New-Object System.Xml.XmlNamespaceManager($xml.NameTable)
    $ns.AddNamespace("w", "http://schemas.openxmlformats.org/wordprocessingml/2006/main")

    $nodes = $xml.SelectNodes("//w:p", $ns)
    foreach ($node in $nodes) {
        if ($node.InnerText) {
            Write-Output $node.InnerText
        }
    }
} catch {
    Write-Error $_.Exception.Message
}
