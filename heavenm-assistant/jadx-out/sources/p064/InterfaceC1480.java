package p064;

/* JADX INFO: renamed from: ᶳ.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public interface InterfaceC1480 {

    /* JADX INFO: renamed from: ᶳ.㷘$ᡋ, reason: contains not printable characters */
    public static class C1481 implements android.animation.TypeEvaluator<p064.InterfaceC1480.C1485> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static final android.animation.TypeEvaluator<p064.InterfaceC1480.C1485> f7903 = new p064.InterfaceC1480.C1481();

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final p064.InterfaceC1480.C1485 f7904 = new p064.InterfaceC1480.C1485();

        @Override // android.animation.TypeEvaluator
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public p064.InterfaceC1480.C1485 evaluate(float f, p064.InterfaceC1480.C1485 c1485, p064.InterfaceC1480.C1485 c1486) {
            this.f7904.m6491(p117.C2516.m9043(c1485.f7909, c1486.f7909, f), p117.C2516.m9043(c1485.f7907, c1486.f7907, f), p117.C2516.m9043(c1485.f7908, c1486.f7908, f));
            return this.f7904;
        }
    }

    /* JADX INFO: renamed from: ᶳ.㷘$ⰼ, reason: contains not printable characters */
    public static class C1482 extends android.util.Property<p064.InterfaceC1480, p064.InterfaceC1480.C1485> {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static final android.util.Property<p064.InterfaceC1480, p064.InterfaceC1480.C1485> f7905 = new p064.InterfaceC1480.C1482("circularReveal");

        public C1482(java.lang.String str) {
            super(p064.InterfaceC1480.C1485.class, str);
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void set(p064.InterfaceC1480 interfaceC1480, p064.InterfaceC1480.C1485 c1485) {
            interfaceC1480.setRevealInfo(c1485);
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public p064.InterfaceC1480.C1485 get(p064.InterfaceC1480 interfaceC1480) {
            return interfaceC1480.getRevealInfo();
        }
    }

    /* JADX INFO: renamed from: ᶳ.㷘$㷘, reason: contains not printable characters */
    public static class C1484 extends android.util.Property<p064.InterfaceC1480, java.lang.Integer> {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static final android.util.Property<p064.InterfaceC1480, java.lang.Integer> f7906 = new p064.InterfaceC1480.C1484("circularRevealScrimColor");

        public C1484(java.lang.String str) {
            super(java.lang.Integer.class, str);
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void set(p064.InterfaceC1480 interfaceC1480, java.lang.Integer num) {
            interfaceC1480.setCircularRevealScrimColor(num.intValue());
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public java.lang.Integer get(p064.InterfaceC1480 interfaceC1480) {
            return java.lang.Integer.valueOf(interfaceC1480.getCircularRevealScrimColor());
        }
    }

    /* JADX INFO: renamed from: ᶳ.㷘$䊌, reason: contains not printable characters */
    public static class C1485 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public float f7907;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public float f7908;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public float f7909;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m6491(float f, float f2, float f3) {
            this.f7909 = f;
            this.f7907 = f2;
            this.f7908 = f3;
        }

        public C1485() {
        }

        public C1485(float f, float f2, float f3) {
            this.f7909 = f;
            this.f7907 = f2;
            this.f7908 = f3;
        }
    }

    int getCircularRevealScrimColor();

    p064.InterfaceC1480.C1485 getRevealInfo();

    void setCircularRevealOverlayDrawable(android.graphics.drawable.Drawable drawable);

    void setCircularRevealScrimColor(int i);

    void setRevealInfo(p064.InterfaceC1480.C1485 c1485);

    /* JADX INFO: renamed from: ᡋ */
    void mo5662();

    /* JADX INFO: renamed from: Ⲩ */
    void mo5663();
}
