package p103;

/* JADX INFO: renamed from: 㝨.㧷, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2132 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p103.C2103 f10176;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.util.List<java.security.cert.Certificate> f10177;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p103.EnumC2110 f10178;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final java.util.List<java.security.cert.Certificate> f10179;

    public C2132(p103.EnumC2110 enumC2110, p103.C2103 c2103, java.util.List<java.security.cert.Certificate> list, java.util.List<java.security.cert.Certificate> list2) {
        this.f10178 = enumC2110;
        this.f10176 = c2103;
        this.f10177 = list;
        this.f10179 = list2;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p103.C2132 m7763(javax.net.ssl.SSLSession sSLSession) throws java.io.IOException {
        java.security.cert.Certificate[] peerCertificates;
        java.lang.String cipherSuite = sSLSession.getCipherSuite();
        if (cipherSuite == null) {
            throw new java.lang.IllegalStateException("cipherSuite == null");
        }
        if ("SSL_NULL_WITH_NULL_NULL".equals(cipherSuite)) {
            throw new java.io.IOException("cipherSuite == SSL_NULL_WITH_NULL_NULL");
        }
        p103.C2103 c2103M7610 = p103.C2103.m7610(cipherSuite);
        java.lang.String protocol = sSLSession.getProtocol();
        if (protocol == null) {
            throw new java.lang.IllegalStateException("tlsVersion == null");
        }
        if ("NONE".equals(protocol)) {
            throw new java.io.IOException("tlsVersion == NONE");
        }
        p103.EnumC2110 enumC2110M7658 = p103.EnumC2110.m7658(protocol);
        try {
            peerCertificates = sSLSession.getPeerCertificates();
        } catch (javax.net.ssl.SSLPeerUnverifiedException unused) {
            peerCertificates = null;
        }
        java.util.List listM4476 = peerCertificates != null ? p011.C0866.m4476(peerCertificates) : java.util.Collections.EMPTY_LIST;
        java.security.cert.Certificate[] localCertificates = sSLSession.getLocalCertificates();
        return new p103.C2132(enumC2110M7658, c2103M7610, listM4476, localCertificates != null ? p011.C0866.m4476(localCertificates) : java.util.Collections.EMPTY_LIST);
    }

    public boolean equals(@javax.annotation.Nullable java.lang.Object obj) {
        if (!(obj instanceof p103.C2132)) {
            return false;
        }
        p103.C2132 c2132 = (p103.C2132) obj;
        return this.f10178.equals(c2132.f10178) && this.f10176.equals(c2132.f10176) && this.f10177.equals(c2132.f10177) && this.f10179.equals(c2132.f10179);
    }

    public int hashCode() {
        return ((((((527 + this.f10178.hashCode()) * 31) + this.f10176.hashCode()) * 31) + this.f10177.hashCode()) * 31) + this.f10179.hashCode();
    }

    public java.lang.String toString() {
        return "Handshake{tlsVersion=" + this.f10178 + " cipherSuite=" + this.f10176 + " peerCertificates=" + m7764(this.f10177) + " localCertificates=" + m7764(this.f10179) + '}';
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.util.List<java.lang.String> m7764(java.util.List<java.security.cert.Certificate> list) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        for (java.security.cert.Certificate certificate : list) {
            if (certificate instanceof java.security.cert.X509Certificate) {
                arrayList.add(java.lang.String.valueOf(((java.security.cert.X509Certificate) certificate).getSubjectDN()));
            } else {
                arrayList.add(certificate.getType());
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p103.C2103 m7765() {
        return this.f10176;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.util.List<java.security.cert.Certificate> m7766() {
        return this.f10177;
    }
}
