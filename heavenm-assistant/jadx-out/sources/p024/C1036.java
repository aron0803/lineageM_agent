package p024;

/* JADX INFO: renamed from: ᆃ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1036 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f4642 = 0;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean f4643;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.util.List<p103.C2138> f4644;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean f4645;

    public C1036(java.util.List<p103.C2138> list) {
        this.f4644 = list;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean m4980(java.io.IOException iOException) {
        this.f4645 = true;
        if (!this.f4643 || (iOException instanceof java.net.ProtocolException) || (iOException instanceof java.io.InterruptedIOException)) {
            return false;
        }
        if (((iOException instanceof javax.net.ssl.SSLHandshakeException) && (iOException.getCause() instanceof java.security.cert.CertificateException)) || (iOException instanceof javax.net.ssl.SSLPeerUnverifiedException)) {
            return false;
        }
        return iOException instanceof javax.net.ssl.SSLException;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final boolean m4981(javax.net.ssl.SSLSocket sSLSocket) {
        for (int i = this.f4642; i < this.f4644.size(); i++) {
            if (this.f4644.get(i).m7792(sSLSocket)) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p103.C2138 m4982(javax.net.ssl.SSLSocket sSLSocket) throws java.net.UnknownServiceException {
        p103.C2138 c2138;
        int i = this.f4642;
        int size = this.f4644.size();
        while (true) {
            if (i >= size) {
                c2138 = null;
                break;
            }
            c2138 = this.f4644.get(i);
            if (c2138.m7792(sSLSocket)) {
                this.f4642 = i + 1;
                break;
            }
            i++;
        }
        if (c2138 != null) {
            this.f4643 = m4981(sSLSocket);
            p011.AbstractC0864.f3754.mo4444(c2138, sSLSocket, this.f4645);
            return c2138;
        }
        throw new java.net.UnknownServiceException("Unable to find acceptable protocols. isFallback=" + this.f4645 + ", modes=" + this.f4644 + ", supported protocols=" + java.util.Arrays.toString(sSLSocket.getEnabledProtocols()));
    }
}
