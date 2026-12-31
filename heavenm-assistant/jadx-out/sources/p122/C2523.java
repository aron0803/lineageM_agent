package p122;

/* JADX INFO: renamed from: 㶮.ᜩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2523 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m9049(p103.C2108 c2108, java.net.Proxy.Type type) {
        return !c2108.m7649() && type == java.net.Proxy.Type.HTTP;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.lang.String m9050(p103.C2118 c2118) {
        java.lang.String strM7689 = c2118.m7689();
        java.lang.String strM7703 = c2118.m7703();
        if (strM7703 == null) {
            return strM7689;
        }
        return strM7689 + '?' + strM7703;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.String m9051(p103.C2108 c2108, java.net.Proxy.Type type) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        sb.append(c2108.m7645());
        sb.append(' ');
        if (m9049(c2108, type)) {
            sb.append(c2108.m7642());
        } else {
            sb.append(m9050(c2108.m7642()));
        }
        sb.append(" HTTP/1.1");
        return sb.toString();
    }
}
