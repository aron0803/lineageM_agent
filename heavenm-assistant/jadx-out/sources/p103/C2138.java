package p103;

/* JADX INFO: renamed from: 㝨.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2138 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static final p103.C2138 f10185;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static final p103.C2138 f10186;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final p103.C2103[] f10187;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static final p103.C2138 f10188;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static final p103.C2138 f10189;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final p103.C2103[] f10190;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final boolean f10191;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    @javax.annotation.Nullable
    public final java.lang.String[] f10192;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final boolean f10193;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    @javax.annotation.Nullable
    public final java.lang.String[] f10194;

    static {
        p103.C2103 c2103 = p103.C2103.f10004;
        p103.C2103 c2104 = p103.C2103.f9999;
        p103.C2103 c2105 = p103.C2103.f10001;
        p103.C2103 c2106 = p103.C2103.f10028;
        p103.C2103 c2107 = p103.C2103.f10010;
        p103.C2103 c2108 = p103.C2103.f10013;
        p103.C2103 c2109 = p103.C2103.f10023;
        p103.C2103 c21010 = p103.C2103.f10047;
        p103.C2103 c21011 = p103.C2103.f10043;
        p103.C2103[] c2103Arr = {c2103, c2104, c2105, c2106, c2107, c2108, c2109, c21010, c21011};
        f10190 = c2103Arr;
        p103.C2103[] c2103Arr2 = {c2103, c2104, c2105, c2106, c2107, c2108, c2109, c21010, c21011, p103.C2103.f10065, p103.C2103.f10089, p103.C2103.f10057, p103.C2103.f9975, p103.C2103.f10050, p103.C2103.f9991, p103.C2103.f10062};
        f10187 = c2103Arr2;
        p103.C2138.C2139 c2139M7799 = new p103.C2138.C2139(true).m7799(c2103Arr);
        p103.EnumC2110 enumC2110 = p103.EnumC2110.TLS_1_3;
        p103.EnumC2110 enumC2111 = p103.EnumC2110.TLS_1_2;
        f10188 = c2139M7799.m7800(enumC2110, enumC2111).m7802(true).m7801();
        f10185 = new p103.C2138.C2139(true).m7799(c2103Arr2).m7800(enumC2110, enumC2111).m7802(true).m7801();
        f10186 = new p103.C2138.C2139(true).m7799(c2103Arr2).m7800(enumC2110, enumC2111, p103.EnumC2110.TLS_1_1, p103.EnumC2110.TLS_1_0).m7802(true).m7801();
        f10189 = new p103.C2138.C2139(false).m7801();
    }

    public C2138(p103.C2138.C2139 c2139) {
        this.f10193 = c2139.f10197;
        this.f10192 = c2139.f10195;
        this.f10194 = c2139.f10196;
        this.f10191 = c2139.f10198;
    }

    public boolean equals(@javax.annotation.Nullable java.lang.Object obj) {
        if (!(obj instanceof p103.C2138)) {
            return false;
        }
        if (obj == this) {
            return true;
        }
        p103.C2138 c2138 = (p103.C2138) obj;
        boolean z = this.f10193;
        if (z != c2138.f10193) {
            return false;
        }
        return !z || (java.util.Arrays.equals(this.f10192, c2138.f10192) && java.util.Arrays.equals(this.f10194, c2138.f10194) && this.f10191 == c2138.f10191);
    }

    public int hashCode() {
        if (this.f10193) {
            return ((((527 + java.util.Arrays.hashCode(this.f10192)) * 31) + java.util.Arrays.hashCode(this.f10194)) * 31) + (!this.f10191 ? 1 : 0);
        }
        return 17;
    }

    public java.lang.String toString() {
        if (!this.f10193) {
            return "ConnectionSpec()";
        }
        return "ConnectionSpec(cipherSuites=" + java.util.Objects.toString(m7791(), "[all enabled]") + ", tlsVersions=" + java.util.Objects.toString(m7795(), "[all enabled]") + ", supportsTlsExtensions=" + this.f10191 + ")";
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.util.List<p103.C2103> m7791() {
        java.lang.String[] strArr = this.f10192;
        if (strArr != null) {
            return p103.C2103.m7611(strArr);
        }
        return null;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean m7792(javax.net.ssl.SSLSocket sSLSocket) {
        if (!this.f10193) {
            return false;
        }
        java.lang.String[] strArr = this.f10194;
        if (strArr != null && !p011.C0866.m4480(p011.C0866.f3767, strArr, sSLSocket.getEnabledProtocols())) {
            return false;
        }
        java.lang.String[] strArr2 = this.f10192;
        return strArr2 == null || p011.C0866.m4480(p103.C2103.f10007, strArr2, sSLSocket.getEnabledCipherSuites());
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean m7793() {
        return this.f10191;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m7794(javax.net.ssl.SSLSocket sSLSocket, boolean z) {
        p103.C2138 c2138M7797 = m7797(sSLSocket, z);
        java.lang.String[] strArr = c2138M7797.f10194;
        if (strArr != null) {
            sSLSocket.setEnabledProtocols(strArr);
        }
        java.lang.String[] strArr2 = c2138M7797.f10192;
        if (strArr2 != null) {
            sSLSocket.setEnabledCipherSuites(strArr2);
        }
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public java.util.List<p103.EnumC2110> m7795() {
        java.lang.String[] strArr = this.f10194;
        if (strArr != null) {
            return p103.EnumC2110.m7659(strArr);
        }
        return null;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean m7796() {
        return this.f10193;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p103.C2138 m7797(javax.net.ssl.SSLSocket sSLSocket, boolean z) {
        java.lang.String[] strArrM4450 = this.f10192 != null ? p011.C0866.m4450(p103.C2103.f10007, sSLSocket.getEnabledCipherSuites(), this.f10192) : sSLSocket.getEnabledCipherSuites();
        java.lang.String[] strArrM4451 = this.f10194 != null ? p011.C0866.m4450(p011.C0866.f3767, sSLSocket.getEnabledProtocols(), this.f10194) : sSLSocket.getEnabledProtocols();
        java.lang.String[] supportedCipherSuites = sSLSocket.getSupportedCipherSuites();
        int iM4468 = p011.C0866.m4468(p103.C2103.f10007, supportedCipherSuites, "TLS_FALLBACK_SCSV");
        if (z && iM4468 != -1) {
            strArrM4450 = p011.C0866.m4461(strArrM4450, supportedCipherSuites[iM4468]);
        }
        return new p103.C2138.C2139(this).m7798(strArrM4450).m7803(strArrM4451).m7801();
    }

    /* JADX INFO: renamed from: 㝨.㭈$Ⲩ, reason: contains not printable characters */
    public static final class C2139 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        @javax.annotation.Nullable
        public java.lang.String[] f10195;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        @javax.annotation.Nullable
        public java.lang.String[] f10196;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean f10197;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public boolean f10198;

        public C2139(boolean z) {
            this.f10197 = z;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p103.C2138.C2139 m7798(java.lang.String... strArr) {
            if (!this.f10197) {
                throw new java.lang.IllegalStateException("no cipher suites for cleartext connections");
            }
            if (strArr.length == 0) {
                throw new java.lang.IllegalArgumentException("At least one cipher suite is required");
            }
            this.f10195 = (java.lang.String[]) strArr.clone();
            return this;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p103.C2138.C2139 m7799(p103.C2103... c2103Arr) {
            if (!this.f10197) {
                throw new java.lang.IllegalStateException("no cipher suites for cleartext connections");
            }
            java.lang.String[] strArr = new java.lang.String[c2103Arr.length];
            for (int i = 0; i < c2103Arr.length; i++) {
                strArr[i] = c2103Arr[i].f10091;
            }
            return m7798(strArr);
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public p103.C2138.C2139 m7800(p103.EnumC2110... enumC2110Arr) {
            if (!this.f10197) {
                throw new java.lang.IllegalStateException("no TLS versions for cleartext connections");
            }
            java.lang.String[] strArr = new java.lang.String[enumC2110Arr.length];
            for (int i = 0; i < enumC2110Arr.length; i++) {
                strArr[i] = enumC2110Arr[i].f10111;
            }
            return m7803(strArr);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public p103.C2138 m7801() {
            return new p103.C2138(this);
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public p103.C2138.C2139 m7802(boolean z) {
            if (!this.f10197) {
                throw new java.lang.IllegalStateException("no TLS extensions for cleartext connections");
            }
            this.f10198 = z;
            return this;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public p103.C2138.C2139 m7803(java.lang.String... strArr) {
            if (!this.f10197) {
                throw new java.lang.IllegalStateException("no TLS versions for cleartext connections");
            }
            if (strArr.length == 0) {
                throw new java.lang.IllegalArgumentException("At least one TLS version is required");
            }
            this.f10196 = (java.lang.String[]) strArr.clone();
            return this;
        }

        public C2139(p103.C2138 c2138) {
            this.f10197 = c2138.f10193;
            this.f10195 = c2138.f10192;
            this.f10196 = c2138.f10194;
            this.f10198 = c2138.f10191;
        }
    }
}
