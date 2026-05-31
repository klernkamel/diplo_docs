param($Path)
Add-Type -AssemblyName System.IO.Compression.FileSystem

try {
    $zip = [System.IO.Compression.ZipFile]::OpenRead((Resolve-Path $Path).Path)
    $entry = $zip.Entries | Where-Object { $_.FullName -eq 'word/document.xml' }
    $stream = $entry.Open()
    $reader = New-Object System.IO.StreamReader($stream)
    $xmlStr = $reader.ReadToEnd()
    $reader.Close()
    $zip.Dispose()

    # Replace end paragraph or break tags with newlines
    $xmlStr = $xmlStr -replace '</w:p>|<w:br[^>]*>', "`r`n"
    # Remove all other xml tags
    $text = $xmlStr -replace '<[^>]+>', ''
    # Decode xml entities if needed (like &quot;)
    $text = [System.Net.WebUtility]::HtmlDecode($text)
    
    Write-Output $text
} catch {
    Write-Error $_.Exception.Message
}
