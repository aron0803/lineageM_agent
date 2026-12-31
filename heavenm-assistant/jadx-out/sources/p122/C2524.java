package p122;

/* JADX INFO: renamed from: 㶮.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2524 implements p103.InterfaceC2124 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final boolean f11074;

    public C2524(boolean z) {
        this.f11074 = z;
    }

    @Override // p103.InterfaceC2124
    /* JADX INFO: renamed from: Ⲩ */
    public p103.C2146 mo5001(p103.InterfaceC2124.InterfaceC2125 interfaceC2125) throws java.io.IOException {
        boolean z;
        p122.C2528 c2528 = (p122.C2528) interfaceC2125;
        p024.C1037 c1037M9058 = c2528.m9058();
        p103.C2108 c2108Mo7738 = c2528.mo7738();
        long jCurrentTimeMillis = java.lang.System.currentTimeMillis();
        c1037M9058.m4984(c2108Mo7738);
        p103.C2146.C2147 c2147M4995 = null;
        if (!p122.C2526.m9054(c2108Mo7738.m7645()) || c2108Mo7738.m7646() == null) {
            c1037M9058.m4996();
            z = false;
        } else {
            if ("100-continue".equalsIgnoreCase(c2108Mo7738.m7644("Expect"))) {
                c1037M9058.m4992();
                c1037M9058.m4987();
                c2147M4995 = c1037M9058.m4995(true);
                z = true;
            } else {
                z = false;
            }
            if (c2147M4995 != null) {
                c1037M9058.m4996();
                if (!c1037M9058.m4989().m5050()) {
                    c1037M9058.m4986();
                }
            } else if (c2108Mo7738.m7646().m7761()) {
                c1037M9058.m4992();
                c2108Mo7738.m7646().mo7755(p027.C1078.m5191(c1037M9058.m4994(c2108Mo7738, true)));
            } else {
                p027.InterfaceC1077 interfaceC1077M5191 = p027.C1078.m5191(c1037M9058.m4994(c2108Mo7738, false));
                c2108Mo7738.m7646().mo7755(interfaceC1077M5191);
                interfaceC1077M5191.close();
            }
        }
        if (c2108Mo7738.m7646() == null || !c2108Mo7738.m7646().m7761()) {
            c1037M9058.m4990();
        }
        if (!z) {
            c1037M9058.m4987();
        }
        if (c2147M4995 == null) {
            c2147M4995 = c1037M9058.m4995(false);
        }
        p103.C2146 c2146M7859 = c2147M4995.m7866(c2108Mo7738).m7852(c1037M9058.m4989().m5060()).m7854(jCurrentTimeMillis).m7853(java.lang.System.currentTimeMillis()).m7859();
        int iM7843 = c2146M7859.m7843();
        if (iM7843 == 100) {
            c2146M7859 = c1037M9058.m4995(false).m7866(c2108Mo7738).m7852(c1037M9058.m4989().m5060()).m7854(jCurrentTimeMillis).m7853(java.lang.System.currentTimeMillis()).m7859();
            iM7843 = c2146M7859.m7843();
        }
        c1037M9058.m4997(c2146M7859);
        p103.C2146 c2146M78510 = (this.f11074 && iM7843 == 101) ? c2146M7859.m7846().m7858(p011.C0866.f3765).m7859() : c2146M7859.m7846().m7858(c1037M9058.m4993(c2146M7859)).m7859();
        if ("close".equalsIgnoreCase(c2146M78510.m7847().m7644("Connection")) || "close".equalsIgnoreCase(c2146M78510.m7839("Connection"))) {
            c1037M9058.m4986();
        }
        if ((iM7843 != 204 && iM7843 != 205) || c2146M78510.m7840().mo7772() <= 0) {
            return c2146M78510;
        }
        throw new java.net.ProtocolException("HTTP " + iM7843 + " had non-zero Content-Length: " + c2146M78510.m7840().mo7772());
    }
}
