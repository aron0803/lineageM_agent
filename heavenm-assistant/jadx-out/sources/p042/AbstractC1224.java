package p042;

/* JADX INFO: renamed from: ᕎ.㿊, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC1224 extends p042.AbstractC1217 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final long f5180;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p145.AbstractC2765 f5181;

    public AbstractC1224(p145.AbstractC2783 abstractC2783, p145.AbstractC2765 abstractC2765) {
        super(abstractC2783);
        if (!abstractC2765.mo5441()) {
            throw new java.lang.IllegalArgumentException("Unit duration field must be precise");
        }
        long jMo5444 = abstractC2765.mo5444();
        this.f5180 = jMo5444;
        if (jMo5444 < 1) {
            throw new java.lang.IllegalArgumentException("The unit milliseconds must be at least 1");
        }
        this.f5181 = abstractC2765;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ϖ */
    public long mo5351(long j, int i) {
        p042.C1221.m5753(this, i, mo5334(), mo5329(j, i));
        return j + (((long) (i - mo5327(j))) * this.f5180);
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ฝ */
    public boolean mo5353() {
        return false;
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public final long m5757() {
        return this.f5180;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ᜩ */
    public p145.AbstractC2765 mo5447() {
        return this.f5181;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: Ṝ */
    public long mo5328(long j) {
        long j2;
        if (j >= 0) {
            j2 = j % this.f5180;
        } else {
            long j3 = j + 1;
            j2 = this.f5180;
            j = j3 - (j3 % j2);
        }
        return j - j2;
    }

    /* JADX INFO: renamed from: 㙼 */
    public int mo5329(long j, int i) {
        return mo5332(j);
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 㧷 */
    public long mo5330(long j) {
        if (j >= 0) {
            return j % this.f5180;
        }
        long j2 = this.f5180;
        return (((j + 1) % j2) + j2) - 1;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 㬸 */
    public long mo5331(long j) {
        if (j <= 0) {
            return j - (j % this.f5180);
        }
        long j2 = j - 1;
        long j3 = this.f5180;
        return (j2 - (j2 % j3)) + j3;
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 䆛 */
    public int mo5334() {
        return 0;
    }
}
