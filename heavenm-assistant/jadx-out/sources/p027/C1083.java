package p027;

/* JADX INFO: renamed from: ኵ.䅮, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1083 implements p027.InterfaceC1072 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p027.InterfaceC1085 f4788;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final java.util.zip.Inflater f4790;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p027.C1076 f4791;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f4787 = 0;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final java.util.zip.CRC32 f4789 = new java.util.zip.CRC32();

    public C1083(p027.InterfaceC1072 interfaceC1072) {
        if (interfaceC1072 == null) {
            throw new java.lang.IllegalArgumentException("source == null");
        }
        java.util.zip.Inflater inflater = new java.util.zip.Inflater(true);
        this.f4790 = inflater;
        p027.InterfaceC1085 interfaceC1085M5188 = p027.C1078.m5188(interfaceC1072);
        this.f4788 = interfaceC1085M5188;
        this.f4791 = new p027.C1076(interfaceC1085M5188, inflater);
    }

    @Override // p027.InterfaceC1072, java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        this.f4791.close();
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final void m5199(java.lang.String str, int i, int i2) throws java.io.IOException {
        if (i2 != i) {
            throw new java.io.IOException(java.lang.String.format("%s: actual 0x%08x != expected 0x%08x", str, java.lang.Integer.valueOf(i2), java.lang.Integer.valueOf(i)));
        }
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final void m5200(p027.C1065 c1065, long j, long j2) {
        p027.C1058 c1058 = c1065.f4753;
        while (true) {
            int i = c1058.f4734;
            int i2 = c1058.f4733;
            if (j < i - i2) {
                break;
            }
            j -= (long) (i - i2);
            c1058 = c1058.f4735;
        }
        while (j2 > 0) {
            int i3 = (int) (((long) c1058.f4733) + j);
            int iMin = (int) java.lang.Math.min(c1058.f4734 - i3, j2);
            this.f4789.update(c1058.f4736, i3, iMin);
            j2 -= (long) iMin;
            c1058 = c1058.f4735;
            j = 0;
        }
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public final void m5201() throws java.io.IOException {
        m5199("CRC", this.f4788.mo5101(), (int) this.f4789.getValue());
        m5199("ISIZE", this.f4788.mo5101(), (int) this.f4790.getBytesWritten());
    }

    @Override // p027.InterfaceC1072
    /* JADX INFO: renamed from: ᡋ */
    public p027.C1074 mo4333() {
        return this.f4788.mo4333();
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public final void m5202() throws java.io.IOException {
        this.f4788.mo5111(10L);
        byte bM5163 = this.f4788.mo5105().m5163(3L);
        boolean z = ((bM5163 >> 1) & 1) == 1;
        if (z) {
            m5200(this.f4788.mo5105(), 0L, 10L);
        }
        m5199("ID1ID2", 8075, this.f4788.readShort());
        this.f4788.skip(8L);
        if (((bM5163 >> 2) & 1) == 1) {
            this.f4788.mo5111(2L);
            if (z) {
                m5200(this.f4788.mo5105(), 0L, 2L);
            }
            long jMo5113 = this.f4788.mo5105().mo5113();
            this.f4788.mo5111(jMo5113);
            if (z) {
                m5200(this.f4788.mo5105(), 0L, jMo5113);
            }
            this.f4788.skip(jMo5113);
        }
        if (((bM5163 >> 3) & 1) == 1) {
            long jMo5106 = this.f4788.mo5106((byte) 0);
            if (jMo5106 == -1) {
                throw new java.io.EOFException();
            }
            if (z) {
                m5200(this.f4788.mo5105(), 0L, jMo5106 + 1);
            }
            this.f4788.skip(jMo5106 + 1);
        }
        if (((bM5163 >> 4) & 1) == 1) {
            long jMo5107 = this.f4788.mo5106((byte) 0);
            if (jMo5107 == -1) {
                throw new java.io.EOFException();
            }
            if (z) {
                m5200(this.f4788.mo5105(), 0L, jMo5107 + 1);
            }
            this.f4788.skip(jMo5107 + 1);
        }
        if (z) {
            m5199("FHCRC", this.f4788.mo5113(), (short) this.f4789.getValue());
            this.f4789.reset();
        }
    }

    @Override // p027.InterfaceC1072
    /* JADX INFO: renamed from: 㷘 */
    public long mo4334(p027.C1065 c1065, long j) throws java.io.IOException {
        p027.C1083 c1083;
        if (j < 0) {
            throw new java.lang.IllegalArgumentException("byteCount < 0: " + j);
        }
        if (j == 0) {
            return 0L;
        }
        if (this.f4787 == 0) {
            m5202();
            this.f4787 = 1;
        }
        if (this.f4787 == 1) {
            long j2 = c1065.f4754;
            long jMo4334 = this.f4791.mo4334(c1065, j);
            if (jMo4334 != -1) {
                m5200(c1065, j2, jMo4334);
                return jMo4334;
            }
            c1083 = this;
            c1083.f4787 = 2;
        } else {
            c1083 = this;
        }
        if (c1083.f4787 == 2) {
            m5201();
            c1083.f4787 = 3;
            if (!c1083.f4788.mo5109()) {
                throw new java.io.IOException("gzip finished without exhausting source");
            }
        }
        return -1L;
    }
}
