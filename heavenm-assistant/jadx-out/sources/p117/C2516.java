package p117;

/* JADX INFO: renamed from: 㳿.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2516 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static float m9042(float f, float f2, float f3, float f4, float f5, float f6) {
        return m9045(m9044(f, f2, f3, f4), m9044(f, f2, f5, f4), m9044(f, f2, f5, f6), m9044(f, f2, f3, f6));
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static float m9043(float f, float f2, float f3) {
        return ((1.0f - f3) * f) + (f3 * f2);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static float m9044(float f, float f2, float f3, float f4) {
        return (float) java.lang.Math.hypot(f3 - f, f4 - f2);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static float m9045(float f, float f2, float f3, float f4) {
        if (f > f2 && f > f3 && f > f4) {
            return f;
        }
        if (f2 <= f3 || f2 <= f4) {
            return f3 > f4 ? f3 : f4;
        }
        return f2;
    }
}
