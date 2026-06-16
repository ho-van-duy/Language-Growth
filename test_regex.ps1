$pattern = '(?:\s*\d+\.\s*)?([^:]+?)\s*:\s*(.*?)(?=\s+\d+\.\s*|$)'

$files = @("bài 1.txt", "bài 2.txt", "bài 6.txt")
foreach ($f in $files) {
    Write-Host "--- $f ---"
    $lines = Get-Content "d:\Language_Growth\Language_Growth\kotoba\$f" -Encoding UTF8
    $count = 0
    foreach ($line in $lines) {
        if ([string]::IsNullOrWhiteSpace($line)) { continue }
        $matches = [regex]::Matches($line, $pattern)
        foreach ($m in $matches) {
            $jp = $m.Groups[1].Value.Trim()
            $vi = $m.Groups[2].Value.Trim()
            if ($count -lt 3) {
                Write-Host "JP: '$jp' | VI: '$vi'"
            }
            $count++
        }
    }
    Write-Host "Total extracted: $count"
}
