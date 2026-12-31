package p122;

/* JADX INFO: renamed from: 㶮.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2528 implements p103.InterfaceC2124.InterfaceC2125 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final int f11076;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final int f11077;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p024.C1043 f11078;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    @javax.annotation.Nullable
    public final p024.C1037 f11079;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final p103.InterfaceC2153 f11080;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.util.List<p103.InterfaceC2124> f11081;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final int f11082;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final int f11083;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public int f11084;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p103.C2108 f11085;

    public C2528(java.util.List<p103.InterfaceC2124> list, p024.C1043 c1043, @javax.annotation.Nullable p024.C1037 c1037, int i, p103.C2108 c2108, p103.InterfaceC2153 interfaceC2153, int i2, int i3, int i4) {
        this.f11081 = list;
        this.f11078 = c1043;
        this.f11079 = c1037;
        this.f11083 = i;
        this.f11085 = c2108;
        this.f11080 = interfaceC2153;
        this.f11082 = i2;
        this.f11076 = i3;
        this.f11077 = i4;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public p024.C1043 m9057() {
        return this.f11078;
    }

    @Override // p103.InterfaceC2124.InterfaceC2125
    /* JADX INFO: renamed from: ᡋ */
    public int mo7735() {
        return this.f11076;
    }

    @Override // p103.InterfaceC2124.InterfaceC2125
    /* JADX INFO: renamed from: ⰼ */
    public int mo7736() {
        return this.f11077;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p024.C1037 m9058() {
        p024.C1037 c1037 = this.f11079;
        if (c1037 != null) {
            return c1037;
        }
        throw new java.lang.IllegalStateException();
    }

    @Override // p103.InterfaceC2124.InterfaceC2125
    /* JADX INFO: renamed from: Ⲩ */
    public int mo7737() {
        return this.f11082;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public p103.C2146 m9059(p103.C2108 c2108, p024.C1043 c1043, @javax.annotation.Nullable p024.C1037 c1037) {
        if (this.f11083 >= this.f11081.size()) {
            throw new java.lang.AssertionError();
        }
        this.f11084++;
        p024.C1037 c1038 = this.f11079;
        if (c1038 != null && !c1038.m4989().m5059(c2108.m7642())) {
            throw new java.lang.IllegalStateException("network interceptor " + this.f11081.get(this.f11083 - 1) + " must retain the same host and port");
        }
        if (this.f11079 != null && this.f11084 > 1) {
            throw new java.lang.IllegalStateException("network interceptor " + this.f11081.get(this.f11083 - 1) + " must call proceed() exactly once");
        }
        p122.C2528 c2528 = new p122.C2528(this.f11081, c1043, c1037, this.f11083 + 1, c2108, this.f11080, this.f11082, this.f11076, this.f11077);
        p103.InterfaceC2124 interfaceC2124 = this.f11081.get(this.f11083);
        p103.C2146 c2146Mo5001 = interfaceC2124.mo5001(c2528);
        if (c1037 != null && this.f11083 + 1 < this.f11081.size() && c2528.f11084 != 1) {
            throw new java.lang.IllegalStateException("network interceptor " + interfaceC2124 + " must call proceed() exactly once");
        }
        if (c2146Mo5001 == null) {
            throw new java.lang.NullPointerException("interceptor " + interfaceC2124 + " returned null");
        }
        if (c2146Mo5001.m7840() != null) {
            return c2146Mo5001;
        }
        throw new java.lang.IllegalStateException("interceptor " + interfaceC2124 + " returned a response with no body");
    }

    @Override // p103.InterfaceC2124.InterfaceC2125
    /* JADX INFO: renamed from: 㷘 */
    public p103.C2108 mo7738() {
        return this.f11085;
    }

    @Override // p103.InterfaceC2124.InterfaceC2125
    /* JADX INFO: renamed from: 䊌 */
    public p103.C2146 mo7739(p103.C2108 c2108) {
        return m9059(c2108, this.f11078, this.f11079);
    }
}
