package p103;

/* JADX INFO: renamed from: 㝨.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2121 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final p103.C2121 f10147 = new p103.C2121.C2123().m7734();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    @javax.annotation.Nullable
    public final p037.AbstractC1190 f10148;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.util.Set<p103.C2121.C2122> f10149;

    /* JADX INFO: renamed from: 㝨.ⱍ$ᡋ, reason: contains not printable characters */
    public static final class C2122 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.lang.String f10150;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final java.lang.String f10151;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.lang.String f10152;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final p027.C1066 f10153;

        public boolean equals(java.lang.Object obj) {
            if (!(obj instanceof p103.C2121.C2122)) {
                return false;
            }
            p103.C2121.C2122 c2122 = (p103.C2121.C2122) obj;
            return this.f10152.equals(c2122.f10152) && this.f10151.equals(c2122.f10151) && this.f10153.equals(c2122.f10153);
        }

        public int hashCode() {
            return ((((527 + this.f10152.hashCode()) * 31) + this.f10151.hashCode()) * 31) + this.f10153.hashCode();
        }

        public java.lang.String toString() {
            return this.f10151 + this.f10153.mo5091();
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean m7733(java.lang.String str) {
            if (!this.f10152.startsWith("*.")) {
                return str.equals(this.f10150);
            }
            int iIndexOf = str.indexOf(46);
            if ((str.length() - iIndexOf) - 1 != this.f10150.length()) {
                return false;
            }
            java.lang.String str2 = this.f10150;
            return str.regionMatches(false, iIndexOf + 1, str2, 0, str2.length());
        }
    }

    /* JADX INFO: renamed from: 㝨.ⱍ$Ⲩ, reason: contains not printable characters */
    public static final class C2123 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.util.List<p103.C2121.C2122> f10154 = new java.util.ArrayList();

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public p103.C2121 m7734() {
            return new p103.C2121(new java.util.LinkedHashSet(this.f10154), null);
        }
    }

    public C2121(java.util.Set<p103.C2121.C2122> set, @javax.annotation.Nullable p037.AbstractC1190 abstractC1190) {
        this.f10149 = set;
        this.f10148 = abstractC1190;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.lang.String m7727(java.security.cert.Certificate certificate) {
        if (!(certificate instanceof java.security.cert.X509Certificate)) {
            throw new java.lang.IllegalArgumentException("Certificate pinning requires X509 certificates");
        }
        return "sha256/" + m7729((java.security.cert.X509Certificate) certificate).mo5091();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static p027.C1066 m7728(java.security.cert.X509Certificate x509Certificate) {
        return p027.C1066.m5165(x509Certificate.getPublicKey().getEncoded()).mo5096();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static p027.C1066 m7729(java.security.cert.X509Certificate x509Certificate) {
        return p027.C1066.m5165(x509Certificate.getPublicKey().getEncoded()).mo5088();
    }

    public boolean equals(@javax.annotation.Nullable java.lang.Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof p103.C2121)) {
            return false;
        }
        p103.C2121 c2121 = (p103.C2121) obj;
        return java.util.Objects.equals(this.f10148, c2121.f10148) && this.f10149.equals(c2121.f10149);
    }

    public int hashCode() {
        return (java.util.Objects.hashCode(this.f10148) * 31) + this.f10149.hashCode();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.util.List<p103.C2121.C2122> m7730(java.lang.String str) {
        java.util.List<p103.C2121.C2122> arrayList = java.util.Collections.EMPTY_LIST;
        for (p103.C2121.C2122 c2122 : this.f10149) {
            if (c2122.m7733(str)) {
                if (arrayList.isEmpty()) {
                    arrayList = new java.util.ArrayList<>();
                }
                arrayList.add(c2122);
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p103.C2121 m7731(@javax.annotation.Nullable p037.AbstractC1190 abstractC1190) {
        return java.util.Objects.equals(this.f10148, abstractC1190) ? this : new p103.C2121(this.f10149, abstractC1190);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m7732(java.lang.String str, java.util.List<java.security.cert.Certificate> list) throws javax.net.ssl.SSLPeerUnverifiedException {
        java.util.List<p103.C2121.C2122> listM7730 = m7730(str);
        if (listM7730.isEmpty()) {
            return;
        }
        p037.AbstractC1190 abstractC1190 = this.f10148;
        if (abstractC1190 != null) {
            list = abstractC1190.mo5546(list, str);
        }
        int size = list.size();
        for (int i = 0; i < size; i++) {
            java.security.cert.X509Certificate x509Certificate = (java.security.cert.X509Certificate) list.get(i);
            int size2 = listM7730.size();
            p027.C1066 c1066M7729 = null;
            p027.C1066 c1066M7728 = null;
            for (int i2 = 0; i2 < size2; i2++) {
                p103.C2121.C2122 c2122 = listM7730.get(i2);
                if (c2122.f10151.equals("sha256/")) {
                    if (c1066M7729 == null) {
                        c1066M7729 = m7729(x509Certificate);
                    }
                    if (c2122.f10153.equals(c1066M7729)) {
                        return;
                    }
                } else {
                    if (!c2122.f10151.equals("sha1/")) {
                        throw new java.lang.AssertionError("unsupported hashAlgorithm: " + c2122.f10151);
                    }
                    if (c1066M7728 == null) {
                        c1066M7728 = m7728(x509Certificate);
                    }
                    if (c2122.f10153.equals(c1066M7728)) {
                        return;
                    }
                }
            }
        }
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        sb.append("Certificate pinning failure!");
        sb.append("\n  Peer certificate chain:");
        int size3 = list.size();
        for (int i3 = 0; i3 < size3; i3++) {
            java.security.cert.X509Certificate x509Certificate2 = (java.security.cert.X509Certificate) list.get(i3);
            sb.append("\n    ");
            sb.append(m7727(x509Certificate2));
            sb.append(": ");
            sb.append(x509Certificate2.getSubjectDN().getName());
        }
        sb.append("\n  Pinned certificates for ");
        sb.append(str);
        sb.append(":");
        int size4 = listM7730.size();
        for (int i4 = 0; i4 < size4; i4++) {
            p103.C2121.C2122 c2123 = listM7730.get(i4);
            sb.append("\n    ");
            sb.append(c2123);
        }
        throw new javax.net.ssl.SSLPeerUnverifiedException(sb.toString());
    }
}
