package p031;

/* JADX INFO: renamed from: ᐫ.ᔫ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1137 extends p042.AbstractC1223 {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p031.AbstractC1141 f4884;

    public C1137(p145.AbstractC2774 abstractC2774, p031.AbstractC1141 abstractC1141) {
        super(abstractC2774, p145.AbstractC2783.m9890());
        this.f4884 = abstractC1141;
    }

    @Override // p042.AbstractC1223, p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ϖ */
    public long mo5351(long j, int i) {
        p042.C1221.m5753(this, i, 1, mo5333());
        if (this.f4884.m5411(j) <= 0) {
            i = 1 - i;
        }
        return super.mo5351(j, i);
    }

    @Override // p042.AbstractC1223, p145.AbstractC2774
    /* JADX INFO: renamed from: ᔫ */
    public p145.AbstractC2765 mo5326() {
        return this.f4884.mo5394();
    }

    @Override // p042.AbstractC1223, p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ᡋ */
    public int mo5327(long j) {
        int iMo5327 = m5756().mo5327(j);
        return iMo5327 <= 0 ? 1 - iMo5327 : iMo5327;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: Ṝ */
    public long mo5328(long j) {
        return m5756().mo5328(j);
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: Ⲩ */
    public long mo5352(long j, int i) {
        return m5756().mo5352(j, i);
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 㧷 */
    public long mo5330(long j) {
        return m5756().mo5330(j);
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 㬸 */
    public long mo5331(long j) {
        return m5756().mo5331(j);
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 㿊 */
    public int mo5333() {
        return m5756().mo5333();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 䆛 */
    public int mo5334() {
        return 1;
    }
}
