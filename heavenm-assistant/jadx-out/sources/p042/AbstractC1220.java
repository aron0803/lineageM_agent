package p042;

/* JADX INFO: renamed from: ᕎ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC1220 implements java.io.Serializable {
    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof p042.AbstractC1220)) {
            return false;
        }
        p042.AbstractC1220 abstractC1220 = (p042.AbstractC1220) obj;
        return m5743() == abstractC1220.m5743() && m5742().equals(abstractC1220.m5742()) && p042.C1221.m5752(mo5746(), abstractC1220.mo5746());
    }

    public int hashCode() {
        return (m5743() * 17) + m5742().hashCode() + mo5746().hashCode();
    }

    public java.lang.String toString() {
        return "Property[" + m5745() + "]";
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int m5738() {
        return mo5748().mo5333();
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public abstract long mo5739();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.String m5740(java.util.Locale locale) {
        return mo5748().mo5450(mo5739(), locale);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.lang.String m5741(java.util.Locale locale) {
        return mo5748().mo5449(mo5739(), locale);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p145.AbstractC2783 m5742() {
        return mo5748().mo5724();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int m5743() {
        return mo5748().mo5327(mo5739());
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int m5744(java.util.Locale locale) {
        return mo5748().mo5360(locale);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public java.lang.String m5745() {
        return mo5748().mo5725();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public abstract p145.AbstractC2778 mo5746();

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public int m5747() {
        return mo5748().mo5334();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public abstract p145.AbstractC2774 mo5748();
}
