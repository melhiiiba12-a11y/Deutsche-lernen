import glob
import os
import re

MARK = re.compile(r'^=== FILE: (.+?) ===\n', re.M)

count = 0
for bundle in sorted(glob.glob('bundle_*.txt')):
    with open(bundle, encoding='utf-8') as f:
        text = f.read()
    parts = MARK.split(text)
    for i in range(1, len(parts), 2):
        path = parts[i].strip()
        content = parts[i + 1].rstrip('\n') + '\n'
        if path.startswith('/') or '..' in path:
            raise SystemExit('Unsafe path in %s: %s' % (bundle, path))
        folder = os.path.dirname(path)
        if folder:
            os.makedirs(folder, exist_ok=True)
        with open(path, 'w', encoding='utf-8', newline='\n') as out:
            out.write(content)
        count += 1
        print('wrote', path)

print('Done: %d files written' % count)
