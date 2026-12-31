package p079;

/* JADX INFO: renamed from: ⲏ.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1693 {

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static final p079.C1693 f8867 = m6913(p079.C1694.f8879, (float) ((((double) p079.C1694.m6924(50.0f)) * 63.66197723675813d) / 100.0d), 50.0f, 2.0f, false);

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final float f8868;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final float f8869;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final float f8870;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final float f8871;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final float f8872;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final float f8873;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final float[] f8874;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final float f8875;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final float f8876;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final float f8877;

    public C1693(float f, float f2, float f3, float f4, float f5, float f6, float[] fArr, float f7, float f8, float f9) {
        this.f8872 = f;
        this.f8873 = f2;
        this.f8870 = f3;
        this.f8871 = f4;
        this.f8875 = f5;
        this.f8877 = f6;
        this.f8874 = fArr;
        this.f8868 = f7;
        this.f8869 = f8;
        this.f8876 = f9;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static p079.C1693 m6913(float[] fArr, float f, float f2, float f3, boolean z) {
        float[][] fArr2 = p079.C1694.f8880;
        float f4 = fArr[0];
        float[] fArr3 = fArr2[0];
        float f5 = fArr3[0] * f4;
        float f6 = fArr[1];
        float f7 = f5 + (fArr3[1] * f6);
        float f8 = fArr[2];
        float f9 = f7 + (fArr3[2] * f8);
        float[] fArr4 = fArr2[1];
        float f10 = (fArr4[0] * f4) + (fArr4[1] * f6) + (fArr4[2] * f8);
        float[] fArr5 = fArr2[2];
        float f11 = (f4 * fArr5[0]) + (f6 * fArr5[1]) + (f8 * fArr5[2]);
        float f12 = (f3 / 10.0f) + 0.8f;
        float fM6930 = ((double) f12) >= 0.9d ? p079.C1694.m6930(0.59f, 0.69f, (f12 - 0.9f) * 10.0f) : p079.C1694.m6930(0.525f, 0.59f, (f12 - 0.8f) * 10.0f);
        float fExp = z ? 1.0f : (1.0f - (((float) java.lang.Math.exp(((-f) - 42.0f) / 92.0f)) * 0.2777778f)) * f12;
        double d = fExp;
        if (d > 1.0d) {
            fExp = 1.0f;
        } else if (d < 0.0d) {
            fExp = 0.0f;
        }
        float[] fArr6 = {(((100.0f / f9) * fExp) + 1.0f) - fExp, (((100.0f / f10) * fExp) + 1.0f) - fExp, (((100.0f / f11) * fExp) + 1.0f) - fExp};
        float f13 = 1.0f / ((5.0f * f) + 1.0f);
        float f14 = f13 * f13 * f13 * f13;
        float f15 = 1.0f - f14;
        float fCbrt = (f14 * f) + (0.1f * f15 * f15 * ((float) java.lang.Math.cbrt(((double) f) * 5.0d)));
        float fM6924 = p079.C1694.m6924(f2) / fArr[1];
        double d2 = fM6924;
        float fSqrt = ((float) java.lang.Math.sqrt(d2)) + 1.48f;
        float fPow = 0.725f / ((float) java.lang.Math.pow(d2, 0.2d));
        float[] fArr7 = {(float) java.lang.Math.pow(((double) ((fArr6[0] * fCbrt) * f9)) / 100.0d, 0.42d), (float) java.lang.Math.pow(((double) ((fArr6[1] * fCbrt) * f10)) / 100.0d, 0.42d), (float) java.lang.Math.pow(((double) ((fArr6[2] * fCbrt) * f11)) / 100.0d, 0.42d)};
        float f16 = fArr7[0];
        float f17 = (f16 * 400.0f) / (f16 + 27.13f);
        float f18 = fArr7[1];
        float f19 = (f18 * 400.0f) / (f18 + 27.13f);
        float f20 = fArr7[2];
        float[] fArr8 = {f17, f19, (400.0f * f20) / (f20 + 27.13f)};
        return new p079.C1693(fM6924, ((fArr8[0] * 2.0f) + fArr8[1] + (fArr8[2] * 0.05f)) * fPow, fPow, fPow, fM6930, f12, fArr6, fCbrt, (float) java.lang.Math.pow(fCbrt, 0.25d), fSqrt);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public float m6914() {
        return this.f8871;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public float[] m6915() {
        return this.f8874;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public float m6916() {
        return this.f8875;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public float m6917() {
        return this.f8868;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public float m6918() {
        return this.f8870;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public float m6919() {
        return this.f8873;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public float m6920() {
        return this.f8877;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public float m6921() {
        return this.f8869;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public float m6922() {
        return this.f8876;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public float m6923() {
        return this.f8872;
    }
}
