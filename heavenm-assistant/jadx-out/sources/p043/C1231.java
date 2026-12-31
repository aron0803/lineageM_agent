package p043;

/* JADX INFO: renamed from: ᘼ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1231 {

    /* JADX INFO: renamed from: ᘼ.ᡋ$ᡋ, reason: contains not printable characters */
    public static final class C1232 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final int f5196;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final int f5197;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final int f5198;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final char f5199;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final int f5200;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final boolean f5201;

        public C1232(char c, int i, int i2, int i3, boolean z, int i4) {
            if (c != 'u' && c != 'w' && c != 's') {
                throw new java.lang.IllegalArgumentException("Unknown mode: " + c);
            }
            this.f5199 = c;
            this.f5196 = i;
            this.f5197 = i2;
            this.f5200 = i3;
            this.f5201 = z;
            this.f5198 = i4;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static p043.C1231.C1232 m5775(java.io.DataInput dataInput) {
            return new p043.C1231.C1232((char) dataInput.readUnsignedByte(), dataInput.readUnsignedByte(), dataInput.readByte(), dataInput.readUnsignedByte(), dataInput.readBoolean(), (int) p043.C1231.m5773(dataInput));
        }

        public boolean equals(java.lang.Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj instanceof p043.C1231.C1232) {
                p043.C1231.C1232 c1232 = (p043.C1231.C1232) obj;
                if (this.f5199 == c1232.f5199 && this.f5196 == c1232.f5196 && this.f5197 == c1232.f5197 && this.f5200 == c1232.f5200 && this.f5201 == c1232.f5201 && this.f5198 == c1232.f5198) {
                    return true;
                }
            }
            return false;
        }

        public int hashCode() {
            return java.util.Arrays.hashCode(new java.lang.Object[]{java.lang.Character.valueOf(this.f5199), java.lang.Integer.valueOf(this.f5196), java.lang.Integer.valueOf(this.f5197), java.lang.Integer.valueOf(this.f5200), java.lang.Boolean.valueOf(this.f5201), java.lang.Integer.valueOf(this.f5198)});
        }

        public java.lang.String toString() {
            return "[OfYear]\nMode: " + this.f5199 + "\nMonthOfYear: " + this.f5196 + "\nDayOfMonth: " + this.f5197 + "\nDayOfWeek: " + this.f5200 + "\nAdvanceDayOfWeek: " + this.f5201 + "\nMillisOfDay: " + this.f5198 + '\n';
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public long m5776(long j, int i, int i2) {
            char c = this.f5199;
            if (c == 'w') {
                i += i2;
            } else if (c != 's') {
                i = 0;
            }
            long j2 = i;
            long j3 = j + j2;
            p031.C1154 c1154M5454 = p031.C1154.m5454();
            long jM5777 = m5777(c1154M5454, c1154M5454.mo5381().mo5352(c1154M5454.mo5381().mo5351(c1154M5454.mo5368().mo5351(j3, this.f5196), 0), this.f5198));
            if (this.f5200 != 0) {
                jM5777 = m5779(c1154M5454, jM5777);
                if (jM5777 >= j3) {
                    jM5777 = m5779(c1154M5454, m5777(c1154M5454, c1154M5454.mo5368().mo5351(c1154M5454.mo5367().mo5352(jM5777, -1), this.f5196)));
                }
            } else if (jM5777 >= j3) {
                jM5777 = m5777(c1154M5454, c1154M5454.mo5367().mo5352(jM5777, -1));
            }
            return c1154M5454.mo5381().mo5352(c1154M5454.mo5381().mo5351(jM5777, 0), this.f5198) - j2;
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final long m5777(p145.AbstractC2778 abstractC2778, long j) {
            try {
                return m5780(abstractC2778, j);
            } catch (java.lang.IllegalArgumentException e) {
                if (this.f5196 != 2 || this.f5197 != 29) {
                    throw e;
                }
                while (!abstractC2778.mo5367().mo5355(j)) {
                    j = abstractC2778.mo5367().mo5352(j, -1);
                }
                return m5780(abstractC2778, j);
            }
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public long m5778(long j, int i, int i2) {
            char c = this.f5199;
            if (c == 'w') {
                i += i2;
            } else if (c != 's') {
                i = 0;
            }
            long j2 = i;
            long j3 = j + j2;
            p031.C1154 c1154M5454 = p031.C1154.m5454();
            long jM5781 = m5781(c1154M5454, c1154M5454.mo5381().mo5352(c1154M5454.mo5381().mo5351(c1154M5454.mo5368().mo5351(j3, this.f5196), 0), java.lang.Math.min(this.f5198, 86399999)));
            if (this.f5200 != 0) {
                jM5781 = m5779(c1154M5454, jM5781);
                if (jM5781 <= j3) {
                    jM5781 = m5779(c1154M5454, m5781(c1154M5454, c1154M5454.mo5368().mo5351(c1154M5454.mo5367().mo5352(jM5781, 1), this.f5196)));
                }
            } else if (jM5781 <= j3) {
                jM5781 = m5781(c1154M5454, c1154M5454.mo5367().mo5352(jM5781, 1));
            }
            return c1154M5454.mo5381().mo5352(c1154M5454.mo5381().mo5351(jM5781, 0), this.f5198) - j2;
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public final long m5779(p145.AbstractC2778 abstractC2778, long j) {
            int iMo5327 = this.f5200 - abstractC2778.mo5378().mo5327(j);
            if (iMo5327 == 0) {
                return j;
            }
            if (this.f5201) {
                if (iMo5327 < 0) {
                    iMo5327 += 7;
                }
            } else if (iMo5327 > 0) {
                iMo5327 -= 7;
            }
            return abstractC2778.mo5378().mo5352(j, iMo5327);
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final long m5780(p145.AbstractC2778 abstractC2778, long j) {
            if (this.f5197 >= 0) {
                return abstractC2778.mo5397().mo5351(j, this.f5197);
            }
            return abstractC2778.mo5397().mo5352(abstractC2778.mo5368().mo5352(abstractC2778.mo5397().mo5351(j, 1), 1), this.f5197);
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final long m5781(p145.AbstractC2778 abstractC2778, long j) {
            try {
                return m5780(abstractC2778, j);
            } catch (java.lang.IllegalArgumentException e) {
                if (this.f5196 != 2 || this.f5197 != 29) {
                    throw e;
                }
                while (!abstractC2778.mo5367().mo5355(j)) {
                    j = abstractC2778.mo5367().mo5352(j, 1);
                }
                return m5780(abstractC2778, j);
            }
        }
    }

    /* JADX INFO: renamed from: ᘼ.ᡋ$ⰼ, reason: contains not printable characters */
    public static final class C1233 extends p145.AbstractC2779 {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public final int[] f5202;

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public final int[] f5203;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public final long[] f5204;

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public final p043.C1231.C1234 f5205;

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public final java.lang.String[] f5206;

        public C1233(java.lang.String str, long[] jArr, int[] iArr, int[] iArr2, java.lang.String[] strArr, p043.C1231.C1234 c1234) {
            super(str);
            this.f5204 = jArr;
            this.f5202 = iArr;
            this.f5203 = iArr2;
            this.f5206 = strArr;
            this.f5205 = c1234;
        }

        /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
        public static p043.C1231.C1233 m5782(java.io.DataInput dataInput, java.lang.String str) throws java.io.IOException {
            int unsignedByte;
            int unsignedShort = dataInput.readUnsignedShort();
            java.lang.String[] strArr = new java.lang.String[unsignedShort];
            for (int i = 0; i < unsignedShort; i++) {
                strArr[i] = dataInput.readUTF();
            }
            int i2 = dataInput.readInt();
            long[] jArr = new long[i2];
            int[] iArr = new int[i2];
            int[] iArr2 = new int[i2];
            java.lang.String[] strArr2 = new java.lang.String[i2];
            for (int i3 = 0; i3 < i2; i3++) {
                jArr[i3] = p043.C1231.m5773(dataInput);
                iArr[i3] = (int) p043.C1231.m5773(dataInput);
                iArr2[i3] = (int) p043.C1231.m5773(dataInput);
                if (unsignedShort < 256) {
                    try {
                        unsignedByte = dataInput.readUnsignedByte();
                    } catch (java.lang.ArrayIndexOutOfBoundsException unused) {
                        throw new java.io.IOException("Invalid encoding");
                    }
                } else {
                    unsignedByte = dataInput.readUnsignedShort();
                }
                strArr2[i3] = strArr[unsignedByte];
            }
            return new p043.C1231.C1233(str, jArr, iArr, iArr2, strArr2, dataInput.readBoolean() ? p043.C1231.C1234.m5789(dataInput, str) : null);
        }

        @Override // p145.AbstractC2779
        public boolean equals(java.lang.Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj instanceof p043.C1231.C1233) {
                p043.C1231.C1233 c1233 = (p043.C1231.C1233) obj;
                if (m9860().equals(c1233.m9860()) && java.util.Arrays.equals(this.f5204, c1233.f5204) && java.util.Arrays.equals(this.f5206, c1233.f5206) && java.util.Arrays.equals(this.f5202, c1233.f5202) && java.util.Arrays.equals(this.f5203, c1233.f5203)) {
                    p043.C1231.C1234 c1234 = this.f5205;
                    p043.C1231.C1234 c1235 = c1233.f5205;
                    if (c1234 != null ? c1234.equals(c1235) : c1235 == null) {
                        return true;
                    }
                }
            }
            return false;
        }

        @Override // p145.AbstractC2779
        public int hashCode() {
            return m9860().hashCode();
        }

        @Override // p145.AbstractC2779
        /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
        public long mo5783(long j) {
            long[] jArr = this.f5204;
            int iBinarySearch = java.util.Arrays.binarySearch(jArr, j);
            int i = iBinarySearch >= 0 ? iBinarySearch + 1 : ~iBinarySearch;
            if (i < jArr.length) {
                return jArr[i];
            }
            p043.C1231.C1234 c1234 = this.f5205;
            if (c1234 == null) {
                return j;
            }
            long j2 = jArr[jArr.length - 1];
            if (j < j2) {
                j = j2;
            }
            return c1234.mo5783(j);
        }

        @Override // p145.AbstractC2779
        /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
        public boolean mo5784() {
            return false;
        }

        @Override // p145.AbstractC2779
        /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
        public int mo5785(long j) {
            long[] jArr = this.f5204;
            int iBinarySearch = java.util.Arrays.binarySearch(jArr, j);
            if (iBinarySearch >= 0) {
                return this.f5203[iBinarySearch];
            }
            int i = ~iBinarySearch;
            if (i >= jArr.length) {
                p043.C1231.C1234 c1234 = this.f5205;
                return c1234 == null ? this.f5203[i - 1] : c1234.mo5785(j);
            }
            if (i > 0) {
                return this.f5203[i - 1];
            }
            return 0;
        }

        @Override // p145.AbstractC2779
        /* JADX INFO: renamed from: わ, reason: contains not printable characters */
        public int mo5786(long j) {
            long[] jArr = this.f5204;
            int iBinarySearch = java.util.Arrays.binarySearch(jArr, j);
            if (iBinarySearch >= 0) {
                return this.f5202[iBinarySearch];
            }
            int i = ~iBinarySearch;
            if (i >= jArr.length) {
                p043.C1231.C1234 c1234 = this.f5205;
                return c1234 == null ? this.f5202[i - 1] : c1234.mo5786(j);
            }
            if (i > 0) {
                return this.f5202[i - 1];
            }
            return 0;
        }

        @Override // p145.AbstractC2779
        /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
        public long mo5787(long j) {
            long[] jArr = this.f5204;
            int iBinarySearch = java.util.Arrays.binarySearch(jArr, j);
            if (iBinarySearch < 0) {
                int i = ~iBinarySearch;
                if (i >= jArr.length) {
                    p043.C1231.C1234 c1234 = this.f5205;
                    if (c1234 != null) {
                        long jMo5787 = c1234.mo5787(j);
                        if (jMo5787 < j) {
                            return jMo5787;
                        }
                    }
                    long j2 = jArr[i - 1];
                    if (j2 > Long.MIN_VALUE) {
                        return j2 - 1;
                    }
                } else if (i > 0) {
                    long j3 = jArr[i - 1];
                    if (j3 > Long.MIN_VALUE) {
                        return j3 - 1;
                    }
                }
            } else if (j > Long.MIN_VALUE) {
                return j - 1;
            }
            return j;
        }

        @Override // p145.AbstractC2779
        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public java.lang.String mo5788(long j) {
            long[] jArr = this.f5204;
            int iBinarySearch = java.util.Arrays.binarySearch(jArr, j);
            if (iBinarySearch >= 0) {
                return this.f5206[iBinarySearch];
            }
            int i = ~iBinarySearch;
            if (i < jArr.length) {
                return i > 0 ? this.f5206[i - 1] : "UTC";
            }
            p043.C1231.C1234 c1234 = this.f5205;
            return c1234 == null ? this.f5206[i - 1] : c1234.mo5788(j);
        }
    }

    /* JADX INFO: renamed from: ᘼ.ᡋ$Ⲩ, reason: contains not printable characters */
    public static final class C1234 extends p145.AbstractC2779 {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public final p043.C1231.C1235 f5207;

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public final p043.C1231.C1235 f5208;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public final int f5209;

        public C1234(java.lang.String str, int i, p043.C1231.C1235 c1235, p043.C1231.C1235 c1236) {
            super(str);
            this.f5209 = i;
            this.f5207 = c1235;
            this.f5208 = c1236;
        }

        /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
        public static p043.C1231.C1234 m5789(java.io.DataInput dataInput, java.lang.String str) {
            return new p043.C1231.C1234(str, (int) p043.C1231.m5773(dataInput), p043.C1231.C1235.m5791(dataInput), p043.C1231.C1235.m5791(dataInput));
        }

        @Override // p145.AbstractC2779
        public boolean equals(java.lang.Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj instanceof p043.C1231.C1234) {
                p043.C1231.C1234 c1234 = (p043.C1231.C1234) obj;
                if (m9860().equals(c1234.m9860()) && this.f5209 == c1234.f5209 && this.f5207.equals(c1234.f5207) && this.f5208.equals(c1234.f5208)) {
                    return true;
                }
            }
            return false;
        }

        @Override // p145.AbstractC2779
        public int hashCode() {
            return java.util.Arrays.hashCode(new java.lang.Object[]{java.lang.Integer.valueOf(this.f5209), this.f5207, this.f5208});
        }

        @Override // p145.AbstractC2779
        /* JADX INFO: renamed from: ϖ */
        public long mo5783(long j) {
            long jM5793;
            int i = this.f5209;
            p043.C1231.C1235 c1235 = this.f5207;
            p043.C1231.C1235 c1236 = this.f5208;
            try {
                jM5793 = c1235.m5793(j, i, c1236.m5792());
                if (j > 0 && jM5793 < 0) {
                    jM5793 = j;
                }
            } catch (java.lang.ArithmeticException | java.lang.IllegalArgumentException unused) {
            }
            try {
                long jM5794 = c1236.m5793(j, i, c1235.m5792());
                if (j <= 0 || jM5794 >= 0) {
                    j = jM5794;
                }
            } catch (java.lang.ArithmeticException | java.lang.IllegalArgumentException unused2) {
            }
            return jM5793 > j ? j : jM5793;
        }

        @Override // p145.AbstractC2779
        /* JADX INFO: renamed from: ᐂ */
        public boolean mo5784() {
            return false;
        }

        @Override // p145.AbstractC2779
        /* JADX INFO: renamed from: ⲏ */
        public int mo5785(long j) {
            return this.f5209;
        }

        @Override // p145.AbstractC2779
        /* JADX INFO: renamed from: わ */
        public int mo5786(long j) {
            return this.f5209 + m5790(j).m5792();
        }

        @Override // p145.AbstractC2779
        /* JADX INFO: renamed from: 㾾 */
        public long mo5787(long j) {
            long jM5795;
            long j2 = j + 1;
            int i = this.f5209;
            p043.C1231.C1235 c1235 = this.f5207;
            p043.C1231.C1235 c1236 = this.f5208;
            try {
                jM5795 = c1235.m5795(j2, i, c1236.m5792());
                if (j2 < 0 && jM5795 > 0) {
                    jM5795 = j2;
                }
            } catch (java.lang.ArithmeticException | java.lang.IllegalArgumentException unused) {
            }
            try {
                long jM5796 = c1236.m5795(j2, i, c1235.m5792());
                if (j2 >= 0 || jM5796 <= 0) {
                    j2 = jM5796;
                }
            } catch (java.lang.ArithmeticException | java.lang.IllegalArgumentException unused2) {
            }
            if (jM5795 <= j2) {
                jM5795 = j2;
            }
            return jM5795 - 1;
        }

        /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
        public final p043.C1231.C1235 m5790(long j) {
            long jM5793;
            int i = this.f5209;
            p043.C1231.C1235 c1235 = this.f5207;
            p043.C1231.C1235 c1236 = this.f5208;
            try {
                jM5793 = c1235.m5793(j, i, c1236.m5792());
            } catch (java.lang.ArithmeticException | java.lang.IllegalArgumentException unused) {
                jM5793 = j;
            }
            try {
                j = c1236.m5793(j, i, c1235.m5792());
            } catch (java.lang.ArithmeticException | java.lang.IllegalArgumentException unused2) {
            }
            return jM5793 > j ? c1235 : c1236;
        }

        @Override // p145.AbstractC2779
        /* JADX INFO: renamed from: 䅗 */
        public java.lang.String mo5788(long j) {
            return m5790(j).m5794();
        }
    }

    /* JADX INFO: renamed from: ᘼ.ᡋ$㷘, reason: contains not printable characters */
    public static final class C1235 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.lang.String f5210;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final int f5211;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final p043.C1231.C1232 f5212;

        public C1235(p043.C1231.C1232 c1232, java.lang.String str, int i) {
            this.f5212 = c1232;
            this.f5210 = str;
            this.f5211 = i;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public static p043.C1231.C1235 m5791(java.io.DataInput dataInput) {
            return new p043.C1231.C1235(p043.C1231.C1232.m5775(dataInput), dataInput.readUTF(), (int) p043.C1231.m5773(dataInput));
        }

        public boolean equals(java.lang.Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj instanceof p043.C1231.C1235) {
                p043.C1231.C1235 c1235 = (p043.C1231.C1235) obj;
                if (this.f5211 == c1235.f5211 && this.f5210.equals(c1235.f5210) && this.f5212.equals(c1235.f5212)) {
                    return true;
                }
            }
            return false;
        }

        public int hashCode() {
            return java.util.Arrays.hashCode(new java.lang.Object[]{java.lang.Integer.valueOf(this.f5211), this.f5210, this.f5212});
        }

        public java.lang.String toString() {
            return this.f5212 + " named " + this.f5210 + " at " + this.f5211;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int m5792() {
            return this.f5211;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public long m5793(long j, int i, int i2) {
            return this.f5212.m5778(j, i, i2);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public java.lang.String m5794() {
            return this.f5210;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public long m5795(long j, int i, int i2) {
            return this.f5212.m5776(j, i, i2);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p145.AbstractC2779 m5772(java.io.InputStream inputStream, java.lang.String str) {
        return inputStream instanceof java.io.DataInput ? m5774((java.io.DataInput) inputStream, str) : m5774(new java.io.DataInputStream(inputStream), str);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static long m5773(java.io.DataInput dataInput) throws java.io.IOException {
        long unsignedByte;
        long j;
        int unsignedByte2 = dataInput.readUnsignedByte();
        int i = unsignedByte2 >> 6;
        if (i == 1) {
            unsignedByte = dataInput.readUnsignedByte() | ((unsignedByte2 << 26) >> 2) | (dataInput.readUnsignedByte() << 16) | (dataInput.readUnsignedByte() << 8);
            j = 60000;
        } else if (i == 2) {
            unsignedByte = ((((long) unsignedByte2) << 58) >> 26) | ((long) (dataInput.readUnsignedByte() << 24)) | ((long) (dataInput.readUnsignedByte() << 16)) | ((long) (dataInput.readUnsignedByte() << 8)) | ((long) dataInput.readUnsignedByte());
            j = 1000;
        } else {
            if (i == 3) {
                return dataInput.readLong();
            }
            unsignedByte = (unsignedByte2 << 26) >> 26;
            j = 1800000;
        }
        return unsignedByte * j;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static p145.AbstractC2779 m5774(java.io.DataInput dataInput, java.lang.String str) throws java.io.IOException {
        int unsignedByte = dataInput.readUnsignedByte();
        if (unsignedByte == 67) {
            return p043.C1238.m5803(p043.C1231.C1233.m5782(dataInput, str));
        }
        if (unsignedByte != 70) {
            if (unsignedByte == 80) {
                return p043.C1231.C1233.m5782(dataInput, str);
            }
            throw new java.io.IOException("Invalid encoding");
        }
        p043.C1241 c1241 = new p043.C1241(str, dataInput.readUTF(), (int) m5773(dataInput), (int) m5773(dataInput));
        p145.AbstractC2779 abstractC2779 = p145.AbstractC2779.f11846;
        return c1241.equals(abstractC2779) ? abstractC2779 : c1241;
    }
}
