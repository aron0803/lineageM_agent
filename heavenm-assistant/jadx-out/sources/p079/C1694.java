package p079;

/* JADX INFO: renamed from: ⲏ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1694 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final float[][] f8880 = {new float[]{0.401288f, 0.650173f, -0.051461f}, new float[]{-0.250268f, 1.204414f, 0.045854f}, new float[]{-0.002079f, 0.048952f, 0.953127f}};

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final float[][] f8878 = {new float[]{1.8620678f, -1.0112547f, 0.14918678f}, new float[]{0.38752654f, 0.62144744f, -0.00897398f}, new float[]{-0.0158415f, -0.03412294f, 1.0499644f}};

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final float[] f8879 = {95.047f, 100.0f, 108.883f};

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final float[][] f8881 = {new float[]{0.41233894f, 0.35762063f, 0.18051042f}, new float[]{0.2126f, 0.7152f, 0.0722f}, new float[]{0.01932141f, 0.11916382f, 0.9503448f}};

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static float m6924(float f) {
        return (f > 8.0f ? (float) java.lang.Math.pow((((double) f) + 16.0d) / 116.0d, 3.0d) : f / 903.2963f) * 100.0f;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static float m6925(int i) {
        return m6926(m6929(i));
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static float m6926(float f) {
        float f2 = f / 100.0f;
        return f2 <= 0.008856452f ? f2 * 903.2963f : (((float) java.lang.Math.cbrt(f2)) * 116.0f) - 16.0f;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static float[] m6927(int i) {
        float fM6931 = m6931(android.graphics.Color.red(i));
        float fM6932 = m6931(android.graphics.Color.green(i));
        float fM6933 = m6931(android.graphics.Color.blue(i));
        float[][] fArr = f8881;
        float[] fArr2 = fArr[0];
        float f = (fArr2[0] * fM6931) + (fArr2[1] * fM6932) + (fArr2[2] * fM6933);
        float[] fArr3 = fArr[1];
        float f2 = (fArr3[0] * fM6931) + (fArr3[1] * fM6932) + (fArr3[2] * fM6933);
        float[] fArr4 = fArr[2];
        return new float[]{f, f2, (fM6931 * fArr4[0]) + (fM6932 * fArr4[1]) + (fM6933 * fArr4[2])};
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static int m6928(float f) {
        if (f < 1.0f) {
            return -16777216;
        }
        if (f > 99.0f) {
            return -1;
        }
        float f2 = (f + 16.0f) / 116.0f;
        float f3 = f > 8.0f ? f2 * f2 * f2 : f / 903.2963f;
        float f4 = f2 * f2 * f2;
        boolean z = f4 > 0.008856452f;
        float f5 = z ? f4 : ((f2 * 116.0f) - 16.0f) / 903.2963f;
        if (!z) {
            f4 = ((f2 * 116.0f) - 16.0f) / 903.2963f;
        }
        float[] fArr = f8879;
        return p029.C1106.m5251(f5 * fArr[0], f3 * fArr[1], f4 * fArr[2]);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static float m6929(int i) {
        float fM6931 = m6931(android.graphics.Color.red(i));
        float fM6932 = m6931(android.graphics.Color.green(i));
        float fM6933 = m6931(android.graphics.Color.blue(i));
        float[] fArr = f8881[1];
        return (fM6931 * fArr[0]) + (fM6932 * fArr[1]) + (fM6933 * fArr[2]);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static float m6930(float f, float f2, float f3) {
        return f + ((f2 - f) * f3);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static float m6931(int i) {
        float f = i / 255.0f;
        return (f <= 0.04045f ? f / 12.92f : (float) java.lang.Math.pow((f + 0.055f) / 1.055f, 2.4000000953674316d)) * 100.0f;
    }
}
