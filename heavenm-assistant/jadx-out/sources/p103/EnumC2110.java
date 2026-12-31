package p103;

/* JADX INFO: renamed from: 㝨.ሧ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public enum EnumC2110 {
    TLS_1_3("TLSv1.3"),
    TLS_1_2("TLSv1.2"),
    TLS_1_1("TLSv1.1"),
    TLS_1_0("TLSv1"),
    SSL_3_0("SSLv3");


    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.String f10111;

    EnumC2110(java.lang.String str) {
        this.f10111 = str;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p103.EnumC2110 m7658(java.lang.String str) {
        str.getClass();
        switch (str) {
            case "TLSv1.1":
                return TLS_1_1;
            case "TLSv1.2":
                return TLS_1_2;
            case "TLSv1.3":
                return TLS_1_3;
            case "SSLv3":
                return SSL_3_0;
            case "TLSv1":
                return TLS_1_0;
            default:
                throw new java.lang.IllegalArgumentException("Unexpected TLS version: " + str);
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static java.util.List<p103.EnumC2110> m7659(java.lang.String... strArr) {
        java.util.ArrayList arrayList = new java.util.ArrayList(strArr.length);
        for (java.lang.String str : strArr) {
            arrayList.add(m7658(str));
        }
        return java.util.Collections.unmodifiableList(arrayList);
    }
}
