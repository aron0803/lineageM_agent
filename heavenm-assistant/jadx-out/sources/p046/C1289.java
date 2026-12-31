package p046;

/* JADX INFO: renamed from: ᛸ.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1289 implements p122.InterfaceC2525 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p024.C1049 f6205;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p046.C1271 f6206;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public volatile boolean f6207;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p103.InterfaceC2124.InterfaceC2125 f6208;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public volatile p046.C1264 f6209;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p103.EnumC2152 f6210;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static final java.util.List<java.lang.String> f6204 = p011.C0866.m4476("connection", "host", "keep-alive", "proxy-connection", "te", "transfer-encoding", "encoding", "upgrade", ":method", ":path", ":scheme", ":authority");

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static final java.util.List<java.lang.String> f6203 = p011.C0866.m4476("connection", "host", "keep-alive", "proxy-connection", "te", "transfer-encoding", "encoding", "upgrade");

    public C1289(p103.C2100 c2100, p024.C1049 c1049, p103.InterfaceC2124.InterfaceC2125 interfaceC2125, p046.C1271 c1271) {
        this.f6205 = c1049;
        this.f6208 = interfaceC2125;
        this.f6206 = c1271;
        java.util.List<p103.EnumC2152> listM7595 = c2100.m7595();
        p103.EnumC2152 enumC2152 = p103.EnumC2152.H2_PRIOR_KNOWLEDGE;
        this.f6210 = listM7595.contains(enumC2152) ? enumC2152 : p103.EnumC2152.HTTP_2;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static java.util.List<p046.C1270> m5935(p103.C2108 c2108) {
        p103.C2136 c2136M7648 = c2108.m7648();
        java.util.ArrayList arrayList = new java.util.ArrayList(c2136M7648.m7779() + 4);
        arrayList.add(new p046.C1270(p046.C1270.f6126, c2108.m7645()));
        arrayList.add(new p046.C1270(p046.C1270.f6127, p122.C2523.m9050(c2108.m7642())));
        java.lang.String strM7644 = c2108.m7644("Host");
        if (strM7644 != null) {
            arrayList.add(new p046.C1270(p046.C1270.f6125, strM7644));
        }
        arrayList.add(new p046.C1270(p046.C1270.f6124, c2108.m7642().m7692()));
        int iM7779 = c2136M7648.m7779();
        for (int i = 0; i < iM7779; i++) {
            java.lang.String lowerCase = c2136M7648.m7784(i).toLowerCase(java.util.Locale.US);
            if (!f6204.contains(lowerCase) || (lowerCase.equals("te") && c2136M7648.m7780(i).equals("trailers"))) {
                arrayList.add(new p046.C1270(lowerCase, c2136M7648.m7780(i)));
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static p103.C2146.C2147 m5936(p103.C2136 c2136, p103.EnumC2152 enumC2152) throws java.net.ProtocolException {
        p103.C2136.C2137 c2137 = new p103.C2136.C2137();
        int iM7779 = c2136.m7779();
        p122.C2529 c2529M9060 = null;
        for (int i = 0; i < iM7779; i++) {
            java.lang.String strM7784 = c2136.m7784(i);
            java.lang.String strM7780 = c2136.m7780(i);
            if (strM7784.equals(":status")) {
                c2529M9060 = p122.C2529.m9060("HTTP/1.1 " + strM7780);
            } else if (!f6203.contains(strM7784)) {
                p011.AbstractC0864.f3754.mo4443(c2137, strM7784, strM7780);
            }
        }
        if (c2529M9060 != null) {
            return new p103.C2146.C2147().m7855(enumC2152).m7862(c2529M9060.f11086).m7865(c2529M9060.f11087).m7867(c2137.m7789());
        }
        throw new java.net.ProtocolException("Expected ':status' header not present");
    }

    @Override // p122.InterfaceC2525
    public void cancel() {
        this.f6207 = true;
        if (this.f6209 != null) {
            this.f6209.m5878(p046.EnumC1269.CANCEL);
        }
    }

    @Override // p122.InterfaceC2525
    /* JADX INFO: renamed from: Խ */
    public p024.C1049 mo4315() {
        return this.f6205;
    }

    @Override // p122.InterfaceC2525
    /* JADX INFO: renamed from: ᡋ */
    public p027.InterfaceC1071 mo4318(p103.C2108 c2108, long j) {
        return this.f6209.m5870();
    }

    @Override // p122.InterfaceC2525
    /* JADX INFO: renamed from: ⰼ */
    public void mo4320() {
        this.f6209.m5870().close();
    }

    @Override // p122.InterfaceC2525
    /* JADX INFO: renamed from: ⱍ */
    public void mo4321(p103.C2108 c2108) throws java.io.IOException {
        if (this.f6209 != null) {
            return;
        }
        this.f6209 = this.f6206.m5923(m5935(c2108), c2108.m7646() != null);
        if (this.f6207) {
            this.f6209.m5878(p046.EnumC1269.CANCEL);
            throw new java.io.IOException("Canceled");
        }
        p027.C1074 c1074M5883 = this.f6209.m5883();
        long jMo7735 = this.f6208.mo7735();
        java.util.concurrent.TimeUnit timeUnit = java.util.concurrent.TimeUnit.MILLISECONDS;
        c1074M5883.mo5120(jMo7735, timeUnit);
        this.f6209.m5872().mo5120(this.f6208.mo7736(), timeUnit);
    }

    @Override // p122.InterfaceC2525
    /* JADX INFO: renamed from: Ⲩ */
    public p027.InterfaceC1072 mo4323(p103.C2146 c2146) {
        return this.f6209.m5874();
    }

    @Override // p122.InterfaceC2525
    /* JADX INFO: renamed from: 㫗 */
    public p103.C2146.C2147 mo4326(boolean z) throws java.net.ProtocolException {
        p103.C2146.C2147 c2147M5936 = m5936(this.f6209.m5871(), this.f6210);
        if (z && p011.AbstractC0864.f3754.mo4448(c2147M5936) == 100) {
            return null;
        }
        return c2147M5936;
    }

    @Override // p122.InterfaceC2525
    /* JADX INFO: renamed from: 㷘 */
    public void mo4328() {
        this.f6206.flush();
    }

    @Override // p122.InterfaceC2525
    /* JADX INFO: renamed from: 䊌 */
    public long mo4331(p103.C2146 c2146) {
        return p122.C2533.m9070(c2146);
    }
}
