package p122;

/* JADX INFO: renamed from: 㶮.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2527 implements p103.InterfaceC2124 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p103.InterfaceC2150 f11075;

    public C2527(p103.InterfaceC2150 interfaceC2150) {
        this.f11075 = interfaceC2150;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.String m9056(java.util.List<p103.C2145> list) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        int size = list.size();
        for (int i = 0; i < size; i++) {
            if (i > 0) {
                sb.append("; ");
            }
            p103.C2145 c2145 = list.get(i);
            sb.append(c2145.m7836());
            sb.append('=');
            sb.append(c2145.m7837());
        }
        return sb.toString();
    }

    @Override // p103.InterfaceC2124
    /* JADX INFO: renamed from: Ⲩ */
    public p103.C2146 mo5001(p103.InterfaceC2124.InterfaceC2125 interfaceC2125) {
        p103.C2108 c2108Mo7738 = interfaceC2125.mo7738();
        p103.C2108.C2109 c2109M7647 = c2108Mo7738.m7647();
        p103.AbstractC2129 abstractC2129M7646 = c2108Mo7738.m7646();
        if (abstractC2129M7646 != null) {
            p103.C2111 c2111Mo7753 = abstractC2129M7646.mo7753();
            if (c2111Mo7753 != null) {
                c2109M7647.m7651("Content-Type", c2111Mo7753.toString());
            }
            long jMo7754 = abstractC2129M7646.mo7754();
            if (jMo7754 != -1) {
                c2109M7647.m7651("Content-Length", java.lang.Long.toString(jMo7754));
                c2109M7647.m7653("Transfer-Encoding");
            } else {
                c2109M7647.m7651("Transfer-Encoding", "chunked");
                c2109M7647.m7653("Content-Length");
            }
        }
        boolean z = false;
        if (c2108Mo7738.m7644("Host") == null) {
            c2109M7647.m7651("Host", p011.C0866.m4470(c2108Mo7738.m7642(), false));
        }
        if (c2108Mo7738.m7644("Connection") == null) {
            c2109M7647.m7651("Connection", "Keep-Alive");
        }
        if (c2108Mo7738.m7644("Accept-Encoding") == null && c2108Mo7738.m7644("Range") == null) {
            c2109M7647.m7651("Accept-Encoding", "gzip");
            z = true;
        }
        java.util.List<p103.C2145> listMo7871 = this.f11075.mo7871(c2108Mo7738.m7642());
        if (!listMo7871.isEmpty()) {
            c2109M7647.m7651("Cookie", m9056(listMo7871));
        }
        if (c2108Mo7738.m7644("User-Agent") == null) {
            c2109M7647.m7651("User-Agent", p011.C0863.m4441());
        }
        p103.C2146 c2146Mo7739 = interfaceC2125.mo7739(c2109M7647.m7654());
        p122.C2533.m9076(this.f11075, c2108Mo7738.m7642(), c2146Mo7739.m7849());
        p103.C2146.C2147 c2147M7866 = c2146Mo7739.m7846().m7866(c2108Mo7738);
        if (z && "gzip".equalsIgnoreCase(c2146Mo7739.m7839("Content-Encoding")) && p122.C2533.m9071(c2146Mo7739)) {
            p027.C1083 c1083 = new p027.C1083(c2146Mo7739.m7840().mo7774());
            c2147M7866.m7867(c2146Mo7739.m7849().m7782().m7790("Content-Encoding").m7790("Content-Length").m7789());
            c2147M7866.m7858(new p122.C2522(c2146Mo7739.m7839("Content-Type"), -1L, p027.C1078.m5188(c1083)));
        }
        return c2147M7866.m7859();
    }
}
