package p042;

/* JADX INFO: renamed from: ᕎ.ᠰ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1216 extends p042.AbstractC1223 {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final p145.AbstractC2765 f5167;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final int f5168;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p145.AbstractC2765 f5169;

    public C1216(p145.AbstractC2774 abstractC2774, p145.AbstractC2765 abstractC2765, p145.AbstractC2783 abstractC2783, int i) {
        super(abstractC2774, abstractC2783);
        if (i < 2) {
            throw new java.lang.IllegalArgumentException("The divisor must be at least 2");
        }
        this.f5167 = abstractC2765;
        this.f5169 = abstractC2774.mo5447();
        this.f5168 = i;
    }

    @Override // p042.AbstractC1223, p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ϖ */
    public long mo5351(long j, int i) {
        p042.C1221.m5753(this, i, 0, this.f5168 - 1);
        return m5756().mo5351(j, (m5732(m5756().mo5327(j)) * this.f5168) + i);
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

    @Override // p042.AbstractC1223, p145.AbstractC2774
    /* JADX INFO: renamed from: ᔫ */
    public p145.AbstractC2765 mo5326() {
        return this.f5167;
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public final int m5732(int i) {
        return i >= 0 ? i / this.f5168 : ((i + 1) / this.f5168) - 1;
    }

    @Override // p042.AbstractC1223, p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ᜩ */
    public p145.AbstractC2765 mo5447() {
        return this.f5169;
    }

    @Override // p042.AbstractC1223, p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ᡋ */
    public int mo5327(long j) {
        int iMo5327 = m5756().mo5327(j);
        if (iMo5327 >= 0) {
            return iMo5327 % this.f5168;
        }
        int i = this.f5168;
        return (i - 1) + ((iMo5327 + 1) % i);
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
        return this.f5168 - 1;
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 䆛 */
    public int mo5334() {
        return 0;
    }

    public C1216(p042.C1219 c1219) {
        this(c1219, c1219.mo5724());
    }

    public C1216(p042.C1219 c1219, p145.AbstractC2783 abstractC2783) {
        this(c1219, c1219.m5756().mo5447(), abstractC2783);
    }

    public C1216(p042.C1219 c1219, p145.AbstractC2765 abstractC2765, p145.AbstractC2783 abstractC2783) {
        super(c1219.m5756(), abstractC2783);
        this.f5168 = c1219.f5175;
        this.f5169 = abstractC2765;
        this.f5167 = c1219.f5176;
    }
}
