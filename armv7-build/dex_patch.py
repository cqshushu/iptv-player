import struct, hashlib, zlib, os

def uleb(d, o):
    r = 0; s = 0
    while True:
        b = d[o]; o += 1
        r |= (b & 0x7f) << s
        if not (b & 0x80): break
        s += 7
    return r, o

def patch_dex(path, expected):
    d = bytearray(open(path, 'rb').read())
    orig_size = len(d)
    n, off = struct.unpack_from('<II', d, 0x38)
    hits = 0
    for i in range(n):
        so = struct.unpack_from('<I', d, off + 4 * i)[0]
        ln, p = uleb(d, so)
        e = d.index(0, p)
        s = bytes(d[p:e]).decode('utf-8', 'replace')
        if s.startswith('Ldev/jdtech/mpv/'):
            new = 'Lis/xyz/mpv/' + s[len('Ldev/jdtech/mpv/'):]
            nb = new.encode('utf-8')
            assert len(nb) < ln and p - so == 1 and len(nb) < 0x80
            d[so] = len(nb)
            d[so+1:so+1+len(nb)] = nb
            d[so+1+len(nb)] = 0
            hits += 1
    assert hits == expected, 'expected %d hits, got %d in %s' % (expected, hits, path)
    sha = hashlib.sha1(bytes(d[0x20:])).digest()
    d[0x0C:0x20] = sha
    ad = zlib.adler32(bytes(d[0x0C:])) & 0xffffffff
    struct.pack_into('<I', d, 0x08, ad)
    assert len(d) == orig_size
    open(path, 'wb').write(bytes(d))
    print('  %s: %d strings patched, size unchanged %d, adler32=0x%08x' % (os.path.basename(path), hits, orig_size, ad))

def verify_dex(path):
    d = open(path, 'rb').read()
    ad = zlib.adler32(d[0x0C:]) & 0xffffffff
    stored = struct.unpack_from('<I', d, 0x08)[0]
    sha = hashlib.sha1(d[0x20:]).digest()
    ok = (ad == stored) and (sha == d[0x0C:0x20])
    jd = d.count(b'jdtech')
    xyz = d.count(b'Lis/xyz/mpv/')
    print('  %s: checksum_ok=%s jdtech_bytes=%d is_xyz_descs=%d' % (os.path.basename(path), ok, jd, xyz))
    return ok and jd == 0

base = 'build-armv7/dex-patched'
patch_dex(os.path.join(base, 'classes.dex'), 2)
patch_dex(os.path.join(base, 'classes2.dex'), 7)
print('VERIFY:')
o1 = verify_dex(os.path.join(base, 'classes.dex'))
o2 = verify_dex(os.path.join(base, 'classes2.dex'))
print('DEX_PATCH_ALL_OK' if o1 and o2 else 'DEX_PATCH_FAILED')
