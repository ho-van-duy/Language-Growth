import os
import json
import re

kotoba_dir = r"d:\Language_Growth\Language_Growth\kotoba"
files = os.listdir(kotoba_dir)

folders = []
vocabularies = []

for file_name in files:
    if not file_name.endswith('.txt'):
        continue
    
    # parse lesson number
    match = re.search(r'\d+', file_name)
    if not match:
        continue
    lesson_num = int(match.group())
    folder_id = f"f_lesson_{lesson_num}"
    
    folders.append({
        "id": folder_id,
        "name": f"Bài {lesson_num}",
        "icon": "fa-book",
        "createdAt": lesson_num, # use lesson num to sort
        "order": lesson_num
    })
    
    with open(os.path.join(kotoba_dir, file_name), 'r', encoding='utf-8') as f:
        content = f.read()
        
    # The file has format: 01. わたし / 私: Tôi  02. あなた: Bạn ...
    # Let's split by digit dot space
    # It might be safer to use regex to find all items.
    # e.g., \d+\.\s+(.*?):\s+(.*?)(?=\s+\d+\.|\Z)
    
    items = re.findall(r'\d+\.\s+(.*?):\s+(.*?)(?=\s+\d+\.|\Z)', content)
    for idx, (jp_part, vi_part) in enumerate(items):
        jp_part = jp_part.strip()
        vi_part = vi_part.strip()
        
        # jp_part could be "わたし / 私"
        if ' / ' in jp_part:
            hiragana, kanji = jp_part.split(' / ', 1)
        else:
            hiragana = jp_part
            kanji = ""
            
        vocabularies.append({
            "id": f"v_l{lesson_num}_{idx}",
            "folderId": folder_id,
            "kanji": kanji.strip(),
            "hiragana": hiragana.strip(),
            "meaning": vi_part.strip(),
            "example": "",
            "srs": {
                "nextReviewDate": 0,
                "interval": 0,
                "repetitions": 0,
                "easeFactor": 2.5
            }
        })

folders.sort(key=lambda x: x["order"])

js_content = f"const kotobaData = {{\n  folders: {json.dumps(folders, ensure_ascii=False, indent=2)},\n  vocabularies: {json.dumps(vocabularies, ensure_ascii=False, indent=2)}\n}};"

with open(r"d:\Language_Growth\Language_Growth\kotoba_data.js", "w", encoding="utf-8") as f:
    f.write(js_content)

print("Data generated successfully.")
