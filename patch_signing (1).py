import os
import re
import sys

store_file = os.environ.get('CM_KEYSTORE_PATH')
if not store_file:
    print('No keystore in environment: debug signing kept (skipping).')
    sys.exit(0)

store_password = os.environ.get('CM_KEYSTORE_PASSWORD', '')
key_alias = os.environ.get('CM_KEY_ALIAS', '')
key_password = os.environ.get('CM_KEY_PASSWORD', '')

if not (store_password and key_alias and key_password):
    raise SystemExit('Keystore variables are incomplete (password/alias/key password).')

with open('android/key.properties', 'w', encoding='utf-8') as f:
    f.write('storePassword=%s\n' % store_password)
    f.write('keyPassword=%s\n' % key_password)
    f.write('keyAlias=%s\n' % key_alias)
    f.write('storeFile=%s\n' % store_file)
print('Wrote android/key.properties')

KTS = 'android/app/build.gradle.kts'
GROOVY = 'android/app/build.gradle'

# In Gradle Kotlin DSL the word "java" refers to the Java extension, so the
# classes must be imported at the very top of the file instead of java.util.X.
KTS_IMPORTS = '''import java.io.FileInputStream
import java.util.Properties

'''

KTS_PROPS = '''val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
keystoreProperties.load(FileInputStream(keystorePropertiesFile))

'''

KTS_SIGNING = '''    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties["keyAlias"] as String
            keyPassword = keystoreProperties["keyPassword"] as String
            storeFile = file(keystoreProperties["storeFile"] as String)
            storePassword = keystoreProperties["storePassword"] as String
        }
    }

'''

GROOVY_PROPS = '''def keystoreProperties = new java.util.Properties()
def keystorePropertiesFile = rootProject.file('key.properties')
keystoreProperties.load(new java.io.FileInputStream(keystorePropertiesFile))

'''

GROOVY_SIGNING = '''    signingConfigs {
        release {
            keyAlias keystoreProperties['keyAlias']
            keyPassword keystoreProperties['keyPassword']
            storeFile file(keystoreProperties['storeFile'])
            storePassword keystoreProperties['storePassword']
        }
    }

'''


def patch(path, header, props, signing, old_cfg, new_cfg):
    with open(path, encoding='utf-8') as f:
        text = f.read()
    if 'keystoreProperties' in text:
        print('Already patched:', path)
        return
    m = re.search(r'^android\s*\{[ \t]*\n', text, re.M)
    if not m:
        raise SystemExit('Could not find the android { block in ' + path)
    if old_cfg not in text:
        raise SystemExit('Could not find the release signingConfig line in ' + path)
    text = (header + text[:m.start()] + props + text[m.start():m.end()]
            + signing + text[m.end():])
    text = text.replace(old_cfg, new_cfg, 1)
    with open(path, 'w', encoding='utf-8') as f:
        f.write(text)
    print('Patched', path)


if os.path.exists(KTS):
    patch(KTS, KTS_IMPORTS, KTS_PROPS, KTS_SIGNING,
          'signingConfig = signingConfigs.getByName("debug")',
          'signingConfig = signingConfigs.getByName("release")')
elif os.path.exists(GROOVY):
    patch(GROOVY, '', GROOVY_PROPS, GROOVY_SIGNING,
          'signingConfig signingConfigs.debug',
          'signingConfig signingConfigs.release')
else:
    raise SystemExit('No android/app/build.gradle(.kts) found')
