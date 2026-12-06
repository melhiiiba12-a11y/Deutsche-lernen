import os

PATH = 'android/app/src/main/AndroidManifest.xml'
INTENT = '<intent><action android:name="android.intent.action.TTS_SERVICE"/></intent>'

if not os.path.exists(PATH):
    raise SystemExit('Manifest not found: ' + PATH)

with open(PATH, encoding='utf-8') as f:
    text = f.read()

if 'TTS_SERVICE' in text:
    print('Manifest already has TTS_SERVICE')
elif '<queries>' in text:
    text = text.replace('<queries>', '<queries>\n        ' + INTENT, 1)
    with open(PATH, 'w', encoding='utf-8') as f:
        f.write(text)
    print('Manifest patched (existing queries block)')
elif '<application' in text:
    block = '<queries>\n        ' + INTENT + '\n    </queries>\n    '
    text = text.replace('<application', block + '<application', 1)
    with open(PATH, 'w', encoding='utf-8') as f:
        f.write(text)
    print('Manifest patched (new queries block)')
else:
    raise SystemExit('No <application> tag found in manifest')
