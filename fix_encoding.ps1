$path = "d:\Language_Growth\Language_Growth\kotoba_data.js"
$content = Get-Content $path -Raw
$content = [regex]::Replace($content, '"name":\s*".*?(\d+)"', '"name": "Bài $1"')
[System.IO.File]::WriteAllText($path, $content, [System.Text.Encoding]::UTF8)
