package p145;

/* JADX INFO: renamed from: 䊋.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2773 extends p108.AbstractC2219 implements p145.InterfaceC2766, java.io.Serializable {
    public C2773() {
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public static p145.C2773 m9829(p145.AbstractC2779 abstractC2779) {
        if (abstractC2779 != null) {
            return new p145.C2773(abstractC2779);
        }
        throw new java.lang.NullPointerException("Zone must not be null");
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public p145.C2772 m9830() {
        return new p145.C2772(mo7964(), getChronology());
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public p145.C2773 m9831(long j) {
        return j == mo7964() ? this : new p145.C2773(j, getChronology());
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public p145.C2773 m9832() {
        return m9831(m7954().m9864(mo7964(), false));
    }

    public C2773(p145.AbstractC2779 abstractC2779) {
        super(abstractC2779);
    }

    public C2773(long j, p145.AbstractC2778 abstractC2778) {
        super(j, abstractC2778);
    }
}
