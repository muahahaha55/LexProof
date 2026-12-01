"""Extract (resolution, verb, law, unit) mentions from 66.x texts. Untrusted heuristic; every row keeps its sentence."""
import re, sys, os, json, unicodedata
sys.stdout.reconfigure(encoding='utf-8')
d = sys.argv[1]
LAW = r'(Luật|Bộ luật)\s+([^;:.()]{3,120}?)\s+số\s+(\d+/\d{4}/QH\d+)'
VERB = r'(Không thực hiện|không thực hiện|Không áp dụng|không áp dụng|Thay thế|thay thế|Bãi bỏ|bãi bỏ|Sửa đổi|sửa đổi|Điều chỉnh|điều chỉnh)'
UNIT = r'((?:điểm\s+[a-zđ]\s+)?(?:khoản\s+[\d, và]+\s+)?Điều\s+\d+[a-z]?)'
rows = []
for fn in sorted(os.listdir(d)):
    res = re.match(r'(66\d+)-(\d{4})', fn)
    if not res: continue
    num = '66.' + res.group(1)[2:] + '/' + res.group(2)
    t = open(os.path.join(d, fn), encoding='utf-8').read()
    t = re.sub(r'^.*CÔNG BÁO/.*$', ' ', t, flags=re.M)
    t = unicodedata.normalize('NFC', re.sub(r'\s+', ' ', t))
    for sent in re.split(r'(?<=[;.])\s+(?=[A-ZĐIVX0-9a-z])', t):
        if not re.search(VERB, sent): continue
        for m in re.finditer(UNIT + r'\s+(?:của\s+)?' + LAW, sent):
            v = re.search(VERB, sent).group(1).lower()
            rows.append({'res': num, 'file': fn, 'verb': v, 'unit': re.sub(r'\s+', ' ', m.group(1)).strip(),
                         'law': m.group(4), 'lawname': m.group(3).strip(), 'sent': sent.strip()[:400]})
json.dump(rows, open(sys.argv[2], 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
from collections import Counter
print(len(rows), 'rows;', Counter(r['res'] for r in rows))
