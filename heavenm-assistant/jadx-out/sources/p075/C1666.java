package p075;

/* JADX INFO: renamed from: ⰱ.㿊, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1666<T> extends p075.AbstractC1662<T> {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public volatile p105.AbstractC2162<T> f8395;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p105.InterfaceC2205<T> f8396;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p105.C2181 f8397;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final p075.C1666<T>.C1667 f8398 = new p075.C1666.C1667();

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p105.InterfaceC2166<T> f8399;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final boolean f8400;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p083.C1735<T> f8401;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p105.InterfaceC2207 f8402;

    /* JADX INFO: renamed from: ⰱ.㿊$ᡋ, reason: contains not printable characters */
    public final class C1667 implements p105.InterfaceC2204, p105.InterfaceC2169 {
        public C1667() {
        }
    }

    public C1666(p105.InterfaceC2166<T> interfaceC2166, p105.InterfaceC2205<T> interfaceC2205, p105.C2181 c2181, p083.C1735<T> c1735, p105.InterfaceC2207 interfaceC2207, boolean z) {
        this.f8399 = interfaceC2166;
        this.f8396 = interfaceC2205;
        this.f8397 = c2181;
        this.f8401 = c1735;
        this.f8402 = interfaceC2207;
        this.f8400 = z;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    private p105.AbstractC2162<T> m6875() {
        p105.AbstractC2162<T> abstractC2162 = this.f8395;
        if (abstractC2162 != null) {
            return abstractC2162;
        }
        p105.AbstractC2162<T> abstractC2162M7908 = this.f8397.m7908(this.f8402, this.f8401);
        this.f8395 = abstractC2162M7908;
        return abstractC2162M7908;
    }

    @Override // p105.AbstractC2162
    /* JADX INFO: renamed from: ᡋ */
    public T mo4962(p054.C1325 c1325) {
        if (this.f8396 == null) {
            return m6875().mo4962(c1325);
        }
        p105.AbstractC2201 abstractC2201M6222 = p059.C1368.m6222(c1325);
        if (this.f8400 && abstractC2201M6222.m7947()) {
            return null;
        }
        return this.f8396.m7948(abstractC2201M6222, this.f8401.m7083(), this.f8398);
    }

    @Override // p105.AbstractC2162
    /* JADX INFO: renamed from: 㷘 */
    public void mo4964(p054.C1324 c1324, T t) throws java.io.IOException {
        p105.InterfaceC2166<T> interfaceC2166 = this.f8399;
        if (interfaceC2166 == null) {
            m6875().mo4964(c1324, t);
        } else if (this.f8400 && t == null) {
            c1324.mo6068();
        } else {
            p059.C1368.m6220(interfaceC2166.m7891(t, this.f8401.m7083(), this.f8398), c1324);
        }
    }

    @Override // p075.AbstractC1662
    /* JADX INFO: renamed from: 䊌 */
    public p105.AbstractC2162<T> mo6869() {
        return this.f8399 != null ? this : m6875();
    }
}
