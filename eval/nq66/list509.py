"""Page through vanban.chinhphu.vn list of Government resolutions (classid=509) via ASP.NET postback.
Prints docid<TAB>number<TAB>date<TAB>title. Untrusted output."""
import re, sys, html, urllib.request, urllib.parse, http.cookiejar, time
sys.stdout.reconfigure(encoding='utf-8')
URL = "https://vanban.chinhphu.vn/he-thong-van-ban?classid=509&mode=1"
cj = http.cookiejar.CookieJar()
op = urllib.request.build_opener(urllib.request.HTTPCookieProcessor(cj))
op.addheaders = [("User-Agent", "Mozilla/5.0")]
def get(data=None):
    r = op.open(URL, data=urllib.parse.urlencode(data).encode() if data else None, timeout=60)
    return r.read().decode("utf-8", "replace")
def hidden(s):
    return {n: html.unescape(v) for n, v in re.findall(r'<input type="hidden" name="([^"]+)" id="[^"]*" value="([^"]*)"', s)}
def rows(s):
    out = []
    for tr in re.findall(r'<tr[^>]*>(.*?)</tr>', s, re.S):
        m = re.search(r'docid=(\d+)', tr)
        if not m: continue
        cells = [html.unescape(re.sub(r'<[^>]+>', ' ', c)).split() for c in re.findall(r'<td[^>]*>(.*?)</td>', tr, re.S)]
        cells = [' '.join(c) for c in cells]
        out.append((m.group(1), cells))
    return out
s = get(); seen = set(); page = 1; maxp = int(sys.argv[1]) if len(sys.argv) > 1 else 30
while True:
    for d, cells in rows(s):
        if d in seen: continue
        seen.add(d); print(d, *cells, sep="\t", flush=True)
    page += 1
    if page > maxp: break
    m = re.search(r"__doPostBack\(&#39;([^&]+grvDocument)&#39;,&#39;Page\$%d&#39;\)" % page, s)
    if not m:
        m2 = re.search(r"__doPostBack\(&#39;([^&]+grvDocument)&#39;,&#39;Page\$Next", s)
        if not m2: break
    target = (m or m2).group(1)
    data = hidden(s); data["__EVENTTARGET"] = target; data["__EVENTARGUMENT"] = f"Page${page}"
    time.sleep(1)
    s = get(data)
print(f"# pages={page-1} docs={len(seen)}", file=sys.stderr)
