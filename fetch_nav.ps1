# Download NAV data
$data = Invoke-WebRequest -Uri "https://www.amfiindia.com/spages/NAVAll.txt" -UseBasicParsing
$lines = $data.Content -split "`n"

# Skip header (first line), split by ';', extract Scheme Name ($fields[3]) and Asset Value ($fields[4])
$result = foreach ($line in $lines[1..($lines.Count-1)]) {
    $fields = $line -split ';'
    if ($fields.Count -ge 5) {
        "$($fields[3])`t$($fields[4])"
    }
}

# Save to TSV file
$result | Out-File -FilePath "nav_data.tsv" -Encoding utf8
Write-Host "✅ Data saved to nav_data.tsv"
