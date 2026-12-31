package p031;

/* JADX INFO: renamed from: ᐫ.㿊, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1153 extends p042.AbstractC1217 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p031.AbstractC1141 f4999;

    public C1153(p031.AbstractC1141 abstractC1141) {
        super(p145.AbstractC2783.m9884());
        this.f4999 = abstractC1141;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ϖ */
    public long mo5351(long j, int i) {
        p042.C1221.m5753(this, i, 0, 1);
        if (mo5327(j) == i) {
            return j;
        }
        return this.f4999.mo5428(j, -this.f4999.m5411(j));
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public long mo5451(long j) {
        return mo5328(j);
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ฝ */
    public boolean mo5353() {
        return false;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public long mo5452(long j) {
        return mo5328(j);
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ᔫ */
    public p145.AbstractC2765 mo5326() {
        return null;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ᜩ */
    public p145.AbstractC2765 mo5447() {
        return p042.C1225.m5758(p145.AbstractC2770.m9814());
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ᡋ */
    public int mo5327(long j) {
        return this.f4999.m5411(j) <= 0 ? 0 : 1;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: Ṝ */
    public long mo5328(long j) {
        if (mo5327(j) == 1) {
            return this.f4999.mo5428(0L, 1);
        }
        return Long.MIN_VALUE;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ⱍ */
    public java.lang.String mo5359(int i, java.util.Locale locale) {
        return p031.C1156.m5458(locale).m5470(i);
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public long mo5453(long j) {
        return mo5328(j);
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 㬸 */
    public long mo5331(long j) {
        if (mo5327(j) == 0) {
            return this.f4999.mo5428(0L, 1);
        }
        return Long.MAX_VALUE;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 㭈 */
    public int mo5360(java.util.Locale locale) {
        return p031.C1156.m5458(locale).m5475();
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 㿊 */
    public int mo5333() {
        return 1;
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 䆛 */
    public int mo5334() {
        return 0;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 䇄 */
    public long mo5429(long j, java.lang.String str, java.util.Locale locale) {
        return mo5351(j, p031.C1156.m5458(locale).m5469(str));
    }
}
