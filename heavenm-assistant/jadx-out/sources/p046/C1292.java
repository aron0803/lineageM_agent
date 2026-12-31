package p046;

/* JADX INFO: renamed from: ᛸ.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1292 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final java.util.Map<p027.C1066, java.lang.Integer> f6218;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final p046.C1270[] f6219;

    /* JADX INFO: renamed from: ᛸ.㷘$ᡋ, reason: contains not printable characters */
    public static final class C1293 {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public int f6220;

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public int f6221;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final boolean f6222;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f6223;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public int f6224;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final p027.C1065 f6225;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public p046.C1270[] f6226;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public boolean f6227;

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public int f6228;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int f6229;

        public C1293(p027.C1065 c1065) {
            this(4096, true, c1065);
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public void m5945(int i, int i2, int i3) {
            if (i < i2) {
                this.f6225.writeByte(i | i3);
                return;
            }
            this.f6225.writeByte(i3 | i2);
            int i4 = i - i2;
            while (i4 >= 128) {
                this.f6225.writeByte(128 | (i4 & 127));
                i4 >>>= 7;
            }
            this.f6225.writeByte(i4);
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final void m5946() {
            java.util.Arrays.fill(this.f6226, (java.lang.Object) null);
            this.f6220 = this.f6226.length - 1;
            this.f6221 = 0;
            this.f6228 = 0;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final int m5947(int i) {
            int i2;
            int i3 = 0;
            if (i > 0) {
                int length = this.f6226.length;
                while (true) {
                    length--;
                    i2 = this.f6220;
                    if (length < i2 || i <= 0) {
                        break;
                    }
                    int i4 = this.f6226[length].f6131;
                    i -= i4;
                    this.f6228 -= i4;
                    this.f6221--;
                    i3++;
                }
                p046.C1270[] c1270Arr = this.f6226;
                java.lang.System.arraycopy(c1270Arr, i2 + 1, c1270Arr, i2 + 1 + i3, this.f6221);
                p046.C1270[] c1270Arr2 = this.f6226;
                int i5 = this.f6220;
                java.util.Arrays.fill(c1270Arr2, i5 + 1, i5 + 1 + i3, (java.lang.Object) null);
                this.f6220 += i3;
            }
            return i3;
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public void m5948(p027.C1066 c1066) {
            if (!this.f6222 || p046.C1290.m5937().m5942(c1066) >= c1066.size()) {
                m5945(c1066.size(), 127, 0);
                this.f6225.m5154(c1066);
                return;
            }
            p027.C1065 c1065 = new p027.C1065();
            p046.C1290.m5937().m5941(c1066, c1065);
            p027.C1066 c1066M5152 = c1065.m5152();
            m5945(c1066M5152.size(), 127, 128);
            this.f6225.m5154(c1066M5152);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final void m5949() {
            int i = this.f6224;
            int i2 = this.f6228;
            if (i < i2) {
                if (i == 0) {
                    m5946();
                } else {
                    m5947(i2 - i);
                }
            }
        }

        /* JADX WARN: Code duplicated, block: B:22:0x0069  */
        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public void m5950(java.util.List<p046.C1270> list) {
            int length;
            int length2;
            if (this.f6227) {
                int i = this.f6223;
                if (i < this.f6224) {
                    m5945(i, 31, 32);
                }
                this.f6227 = false;
                this.f6223 = Integer.MAX_VALUE;
                m5945(this.f6224, 31, 32);
            }
            int size = list.size();
            for (int i2 = 0; i2 < size; i2++) {
                p046.C1270 c1270 = list.get(i2);
                p027.C1066 c1066Mo5094 = c1270.f6132.mo5094();
                p027.C1066 c1066 = c1270.f6130;
                java.lang.Integer num = p046.C1292.f6218.get(c1066Mo5094);
                if (num != null) {
                    int iIntValue = num.intValue();
                    length2 = iIntValue + 1;
                    if (length2 <= 1 || length2 >= 8) {
                        length = length2;
                        length2 = -1;
                    } else {
                        p046.C1270[] c1270Arr = p046.C1292.f6219;
                        if (java.util.Objects.equals(c1270Arr[iIntValue].f6130, c1066)) {
                            length = length2;
                        } else if (java.util.Objects.equals(c1270Arr[length2].f6130, c1066)) {
                            length2 = iIntValue + 2;
                            length = length2;
                        } else {
                            length = length2;
                            length2 = -1;
                        }
                    }
                } else {
                    length = -1;
                    length2 = -1;
                }
                if (length2 == -1) {
                    int length3 = this.f6226.length;
                    for (int i3 = this.f6220 + 1; i3 < length3; i3++) {
                        if (java.util.Objects.equals(this.f6226[i3].f6132, c1066Mo5094)) {
                            if (java.util.Objects.equals(this.f6226[i3].f6130, c1066)) {
                                length2 = (i3 - this.f6220) + p046.C1292.f6219.length;
                                break;
                            } else if (length == -1) {
                                length = (i3 - this.f6220) + p046.C1292.f6219.length;
                            }
                        }
                    }
                }
                if (length2 != -1) {
                    m5945(length2, 127, 128);
                } else if (length == -1) {
                    this.f6225.writeByte(64);
                    m5948(c1066Mo5094);
                    m5948(c1066);
                    m5951(c1270);
                } else if (!c1066Mo5094.m5171(p046.C1270.f6128) || p046.C1270.f6125.equals(c1066Mo5094)) {
                    m5945(length, 63, 64);
                    m5948(c1066);
                    m5951(c1270);
                } else {
                    m5945(length, 15, 0);
                    m5948(c1066);
                }
            }
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final void m5951(p046.C1270 c1270) {
            int i = c1270.f6131;
            int i2 = this.f6224;
            if (i > i2) {
                m5946();
                return;
            }
            m5947((this.f6228 + i) - i2);
            int i3 = this.f6221 + 1;
            p046.C1270[] c1270Arr = this.f6226;
            if (i3 > c1270Arr.length) {
                p046.C1270[] c1270Arr2 = new p046.C1270[c1270Arr.length * 2];
                java.lang.System.arraycopy(c1270Arr, 0, c1270Arr2, c1270Arr.length, c1270Arr.length);
                this.f6220 = this.f6226.length - 1;
                this.f6226 = c1270Arr2;
            }
            int i4 = this.f6220;
            this.f6220 = i4 - 1;
            this.f6226[i4] = c1270;
            this.f6221++;
            this.f6228 += i;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public void m5952(int i) {
            this.f6229 = i;
            int iMin = java.lang.Math.min(i, 16384);
            int i2 = this.f6224;
            if (i2 == iMin) {
                return;
            }
            if (iMin < i2) {
                this.f6223 = java.lang.Math.min(this.f6223, iMin);
            }
            this.f6227 = true;
            this.f6224 = iMin;
            m5949();
        }

        public C1293(int i, boolean z, p027.C1065 c1065) {
            this.f6223 = Integer.MAX_VALUE;
            p046.C1270[] c1270Arr = new p046.C1270[8];
            this.f6226 = c1270Arr;
            this.f6220 = c1270Arr.length - 1;
            this.f6221 = 0;
            this.f6228 = 0;
            this.f6229 = i;
            this.f6224 = i;
            this.f6222 = z;
            this.f6225 = c1065;
        }
    }

    /* JADX INFO: renamed from: ᛸ.㷘$Ⲩ, reason: contains not printable characters */
    public static final class C1294 {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public int f6230;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p027.InterfaceC1085 f6231;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final int f6232;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public int f6233;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.util.List<p046.C1270> f6234;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public int f6235;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f6236;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public p046.C1270[] f6237;

        public C1294(int i, p027.InterfaceC1072 interfaceC1072) {
            this(i, i, interfaceC1072);
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public final boolean m5953(int i) {
            return i >= 0 && i <= p046.C1292.f6219.length - 1;
        }

        /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
        public final void m5954(int i) throws java.io.IOException {
            this.f6234.add(new p046.C1270(m5960(i), m5967()));
        }

        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public final void m5955() {
            m5962(-1, new p046.C1270(p046.C1292.m5944(m5967()), m5967()));
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public final int m5956() {
            return this.f6231.readByte() & 255;
        }

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public final void m5957(int i) {
            m5962(-1, new p046.C1270(m5960(i), m5967()));
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final void m5958() {
            java.util.Arrays.fill(this.f6237, (java.lang.Object) null);
            this.f6233 = this.f6237.length - 1;
            this.f6235 = 0;
            this.f6230 = 0;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final int m5959(int i) {
            return this.f6233 + 1 + i;
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final p027.C1066 m5960(int i) throws java.io.IOException {
            if (m5953(i)) {
                return p046.C1292.f6219[i].f6132;
            }
            int iM5959 = m5959(i - p046.C1292.f6219.length);
            if (iM5959 >= 0) {
                p046.C1270[] c1270Arr = this.f6237;
                if (iM5959 < c1270Arr.length) {
                    return c1270Arr[iM5959].f6132;
                }
            }
            throw new java.io.IOException("Header index too large " + (i + 1));
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final void m5961() {
            int i = this.f6236;
            int i2 = this.f6230;
            if (i < i2) {
                if (i == 0) {
                    m5958();
                } else {
                    m5964(i2 - i);
                }
            }
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public final void m5962(int i, p046.C1270 c1270) {
            this.f6234.add(c1270);
            int i2 = c1270.f6131;
            if (i != -1) {
                i2 -= this.f6237[m5959(i)].f6131;
            }
            int i3 = this.f6236;
            if (i2 > i3) {
                m5958();
                return;
            }
            int iM5964 = m5964((this.f6230 + i2) - i3);
            if (i == -1) {
                int i4 = this.f6235 + 1;
                p046.C1270[] c1270Arr = this.f6237;
                if (i4 > c1270Arr.length) {
                    p046.C1270[] c1270Arr2 = new p046.C1270[c1270Arr.length * 2];
                    java.lang.System.arraycopy(c1270Arr, 0, c1270Arr2, c1270Arr.length, c1270Arr.length);
                    this.f6233 = this.f6237.length - 1;
                    this.f6237 = c1270Arr2;
                }
                int i5 = this.f6233;
                this.f6233 = i5 - 1;
                this.f6237[i5] = c1270;
                this.f6235++;
            } else {
                this.f6237[i + m5959(i) + iM5964] = c1270;
            }
            this.f6230 += i2;
        }

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public void m5963() throws java.io.IOException {
            while (!this.f6231.mo5109()) {
                byte b = this.f6231.readByte();
                int i = b & 255;
                if (i == 128) {
                    throw new java.io.IOException("index == 0");
                }
                if ((b & 128) == 128) {
                    m5965(m5968(i, 127) - 1);
                } else if (i == 64) {
                    m5955();
                } else if ((b & 64) == 64) {
                    m5957(m5968(i, 63) - 1);
                } else if ((b & 32) == 32) {
                    int iM5968 = m5968(i, 31);
                    this.f6236 = iM5968;
                    if (iM5968 < 0 || iM5968 > this.f6232) {
                        throw new java.io.IOException("Invalid dynamic table size update " + this.f6236);
                    }
                    m5961();
                } else if (i == 16 || i == 0) {
                    m5966();
                } else {
                    m5954(m5968(i, 15) - 1);
                }
            }
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final int m5964(int i) {
            int i2;
            int i3 = 0;
            if (i > 0) {
                int length = this.f6237.length;
                while (true) {
                    length--;
                    i2 = this.f6233;
                    if (length < i2 || i <= 0) {
                        break;
                    }
                    int i4 = this.f6237[length].f6131;
                    i -= i4;
                    this.f6230 -= i4;
                    this.f6235--;
                    i3++;
                }
                p046.C1270[] c1270Arr = this.f6237;
                java.lang.System.arraycopy(c1270Arr, i2 + 1, c1270Arr, i2 + 1 + i3, this.f6235);
                this.f6233 += i3;
            }
            return i3;
        }

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public final void m5965(int i) throws java.io.IOException {
            if (m5953(i)) {
                this.f6234.add(p046.C1292.f6219[i]);
                return;
            }
            int iM5959 = m5959(i - p046.C1292.f6219.length);
            if (iM5959 >= 0) {
                p046.C1270[] c1270Arr = this.f6237;
                if (iM5959 < c1270Arr.length) {
                    this.f6234.add(c1270Arr[iM5959]);
                    return;
                }
            }
            throw new java.io.IOException("Header index too large " + (i + 1));
        }

        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public final void m5966() throws java.io.IOException {
            this.f6234.add(new p046.C1270(p046.C1292.m5944(m5967()), m5967()));
        }

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public p027.C1066 m5967() {
            int iM5956 = m5956();
            boolean z = (iM5956 & 128) == 128;
            int iM5968 = m5968(iM5956, 127);
            return z ? p027.C1066.m5165(p046.C1290.m5937().m5939(this.f6231.mo5110(iM5968))) : this.f6231.mo5114(iM5968);
        }

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public int m5968(int i, int i2) {
            int i3 = i & i2;
            if (i3 < i2) {
                return i3;
            }
            int i4 = 0;
            while (true) {
                int iM5956 = m5956();
                if ((iM5956 & 128) == 0) {
                    return i2 + (iM5956 << i4);
                }
                i2 += (iM5956 & 127) << i4;
                i4 += 7;
            }
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public java.util.List<p046.C1270> m5969() {
            java.util.ArrayList arrayList = new java.util.ArrayList(this.f6234);
            this.f6234.clear();
            return arrayList;
        }

        public C1294(int i, int i2, p027.InterfaceC1072 interfaceC1072) {
            this.f6234 = new java.util.ArrayList();
            p046.C1270[] c1270Arr = new p046.C1270[8];
            this.f6237 = c1270Arr;
            this.f6233 = c1270Arr.length - 1;
            this.f6235 = 0;
            this.f6230 = 0;
            this.f6232 = i;
            this.f6236 = i2;
            this.f6231 = p027.C1078.m5188(interfaceC1072);
        }
    }

    static {
        p046.C1270 c1270 = new p046.C1270(p046.C1270.f6125, "");
        p027.C1066 c1066 = p046.C1270.f6126;
        p046.C1270 c1271 = new p046.C1270(c1066, "GET");
        p046.C1270 c1272 = new p046.C1270(c1066, "POST");
        p027.C1066 c1067 = p046.C1270.f6127;
        p046.C1270 c1273 = new p046.C1270(c1067, "/");
        p046.C1270 c1274 = new p046.C1270(c1067, "/index.html");
        p027.C1066 c1068 = p046.C1270.f6124;
        p046.C1270 c1275 = new p046.C1270(c1068, "http");
        p046.C1270 c1276 = new p046.C1270(c1068, "https");
        p027.C1066 c1069 = p046.C1270.f6129;
        f6219 = new p046.C1270[]{c1270, c1271, c1272, c1273, c1274, c1275, c1276, new p046.C1270(c1069, "200"), new p046.C1270(c1069, "204"), new p046.C1270(c1069, "206"), new p046.C1270(c1069, "304"), new p046.C1270(c1069, "400"), new p046.C1270(c1069, "404"), new p046.C1270(c1069, "500"), new p046.C1270("accept-charset", ""), new p046.C1270("accept-encoding", "gzip, deflate"), new p046.C1270("accept-language", ""), new p046.C1270("accept-ranges", ""), new p046.C1270("accept", ""), new p046.C1270("access-control-allow-origin", ""), new p046.C1270("age", ""), new p046.C1270("allow", ""), new p046.C1270("authorization", ""), new p046.C1270("cache-control", ""), new p046.C1270("content-disposition", ""), new p046.C1270("content-encoding", ""), new p046.C1270("content-language", ""), new p046.C1270("content-length", ""), new p046.C1270("content-location", ""), new p046.C1270("content-range", ""), new p046.C1270("content-type", ""), new p046.C1270("cookie", ""), new p046.C1270("date", ""), new p046.C1270("etag", ""), new p046.C1270("expect", ""), new p046.C1270("expires", ""), new p046.C1270("from", ""), new p046.C1270("host", ""), new p046.C1270("if-match", ""), new p046.C1270("if-modified-since", ""), new p046.C1270("if-none-match", ""), new p046.C1270("if-range", ""), new p046.C1270("if-unmodified-since", ""), new p046.C1270("last-modified", ""), new p046.C1270("link", ""), new p046.C1270("location", ""), new p046.C1270("max-forwards", ""), new p046.C1270("proxy-authenticate", ""), new p046.C1270("proxy-authorization", ""), new p046.C1270("range", ""), new p046.C1270("referer", ""), new p046.C1270("refresh", ""), new p046.C1270("retry-after", ""), new p046.C1270("server", ""), new p046.C1270("set-cookie", ""), new p046.C1270("strict-transport-security", ""), new p046.C1270("transfer-encoding", ""), new p046.C1270("user-agent", ""), new p046.C1270("vary", ""), new p046.C1270("via", ""), new p046.C1270("www-authenticate", "")};
        f6218 = m5943();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.util.Map<p027.C1066, java.lang.Integer> m5943() {
        java.util.LinkedHashMap linkedHashMap = new java.util.LinkedHashMap(f6219.length);
        int i = 0;
        while (true) {
            p046.C1270[] c1270Arr = f6219;
            if (i >= c1270Arr.length) {
                return java.util.Collections.unmodifiableMap(linkedHashMap);
            }
            if (!linkedHashMap.containsKey(c1270Arr[i].f6132)) {
                linkedHashMap.put(c1270Arr[i].f6132, java.lang.Integer.valueOf(i));
            }
            i++;
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static p027.C1066 m5944(p027.C1066 c1066) throws java.io.IOException {
        int size = c1066.size();
        for (int i = 0; i < size; i++) {
            byte bMo5095 = c1066.mo5095(i);
            if (bMo5095 >= 65 && bMo5095 <= 90) {
                throw new java.io.IOException("PROTOCOL_ERROR response malformed: mixed case name: " + c1066.mo5089());
            }
        }
        return c1066;
    }
}
