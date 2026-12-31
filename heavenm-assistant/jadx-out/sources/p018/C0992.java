package p018;

/* JADX INFO: renamed from: ఓ.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0992 implements android.animation.TypeEvaluator<android.graphics.Matrix> {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final float[] f4554 = new float[9];

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final float[] f4552 = new float[9];

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.graphics.Matrix f4553 = new android.graphics.Matrix();

    /* JADX INFO: renamed from: Ⲩ */
    public android.graphics.Matrix mo3405(float f, android.graphics.Matrix matrix, android.graphics.Matrix matrix2) {
        matrix.getValues(this.f4554);
        matrix2.getValues(this.f4552);
        for (int i = 0; i < 9; i++) {
            float[] fArr = this.f4552;
            float f2 = fArr[i];
            float f3 = this.f4554[i];
            fArr[i] = f3 + ((f2 - f3) * f);
        }
        this.f4553.setValues(this.f4552);
        return this.f4553;
    }
}
