package p031;

/* JADX INFO: renamed from: ᐫ.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1157 extends p042.AbstractC1224 {

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p031.AbstractC1141 f5019;

    public C1157(p031.AbstractC1141 abstractC1141, p145.AbstractC2765 abstractC2765) {
        super(p145.AbstractC2783.m9879(), abstractC2765);
        this.f5019 = abstractC1141;
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ᔫ */
    public p145.AbstractC2765 mo5326() {
        return this.f5019.mo5376();
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ᡋ */
    public int mo5327(long j) {
        return this.f5019.m5406(j);
    }

    @Override // p042.AbstractC1224
    /* JADX INFO: renamed from: 㙼 */
    public int mo5329(long j, int i) {
        int iM5401 = this.f5019.m5401() - 1;
        return (i > iM5401 || i < 1) ? mo5332(j) : iM5401;
    }

    @Override // p042.AbstractC1217
    /* JADX INFO: renamed from: 㳪 */
    public int mo5332(long j) {
        return this.f5019.m5423(this.f5019.m5411(j));
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 㿊 */
    public int mo5333() {
        return this.f5019.m5401();
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 䅗 */
    public boolean mo5355(long j) {
        return this.f5019.mo5421(j);
    }

    @Override // p042.AbstractC1224, p145.AbstractC2774
    /* JADX INFO: renamed from: 䆛 */
    public int mo5334() {
        return 1;
    }
}
