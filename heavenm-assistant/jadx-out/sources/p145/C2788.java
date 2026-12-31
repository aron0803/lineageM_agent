package p145;

/* JADX INFO: renamed from: 䊋.䆛, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2788 extends p108.AbstractC2220 implements p145.InterfaceC2786, java.io.Serializable {

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final java.util.Set<p145.AbstractC2770> f11890;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final long f11891;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p145.AbstractC2778 f11892;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public transient int f11893;

    static {
        java.util.HashSet hashSet = new java.util.HashSet();
        f11890 = hashSet;
        hashSet.add(p145.AbstractC2770.m9813());
        hashSet.add(p145.AbstractC2770.m9819());
        hashSet.add(p145.AbstractC2770.m9820());
        hashSet.add(p145.AbstractC2770.m9821());
        hashSet.add(p145.AbstractC2770.m9812());
        hashSet.add(p145.AbstractC2770.m9816());
        hashSet.add(p145.AbstractC2770.m9814());
    }

    public C2788() {
        this(p145.C2775.m9835(), p031.C1154.m5455());
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static p145.C2788 m9899() {
        return new p145.C2788();
    }

    @Override // p108.AbstractC2217
    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof p145.C2788) {
            p145.C2788 c2788 = (p145.C2788) obj;
            if (this.f11892.equals(c2788.f11892)) {
                return this.f11891 == c2788.f11891;
            }
        }
        return super.equals(obj);
    }

    @Override // p145.InterfaceC2786
    public p145.AbstractC2778 getChronology() {
        return this.f11892;
    }

    @Override // p108.AbstractC2217
    public int hashCode() {
        int i = this.f11893;
        if (i != 0) {
            return i;
        }
        int iHashCode = super.hashCode();
        this.f11893 = iHashCode;
        return iHashCode;
    }

    @Override // p145.InterfaceC2786
    public int size() {
        return 3;
    }

    @org.joda.convert.ToString
    public java.lang.String toString() {
        return p111.C2271.m8169().m8079(this);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public long m9900() {
        return this.f11891;
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: ᡋ */
    public int compareTo(p145.InterfaceC2786 interfaceC2786) {
        if (this == interfaceC2786) {
            return 0;
        }
        if (interfaceC2786 instanceof p145.C2788) {
            p145.C2788 c2788 = (p145.C2788) interfaceC2786;
            if (this.f11892.equals(c2788.f11892)) {
                long j = this.f11891;
                long j2 = c2788.f11891;
                if (j < j2) {
                    return -1;
                }
                return j == j2 ? 0 : 1;
            }
        }
        return super.compareTo(interfaceC2786);
    }

    @Override // p145.InterfaceC2786
    /* JADX INFO: renamed from: ⲏ */
    public int mo9826(int i) {
        if (i == 0) {
            return getChronology().mo5367().mo5327(m9900());
        }
        if (i == 1) {
            return getChronology().mo5368().mo5327(m9900());
        }
        if (i == 2) {
            return getChronology().mo5397().mo5327(m9900());
        }
        throw new java.lang.IndexOutOfBoundsException("Invalid index: " + i);
    }

    @Override // p145.InterfaceC2786
    /* JADX INFO: renamed from: 㷘 */
    public boolean mo9827(p145.AbstractC2783 abstractC2783) {
        if (abstractC2783 == null) {
            return false;
        }
        p145.AbstractC2770 abstractC2770Mo9892 = abstractC2783.mo9892();
        if (f11890.contains(abstractC2770Mo9892) || abstractC2770Mo9892.mo9822(getChronology()).mo5444() >= getChronology().mo5362().mo5444()) {
            return abstractC2783.mo9893(getChronology()).mo5726();
        }
        return false;
    }

    @Override // p145.InterfaceC2786
    /* JADX INFO: renamed from: 㿊 */
    public int mo9828(p145.AbstractC2783 abstractC2783) {
        if (abstractC2783 == null) {
            throw new java.lang.IllegalArgumentException("The DateTimeFieldType must not be null");
        }
        if (mo9827(abstractC2783)) {
            return abstractC2783.mo9893(getChronology()).mo5327(m9900());
        }
        throw new java.lang.IllegalArgumentException("Field '" + abstractC2783 + "' is not supported");
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public p145.C2773 m9901(p145.AbstractC2779 abstractC2779) {
        p145.AbstractC2779 abstractC2779M9833 = p145.C2775.m9833(abstractC2779);
        p145.AbstractC2778 abstractC2778Mo5342 = getChronology().mo5342(abstractC2779M9833);
        return new p145.C2773(abstractC2778Mo5342.mo5397().mo5328(abstractC2779M9833.m9861(m9900() + 21600000, false)), abstractC2778Mo5342).m9832();
    }

    @Override // p108.AbstractC2217
    /* JADX INFO: renamed from: 䊌 */
    public p145.AbstractC2774 mo7959(int i, p145.AbstractC2778 abstractC2778) {
        if (i == 0) {
            return abstractC2778.mo5367();
        }
        if (i == 1) {
            return abstractC2778.mo5368();
        }
        if (i == 2) {
            return abstractC2778.mo5397();
        }
        throw new java.lang.IndexOutOfBoundsException("Invalid index: " + i);
    }

    public C2788(long j, p145.AbstractC2778 abstractC2778) {
        p145.AbstractC2778 abstractC2778M9836 = p145.C2775.m9836(abstractC2778);
        long jM9859 = abstractC2778M9836.mo5349().m9859(p145.AbstractC2779.f11846, j);
        p145.AbstractC2778 abstractC2778Mo5347 = abstractC2778M9836.mo5347();
        this.f11891 = abstractC2778Mo5347.mo5397().mo5328(jM9859);
        this.f11892 = abstractC2778Mo5347;
    }
}
