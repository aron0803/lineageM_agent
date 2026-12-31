package p030;

/* JADX INFO: renamed from: ᐔ.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1124 extends p030.AbstractC1126 {

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public java.lang.Runnable f4855;

    public C1124() {
        m5305(p030.AbstractC1126.f4858);
    }

    @Override // p005.AbstractC0836.AbstractC0838
    /* JADX INFO: renamed from: ⰼ */
    public p005.AbstractC0836.AbstractC0841 mo4369() {
        this.f4855 = new java.lang.Runnable() { // from class: ᐔ.ⱍ
            @Override // java.lang.Runnable
            public final void run() {
                this.f4850.m5303();
            }
        };
        p030.C1114 c1114 = new p030.C1114();
        this.f4864 = c1114;
        this.f4863 = null;
        m5303();
        return c1114.m5284();
    }

    @Override // p030.AbstractC1126, p005.AbstractC0836.InterfaceC0839
    /* JADX INFO: renamed from: Ⲩ */
    public void mo4371() {
        java.lang.Runnable runnable = this.f4855;
        if (runnable == null) {
            super.mo4371();
        } else {
            this.f4855 = null;
            runnable.run();
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final void m5303() {
        try {
            try {
                p030.C1133.m5323().m5316(this);
            } catch (java.io.IOException unused) {
            }
        } catch (p005.C0844 unused2) {
            super.mo4371();
        }
    }
}
