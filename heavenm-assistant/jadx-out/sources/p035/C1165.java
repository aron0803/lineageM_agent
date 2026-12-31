package p035;

/* JADX INFO: renamed from: ᑲ.ᜩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1165 extends p035.C1175 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.lang.reflect.Method f5067;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final java.lang.reflect.Method f5068;

    public C1165(java.lang.reflect.Method method, java.lang.reflect.Method method2) {
        this.f5067 = method;
        this.f5068 = method2;
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public static p035.C1165 m5527() {
        try {
            return new p035.C1165(javax.net.ssl.SSLParameters.class.getMethod("setApplicationProtocols", java.lang.String[].class), javax.net.ssl.SSLSocket.class.getMethod("getApplicationProtocol", null));
        } catch (java.lang.NoSuchMethodException unused) {
            return null;
        }
    }

    @Override // p035.C1175
    @javax.annotation.Nullable
    /* JADX INFO: renamed from: ᠰ */
    public java.lang.String mo5524(javax.net.ssl.SSLSocket sSLSocket) {
        try {
            java.lang.String str = (java.lang.String) this.f5068.invoke(sSLSocket, null);
            if (str == null || str.equals("")) {
                return null;
            }
            return str;
        } catch (java.lang.IllegalAccessException e) {
            throw new java.lang.AssertionError("failed to get ALPN selected protocol", e);
        } catch (java.lang.reflect.InvocationTargetException e2) {
            if (e2.getCause() instanceof java.lang.UnsupportedOperationException) {
                return null;
            }
            throw new java.lang.AssertionError("failed to get ALPN selected protocol", e2);
        }
    }

    @Override // p035.C1175
    /* JADX INFO: renamed from: 㫗 */
    public void mo5526(javax.net.ssl.SSLSocket sSLSocket, java.lang.String str, java.util.List<p103.EnumC2152> list) {
        try {
            javax.net.ssl.SSLParameters sSLParameters = sSLSocket.getSSLParameters();
            java.util.List<java.lang.String> listM5555 = p035.C1175.m5555(list);
            this.f5067.invoke(sSLParameters, listM5555.toArray(new java.lang.String[listM5555.size()]));
            sSLSocket.setSSLParameters(sSLParameters);
        } catch (java.lang.IllegalAccessException | java.lang.reflect.InvocationTargetException e) {
            throw new java.lang.AssertionError("failed to set SSL parameters", e);
        }
    }
}
