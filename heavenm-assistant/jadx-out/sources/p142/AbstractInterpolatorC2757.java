package p142;

/* JADX INFO: renamed from: 䆺.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractInterpolatorC2757 implements android.view.animation.Interpolator {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final float f11812;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final float[] f11813;

    public AbstractInterpolatorC2757(float[] fArr) {
        this.f11813 = fArr;
        this.f11812 = 1.0f / (fArr.length - 1);
    }

    @Override // android.animation.TimeInterpolator
    public float getInterpolation(float f) {
        if (f >= 1.0f) {
            return 1.0f;
        }
        if (f <= 0.0f) {
            return 0.0f;
        }
        float[] fArr = this.f11813;
        int iMin = java.lang.Math.min((int) ((fArr.length - 1) * f), fArr.length - 2);
        float f2 = this.f11812;
        float f3 = (f - (iMin * f2)) / f2;
        float[] fArr2 = this.f11813;
        float f4 = fArr2[iMin];
        return f4 + (f3 * (fArr2[iMin + 1] - f4));
    }
}
