package p108;

/* JADX INFO: renamed from: 㡘.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC2219 extends p108.AbstractC2218 implements p145.InterfaceC2766, java.io.Serializable {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public volatile long f10369;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public volatile p145.AbstractC2778 f10370;

    public AbstractC2219() {
        this(p145.C2775.m9835(), p031.C1154.m5455());
    }

    @Override // p145.InterfaceC2766
    public p145.AbstractC2778 getChronology() {
        return this.f10370;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public void mo7963(long j) {
        this.f10369 = m7967(j, this.f10370);
    }

    @Override // p145.InterfaceC2766
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public long mo7964() {
        return this.f10369;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public p145.AbstractC2778 m7965(p145.AbstractC2778 abstractC2778) {
        return p145.C2775.m9836(abstractC2778);
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final void m7966() {
        if (this.f10369 == Long.MIN_VALUE || this.f10369 == Long.MAX_VALUE) {
            this.f10370 = this.f10370.mo5347();
        }
    }

    public AbstractC2219(p145.AbstractC2779 abstractC2779) {
        this(p145.C2775.m9835(), p031.C1154.m5456(abstractC2779));
    }

    public AbstractC2219(long j, p145.AbstractC2779 abstractC2779) {
        this(j, p031.C1154.m5456(abstractC2779));
    }

    public AbstractC2219(long j, p145.AbstractC2778 abstractC2778) {
        this.f10370 = m7965(abstractC2778);
        this.f10369 = m7967(j, this.f10370);
        m7966();
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public long m7967(long j, p145.AbstractC2778 abstractC2778) {
        return j;
    }
}
