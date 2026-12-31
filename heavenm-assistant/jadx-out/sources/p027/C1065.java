package p027;

/* JADX INFO: renamed from: ኵ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1065 implements p027.InterfaceC1085, p027.InterfaceC1077, java.lang.Cloneable, java.nio.channels.ByteChannel {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final byte[] f4752 = {48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 97, 98, 99, 100, 101, 102};

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    @javax.annotation.Nullable
    public p027.C1058 f4753;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public long f4754;

    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof p027.C1065)) {
            return false;
        }
        p027.C1065 c1065 = (p027.C1065) obj;
        long j = this.f4754;
        if (j != c1065.f4754) {
            return false;
        }
        long j2 = 0;
        if (j == 0) {
            return true;
        }
        p027.C1058 c1058 = this.f4753;
        p027.C1058 c1059 = c1065.f4753;
        int i = c1058.f4733;
        int i2 = c1059.f4733;
        while (j2 < this.f4754) {
            long jMin = java.lang.Math.min(c1058.f4734 - i, c1059.f4734 - i2);
            int i3 = 0;
            while (i3 < jMin) {
                int i4 = i + 1;
                int i5 = i2 + 1;
                if (c1058.f4736[i] != c1059.f4736[i2]) {
                    return false;
                }
                i3++;
                i = i4;
                i2 = i5;
            }
            if (i == c1058.f4734) {
                c1058 = c1058.f4735;
                i = c1058.f4733;
            }
            if (i2 == c1059.f4734) {
                c1059 = c1059.f4735;
                i2 = c1059.f4733;
            }
            j2 += jMin;
        }
        return true;
    }

    public int hashCode() {
        p027.C1058 c1058 = this.f4753;
        if (c1058 == null) {
            return 0;
        }
        int i = 1;
        do {
            int i2 = c1058.f4734;
            for (int i3 = c1058.f4733; i3 < i2; i3++) {
                i = (i * 31) + c1058.f4736[i3];
            }
            c1058 = c1058.f4735;
        } while (c1058 != this.f4753);
        return i;
    }

    @Override // java.nio.channels.Channel
    public boolean isOpen() {
        return true;
    }

    public int read(byte[] bArr, int i, int i2) {
        p027.C1064.m5131(bArr.length, i, i2);
        p027.C1058 c1058 = this.f4753;
        if (c1058 == null) {
            return -1;
        }
        int iMin = java.lang.Math.min(i2, c1058.f4734 - c1058.f4733);
        java.lang.System.arraycopy(c1058.f4736, c1058.f4733, bArr, i, iMin);
        int i3 = c1058.f4733 + iMin;
        c1058.f4733 = i3;
        this.f4754 -= (long) iMin;
        if (i3 == c1058.f4734) {
            this.f4753 = c1058.m5079();
            p027.C1082.m5198(c1058);
        }
        return iMin;
    }

    @Override // p027.InterfaceC1085
    public byte readByte() {
        long j = this.f4754;
        if (j == 0) {
            throw new java.lang.IllegalStateException("size == 0");
        }
        p027.C1058 c1058 = this.f4753;
        int i = c1058.f4733;
        int i2 = c1058.f4734;
        int i3 = i + 1;
        byte b = c1058.f4736[i];
        this.f4754 = j - 1;
        if (i3 != i2) {
            c1058.f4733 = i3;
            return b;
        }
        this.f4753 = c1058.m5079();
        p027.C1082.m5198(c1058);
        return b;
    }

    @Override // p027.InterfaceC1085
    public void readFully(byte[] bArr) throws java.io.EOFException {
        int i = 0;
        while (i < bArr.length) {
            int i2 = read(bArr, i, bArr.length - i);
            if (i2 == -1) {
                throw new java.io.EOFException();
            }
            i += i2;
        }
    }

    @Override // p027.InterfaceC1085
    public int readInt() {
        long j = this.f4754;
        if (j < 4) {
            throw new java.lang.IllegalStateException("size < 4: " + this.f4754);
        }
        p027.C1058 c1058 = this.f4753;
        int i = c1058.f4733;
        int i2 = c1058.f4734;
        if (i2 - i < 4) {
            return ((readByte() & 255) << 24) | ((readByte() & 255) << 16) | ((readByte() & 255) << 8) | (readByte() & 255);
        }
        byte[] bArr = c1058.f4736;
        int i3 = i + 3;
        int i4 = ((bArr[i + 1] & 255) << 16) | ((bArr[i] & 255) << 24) | ((bArr[i + 2] & 255) << 8);
        int i5 = i + 4;
        int i6 = (bArr[i3] & 255) | i4;
        this.f4754 = j - 4;
        if (i5 != i2) {
            c1058.f4733 = i5;
            return i6;
        }
        this.f4753 = c1058.m5079();
        p027.C1082.m5198(c1058);
        return i6;
    }

    @Override // p027.InterfaceC1085
    public short readShort() {
        long j = this.f4754;
        if (j < 2) {
            throw new java.lang.IllegalStateException("size < 2: " + this.f4754);
        }
        p027.C1058 c1058 = this.f4753;
        int i = c1058.f4733;
        int i2 = c1058.f4734;
        if (i2 - i < 2) {
            return (short) (((readByte() & 255) << 8) | (readByte() & 255));
        }
        byte[] bArr = c1058.f4736;
        int i3 = i + 1;
        int i4 = (bArr[i] & 255) << 8;
        int i5 = i + 2;
        int i6 = (bArr[i3] & 255) | i4;
        this.f4754 = j - 2;
        if (i5 == i2) {
            this.f4753 = c1058.m5079();
            p027.C1082.m5198(c1058);
        } else {
            c1058.f4733 = i5;
        }
        return (short) i6;
    }

    public final long size() {
        return this.f4754;
    }

    @Override // p027.InterfaceC1085
    public void skip(long j) throws java.io.EOFException {
        while (j > 0) {
            p027.C1058 c1058 = this.f4753;
            if (c1058 == null) {
                throw new java.io.EOFException();
            }
            int iMin = (int) java.lang.Math.min(j, c1058.f4734 - c1058.f4733);
            long j2 = iMin;
            this.f4754 -= j2;
            j -= j2;
            p027.C1058 c1059 = this.f4753;
            int i = c1059.f4733 + iMin;
            c1059.f4733 = i;
            if (i == c1059.f4734) {
                this.f4753 = c1059.m5079();
                p027.C1082.m5198(c1059);
            }
        }
    }

    public java.lang.String toString() {
        return m5149().toString();
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final p027.C1065 m5137(p027.C1065 c1065, long j, long j2) {
        if (c1065 == null) {
            throw new java.lang.IllegalArgumentException("out == null");
        }
        long j3 = j;
        p027.C1064.m5131(this.f4754, j3, j2);
        if (j2 != 0) {
            c1065.f4754 += j2;
            p027.C1058 c1058 = this.f4753;
            while (true) {
                int i = c1058.f4734;
                int i2 = c1058.f4733;
                if (j3 < i - i2) {
                    break;
                }
                j3 -= (long) (i - i2);
                c1058 = c1058.f4735;
            }
            p027.C1058 c1059 = c1058;
            long j4 = j2;
            while (j4 > 0) {
                p027.C1058 c1058M5083 = c1059.m5083();
                int i3 = (int) (((long) c1058M5083.f4733) + j3);
                c1058M5083.f4733 = i3;
                c1058M5083.f4734 = java.lang.Math.min(i3 + ((int) j4), c1058M5083.f4734);
                p027.C1058 c10510 = c1065.f4753;
                if (c10510 == null) {
                    c1058M5083.f4737 = c1058M5083;
                    c1058M5083.f4735 = c1058M5083;
                    c1065.f4753 = c1058M5083;
                } else {
                    c10510.f4737.m5080(c1058M5083);
                }
                j4 -= (long) (c1058M5083.f4734 - c1058M5083.f4733);
                c1059 = c1059.f4735;
                j3 = 0;
            }
        }
        return this;
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final long m5138() {
        long j = this.f4754;
        if (j == 0) {
            return 0L;
        }
        p027.C1058 c1058 = this.f4753.f4737;
        int i = c1058.f4734;
        return (i >= 8192 || !c1058.f4739) ? j : j - ((long) (i - c1058.f4733));
    }

    @Override // p027.InterfaceC1077
    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p027.C1065 mo5128(java.lang.String str) {
        return m5147(str, 0, str.length());
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: ܓ */
    public java.lang.String mo5100(long j) throws java.io.EOFException {
        if (j < 0) {
            throw new java.lang.IllegalArgumentException("limit < 0: " + j);
        }
        long j2 = j != Long.MAX_VALUE ? j + 1 : Long.MAX_VALUE;
        long jM5159 = m5159((byte) 10, 0L, j2);
        if (jM5159 != -1) {
            return m5146(jM5159);
        }
        if (j2 < size() && m5163(j2 - 1) == 13 && m5163(j2) == 10) {
            return m5146(j2);
        }
        p027.C1065 c1065 = new p027.C1065();
        m5137(c1065, 0L, java.lang.Math.min(32L, size()));
        throw new java.io.EOFException("\\n not found: limit=" + java.lang.Math.min(size(), j) + " content=" + c1065.m5152().mo5097() + (char) 8230);
    }

    @Override // p027.InterfaceC1077
    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p027.C1065 mo5126(long j) {
        if (j == 0) {
            return writeByte(48);
        }
        int iNumberOfTrailingZeros = (java.lang.Long.numberOfTrailingZeros(java.lang.Long.highestOneBit(j)) / 4) + 1;
        p027.C1058 c1058M5145 = m5145(iNumberOfTrailingZeros);
        byte[] bArr = c1058M5145.f4736;
        int i = c1058M5145.f4734;
        for (int i2 = (i + iNumberOfTrailingZeros) - 1; i2 >= i; i2--) {
            bArr[i2] = f4752[(int) (15 & j)];
            j >>>= 4;
        }
        c1058M5145.f4734 += iNumberOfTrailingZeros;
        this.f4754 += (long) iNumberOfTrailingZeros;
        return this;
    }

    @Override // p027.InterfaceC1077
    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p027.C1065 write(byte[] bArr, int i, int i2) {
        if (bArr == null) {
            throw new java.lang.IllegalArgumentException("source == null");
        }
        long j = i2;
        p027.C1064.m5131(bArr.length, i, j);
        int i3 = i2 + i;
        while (i < i3) {
            p027.C1058 c1058M5145 = m5145(1);
            int iMin = java.lang.Math.min(i3 - i, 8192 - c1058M5145.f4734);
            java.lang.System.arraycopy(bArr, i, c1058M5145.f4736, c1058M5145.f4734, iMin);
            i += iMin;
            c1058M5145.f4734 += iMin;
        }
        this.f4754 += j;
        return this;
    }

    @Override // p027.InterfaceC1077
    /* JADX INFO: renamed from: ฝ */
    public long mo5125(p027.InterfaceC1072 interfaceC1072) {
        if (interfaceC1072 == null) {
            throw new java.lang.IllegalArgumentException("source == null");
        }
        long j = 0;
        while (true) {
            long jMo4334 = interfaceC1072.mo4334(this, 8192L);
            if (jMo4334 == -1) {
                return j;
            }
            j += jMo4334;
        }
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public byte[] m5142() {
        try {
            return mo5110(this.f4754);
        } catch (java.io.EOFException e) {
            throw new java.lang.AssertionError(e);
        }
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public final p027.C1066 m5143(int i) {
        return i == 0 ? p027.C1066.f4755 : new p027.C1059(this, i);
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p027.C1065 clone() {
        p027.C1065 c1065 = new p027.C1065();
        if (this.f4754 == 0) {
            return c1065;
        }
        p027.C1058 c1058M5083 = this.f4753.m5083();
        c1065.f4753 = c1058M5083;
        c1058M5083.f4737 = c1058M5083;
        c1058M5083.f4735 = c1058M5083;
        p027.C1058 c1058 = this.f4753;
        while (true) {
            c1058 = c1058.f4735;
            if (c1058 == this.f4753) {
                c1065.f4754 = this.f4754;
                return c1065;
            }
            c1065.f4753.f4737.m5080(c1058.m5083());
        }
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public p027.C1058 m5145(int i) {
        if (i < 1 || i > 8192) {
            throw new java.lang.IllegalArgumentException();
        }
        p027.C1058 c1058 = this.f4753;
        if (c1058 != null) {
            p027.C1058 c1059 = c1058.f4737;
            return (c1059.f4734 + i > 8192 || !c1059.f4739) ? c1059.m5080(p027.C1082.m5197()) : c1059;
        }
        p027.C1058 c1058M5197 = p027.C1082.m5197();
        this.f4753 = c1058M5197;
        c1058M5197.f4737 = c1058M5197;
        c1058M5197.f4735 = c1058M5197;
        return c1058M5197;
    }

    @Override // p027.InterfaceC1071
    /* JADX INFO: renamed from: ᔫ */
    public void mo4335(p027.C1065 c1065, long j) {
        if (c1065 == null) {
            throw new java.lang.IllegalArgumentException("source == null");
        }
        if (c1065 == this) {
            throw new java.lang.IllegalArgumentException("source == this");
        }
        p027.C1064.m5131(c1065.f4754, 0L, j);
        while (j > 0) {
            p027.C1058 c1058 = c1065.f4753;
            if (j < c1058.f4734 - c1058.f4733) {
                p027.C1058 c1059 = this.f4753;
                p027.C1058 c10510 = c1059 != null ? c1059.f4737 : null;
                if (c10510 != null && c10510.f4739) {
                    if ((((long) c10510.f4734) + j) - ((long) (c10510.f4738 ? 0 : c10510.f4733)) <= 8192) {
                        c1058.m5081(c10510, (int) j);
                        c1065.f4754 -= j;
                        this.f4754 += j;
                        return;
                    }
                }
                c1065.f4753 = c1058.m5084((int) j);
            }
            p027.C1058 c10511 = c1065.f4753;
            long j2 = c10511.f4734 - c10511.f4733;
            c1065.f4753 = c10511.m5079();
            p027.C1058 c10512 = this.f4753;
            if (c10512 == null) {
                this.f4753 = c10511;
                c10511.f4737 = c10511;
                c10511.f4735 = c10511;
            } else {
                c10512.f4737.m5080(c10511).m5082();
            }
            c1065.f4754 -= j2;
            this.f4754 += j2;
            j -= j2;
        }
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public java.lang.String m5146(long j) throws java.io.EOFException {
        if (j > 0) {
            long j2 = j - 1;
            if (m5163(j2) == 13) {
                java.lang.String strM5155 = m5155(j2);
                skip(2L);
                return strM5155;
            }
        }
        java.lang.String strM5156 = m5155(j);
        skip(1L);
        return strM5156;
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: ᜩ */
    public int mo5101() {
        return p027.C1064.m5132(readInt());
    }

    @Override // p027.InterfaceC1072
    /* JADX INFO: renamed from: ᡋ */
    public p027.C1074 mo4333() {
        return p027.C1074.f4771;
    }

    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public p027.C1065 m5147(java.lang.String str, int i, int i2) {
        if (str == null) {
            throw new java.lang.IllegalArgumentException("string == null");
        }
        if (i < 0) {
            throw new java.lang.IllegalArgumentException("beginIndex < 0: " + i);
        }
        if (i2 < i) {
            throw new java.lang.IllegalArgumentException("endIndex < beginIndex: " + i2 + " < " + i);
        }
        if (i2 > str.length()) {
            throw new java.lang.IllegalArgumentException("endIndex > string.length: " + i2 + " > " + str.length());
        }
        while (i < i2) {
            char cCharAt = str.charAt(i);
            if (cCharAt < 128) {
                p027.C1058 c1058M5145 = m5145(1);
                byte[] bArr = c1058M5145.f4736;
                int i3 = c1058M5145.f4734 - i;
                int iMin = java.lang.Math.min(i2, 8192 - i3);
                int i4 = i + 1;
                bArr[i + i3] = (byte) cCharAt;
                while (i4 < iMin) {
                    char cCharAt2 = str.charAt(i4);
                    if (cCharAt2 >= 128) {
                        break;
                    }
                    bArr[i4 + i3] = (byte) cCharAt2;
                    i4++;
                }
                int i5 = c1058M5145.f4734;
                int i6 = (i3 + i4) - i5;
                c1058M5145.f4734 = i5 + i6;
                this.f4754 += (long) i6;
                i = i4;
            } else {
                if (cCharAt < 2048) {
                    writeByte((cCharAt >> 6) | 192);
                    writeByte((cCharAt & '?') | 128);
                } else if (cCharAt < 55296 || cCharAt > 57343) {
                    writeByte((cCharAt >> '\f') | 224);
                    writeByte(((cCharAt >> 6) & 63) | 128);
                    writeByte((cCharAt & '?') | 128);
                } else {
                    int i7 = i + 1;
                    char cCharAt3 = i7 < i2 ? str.charAt(i7) : (char) 0;
                    if (cCharAt > 56319 || cCharAt3 < 56320 || cCharAt3 > 57343) {
                        writeByte(63);
                        i = i7;
                    } else {
                        int i8 = (((cCharAt & 10239) << 10) | (9215 & cCharAt3)) + 65536;
                        writeByte((i8 >> 18) | 240);
                        writeByte(((i8 >> 12) & 63) | 128);
                        writeByte(((i8 >> 6) & 63) | 128);
                        writeByte((i8 & 63) | 128);
                        i += 2;
                    }
                }
                i++;
            }
        }
        return this;
    }

    @Override // p027.InterfaceC1077
    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p027.C1065 writeShort(int i) {
        p027.C1058 c1058M5145 = m5145(2);
        byte[] bArr = c1058M5145.f4736;
        int i2 = c1058M5145.f4734;
        bArr[i2] = (byte) ((i >>> 8) & 255);
        bArr[i2 + 1] = (byte) (i & 255);
        c1058M5145.f4734 = i2 + 2;
        this.f4754 += 2;
        return this;
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public final p027.C1066 m5149() {
        long j = this.f4754;
        if (j <= 2147483647L) {
            return m5143((int) j);
        }
        throw new java.lang.IllegalArgumentException("size > Integer.MAX_VALUE: " + this.f4754);
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: Ṝ */
    public java.lang.String mo5102(java.nio.charset.Charset charset) {
        try {
            return m5160(this.f4754, charset);
        } catch (java.io.EOFException e) {
            throw new java.lang.AssertionError(e);
        }
    }

    @Override // p027.InterfaceC1077
    /* JADX INFO: renamed from: ₪, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p027.C1065 write(byte[] bArr) {
        if (bArr != null) {
            return write(bArr, 0, bArr.length);
        }
        throw new java.lang.IllegalArgumentException("source == null");
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: ⱍ */
    public java.lang.String mo5103() {
        return mo5100(Long.MAX_VALUE);
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public final void m5151() {
        try {
            skip(this.f4754);
        } catch (java.io.EOFException e) {
            throw new java.lang.AssertionError(e);
        }
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public p027.C1066 m5152() {
        return new p027.C1066(m5142());
    }

    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public p027.C1065 m5153(int i) {
        if (i < 128) {
            writeByte(i);
            return this;
        }
        if (i < 2048) {
            writeByte((i >> 6) | 192);
            writeByte((i & 63) | 128);
            return this;
        }
        if (i < 65536) {
            if (i >= 55296 && i <= 57343) {
                writeByte(63);
                return this;
            }
            writeByte((i >> 12) | 224);
            writeByte(((i >> 6) & 63) | 128);
            writeByte((i & 63) | 128);
            return this;
        }
        if (i > 1114111) {
            throw new java.lang.IllegalArgumentException("Unexpected code point: " + java.lang.Integer.toHexString(i));
        }
        writeByte((i >> 18) | 240);
        writeByte(((i >> 12) & 63) | 128);
        writeByte(((i >> 6) & 63) | 128);
        writeByte((i & 63) | 128);
        return this;
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public p027.C1065 m5154(p027.C1066 c1066) {
        if (c1066 == null) {
            throw new java.lang.IllegalArgumentException("byteString == null");
        }
        c1066.mo5086(this);
        return this;
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public java.lang.String m5155(long j) {
        return m5160(j, p027.C1064.f4751);
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: 㧷 */
    public long mo5106(byte b) {
        return m5159(b, 0L, Long.MAX_VALUE);
    }

    /* JADX WARN: Code duplicated, block: B:48:0x0095 A[LOOP:0: B:9:0x0020->B:48:0x0095, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:54:0x0094 A[SYNTHETIC] */
    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public int m5156(p027.C1084 c1084, boolean z) {
        int i;
        int i2;
        p027.C1058 c1058;
        int i3;
        int i4;
        p027.C1058 c1059 = this.f4753;
        int i5 = -2;
        if (c1059 == null) {
            if (z) {
                return -2;
            }
            return c1084.indexOf(p027.C1066.f4755);
        }
        byte[] bArr = c1059.f4736;
        int i6 = c1059.f4733;
        int i7 = c1059.f4734;
        int[] iArr = c1084.f4793;
        p027.C1058 c10510 = c1059;
        int i8 = 0;
        int i9 = -1;
        loop0: while (true) {
            int i10 = i8 + 1;
            int i11 = iArr[i8];
            int i12 = i8 + 2;
            int i13 = iArr[i10];
            if (i13 != -1) {
                i9 = i13;
            }
            if (c10510 == null) {
                break;
            }
            if (i11 >= 0) {
                int i14 = i6 + 1;
                int i15 = bArr[i6] & 255;
                int i16 = i12 + i11;
                while (i12 != i16) {
                    if (i15 == iArr[i12]) {
                        i = iArr[i12 + i11];
                        if (i14 == i7) {
                            c10510 = c10510.f4735;
                            i2 = c10510.f4733;
                            bArr = c10510.f4736;
                            i7 = c10510.f4734;
                            if (c10510 == c1059) {
                                c10510 = null;
                            }
                        } else {
                            i2 = i14;
                        }
                        if (i >= 0) {
                            return i;
                        }
                        i8 = -i;
                        i6 = i2;
                        i5 = -2;
                    } else {
                        i12++;
                    }
                }
            }
            int i17 = i12 + (i11 * (-1));
            while (true) {
                int i18 = i6 + 1;
                int i19 = i12 + 1;
                if ((bArr[i6] & 255) == iArr[i12]) {
                    boolean z2 = i19 == i17;
                    if (i18 == i7) {
                        p027.C1058 c10511 = c10510.f4735;
                        i4 = c10511.f4733;
                        byte[] bArr2 = c10511.f4736;
                        i3 = c10511.f4734;
                        if (c10511 != c1059) {
                            c1058 = c10511;
                            bArr = bArr2;
                        } else {
                            if (!z2) {
                                break loop0;
                            }
                            bArr = bArr2;
                            c1058 = null;
                        }
                    } else {
                        c1058 = c10510;
                        i3 = i7;
                        i4 = i18;
                    }
                    if (z2) {
                        i = iArr[i19];
                        i2 = i4;
                        i7 = i3;
                        c10510 = c1058;
                        break;
                    }
                    i6 = i4;
                    i7 = i3;
                    c10510 = c1058;
                    i12 = i19;
                }
            }
            if (i >= 0) {
                return i;
            }
            i8 = -i;
            i6 = i2;
            i5 = -2;
        }
        return z ? i5 : i9;
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: 㫗 */
    public int mo5107(p027.C1084 c1084) {
        int iM5156 = m5156(c1084, false);
        if (iM5156 == -1) {
            return -1;
        }
        try {
            skip(c1084.f4792[iM5156].size());
            return iM5156;
        } catch (java.io.EOFException unused) {
            throw new java.lang.AssertionError();
        }
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: 㬸 */
    public long mo5108() {
        int i;
        if (this.f4754 == 0) {
            throw new java.lang.IllegalStateException("size == 0");
        }
        int i2 = 0;
        boolean z = false;
        long j = 0;
        do {
            p027.C1058 c1058 = this.f4753;
            byte[] bArr = c1058.f4736;
            int i3 = c1058.f4733;
            int i4 = c1058.f4734;
            while (i3 < i4) {
                byte b = bArr[i3];
                if (b >= 48 && b <= 57) {
                    i = b - 48;
                } else if (b >= 97 && b <= 102) {
                    i = b - 87;
                } else {
                    if (b < 65 || b > 70) {
                        if (i2 != 0) {
                            z = true;
                            break;
                        }
                        throw new java.lang.NumberFormatException("Expected leading [0-9a-fA-F] character but was 0x" + java.lang.Integer.toHexString(b));
                    }
                    i = b - 55;
                }
                if (((-1152921504606846976L) & j) != 0) {
                    throw new java.lang.NumberFormatException("Number too large: " + new p027.C1065().mo5126(j).writeByte(b).m5157());
                }
                j = (j << 4) | ((long) i);
                i3++;
                i2++;
            }
            if (i3 == i4) {
                this.f4753 = c1058.m5079();
                p027.C1082.m5198(c1058);
            } else {
                c1058.f4733 = i3;
            }
            if (z) {
                break;
            }
        } while (this.f4753 != null);
        this.f4754 -= (long) i2;
        return j;
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: 㭈 */
    public boolean mo5109() {
        return this.f4754 == 0;
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public java.lang.String m5157() {
        try {
            return m5160(this.f4754, p027.C1064.f4751);
        } catch (java.io.EOFException e) {
            throw new java.lang.AssertionError(e);
        }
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
        long j2 = this.f4754;
        if (j2 == 0) {
            return -1L;
        }
        if (j > j2) {
            j = j2;
        }
        c1065.mo4335(this, j);
        return j;
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public p027.C1065 m5158(java.lang.String str, int i, int i2, java.nio.charset.Charset charset) {
        if (str == null) {
            throw new java.lang.IllegalArgumentException("string == null");
        }
        if (i < 0) {
            throw new java.lang.IllegalAccessError("beginIndex < 0: " + i);
        }
        if (i2 < i) {
            throw new java.lang.IllegalArgumentException("endIndex < beginIndex: " + i2 + " < " + i);
        }
        if (i2 <= str.length()) {
            if (charset == null) {
                throw new java.lang.IllegalArgumentException("charset == null");
            }
            if (charset.equals(p027.C1064.f4751)) {
                return m5147(str, i, i2);
            }
            byte[] bytes = str.substring(i, i2).getBytes(charset);
            return write(bytes, 0, bytes.length);
        }
        throw new java.lang.IllegalArgumentException("endIndex > string.length: " + i2 + " > " + str.length());
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public long m5159(byte b, long j, long j2) {
        p027.C1058 c1058;
        long j3 = 0;
        if (j < 0 || j2 < j) {
            throw new java.lang.IllegalArgumentException(java.lang.String.format("size=%s fromIndex=%s toIndex=%s", java.lang.Long.valueOf(this.f4754), java.lang.Long.valueOf(j), java.lang.Long.valueOf(j2)));
        }
        long j4 = this.f4754;
        long j5 = j2 > j4 ? j4 : j2;
        if (j == j5 || (c1058 = this.f4753) == null) {
            return -1L;
        }
        if (j4 - j < j) {
            while (j4 > j) {
                c1058 = c1058.f4737;
                j4 -= (long) (c1058.f4734 - c1058.f4733);
            }
        } else {
            while (true) {
                long j6 = ((long) (c1058.f4734 - c1058.f4733)) + j3;
                if (j6 >= j) {
                    break;
                }
                c1058 = c1058.f4735;
                j3 = j6;
            }
            j4 = j3;
        }
        long j7 = j;
        while (j4 < j5) {
            byte[] bArr = c1058.f4736;
            int iMin = (int) java.lang.Math.min(c1058.f4734, (((long) c1058.f4733) + j5) - j4);
            for (int i = (int) ((((long) c1058.f4733) + j7) - j4); i < iMin; i++) {
                if (bArr[i] == b) {
                    return ((long) (i - c1058.f4733)) + j4;
                }
            }
            j4 += (long) (c1058.f4734 - c1058.f4733);
            c1058 = c1058.f4735;
            j7 = j4;
        }
        return -1L;
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: 㿊 */
    public byte[] mo5110(long j) throws java.io.EOFException {
        p027.C1064.m5131(this.f4754, 0L, j);
        if (j <= 2147483647L) {
            byte[] bArr = new byte[(int) j];
            readFully(bArr);
            return bArr;
        }
        throw new java.lang.IllegalArgumentException("byteCount > Integer.MAX_VALUE: " + j);
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public java.lang.String m5160(long j, java.nio.charset.Charset charset) {
        p027.C1064.m5131(this.f4754, 0L, j);
        if (charset == null) {
            throw new java.lang.IllegalArgumentException("charset == null");
        }
        if (j > 2147483647L) {
            throw new java.lang.IllegalArgumentException("byteCount > Integer.MAX_VALUE: " + j);
        }
        if (j == 0) {
            return "";
        }
        p027.C1058 c1058 = this.f4753;
        int i = c1058.f4733;
        if (((long) i) + j > c1058.f4734) {
            return new java.lang.String(mo5110(j), charset);
        }
        java.lang.String str = new java.lang.String(c1058.f4736, i, (int) j, charset);
        int i2 = (int) (((long) c1058.f4733) + j);
        c1058.f4733 = i2;
        this.f4754 -= j;
        if (i2 == c1058.f4734) {
            this.f4753 = c1058.m5079();
            p027.C1082.m5198(c1058);
        }
        return str;
    }

    @Override // p027.InterfaceC1077
    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p027.C1065 writeInt(int i) {
        p027.C1058 c1058M5145 = m5145(4);
        byte[] bArr = c1058M5145.f4736;
        int i2 = c1058M5145.f4734;
        bArr[i2] = (byte) ((i >>> 24) & 255);
        bArr[i2 + 1] = (byte) ((i >>> 16) & 255);
        bArr[i2 + 2] = (byte) ((i >>> 8) & 255);
        bArr[i2 + 3] = (byte) (i & 255);
        c1058M5145.f4734 = i2 + 4;
        this.f4754 += 4;
        return this;
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: 䅗 */
    public void mo5111(long j) throws java.io.EOFException {
        if (this.f4754 < j) {
            throw new java.io.EOFException();
        }
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: 䆛 */
    public short mo5113() {
        return p027.C1064.m5135(readShort());
    }

    @Override // p027.InterfaceC1077
    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p027.C1065 writeByte(int i) {
        p027.C1058 c1058M5145 = m5145(1);
        byte[] bArr = c1058M5145.f4736;
        int i2 = c1058M5145.f4734;
        c1058M5145.f4734 = i2 + 1;
        bArr[i2] = (byte) i;
        this.f4754++;
        return this;
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public final byte m5163(long j) {
        int i;
        long j2 = j;
        p027.C1064.m5131(this.f4754, j2, 1L);
        long j3 = this.f4754;
        if (j3 - j2 <= j2) {
            long j4 = j2 - j3;
            p027.C1058 c1058 = this.f4753;
            do {
                c1058 = c1058.f4737;
                int i2 = c1058.f4734;
                i = c1058.f4733;
                j4 += (long) (i2 - i);
            } while (j4 < 0);
            return c1058.f4736[i + ((int) j4)];
        }
        p027.C1058 c1059 = this.f4753;
        while (true) {
            int i3 = c1059.f4734;
            int i4 = c1059.f4733;
            long j5 = i3 - i4;
            if (j2 < j5) {
                return c1059.f4736[i4 + ((int) j2)];
            }
            j2 -= j5;
            c1059 = c1059.f4735;
        }
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: 䊌 */
    public p027.C1066 mo5114(long j) {
        return new p027.C1066(mo5110(j));
    }

    @Override // java.nio.channels.WritableByteChannel
    public int write(java.nio.ByteBuffer byteBuffer) {
        if (byteBuffer != null) {
            int iRemaining = byteBuffer.remaining();
            int i = iRemaining;
            while (i > 0) {
                p027.C1058 c1058M5145 = m5145(1);
                int iMin = java.lang.Math.min(i, 8192 - c1058M5145.f4734);
                byteBuffer.get(c1058M5145.f4736, c1058M5145.f4734, iMin);
                i -= iMin;
                c1058M5145.f4734 += iMin;
            }
            this.f4754 += (long) iRemaining;
            return iRemaining;
        }
        throw new java.lang.IllegalArgumentException("source == null");
    }

    @Override // java.nio.channels.ReadableByteChannel
    public int read(java.nio.ByteBuffer byteBuffer) {
        p027.C1058 c1058 = this.f4753;
        if (c1058 == null) {
            return -1;
        }
        int iMin = java.lang.Math.min(byteBuffer.remaining(), c1058.f4734 - c1058.f4733);
        byteBuffer.put(c1058.f4736, c1058.f4733, iMin);
        int i = c1058.f4733 + iMin;
        c1058.f4733 = i;
        this.f4754 -= (long) iMin;
        if (i == c1058.f4734) {
            this.f4753 = c1058.m5079();
            p027.C1082.m5198(c1058);
        }
        return iMin;
    }

    @Override // p027.InterfaceC1072, java.io.Closeable, java.lang.AutoCloseable
    public void close() {
    }

    @Override // p027.InterfaceC1077, p027.InterfaceC1071, java.io.Flushable
    public void flush() {
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: Ⲩ */
    public p027.C1065 mo5105() {
        return this;
    }

    @Override // p027.InterfaceC1085
    /* JADX INFO: renamed from: 䅮 */
    public p027.C1065 mo5112() {
        return this;
    }
}
