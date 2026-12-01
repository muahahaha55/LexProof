"""Download every Công báo attachment linked from saved pages. args: pages_dir out_dir. Untrusted."""
import re, sys, os, html, urllib.request, urllib.parse, hashlib, time
sys.stdout.reconfigure(encoding='utf-8')
pdir, odir = sys.argv[1], sys.argv[2]
os.makedirs(odir, exist_ok=True)
for fn in sorted(os.listdir(pdir)):
    s = open(os.path.join(pdir, fn), encoding='utf-8', errors='replace').read()
    for u in sorted(set(re.findall(r'https://g7\.cdnchinhphu\.vn/api/download/stream\?[^"\'<> ]+', s))):
        u = html.unescape(u)
        name = urllib.parse.unquote_plus(urllib.parse.parse_qs(urllib.parse.urlparse(u).query).get('file_name', ['x'])[0])
        safe = fn.replace('.html', '') + '__' + re.sub(r'[^0-9A-Za-z._+-]', '_', name)
        out = os.path.join(odir, safe)
        if os.path.exists(out): continue
        req = urllib.request.Request(u, headers={"User-Agent": "Mozilla/5.0"})
        data = None
        for attempt in range(4):
            try:
                data = urllib.request.urlopen(req, timeout=120).read(); break
            except Exception as e:
                print('retry', safe, e, flush=True); time.sleep(10 * (attempt + 1))
        if data is None:
            print('FAILED', safe, flush=True); continue
        open(out, 'wb').write(data)
        print(safe, len(data), hashlib.sha256(data).hexdigest(), flush=True)
        time.sleep(0.3)
