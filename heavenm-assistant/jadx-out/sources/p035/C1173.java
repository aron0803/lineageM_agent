package p035;

/* JADX INFO: renamed from: ᑲ.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1173 extends p035.C1175 {
    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public static p035.C1173 m5548() {
        try {
            java.lang.Class.forName("org.conscrypt.Conscrypt");
            if (org.conscrypt.Conscrypt.isAvailable()) {
                return new p035.C1173();
            }
            return null;
        } catch (java.lang.ClassNotFoundException unused) {
            return null;
        }
    }

    @Override // p035.C1175
    @javax.annotation.Nullable
    /* JADX INFO: renamed from: ᠰ */
    public java.lang.String mo5524(javax.net.ssl.SSLSocket sSLSocket) {
        return org.conscrypt.Conscrypt.isConscrypt(sSLSocket) ? org.conscrypt.Conscrypt.getApplicationProtocol(sSLSocket) : super.mo5524(sSLSocket);
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public final java.security.Provider m5549() {
        return org.conscrypt.Conscrypt.newProviderBuilder().provideTrustManager().build();
    }

    @Override // p035.C1175
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void mo5550(javax.net.ssl.SSLSocketFactory sSLSocketFactory) {
        if (org.conscrypt.Conscrypt.isConscrypt(sSLSocketFactory)) {
            org.conscrypt.Conscrypt.setUseEngineSocket(sSLSocketFactory, true);
        }
    }

    @Override // p035.C1175
    /* JADX INFO: renamed from: 㫗 */
    public void mo5526(javax.net.ssl.SSLSocket sSLSocket, java.lang.String str, java.util.List<p103.EnumC2152> list) {
        if (!org.conscrypt.Conscrypt.isConscrypt(sSLSocket)) {
            super.mo5526(sSLSocket, str, list);
            return;
        }
        if (str != null) {
            org.conscrypt.Conscrypt.setUseSessionTickets(sSLSocket, true);
            org.conscrypt.Conscrypt.setHostname(sSLSocket, str);
        }
        org.conscrypt.Conscrypt.setApplicationProtocols(sSLSocket, (java.lang.String[]) p035.C1175.m5555(list).toArray(new java.lang.String[0]));
    }

    @Override // p035.C1175
    /* JADX INFO: renamed from: 䆛 */
    public javax.net.ssl.SSLContext mo5541() {
        try {
            return javax.net.ssl.SSLContext.getInstance("TLSv1.3", m5549());
        } catch (java.security.NoSuchAlgorithmException e) {
            try {
                return javax.net.ssl.SSLContext.getInstance("TLS", m5549());
            } catch (java.security.NoSuchAlgorithmException unused) {
                throw new java.lang.IllegalStateException("No TLS provider", e);
            }
        }
    }
}
