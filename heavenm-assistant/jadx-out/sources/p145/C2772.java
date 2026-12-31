package p145;

/* JADX INFO: renamed from: 䊋.ᠰ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2772 extends p108.AbstractC2220 implements p145.InterfaceC2786, java.io.Serializable {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final p145.C2772 f11839 = new p145.C2772(0, 0, 0, 0);

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final java.util.Set<p145.AbstractC2770> f11840;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final long f11841;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p145.AbstractC2778 f11842;

    static {
        java.util.HashSet hashSet = new java.util.HashSet();
        f11840 = hashSet;
        hashSet.add(p145.AbstractC2770.m9810());
        hashSet.add(p145.AbstractC2770.m9818());
        hashSet.add(p145.AbstractC2770.m9811());
        hashSet.add(p145.AbstractC2770.m9817());
    }

    public C2772(long j, p145.AbstractC2778 abstractC2778) {
        p145.AbstractC2778 abstractC2778M9836 = p145.C2775.m9836(abstractC2778);
        long jM9859 = abstractC2778M9836.mo5349().m9859(p145.AbstractC2779.f11846, j);
        p145.AbstractC2778 abstractC2778Mo5347 = abstractC2778M9836.mo5347();
        this.f11841 = abstractC2778Mo5347.mo5381().mo5327(jM9859);
        this.f11842 = abstractC2778Mo5347;
    }

    @Override // p108.AbstractC2217
    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof p145.C2772) {
            p145.C2772 c2772 = (p145.C2772) obj;
            if (this.f11842.equals(c2772.f11842)) {
                return this.f11841 == c2772.f11841;
            }
        }
        return super.equals(obj);
    }

    @Override // p145.InterfaceC2786
    public p145.AbstractC2778 getChronology() {
        return this.f11842;
    }

    @Override // p108.AbstractC2217
    public int hashCode() {
        return ((((((((((((((3611 + this.f11842.mo5370().mo5327(this.f11841)) * 23) + this.f11842.mo5370().mo5724().hashCode()) * 23) + this.f11842.mo5375().mo5327(this.f11841)) * 23) + this.f11842.mo5375().mo5724().hashCode()) * 23) + this.f11842.mo5396().mo5327(this.f11841)) * 23) + this.f11842.mo5396().mo5724().hashCode()) * 23) + this.f11842.mo5385().mo5327(this.f11841)) * 23) + this.f11842.mo5385().mo5724().hashCode() + getChronology().hashCode();
    }

    @Override // p145.InterfaceC2786
    public int size() {
        return 4;
    }

    @org.joda.convert.ToString
    public java.lang.String toString() {
        return p111.C2271.m8170().m8079(this);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public long m9824() {
        return this.f11841;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean m9825(p145.AbstractC2770 abstractC2770) {
        if (abstractC2770 == null) {
            return false;
        }
        p145.AbstractC2765 abstractC2765Mo9822 = abstractC2770.mo9822(getChronology());
        if (f11840.contains(abstractC2770) || abstractC2765Mo9822.mo5444() < getChronology().mo5362().mo5444()) {
            return abstractC2765Mo9822.mo5729();
        }
        return false;
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: ᡋ, reason: merged with bridge method [inline-methods] */
    public int compareTo(p145.InterfaceC2786 interfaceC2786) {
        if (this == interfaceC2786) {
            return 0;
        }
        if (interfaceC2786 instanceof p145.C2772) {
            p145.C2772 c2772 = (p145.C2772) interfaceC2786;
            if (this.f11842.equals(c2772.f11842)) {
                long j = this.f11841;
                long j2 = c2772.f11841;
                if (j < j2) {
                    return -1;
                }
                return j == j2 ? 0 : 1;
            }
        }
        return super.compareTo(interfaceC2786);
    }

    @Override // p145.InterfaceC2786
    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public int mo9826(int i) {
        if (i == 0) {
            return getChronology().mo5370().mo5327(m9824());
        }
        if (i == 1) {
            return getChronology().mo5375().mo5327(m9824());
        }
        if (i == 2) {
            return getChronology().mo5396().mo5327(m9824());
        }
        if (i == 3) {
            return getChronology().mo5385().mo5327(m9824());
        }
        throw new java.lang.IndexOutOfBoundsException("Invalid index: " + i);
    }

    @Override // p145.InterfaceC2786
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean mo9827(p145.AbstractC2783 abstractC2783) {
        if (abstractC2783 == null || !m9825(abstractC2783.mo9892())) {
            return false;
        }
        p145.AbstractC2770 abstractC2770Mo9894 = abstractC2783.mo9894();
        return m9825(abstractC2770Mo9894) || abstractC2770Mo9894 == p145.AbstractC2770.m9813();
    }

    @Override // p145.InterfaceC2786
    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public int mo9828(p145.AbstractC2783 abstractC2783) {
        if (abstractC2783 == null) {
            throw new java.lang.IllegalArgumentException("The DateTimeFieldType must not be null");
        }
        if (mo9827(abstractC2783)) {
            return abstractC2783.mo9893(getChronology()).mo5327(m9824());
        }
        throw new java.lang.IllegalArgumentException("Field '" + abstractC2783 + "' is not supported");
    }

    @Override // p108.AbstractC2217
    /* JADX INFO: renamed from: 䊌 */
    public p145.AbstractC2774 mo7959(int i, p145.AbstractC2778 abstractC2778) {
        if (i == 0) {
            return abstractC2778.mo5370();
        }
        if (i == 1) {
            return abstractC2778.mo5375();
        }
        if (i == 2) {
            return abstractC2778.mo5396();
        }
        if (i == 3) {
            return abstractC2778.mo5385();
        }
        throw new java.lang.IndexOutOfBoundsException("Invalid index: " + i);
    }

    public C2772(int i, int i2) {
        this(i, i2, 0, 0, p031.C1154.m5454());
    }

    public C2772(int i, int i2, int i3, int i4) {
        this(i, i2, i3, i4, p031.C1154.m5454());
    }

    public C2772(int i, int i2, int i3, int i4, p145.AbstractC2778 abstractC2778) {
        p145.AbstractC2778 abstractC2778Mo5347 = p145.C2775.m9836(abstractC2778).mo5347();
        long jMo5388 = abstractC2778Mo5347.mo5388(0L, i, i2, i3, i4);
        this.f11842 = abstractC2778Mo5347;
        this.f11841 = jMo5388;
    }
}
