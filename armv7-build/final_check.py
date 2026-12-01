import zipfile, hashlib, os

z = zipfile.ZipFile('build-armv7/IPTV-Player-1.5.5-armv7.apk')
bad = z.testzip()
names = z.namelist()
arm64 = [n for n in names if 'arm64' in n]
armv7 = sorted(n for n in names if n.startswith('lib/armeabi-v7a/'))
meta = sorted(n for n in names if n.startswith('META-INF/'))
print('testzip:', bad, '| arm64 entries:', len(arm64), '| armv7 libs:', len(armv7), '| META-INF:', meta)
for n in armv7: print('  %s %d' % (n, z.getinfo(n).file_size))
d1 = z.read('classes.dex'); d2 = z.read('classes2.dex')
print('jdtech bytes remaining:', d1.count(b'jdtech') + d2.count(b'jdtech'))
print('final apk size:', os.path.getsize('build-armv7/IPTV-Player-1.5.5-armv7.apk'))
print('sha256:', hashlib.sha256(open('build-armv7/IPTV-Player-1.5.5-armv7.apk', 'rb').read()).hexdigest())
