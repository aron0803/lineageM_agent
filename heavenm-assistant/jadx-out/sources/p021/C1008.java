package p021;

/* JADX INFO: renamed from: ཝ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1008 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.os.Handler f4588;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p021.C1004.C1006 f4589;

    /* JADX INFO: renamed from: ཝ.Ⲩ$ᡋ, reason: contains not printable characters */
    public class RunnableC1009 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ p021.C1004.C1006 f4590;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ int f4591;

        public RunnableC1009(p021.C1004.C1006 c1006, int i) {
            this.f4590 = c1006;
            this.f4591 = i;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f4590.mo4935(this.f4591);
        }
    }

    /* JADX INFO: renamed from: ཝ.Ⲩ$Ⲩ, reason: contains not printable characters */
    public class RunnableC1010 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ p021.C1004.C1006 f4593;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ android.graphics.Typeface f4594;

        public RunnableC1010(p021.C1004.C1006 c1006, android.graphics.Typeface typeface) {
            this.f4593 = c1006;
            this.f4594 = typeface;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f4593.mo4934(this.f4594);
        }
    }

    public C1008(p021.C1004.C1006 c1006, android.os.Handler handler) {
        this.f4589 = c1006;
        this.f4588 = handler;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m4939(p021.C1017.C1022 c1022) {
        if (c1022.m4961()) {
            m4940(c1022.f4626);
        } else {
            m4941(c1022.f4625);
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final void m4940(android.graphics.Typeface typeface) {
        this.f4588.post(new p021.C1008.RunnableC1010(this.f4589, typeface));
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m4941(int i) {
        this.f4588.post(new p021.C1008.RunnableC1009(this.f4589, i));
    }
}
