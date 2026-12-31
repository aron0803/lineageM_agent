package p096;

/* JADX INFO: renamed from: 㗪.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2019 extends p124.C2542 implements java.lang.Cloneable {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public float f9736;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public float f9737;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public float f9738;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public float f9739;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public float f9740;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public void m7303(float f) {
        this.f9737 = f;
    }

    @Override // p124.C2542
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void mo7304(float f, float f2, float f3, p124.C2557 c2557) {
        float f4 = this.f9739;
        if (f4 == 0.0f) {
            c2557.m9236(f, 0.0f);
            return;
        }
        float f5 = ((this.f9737 * 2.0f) + f4) / 2.0f;
        float f6 = f3 * this.f9736;
        float f7 = f2 + this.f9738;
        float f8 = (this.f9740 * f3) + ((1.0f - f3) * f5);
        if (f8 / f5 >= 1.0f) {
            c2557.m9236(f, 0.0f);
            return;
        }
        float f9 = f5 + f6;
        float f10 = f8 + f6;
        float fSqrt = (float) java.lang.Math.sqrt((f9 * f9) - (f10 * f10));
        float f11 = f7 - fSqrt;
        float f12 = f7 + fSqrt;
        float degrees = (float) java.lang.Math.toDegrees(java.lang.Math.atan(fSqrt / f10));
        float f13 = 90.0f - degrees;
        c2557.m9236(f11, 0.0f);
        float f14 = f6 * 2.0f;
        c2557.m9226(f11 - f6, 0.0f, f11 + f6, f14, 270.0f, degrees);
        c2557.m9226(f7 - f5, (-f5) - f8, f7 + f5, f5 - f8, 180.0f - f13, (f13 * 2.0f) - 180.0f);
        c2557.m9226(f12 - f6, 0.0f, f12 + f6, f14, 270.0f - degrees, degrees);
        c2557.m9236(f, 0.0f);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public float m7305() {
        return this.f9740;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public float m7306() {
        return this.f9739;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m7307(float f) {
        if (f < 0.0f) {
            throw new java.lang.IllegalArgumentException("cradleVerticalOffset must be positive.");
        }
        this.f9740 = f;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public void m7308(float f) {
        this.f9739 = f;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public float m7309() {
        return this.f9737;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public void m7310(float f) {
        this.f9738 = f;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m7311(float f) {
        this.f9736 = f;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public float m7312() {
        return this.f9736;
    }
}
