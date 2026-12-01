import zipfile, os

SRC = 'iptv.apk'
OUT = 'build-armv7/unsigned.apk'
DEX = 'build-armv7/dex-patched'
STAGE = 'armv7-staging/lib/armeabi-v7a'

zin = zipfile.ZipFile(SRC)
libmethod = None; dexmethods = {}; arsc = None
for info in zin.infolist():
    fn = info.filename
    if fn.startswith('lib/arm64-v8a/'): libmethod = info.compress_type
    if fn in ('classes.dex', 'classes2.dex'): dexmethods[fn] = info.compress_type
    if fn == 'resources.arsc': arsc = info.compress_type
print('orig lib method:', libmethod, '| dex methods:', dexmethods, '| arsc method:', arsc)

zout = zipfile.ZipFile(OUT, 'w')
skipped = 0
for info in zin.infolist():
    fn = info.filename
    if fn.startswith('lib/arm64-v8a/') or fn.startswith('META-INF/'):
        skipped += 1; continue
    if fn in ('classes.dex', 'classes2.dex'):
        data = open(os.path.join(DEX, fn), 'rb').read()
        zout.writestr(fn, data, compress_type=dexmethods[fn])
        continue
    zout.writestr(fn, zin.read(fn), compress_type=info.compress_type)
libs = sorted(os.listdir(STAGE))
for f in libs:
    zout.writestr('lib/armeabi-v7a/' + f, open(os.path.join(STAGE, f), 'rb').read(), compress_type=libmethod)
zout.close(); zin.close()
print('skipped %d entries (arm64 libs + META-INF), added %d armv7 libs' % (skipped, len(libs)))
print('unsigned apk: %d bytes' % os.path.getsize(OUT))
