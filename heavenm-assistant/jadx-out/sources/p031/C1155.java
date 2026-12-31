package p031;

/* JADX INFO: renamed from: ᐫ.䅮, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1155 extends p042.AbstractC1210 {

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p031.AbstractC1141 f5002;

    public C1155(p031.AbstractC1141 abstractC1141) {
        super(p145.AbstractC2783.m9870(), abstractC1141.mo5343());
        this.f5002 = abstractC1141;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ϖ */
    public long mo5351(long j, int i) {
        p042.C1221.m5753(this, i, this.f5002.mo5344(), this.f5002.mo5350());
        return this.f5002.mo5428(j, i);
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ฝ */
    public boolean mo5353() {
        return false;
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ᔫ */
    public p145.AbstractC2765 mo5326() {
        return null;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ᡋ */
    public int mo5327(long j) {
        return this.f5002.m5411(j);
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: Ṝ */
    public long mo5328(long j) {
        return this.f5002.m5417(mo5327(j));
    }

    @Override // p042.AbstractC1210, p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: Ⲩ */
    public long mo5352(long j, int i) {
        return i == 0 ? j : mo5351(j, p042.C1221.m5749(mo5327(j), i));
    }

    @Override // p042.AbstractC1210
    /* JADX INFO: renamed from: 㙼 */
    public long mo5354(long j, long j2) {
        return mo5352(j, p042.C1221.m5751(j2));
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 㧷 */
    public long mo5330(long j) {
        return j - mo5328(j);
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 㬸 */
    public long mo5331(long j) {
        int iMo5327 = mo5327(j);
        return j != this.f5002.m5417(iMo5327) ? this.f5002.m5417(iMo5327 + 1) : j;
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public long mo5457(long j, int i) {
        p042.C1221.m5753(this, i, this.f5002.mo5344() - 1, this.f5002.mo5350() + 1);
        return this.f5002.mo5428(j, i);
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 㿊 */
    public int mo5333() {
        return this.f5002.mo5350();
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 䅗 */
    public boolean mo5355(long j) {
        return this.f5002.mo5348(mo5327(j));
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 䅮 */
    public p145.AbstractC2765 mo5356() {
        return this.f5002.mo5362();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 䆛 */
    public int mo5334() {
        return this.f5002.mo5344();
    }
}
