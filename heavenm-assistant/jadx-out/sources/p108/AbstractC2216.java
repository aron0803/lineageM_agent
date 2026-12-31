package p108;

/* JADX INFO: renamed from: 㡘.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC2216 implements p145.InterfaceC2766 {
    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof p145.InterfaceC2766)) {
            return false;
        }
        p145.InterfaceC2766 interfaceC2766 = (p145.InterfaceC2766) obj;
        return mo7964() == interfaceC2766.mo7964() && p042.C1221.m5752(getChronology(), interfaceC2766.getChronology());
    }

    public int hashCode() {
        return ((int) (mo7964() ^ (mo7964() >>> 32))) + getChronology().hashCode();
    }

    @org.joda.convert.ToString
    public java.lang.String toString() {
        return p111.C2271.m8166().m8087(this);
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public int compareTo(p145.InterfaceC2766 interfaceC2766) {
        if (this == interfaceC2766) {
            return 0;
        }
        long jMo7964 = interfaceC2766.mo7964();
        long jMo7965 = mo7964();
        if (jMo7965 == jMo7964) {
            return 0;
        }
        return jMo7965 < jMo7964 ? -1 : 1;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public p145.AbstractC2779 m7954() {
        return getChronology().mo5349();
    }
}
