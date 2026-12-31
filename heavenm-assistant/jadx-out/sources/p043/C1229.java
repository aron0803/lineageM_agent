package p043;

/* JADX INFO: renamed from: ᘼ.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1229 implements p043.InterfaceC1237 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.String f5189;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.lang.ClassLoader f5190;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.io.File f5191;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final java.util.Map<java.lang.String, java.lang.Object> f5192;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final java.util.Set<java.lang.String> f5193;

    /* JADX INFO: renamed from: ᘼ.Խ$Ⲩ, reason: contains not printable characters */
    public class C1230 implements java.security.PrivilegedAction<java.io.InputStream> {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.String f5195;

        public C1230(java.lang.String str) {
            this.f5195 = str;
        }

        @Override // java.security.PrivilegedAction
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public java.io.InputStream run() {
            return p043.C1229.this.f5190 != null ? p043.C1229.this.f5190.getResourceAsStream(this.f5195) : java.lang.ClassLoader.getSystemResourceAsStream(this.f5195);
        }
    }

    public C1229(java.io.File file) throws java.io.IOException {
        if (file == null) {
            throw new java.lang.IllegalArgumentException("No file directory provided");
        }
        if (!file.exists()) {
            throw new java.io.IOException("File directory doesn't exist: " + file);
        }
        if (!file.isDirectory()) {
            throw new java.io.IOException("File doesn't refer to a directory: " + file);
        }
        this.f5191 = file;
        this.f5189 = null;
        this.f5190 = null;
        java.util.Map<java.lang.String, java.lang.Object> mapM5765 = m5765(m5768("ZoneInfoMap"));
        this.f5192 = mapM5765;
        this.f5193 = java.util.Collections.unmodifiableSortedSet(new java.util.TreeSet(mapM5765.keySet()));
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static void m5764(java.io.DataInputStream dataInputStream, java.util.Map<java.lang.String, java.lang.Object> map) throws java.io.IOException {
        int unsignedShort = dataInputStream.readUnsignedShort();
        java.lang.String[] strArr = new java.lang.String[unsignedShort];
        for (int i = 0; i < unsignedShort; i++) {
            strArr[i] = dataInputStream.readUTF().intern();
        }
        int unsignedShort2 = dataInputStream.readUnsignedShort();
        for (int i2 = 0; i2 < unsignedShort2; i2++) {
            try {
                map.put(strArr[dataInputStream.readUnsignedShort()], strArr[dataInputStream.readUnsignedShort()]);
            } catch (java.lang.ArrayIndexOutOfBoundsException unused) {
                throw new java.io.IOException("Corrupt zone info map");
            }
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static java.util.Map<java.lang.String, java.lang.Object> m5765(java.io.InputStream inputStream) {
        java.util.concurrent.ConcurrentHashMap concurrentHashMap = new java.util.concurrent.ConcurrentHashMap();
        java.io.DataInputStream dataInputStream = new java.io.DataInputStream(inputStream);
        try {
            m5764(dataInputStream, concurrentHashMap);
            try {
                dataInputStream.close();
            } catch (java.io.IOException unused) {
            }
            concurrentHashMap.put("UTC", new java.lang.ref.SoftReference(p145.AbstractC2779.f11846));
            return concurrentHashMap;
        } catch (java.lang.Throwable th) {
            try {
                dataInputStream.close();
            } catch (java.io.IOException unused2) {
            }
            throw th;
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m5766(java.lang.Exception exc) {
        exc.printStackTrace();
    }

    @Override // p043.InterfaceC1237
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.util.Set<java.lang.String> mo5767() {
        return this.f5193;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final java.io.InputStream m5768(java.lang.String str) throws java.io.IOException {
        if (this.f5191 != null) {
            return new java.io.FileInputStream(new java.io.File(this.f5191, str));
        }
        java.lang.String strConcat = this.f5189.concat(str);
        java.io.InputStream inputStream = (java.io.InputStream) java.security.AccessController.doPrivileged(new p043.C1229.C1230(strConcat));
        if (inputStream != null) {
            return inputStream;
        }
        java.lang.StringBuilder sb = new java.lang.StringBuilder(40);
        sb.append("Resource not found: \"");
        sb.append(strConcat);
        sb.append("\" ClassLoader: ");
        java.lang.ClassLoader classLoader = this.f5190;
        sb.append(classLoader != null ? classLoader.toString() : "system");
        throw new java.io.IOException(sb.toString());
    }

    @Override // p043.InterfaceC1237
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p145.AbstractC2779 mo5769(java.lang.String str) {
        java.lang.Object obj;
        if (str == null || (obj = this.f5192.get(str)) == null) {
            return null;
        }
        if (!(obj instanceof java.lang.ref.SoftReference)) {
            return str.equals(obj) ? m5770(str) : mo5769((java.lang.String) obj);
        }
        p145.AbstractC2779 abstractC2779 = (p145.AbstractC2779) ((java.lang.ref.SoftReference) obj).get();
        return abstractC2779 != null ? abstractC2779 : m5770(str);
    }

    /* JADX WARN: Code duplicated, block: B:28:0x0032 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Not initialized variable reg: 1, insn: 0x001a: MOVE (r0 I:??[OBJECT, ARRAY]) = (r1 I:??[OBJECT, ARRAY]) (LINE:27), block:B:9:0x001a */
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p145.AbstractC2779 m5770(java.lang.String str) throws java.lang.Throwable {
        java.io.InputStream inputStreamM5768;
        java.io.InputStream inputStream;
        java.io.InputStream inputStream2 = null;
        try {
            try {
                inputStreamM5768 = m5768(str);
                try {
                    p145.AbstractC2779 abstractC2779M5772 = p043.C1231.m5772(inputStreamM5768, str);
                    this.f5192.put(str, new java.lang.ref.SoftReference(abstractC2779M5772));
                    if (inputStreamM5768 != null) {
                        try {
                            inputStreamM5768.close();
                        } catch (java.io.IOException unused) {
                        }
                    }
                    return abstractC2779M5772;
                } catch (java.io.IOException e) {
                    e = e;
                    m5766(e);
                    this.f5192.remove(str);
                    if (inputStreamM5768 != null) {
                        try {
                            inputStreamM5768.close();
                        } catch (java.io.IOException unused2) {
                        }
                    }
                    return null;
                }
            } catch (java.lang.Throwable th) {
                th = th;
                inputStream2 = inputStream;
                if (inputStream2 != null) {
                    try {
                        inputStream2.close();
                    } catch (java.io.IOException unused3) {
                    }
                }
                throw th;
            }
        } catch (java.io.IOException e2) {
            e = e2;
            inputStreamM5768 = null;
        } catch (java.lang.Throwable th2) {
            th = th2;
            if (inputStream2 != null) {
                inputStream2.close();
            }
            throw th;
        }
    }

    public C1229(java.lang.String str) {
        this(str, null, false);
    }

    public C1229(java.lang.String str, java.lang.ClassLoader classLoader, boolean z) {
        if (str != null) {
            if (!str.endsWith("/")) {
                str = str + '/';
            }
            this.f5191 = null;
            this.f5189 = str;
            if (classLoader == null && !z) {
                classLoader = getClass().getClassLoader();
            }
            this.f5190 = classLoader;
            java.util.Map<java.lang.String, java.lang.Object> mapM5765 = m5765(m5768("ZoneInfoMap"));
            this.f5192 = mapM5765;
            this.f5193 = java.util.Collections.unmodifiableSortedSet(new java.util.TreeSet(mapM5765.keySet()));
            return;
        }
        throw new java.lang.IllegalArgumentException("No resource path provided");
    }
}
