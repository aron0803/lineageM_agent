package p085;

/* JADX INFO: renamed from: ⵚ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1740 implements p103.InterfaceC2124 {
    public C1740(@javax.annotation.Nullable p085.InterfaceC1739 interfaceC1739) {
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p103.C2136 m7092(p103.C2136 c2136, p103.C2136 c2137) {
        p103.C2136.C2137 c2138 = new p103.C2136.C2137();
        int iM7779 = c2136.m7779();
        for (int i = 0; i < iM7779; i++) {
            java.lang.String strM7784 = c2136.m7784(i);
            java.lang.String strM7780 = c2136.m7780(i);
            if ((!"Warning".equalsIgnoreCase(strM7784) || !strM7780.startsWith("1")) && (m7093(strM7784) || !m7094(strM7784) || c2137.m7781(strM7784) == null)) {
                p011.AbstractC0864.f3754.mo4443(c2138, strM7784, strM7780);
            }
        }
        int iM77710 = c2137.m7779();
        for (int i2 = 0; i2 < iM77710; i2++) {
            java.lang.String strM7785 = c2137.m7784(i2);
            if (!m7093(strM7785) && m7094(strM7785)) {
                p011.AbstractC0864.f3754.mo4443(c2138, strM7785, c2137.m7780(i2));
            }
        }
        return c2138.m7789();
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static boolean m7093(java.lang.String str) {
        return "Content-Length".equalsIgnoreCase(str) || "Content-Encoding".equalsIgnoreCase(str) || "Content-Type".equalsIgnoreCase(str);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static boolean m7094(java.lang.String str) {
        return ("Connection".equalsIgnoreCase(str) || "Keep-Alive".equalsIgnoreCase(str) || "Proxy-Authenticate".equalsIgnoreCase(str) || "Proxy-Authorization".equalsIgnoreCase(str) || "TE".equalsIgnoreCase(str) || "Trailers".equalsIgnoreCase(str) || "Transfer-Encoding".equalsIgnoreCase(str) || "Upgrade".equalsIgnoreCase(str)) ? false : true;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static p103.C2146 m7095(p103.C2146 c2146) {
        return (c2146 == null || c2146.m7840() == null) ? c2146 : c2146.m7846().m7858(null).m7859();
    }

    @Override // p103.InterfaceC2124
    /* JADX INFO: renamed from: Ⲩ */
    public p103.C2146 mo5001(p103.InterfaceC2124.InterfaceC2125 interfaceC2125) {
        p085.C1737 c1737M7088 = new p085.C1737.C1738(java.lang.System.currentTimeMillis(), interfaceC2125.mo7738(), null).m7088();
        p103.C2108 c2108 = c1737M7088.f8986;
        p103.C2146 c2146 = c1737M7088.f8985;
        if (c2108 == null && c2146 == null) {
            return new p103.C2146.C2147().m7866(interfaceC2125.mo7738()).m7855(p103.EnumC2152.HTTP_1_1).m7862(504).m7865("Unsatisfiable Request (only-if-cached)").m7858(p011.C0866.f3765).m7854(-1L).m7853(java.lang.System.currentTimeMillis()).m7859();
        }
        if (c2108 == null) {
            return c2146.m7846().m7864(m7095(c2146)).m7859();
        }
        p103.C2146 c2146Mo7739 = interfaceC2125.mo7739(c2108);
        if (c2146 != null) {
            if (c2146Mo7739.m7843() == 304) {
                c2146.m7846().m7867(m7092(c2146.m7849(), c2146Mo7739.m7849())).m7854(c2146Mo7739.m7844()).m7853(c2146Mo7739.m7848()).m7864(m7095(c2146)).m7868(m7095(c2146Mo7739)).m7859();
                c2146Mo7739.m7840().close();
                throw null;
            }
            p011.C0866.m4475(c2146.m7840());
        }
        return c2146Mo7739.m7846().m7864(m7095(c2146)).m7868(m7095(c2146Mo7739)).m7859();
    }
}
