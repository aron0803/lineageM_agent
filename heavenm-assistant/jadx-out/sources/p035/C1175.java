package p035;

/* JADX INFO: renamed from: ᑲ.䅮, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1175 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final p035.C1175 f5084 = m5556();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final java.util.logging.Logger f5083 = java.util.logging.Logger.getLogger(p103.C2100.class.getName());

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public static boolean m5552() {
        return "Dalvik".equals(java.lang.System.getProperty("java.vm.name"));
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public static boolean m5553() {
        if ("conscrypt".equals(p011.C0866.m4454("okhttp.platform", null))) {
            return true;
        }
        return "Conscrypt".equals(java.security.Security.getProviders()[0].getName());
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static p035.C1175 m5554() {
        p035.C1175 c1175M5560 = p035.C1176.m5560();
        if (c1175M5560 != null) {
            return c1175M5560;
        }
        p035.C1175 c1175M5531 = p035.C1168.m5531();
        if (c1175M5531 != null) {
            return c1175M5531;
        }
        throw new java.lang.NullPointerException("No platform found on Android");
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.util.List<java.lang.String> m5555(java.util.List<p103.EnumC2152> list) {
        java.util.ArrayList arrayList = new java.util.ArrayList(list.size());
        int size = list.size();
        for (int i = 0; i < size; i++) {
            p103.EnumC2152 enumC2152 = list.get(i);
            if (enumC2152 != p103.EnumC2152.HTTP_1_0) {
                arrayList.add(enumC2152.toString());
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static p035.C1175 m5556() {
        return m5552() ? m5554() : m5558();
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static p035.C1175 m5557() {
        return f5084;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static p035.C1175 m5558() {
        p035.C1173 c1173M5548;
        if (m5553() && (c1173M5548 = p035.C1173.m5548()) != null) {
            return c1173M5548;
        }
        p035.C1165 c1165M5527 = p035.C1165.m5527();
        if (c1165M5527 != null) {
            return c1165M5527;
        }
        p035.C1175 c1175M5523 = p035.C1163.m5523();
        return c1175M5523 != null ? c1175M5523 : new p035.C1175();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static byte[] m5559(java.util.List<p103.EnumC2152> list) {
        p027.C1065 c1065 = new p027.C1065();
        int size = list.size();
        for (int i = 0; i < size; i++) {
            p103.EnumC2152 enumC2152 = list.get(i);
            if (enumC2152 != p103.EnumC2152.HTTP_1_0) {
                c1065.writeByte(enumC2152.toString().length());
                c1065.mo5128(enumC2152.toString());
            }
        }
        return c1065.m5142();
    }

    public java.lang.String toString() {
        return getClass().getSimpleName();
    }

    /* JADX INFO: renamed from: Խ */
    public void mo5532(java.net.Socket socket, java.net.InetSocketAddress inetSocketAddress, int i) throws java.io.IOException {
        socket.connect(inetSocketAddress, i);
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: ᔫ */
    public java.lang.Object mo5533(java.lang.String str) {
        if (f5083.isLoggable(java.util.logging.Level.FINE)) {
            return new java.lang.Throwable(str);
        }
        return null;
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: ᠰ */
    public java.lang.String mo5524(javax.net.ssl.SSLSocket sSLSocket) {
        return null;
    }

    /* JADX INFO: renamed from: ⰼ */
    public p037.AbstractC1190 mo5535(javax.net.ssl.X509TrustManager x509TrustManager) {
        return new p037.C1191(mo5539(x509TrustManager));
    }

    /* JADX INFO: renamed from: わ */
    public void mo5536(int i, java.lang.String str, @javax.annotation.Nullable java.lang.Throwable th) {
        f5083.log(i == 5 ? java.util.logging.Level.WARNING : java.util.logging.Level.INFO, str, th);
    }

    /* JADX INFO: renamed from: 㧷 */
    public void mo5537(java.lang.String str, java.lang.Object obj) {
        if (obj == null) {
            str = str + " To see where this was allocated, set the OkHttpClient logger level to FINE: Logger.getLogger(OkHttpClient.class.getName()).setLevel(Level.FINE);";
        }
        mo5536(5, str, (java.lang.Throwable) obj);
    }

    /* JADX INFO: renamed from: 㷘 */
    public p037.InterfaceC1193 mo5539(javax.net.ssl.X509TrustManager x509TrustManager) {
        return new p037.C1189(x509TrustManager.getAcceptedIssuers());
    }

    /* JADX INFO: renamed from: 䅗 */
    public boolean mo5540(java.lang.String str) {
        return true;
    }

    /* JADX INFO: renamed from: 䆛 */
    public javax.net.ssl.SSLContext mo5541() {
        try {
            return javax.net.ssl.SSLContext.getInstance("TLS");
        } catch (java.security.NoSuchAlgorithmException e) {
            throw new java.lang.IllegalStateException("No TLS provider", e);
        }
    }

    /* JADX INFO: renamed from: ⱍ */
    public void mo5550(javax.net.ssl.SSLSocketFactory sSLSocketFactory) {
    }

    /* JADX INFO: renamed from: Ⲩ */
    public void mo5525(javax.net.ssl.SSLSocket sSLSocket) {
    }

    /* JADX INFO: renamed from: 㫗 */
    public void mo5526(javax.net.ssl.SSLSocket sSLSocket, @javax.annotation.Nullable java.lang.String str, java.util.List<p103.EnumC2152> list) {
    }
}
