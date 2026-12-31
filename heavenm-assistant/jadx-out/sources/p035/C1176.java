package p035;

/* JADX INFO: renamed from: ᑲ.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
@android.annotation.SuppressLint({"NewApi"})
public class C1176 extends p035.C1168 {
    public C1176(java.lang.Class<?> cls) {
        super(cls, null, null, null, null, null);
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public static p035.C1175 m5560() {
        if (!p035.C1175.m5552()) {
            return null;
        }
        try {
            if (p035.C1168.m5530() >= 29) {
                return new p035.C1176(java.lang.Class.forName("com.android.org.conscrypt.SSLParametersImpl"));
            }
        } catch (java.lang.ReflectiveOperationException unused) {
        }
        return null;
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final void m5561(javax.net.ssl.SSLSocket sSLSocket) {
        if (android.net.ssl.SSLSockets.isSupportedSocket(sSLSocket)) {
            android.net.ssl.SSLSockets.setUseSessionTickets(sSLSocket, true);
        }
    }

    @Override // p035.C1168, p035.C1175
    @javax.annotation.Nullable
    @org.codehaus.mojo.animal_sniffer.IgnoreJRERequirement
    /* JADX INFO: renamed from: ᠰ */
    public java.lang.String mo5524(javax.net.ssl.SSLSocket sSLSocket) {
        java.lang.String applicationProtocol = sSLSocket.getApplicationProtocol();
        if (applicationProtocol == null || applicationProtocol.isEmpty()) {
            return null;
        }
        return applicationProtocol;
    }

    @Override // p035.C1168, p035.C1175
    @android.annotation.SuppressLint({"NewApi"})
    @org.codehaus.mojo.animal_sniffer.IgnoreJRERequirement
    /* JADX INFO: renamed from: 㫗 */
    public void mo5526(javax.net.ssl.SSLSocket sSLSocket, java.lang.String str, java.util.List<p103.EnumC2152> list) throws java.io.IOException {
        try {
            m5561(sSLSocket);
            javax.net.ssl.SSLParameters sSLParameters = sSLSocket.getSSLParameters();
            sSLParameters.setApplicationProtocols((java.lang.String[]) p035.C1175.m5555(list).toArray(new java.lang.String[0]));
            sSLSocket.setSSLParameters(sSLParameters);
        } catch (java.lang.IllegalArgumentException e) {
            throw new java.io.IOException("Android internal error", e);
        }
    }
}
