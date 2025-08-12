# Raw string from DL
$dlRaw = "John Doe <john.doe@example.com>; ABC dev <ABC.dev@example.com>"

# Split by semicolon and trim each entry
$dlEntries = $dlRaw -split ';' | ForEach-Object { $_.Trim() }

# Extract email addresses using regex
$emails = $dlEntries | ForEach-Object {
    if ($_ -match '<(.+?)>') {
        $matches[1]
    }
}

# Output clean email list
$emails
