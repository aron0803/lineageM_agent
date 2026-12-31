package p008;

/* JADX INFO: renamed from: ܓ.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0854 extends android.graphics.drawable.Drawable {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final double f3726 = java.lang.Math.cos(java.lang.Math.toRadians(45.0d));

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static float m4425(float f, float f2, boolean z) {
        return z ? (float) (((double) (f * 1.5f)) + ((1.0d - f3726) * ((double) f2))) : f * 1.5f;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static float m4426(float f, float f2, boolean z) {
        return z ? (float) (((double) f) + ((1.0d - f3726) * ((double) f2))) : f;
    }
}
