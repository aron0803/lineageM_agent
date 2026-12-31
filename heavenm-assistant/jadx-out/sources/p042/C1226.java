package p042;

/* JADX INFO: renamed from: ᕎ.䅮, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1226 extends p042.AbstractC1223 {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final int f5184;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final int f5185;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final int f5186;

    public C1226(p145.AbstractC2774 abstractC2774, int i) {
        this(abstractC2774, abstractC2774 == null ? null : abstractC2774.mo5724(), i, Integer.MIN_VALUE, Integer.MAX_VALUE);
    }

    @Override // p042.AbstractC1223, p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ϖ */
    public long mo5351(long j, int i) {
        p042.C1221.m5753(this, i, this.f5186, this.f5184);
        return super.mo5351(j, i - this.f5185);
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
        return super.mo5327(j) + this.f5185;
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
        long jMo5352 = super.mo5352(j, i);
        p042.C1221.m5753(this, mo5327(jMo5352), this.f5186, this.f5184);
        return jMo5352;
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
        return this.f5184;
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
        return this.f5186;
    }

    public C1226(p145.AbstractC2774 abstractC2774, p145.AbstractC2783 abstractC2783, int i) {
        this(abstractC2774, abstractC2783, i, Integer.MIN_VALUE, Integer.MAX_VALUE);
    }

    public C1226(p145.AbstractC2774 abstractC2774, p145.AbstractC2783 abstractC2783, int i, int i2, int i3) {
        super(abstractC2774, abstractC2783);
        if (i != 0) {
            this.f5185 = i;
            if (i2 < abstractC2774.mo5334() + i) {
                this.f5186 = abstractC2774.mo5334() + i;
            } else {
                this.f5186 = i2;
            }
            if (i3 > abstractC2774.mo5333() + i) {
                this.f5184 = abstractC2774.mo5333() + i;
                return;
            } else {
                this.f5184 = i3;
                return;
            }
        }
        throw new java.lang.IllegalArgumentException("The offset cannot be zero");
    }
}
