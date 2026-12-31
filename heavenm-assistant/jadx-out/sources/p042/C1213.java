package p042;

/* JADX INFO: renamed from: ᕎ.ฝ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1213 extends p042.AbstractC1223 {
    public C1213(p145.AbstractC2774 abstractC2774, p145.AbstractC2783 abstractC2783) {
        super(abstractC2774, abstractC2783);
        if (abstractC2774.mo5334() != 0) {
            throw new java.lang.IllegalArgumentException("Wrapped field's minumum value must be zero");
        }
    }

    @Override // p042.AbstractC1223, p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ϖ */
    public long mo5351(long j, int i) {
        int iMo5333 = mo5333();
        p042.C1221.m5753(this, i, 1, iMo5333);
        if (i == iMo5333) {
            i = 0;
        }
        return m5756().mo5351(j, i);
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: խ */
    public long mo5451(long j) {
        return m5756().mo5451(j);
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ᐂ */
    public long mo5452(long j) {
        return m5756().mo5452(j);
    }

    @Override // p042.AbstractC1223, p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ᡋ */
    public int mo5327(long j) {
        int iMo5327 = m5756().mo5327(j);
        return iMo5327 == 0 ? mo5333() : iMo5327;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: Ṝ */
    public long mo5328(long j) {
        return m5756().mo5328(j);
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ⲏ */
    public long mo5453(long j) {
        return m5756().mo5453(j);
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
        return m5756().mo5333() + 1;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 䅗 */
    public boolean mo5355(long j) {
        return m5756().mo5355(j);
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 䅮 */
    public p145.AbstractC2765 mo5356() {
        return m5756().mo5356();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 䆛 */
    public int mo5334() {
        return 1;
    }
}
