package p042;

/* JADX INFO: renamed from: ᕎ.ᔫ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1214 extends p042.C1228 {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final int f5165;

    public C1214(p145.AbstractC2765 abstractC2765, p145.AbstractC2770 abstractC2770, int i) {
        super(abstractC2765, abstractC2770);
        if (i == 0 || i == 1) {
            throw new java.lang.IllegalArgumentException("The scalar must not be 0 or 1");
        }
        this.f5165 = i;
    }

    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof p042.C1214) {
            p042.C1214 c1214 = (p042.C1214) obj;
            if (m5762().equals(c1214.m5762()) && mo5730() == c1214.mo5730() && this.f5165 == c1214.f5165) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        long j = this.f5165;
        return ((int) (j ^ (j >>> 32))) + mo5730().hashCode() + m5762().hashCode();
    }

    @Override // p145.AbstractC2765
    /* JADX INFO: renamed from: ᡋ */
    public long mo5443(long j, int i) {
        return m5762().mo5446(j, ((long) i) * ((long) this.f5165));
    }

    @Override // p145.AbstractC2765
    /* JADX INFO: renamed from: 㫗 */
    public long mo5444() {
        return m5762().mo5444() * ((long) this.f5165);
    }

    @Override // p145.AbstractC2765
    /* JADX INFO: renamed from: 䊌 */
    public long mo5446(long j, long j2) {
        return m5762().mo5446(j, p042.C1221.m5754(j2, this.f5165));
    }
}
