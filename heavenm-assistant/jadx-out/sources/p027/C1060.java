package p027;

/* JADX INFO: renamed from: ኵ.ᔫ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1060 implements p027.InterfaceC1085 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p027.C1065 f4742 = new p027.C1065();

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p027.InterfaceC1072 f4743;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean f4744;

    public C1060(p027.InterfaceC1072 interfaceC1072) {
        if (interfaceC1072 == null) {
            throw new java.lang.NullPointerException("source == null");
        }
        this.f4743 = interfaceC1072;
    }

    @Override // p027.InterfaceC1072, java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        if (this.f4744) {
            return;
        }
        this.f4744 = true;
        this.f4743.close();
        this.f4742.m5151();
    }

    @Override // java.nio.channels.Channel
    public boolean isOpen() {
        return !this.f4744;
    }

    @Override // java.nio.channels.ReadableByteChannel
    public int read(java.nio.ByteBuffer byteBuffer) {
        p027.C1065 c1065 = this.f4742;
        if (c1065.f4754 == 0 && this.f4743.mo4334(c1065, 8192L) == -1) {
            return -1;
        }
        return this.f4742.read(byteBuffer);
    }

    @Override // p027.InterfaceC1085
    public byte readByte() throws java.io.EOFException {
        mo5111(1L);
        return this.f4742.readByte();
    }

    @Override // p027.InterfaceC1085
    public void readFully(byte[] bArr) throws java.io.EOFException {
        try {
            mo5111(bArr.length);
            this.f4742.readFully(bArr);
        } catch (java.io.EOFException e) {
            int i = 0;
            while (true) {
                p027.C1065 c1065 = this.f4742;
                long j = c1065.f4754;
                if (j <= 0) {
                    throw e;
                }
                int i2 = c1065.read(bArr, i, (int) j);
                if (i2 == -1) {
                    throw new java.lang.AssertionError();
                }
                i += i2;
            }
        }
    }

    @Override // p027.InterfaceC1085
    public int readInt() throws java.io.EOFException {
        mo5111(4L);
        return this.f4742.readInt();
    }

    @Override // p027.InterfaceC1085
    public short readShort() throws java.io.EOFException {
        mo5111(2L);
        return this.f4742.readShort();
    }

    @Override // p027.InterfaceC1085
    public void skip(long j) throws java.io.EOFException {
        if (this.f4744) {
            throw new java.lang.IllegalStateException("closed");
        }
        while (j > 0) {
            p027.C1065 c1065 = this.f4742;
            if (c1065.f4754 == 0 && this.f4743.mo4334(c1065, 8192L) == -1) {
                throw new java.io.EOFException();
            }
            long jMin = java.lang.Math.min(j, this.f4742.size());
            this.f4742.skip(jMin);
            j -= jMin;
        }
    }

    public java.lang.String toString() {
        return "buffer(" + this.f4743 + ")";
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public long m5099(byte b, long j, long j2) {
        if (this.f4744) {
            throw new java.lang.IllegalStateException("closed");
        }
        if (j < 0 || j2 < j) {
            throw new java.lang.IllegalArgumentException(java.lang.String.format("fromIndex=%s toIndex=%s", java.lang.Long.valueOf(j), java.lang.Long.valueOf(j2)));
        }
        long jMax = j;
        while (jMax < j2) {
            byte b2 = b;
            long j3 = j2;
            long jM5159 = this.f4742.m5159(b2, jMax, j3);
            if (jM5159 != -1) {
                return jM5159;
            }
            p027.C1065 c1065 = this.f4742;
            long j4 = c1065.f4754;
            if (j4 >= j3 || this.f4743.mo4334(c1065, 8192L) == -1) {
                break;
            }
            jMax = java.lang.Math.max(jMax, j4);
            b = b2;
            j2 = j3;
        }
        return -1L;
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public java.lang.String mo5100(long j) throws java.io.EOFException {
        if (j < 0) {
            throw new java.lang.IllegalArgumentException("limit < 0: " + j);
        }
        long j2 = j == Long.MAX_VALUE ? Long.MAX_VALUE : j + 1;
        long jM5099 = m5099((byte) 10, 0L, j2);
        if (jM5099 != -1) {
            return this.f4742.m5146(jM5099);
        }
        if (j2 < Long.MAX_VALUE && m5104(j2) && this.f4742.m5163(j2 - 1) == 13 && m5104(j2 + 1) && this.f4742.m5163(j2) == 10) {
            return this.f4742.m5146(j2);
        }
        p027.C1065 c1065 = new p027.C1065();
        p027.C1065 c1066 = this.f4742;
        c1066.m5137(c1065, 0L, java.lang.Math.min(32L, c1066.size()));
        throw new java.io.EOFException("\\n not found: limit=" + java.lang.Math.min(this.f4742.size(), j) + " content=" + c1065.m5152().mo5097() + (char) 8230);
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int mo5101() throws java.io.EOFException {
        mo5111(4L);
        return this.f4742.mo5101();
    }

    @Override // p027.InterfaceC1072
    /* JADX INFO: renamed from: ᡋ */
    public p027.C1074 mo4333() {
        return this.f4743.mo4333();
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public java.lang.String mo5102(java.nio.charset.Charset charset) {
        if (charset == null) {
            throw new java.lang.IllegalArgumentException("charset == null");
        }
        this.f4742.mo5125(this.f4743);
        return this.f4742.mo5102(charset);
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public java.lang.String mo5103() {
        return mo5100(Long.MAX_VALUE);
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public boolean m5104(long j) {
        p027.C1065 c1065;
        if (j < 0) {
            throw new java.lang.IllegalArgumentException("byteCount < 0: " + j);
        }
        if (this.f4744) {
            throw new java.lang.IllegalStateException("closed");
        }
        do {
            c1065 = this.f4742;
            if (c1065.f4754 >= j) {
                return true;
            }
        } while (this.f4743.mo4334(c1065, 8192L) != -1);
        return false;
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p027.C1065 mo5105() {
        return this.f4742;
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public long mo5106(byte b) {
        return m5099(b, 0L, Long.MAX_VALUE);
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int mo5107(p027.C1084 c1084) throws java.io.EOFException {
        if (this.f4744) {
            throw new java.lang.IllegalStateException("closed");
        }
        do {
            int iM5156 = this.f4742.m5156(c1084, true);
            if (iM5156 == -1) {
                return -1;
            }
            if (iM5156 != -2) {
                this.f4742.skip(c1084.f4792[iM5156].size());
                return iM5156;
            }
        } while (this.f4743.mo4334(this.f4742, 8192L) != -1);
        return -1;
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public long mo5108() throws java.io.EOFException {
        mo5111(1L);
        int i = 0;
        while (true) {
            int i2 = i + 1;
            if (!m5104(i2)) {
                break;
            }
            byte bM5163 = this.f4742.m5163(i);
            if ((bM5163 < 48 || bM5163 > 57) && ((bM5163 < 97 || bM5163 > 102) && (bM5163 < 65 || bM5163 > 70))) {
                if (i != 0) {
                    break;
                }
                throw new java.lang.NumberFormatException(java.lang.String.format("Expected leading [0-9a-fA-F] character but was %#x", java.lang.Byte.valueOf(bM5163)));
            }
            i = i2;
        }
        return this.f4742.mo5108();
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public boolean mo5109() {
        if (this.f4744) {
            throw new java.lang.IllegalStateException("closed");
        }
        return this.f4742.mo5109() && this.f4743.mo4334(this.f4742, 8192L) == -1;
    }

    @Override // p027.InterfaceC1072
    /* JADX INFO: renamed from: 㷘 */
    public long mo4334(p027.C1065 c1065, long j) {
        if (c1065 == null) {
            throw new java.lang.IllegalArgumentException("sink == null");
        }
        if (j < 0) {
            throw new java.lang.IllegalArgumentException("byteCount < 0: " + j);
        }
        if (this.f4744) {
            throw new java.lang.IllegalStateException("closed");
        }
        p027.C1065 c1066 = this.f4742;
        if (c1066.f4754 == 0 && this.f4743.mo4334(c1066, 8192L) == -1) {
            return -1L;
        }
        return this.f4742.mo4334(c1065, java.lang.Math.min(j, this.f4742.f4754));
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public byte[] mo5110(long j) throws java.io.EOFException {
        mo5111(j);
        return this.f4742.mo5110(j);
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public void mo5111(long j) throws java.io.EOFException {
        if (!m5104(j)) {
            throw new java.io.EOFException();
        }
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public p027.C1065 mo5112() {
        return this.f4742;
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public short mo5113() throws java.io.EOFException {
        mo5111(2L);
        return this.f4742.mo5113();
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public p027.C1066 mo5114(long j) throws java.io.EOFException {
        mo5111(j);
        return this.f4742.mo5114(j);
    }
}
