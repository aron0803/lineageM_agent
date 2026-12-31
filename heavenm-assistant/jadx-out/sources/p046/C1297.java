package p046;

/* JADX INFO: renamed from: ᛸ.䅮, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1297 implements java.io.Closeable {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static final java.util.logging.Logger f6239 = java.util.logging.Logger.getLogger(p046.C1299.class.getName());

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p027.InterfaceC1077 f6240;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final boolean f6241;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean f6242;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final p046.C1292.C1293 f6243;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p027.C1065 f6244;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f6245;

    public C1297(p027.InterfaceC1077 interfaceC1077, boolean z) {
        this.f6240 = interfaceC1077;
        this.f6241 = z;
        p027.C1065 c1065 = new p027.C1065();
        this.f6244 = c1065;
        this.f6243 = new p046.C1292.C1293(c1065);
        this.f6245 = 16384;
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public static void m5974(p027.InterfaceC1077 interfaceC1077, int i) {
        interfaceC1077.writeByte((i >>> 16) & 255);
        interfaceC1077.writeByte((i >>> 8) & 255);
        interfaceC1077.writeByte(i & 255);
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public synchronized void close() {
        this.f6242 = true;
        this.f6240.close();
    }

    public synchronized void flush() {
        if (this.f6242) {
            throw new java.io.IOException("closed");
        }
        this.f6240.flush();
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public void m5975(int i, int i2, byte b, byte b2) {
        java.util.logging.Logger logger = f6239;
        if (logger.isLoggable(java.util.logging.Level.FINE)) {
            logger.fine(p046.C1299.m5999(false, i, i2, b, b2));
        }
        int i3 = this.f6245;
        if (i2 > i3) {
            throw p046.C1299.m6000("FRAME_SIZE_ERROR length > %d: %d", java.lang.Integer.valueOf(i3), java.lang.Integer.valueOf(i2));
        }
        if ((Integer.MIN_VALUE & i) != 0) {
            throw p046.C1299.m6000("reserved bit set: %s", java.lang.Integer.valueOf(i));
        }
        m5974(this.f6240, i2);
        this.f6240.writeByte(b & 255);
        this.f6240.writeByte(b2 & 255);
        this.f6240.writeInt(i & Integer.MAX_VALUE);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public synchronized void m5976(p046.C1298 c1298) {
        try {
            if (this.f6242) {
                throw new java.io.IOException("closed");
            }
            this.f6245 = c1298.m5993(this.f6245);
            if (c1298.m5992() != -1) {
                this.f6243.m5952(c1298.m5992());
            }
            m5975(0, 0, (byte) 4, (byte) 1);
            this.f6240.flush();
        } catch (java.lang.Throwable th) {
            throw th;
        }
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public void m5977(int i, byte b, p027.C1065 c1065, int i2) {
        m5975(i, i2, (byte) 0, b);
        if (i2 > 0) {
            this.f6240.mo4335(c1065, i2);
        }
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public int m5978() {
        return this.f6245;
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public synchronized void m5979(boolean z, int i, p027.C1065 c1065, int i2) {
        if (this.f6242) {
            throw new java.io.IOException("closed");
        }
        m5977(i, z ? (byte) 1 : (byte) 0, c1065, i2);
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public synchronized void m5980(int i, long j) {
        if (this.f6242) {
            throw new java.io.IOException("closed");
        }
        if (j == 0 || j > 2147483647L) {
            throw p046.C1299.m6000("windowSizeIncrement == 0 || windowSizeIncrement > 0x7fffffffL: %s", java.lang.Long.valueOf(j));
        }
        m5975(i, 4, (byte) 8, (byte) 0);
        this.f6240.writeInt((int) j);
        this.f6240.flush();
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public synchronized void m5981() {
        try {
            if (this.f6242) {
                throw new java.io.IOException("closed");
            }
            if (this.f6241) {
                java.util.logging.Logger logger = f6239;
                if (logger.isLoggable(java.util.logging.Level.FINE)) {
                    logger.fine(p011.C0866.m4483(">> CONNECTION %s", p046.C1299.f6250.mo5097()));
                }
                this.f6240.write(p046.C1299.f6250.mo5092());
                this.f6240.flush();
            }
        } catch (java.lang.Throwable th) {
            throw th;
        }
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public synchronized void m5982(boolean z, int i, int i2) {
        if (this.f6242) {
            throw new java.io.IOException("closed");
        }
        m5975(0, 8, (byte) 6, z ? (byte) 1 : (byte) 0);
        this.f6240.writeInt(i);
        this.f6240.writeInt(i2);
        this.f6240.flush();
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public synchronized void m5983(p046.C1298 c1298) {
        int i;
        try {
            if (this.f6242) {
                throw new java.io.IOException("closed");
            }
            int i2 = 0;
            m5975(0, c1298.m5997() * 6, (byte) 4, (byte) 0);
            while (i2 < 10) {
                if (c1298.m5995(i2)) {
                    if (i2 == 4) {
                        i = 3;
                    } else {
                        i = i2 == 7 ? 4 : i2;
                    }
                    this.f6240.writeShort(i);
                    this.f6240.writeInt(c1298.m5991(i2));
                }
                i2++;
            }
            this.f6240.flush();
        } catch (java.lang.Throwable th) {
            throw th;
        }
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public final void m5984(int i, long j) {
        while (j > 0) {
            int iMin = (int) java.lang.Math.min(this.f6245, j);
            long j2 = iMin;
            j -= j2;
            m5975(i, iMin, (byte) 9, j == 0 ? (byte) 4 : (byte) 0);
            this.f6240.mo4335(this.f6244, j2);
        }
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public synchronized void m5985(int i, p046.EnumC1269 enumC1269) {
        if (this.f6242) {
            throw new java.io.IOException("closed");
        }
        if (enumC1269.f6123 == -1) {
            throw new java.lang.IllegalArgumentException();
        }
        m5975(i, 4, (byte) 3, (byte) 0);
        this.f6240.writeInt(enumC1269.f6123);
        this.f6240.flush();
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public synchronized void m5986(boolean z, int i, java.util.List<p046.C1270> list) {
        if (this.f6242) {
            throw new java.io.IOException("closed");
        }
        this.f6243.m5950(list);
        long size = this.f6244.size();
        int iMin = (int) java.lang.Math.min(this.f6245, size);
        long j = iMin;
        byte b = size == j ? (byte) 4 : (byte) 0;
        if (z) {
            b = (byte) (b | 1);
        }
        m5975(i, iMin, (byte) 1, b);
        this.f6240.mo4335(this.f6244, j);
        if (size > j) {
            m5984(i, size - j);
        }
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public synchronized void m5987(int i, int i2, java.util.List<p046.C1270> list) {
        if (this.f6242) {
            throw new java.io.IOException("closed");
        }
        this.f6243.m5950(list);
        long size = this.f6244.size();
        int iMin = (int) java.lang.Math.min(this.f6245 - 4, size);
        long j = iMin;
        m5975(i, iMin + 4, (byte) 5, size == j ? (byte) 4 : (byte) 0);
        this.f6240.writeInt(i2 & Integer.MAX_VALUE);
        this.f6240.mo4335(this.f6244, j);
        if (size > j) {
            m5984(i, size - j);
        }
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public synchronized void m5988(int i, p046.EnumC1269 enumC1269, byte[] bArr) {
        try {
            if (this.f6242) {
                throw new java.io.IOException("closed");
            }
            if (enumC1269.f6123 == -1) {
                throw p046.C1299.m6000("errorCode.httpCode == -1", new java.lang.Object[0]);
            }
            m5975(0, bArr.length + 8, (byte) 7, (byte) 0);
            this.f6240.writeInt(i);
            this.f6240.writeInt(enumC1269.f6123);
            if (bArr.length > 0) {
                this.f6240.write(bArr);
            }
            this.f6240.flush();
        } catch (java.lang.Throwable th) {
            throw th;
        }
    }
}
