package p070;

/* JADX INFO: renamed from: Ὗ.㾾, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1562 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final android.util.Property<android.view.View, java.lang.Float> f8180;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final android.util.Property<android.view.View, android.graphics.Rect> f8181;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final p070.C1533 f8182;

    /* JADX INFO: renamed from: Ὗ.㾾$ᡋ, reason: contains not printable characters */
    public static class C1563 extends android.util.Property<android.view.View, android.graphics.Rect> {
        public C1563(java.lang.Class cls, java.lang.String str) {
            super(cls, str);
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void set(android.view.View view, android.graphics.Rect rect) {
            p116.C2415.m8701(view, rect);
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public android.graphics.Rect get(android.view.View view) {
            return p116.C2415.m8658(view);
        }
    }

    /* JADX INFO: renamed from: Ὗ.㾾$Ⲩ, reason: contains not printable characters */
    public static class C1564 extends android.util.Property<android.view.View, java.lang.Float> {
        public C1564(java.lang.Class cls, java.lang.String str) {
            super(cls, str);
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void set(android.view.View view, java.lang.Float f) {
            p070.C1562.m6699(view, f.floatValue());
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public java.lang.Float get(android.view.View view) {
            return java.lang.Float.valueOf(p070.C1562.m6696(view));
        }
    }

    static {
        if (android.os.Build.VERSION.SDK_INT >= 29) {
            f8182 = new p070.C1551();
        } else {
            f8182 = new p070.C1523();
        }
        f8180 = new p070.C1562.C1564(java.lang.Float.class, "translationAlpha");
        f8181 = new p070.C1562.C1563(android.graphics.Rect.class, "clipBounds");
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static void m6693(android.view.View view, int i) {
        f8182.mo6645(view, i);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static void m6694(android.view.View view, android.graphics.Matrix matrix) {
        f8182.mo6647(view, matrix);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p070.InterfaceC1577 m6695(android.view.View view) {
        return new p070.C1509(view);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static float m6696(android.view.View view) {
        return f8182.mo6657(view);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static void m6697(android.view.View view, int i, int i2, int i3, int i4) {
        f8182.mo6654(view, i, i2, i3, i4);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m6698(android.view.View view) {
        f8182.mo6659(view);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static void m6699(android.view.View view, float f) {
        f8182.mo6660(view, f);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static p070.InterfaceC1514 m6700(android.view.View view) {
        return new p070.C1576(view);
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static void m6701(android.view.View view, android.graphics.Matrix matrix) {
        f8182.mo6646(view, matrix);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static void m6702(android.view.View view) {
        f8182.mo6658(view);
    }
}
