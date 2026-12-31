package p042;

/* JADX INFO: renamed from: ᕎ.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1222 extends p042.AbstractC1224 {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final p145.AbstractC2765 f5177;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final int f5178;

    public C1222(p145.AbstractC2783 abstractC2783, p145.AbstractC2765 abstractC2765, p145.AbstractC2765 abstractC2766) {
        super(abstractC2783, abstractC2765);
        if (!abstractC2766.mo5441()) {
            throw new java.lang.IllegalArgumentException("Range duration field must be precise");
        }
        int iMo5444 = (int) (abstractC2766.mo5444() / m5757());
        this.f5178 = iMo5444;
        if (iMo5444 < 2) {
            throw new java.lang.IllegalArgumentException("The effective range must be at least 2");
        }
        this.f5177 = abstractC2766;
    }

    @Override // p042.AbstractC1224, p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ϖ */
    public long mo5351(long j, int i) {
        p042.C1221.m5753(this, i, mo5334(), mo5333());
        return j + (((long) (i - mo5327(j))) * this.f5180);
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ᔫ */
    public p145.AbstractC2765 mo5326() {
        return this.f5177;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ᡋ */
    public int mo5327(long j) {
        return j >= 0 ? (int) ((j / m5757()) % ((long) this.f5178)) : (this.f5178 - 1) + ((int) (((j + 1) / m5757()) % ((long) this.f5178)));
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 㿊 */
    public int mo5333() {
        return this.f5178 - 1;
    }
}
