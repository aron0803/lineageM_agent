package p029;

/* JADX INFO: renamed from: ᐂ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1106 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.lang.ThreadLocal<double[]> f4816 = new java.lang.ThreadLocal<>();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static int m5248(int i, int i2) {
        return 255 - (((255 - i2) * (255 - i)) / 255);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static int m5249(int i, int i2) {
        int iAlpha = android.graphics.Color.alpha(i2);
        int iAlpha2 = android.graphics.Color.alpha(i);
        int iM5248 = m5248(iAlpha2, iAlpha);
        return android.graphics.Color.argb(iM5248, m5252(android.graphics.Color.red(i), iAlpha2, android.graphics.Color.red(i2), iAlpha, iM5248), m5252(android.graphics.Color.green(i), iAlpha2, android.graphics.Color.green(i2), iAlpha, iM5248), m5252(android.graphics.Color.blue(i), iAlpha2, android.graphics.Color.blue(i2), iAlpha, iM5248));
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static int m5250(int i, int i2) {
        if (i2 < 0 || i2 > 255) {
            throw new java.lang.IllegalArgumentException("alpha must be between 0 and 255.");
        }
        return (i & 16777215) | (i2 << 24);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static int m5251(double d, double d2, double d3) {
        double d4 = (((3.2406d * d) + ((-1.5372d) * d2)) + ((-0.4986d) * d3)) / 100.0d;
        double d5 = ((((-0.9689d) * d) + (1.8758d * d2)) + (0.0415d * d3)) / 100.0d;
        double d6 = (((0.0557d * d) + ((-0.204d) * d2)) + (1.057d * d3)) / 100.0d;
        return android.graphics.Color.rgb(m5253((int) java.lang.Math.round((d4 > 0.0031308d ? (java.lang.Math.pow(d4, 0.4166666666666667d) * 1.055d) - 0.055d : d4 * 12.92d) * 255.0d), 0, 255), m5253((int) java.lang.Math.round((d5 > 0.0031308d ? (java.lang.Math.pow(d5, 0.4166666666666667d) * 1.055d) - 0.055d : d5 * 12.92d) * 255.0d), 0, 255), m5253((int) java.lang.Math.round((d6 > 0.0031308d ? (java.lang.Math.pow(d6, 0.4166666666666667d) * 1.055d) - 0.055d : d6 * 12.92d) * 255.0d), 0, 255));
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static int m5252(int i, int i2, int i3, int i4, int i5) {
        if (i5 == 0) {
            return 0;
        }
        return (((i * 255) * i2) + ((i3 * i4) * (255 - i2))) / (i5 * 255);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static int m5253(int i, int i2, int i3) {
        if (i < i2) {
            return i2;
        }
        return i > i3 ? i3 : i;
    }
}
