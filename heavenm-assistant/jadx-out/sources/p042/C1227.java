package p042;

/* JADX INFO: renamed from: ᕎ.䆛, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1227 extends p042.AbstractC1218 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final long f5187;

    public C1227(p145.AbstractC2770 abstractC2770, long j) {
        super(abstractC2770);
        this.f5187 = j;
    }

    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof p042.C1227) {
            p042.C1227 c1227 = (p042.C1227) obj;
            if (mo5730() == c1227.mo5730() && this.f5187 == c1227.f5187) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        long j = this.f5187;
        return ((int) (j ^ (j >>> 32))) + mo5730().hashCode();
    }

    @Override // p145.AbstractC2765
    /* JADX INFO: renamed from: Խ */
    public final boolean mo5441() {
        return true;
    }

    @Override // p145.AbstractC2765
    /* JADX INFO: renamed from: ᡋ */
    public long mo5443(long j, int i) {
        return p042.C1221.m5750(j, ((long) i) * this.f5187);
    }

    @Override // p145.AbstractC2765
    /* JADX INFO: renamed from: 㫗 */
    public final long mo5444() {
        return this.f5187;
    }

    @Override // p145.AbstractC2765
    /* JADX INFO: renamed from: 䊌 */
    public long mo5446(long j, long j2) {
        return p042.C1221.m5750(j, p042.C1221.m5755(j2, this.f5187));
    }
}
