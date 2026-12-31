package p042;

/* JADX INFO: renamed from: ᕎ.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1219 extends p042.AbstractC1223 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final int f5172;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final p145.AbstractC2765 f5173;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final int f5174;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final int f5175;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p145.AbstractC2765 f5176;

    public C1219(p145.AbstractC2774 abstractC2774, p145.AbstractC2783 abstractC2783, int i) {
        this(abstractC2774, abstractC2774.mo5326(), abstractC2783, i);
    }

    @Override // p042.AbstractC1223, p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ϖ */
    public long mo5351(long j, int i) {
        p042.C1221.m5753(this, i, this.f5174, this.f5172);
        return m5756().mo5351(j, (i * this.f5175) + m5737(m5756().mo5327(j)));
    }

    @Override // p042.AbstractC1223, p145.AbstractC2774
    /* JADX INFO: renamed from: ᔫ */
    public p145.AbstractC2765 mo5326() {
        p145.AbstractC2765 abstractC2765 = this.f5173;
        return abstractC2765 != null ? abstractC2765 : super.mo5326();
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public final int m5737(int i) {
        if (i >= 0) {
            return i % this.f5175;
        }
        int i2 = this.f5175;
        return (i2 - 1) + ((i + 1) % i2);
    }

    @Override // p042.AbstractC1223, p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ᜩ */
    public p145.AbstractC2765 mo5447() {
        return this.f5176;
    }

    @Override // p042.AbstractC1223, p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ᡋ */
    public int mo5327(long j) {
        int iMo5327 = m5756().mo5327(j);
        return iMo5327 >= 0 ? iMo5327 / this.f5175 : ((iMo5327 + 1) / this.f5175) - 1;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: Ṝ */
    public long mo5328(long j) {
        p145.AbstractC2774 abstractC2774M5756 = m5756();
        return abstractC2774M5756.mo5328(abstractC2774M5756.mo5351(j, mo5327(j) * this.f5175));
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: Ⲩ */
    public long mo5352(long j, int i) {
        return m5756().mo5352(j, i * this.f5175);
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 㧷 */
    public long mo5330(long j) {
        return mo5351(j, mo5327(m5756().mo5330(j)));
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 㿊 */
    public int mo5333() {
        return this.f5172;
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 䆛 */
    public int mo5334() {
        return this.f5174;
    }

    public C1219(p145.AbstractC2774 abstractC2774, p145.AbstractC2765 abstractC2765, p145.AbstractC2783 abstractC2783, int i) {
        super(abstractC2774, abstractC2783);
        if (i < 2) {
            throw new java.lang.IllegalArgumentException("The divisor must be at least 2");
        }
        p145.AbstractC2765 abstractC2765Mo5447 = abstractC2774.mo5447();
        if (abstractC2765Mo5447 == null) {
            this.f5176 = null;
        } else {
            this.f5176 = new p042.C1214(abstractC2765Mo5447, abstractC2783.mo9892(), i);
        }
        this.f5173 = abstractC2765;
        this.f5175 = i;
        int iMo5334 = abstractC2774.mo5334();
        int i2 = iMo5334 >= 0 ? iMo5334 / i : ((iMo5334 + 1) / i) - 1;
        int iMo5333 = abstractC2774.mo5333();
        int i3 = iMo5333 >= 0 ? iMo5333 / i : ((iMo5333 + 1) / i) - 1;
        this.f5174 = i2;
        this.f5172 = i3;
    }
}
