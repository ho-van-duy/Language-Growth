$dir = "d:\Language_Growth\Language_Growth\kotoba"
$files = Get-ChildItem -Path $dir -Filter "*.txt"
$folders = @()
$vocabularies = @()
$pattern = '(?:\s*\d+\.\s*)?([^:]+?)\s*:\s*(.*?)(?=\s+\d+\.\s*|$)'

foreach ($file in $files) {
    if ($file.Name -match '\d+') {
        $lessonNum = [int]$matches[0]
        $folderId = "f_lesson_$lessonNum"
        
        $folder = @{
            id = $folderId
            name = "B$([char]224)i $lessonNum"
            icon = "fa-book"
            createdAt = $lessonNum
            order = $lessonNum
        }
        $folders += $folder
        
        $lines = Get-Content -Path $file.FullName -Encoding UTF8
        $vocabCount = 0
        
        foreach ($line in $lines) {
            if ([string]::IsNullOrWhiteSpace($line)) { continue }
            
            $results = [regex]::Matches($line, $pattern)
            
            for ($i = 0; $i -lt $results.Count; $i++) {
                $match = $results[$i]
                $jp = $match.Groups[1].Value.Trim()
                $vi = $match.Groups[2].Value.Trim()
                
                $kanji = ""
                $hiragana = $jp
                
                if ($jp -match '^(.*?)\s+/\s+(.*)$') {
                    $hiragana = $matches[1].Trim()
                    $kanji = $matches[2].Trim()
                }
                
                $vocab = @{
                    id = "v_l${lessonNum}_${vocabCount}"
                    folderId = $folderId
                    kanji = $kanji
                    hiragana = $hiragana
                    meaning = $vi
                    example = ""
                    srs = @{
                        nextReviewDate = 0
                        interval = 0
                        repetitions = 0
                        easeFactor = 2.5
                    }
                }
                $vocabularies += $vocab
                $vocabCount++
            }
        }
    }
}

$folders = $folders | Sort-Object order

$data = @{
    folders = $folders
    vocabularies = $vocabularies
}

$json = $data | ConvertTo-Json -Depth 5
"const kotobaData = $json;" | Out-File -FilePath "d:\Language_Growth\Language_Growth\kotoba_data.js" -Encoding UTF8
Write-Host "Data generated successfully."
