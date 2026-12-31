package p079;

/* JADX INFO: renamed from: ⲏ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1706 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final float f8897;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final float f8898;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final float f8899;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final float f8900;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final float f8901;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final float f8902;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final float f8903;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final float f8904;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final float f8905;

    public C1706(float f, float f2, float f3, float f4, float f5, float f6, float f7, float f8, float f9) {
        this.f8902 = f;
        this.f8899 = f2;
        this.f8900 = f3;
        this.f8904 = f4;
        this.f8905 = f5;
        this.f8901 = f6;
        this.f8903 = f7;
        this.f8897 = f8;
        this.f8898 = f9;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static int m6959(float f, float f2, float f3, p079.C1693 c1693) {
        if (f2 < 1.0d || java.lang.Math.round(f3) <= 0.0d || java.lang.Math.round(f3) >= 100.0d) {
            return p079.C1694.m6928(f3);
        }
        float fMin = f < 0.0f ? 0.0f : java.lang.Math.min(360.0f, f);
        p079.C1706 c1706 = null;
        boolean z = true;
        float f4 = 0.0f;
        float f5 = f2;
        while (java.lang.Math.abs(f4 - f2) >= 0.4f) {
            p079.C1706 c1706M6960 = m6960(fMin, f5, f3);
            if (!z) {
                if (c1706M6960 == null) {
                    f2 = f5;
                } else {
                    f4 = f5;
                    c1706 = c1706M6960;
                }
                f5 = ((f2 - f4) / 2.0f) + f4;
            } else {
                if (c1706M6960 != null) {
                    return c1706M6960.m6968(c1693);
                }
                f5 = ((f2 - f4) / 2.0f) + f4;
                z = false;
            }
        }
        return c1706 == null ? p079.C1694.m6928(f3) : c1706.m6968(c1693);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p079.C1706 m6960(float f, float f2, float f3) {
        float f4 = 100.0f;
        float f5 = 1000.0f;
        float f6 = 0.0f;
        p079.C1706 c1706 = null;
        float f7 = 1000.0f;
        while (java.lang.Math.abs(f6 - f4) > 0.01f) {
            float f8 = ((f4 - f6) / 2.0f) + f6;
            int iM6967 = m6965(f8, f2, f).m6967();
            float fM6925 = p079.C1694.m6925(iM6967);
            float fAbs = java.lang.Math.abs(f3 - fM6925);
            if (fAbs < 0.2f) {
                p079.C1706 c1706M6961 = m6961(iM6967);
                float fM6970 = c1706M6961.m6970(m6965(c1706M6961.m6972(), c1706M6961.m6969(), f));
                if (fM6970 <= 1.0f) {
                    c1706 = c1706M6961;
                    f5 = fAbs;
                    f7 = fM6970;
                }
            }
            if (f5 == 0.0f && f7 == 0.0f) {
                return c1706;
            }
            if (fM6925 < f3) {
                f6 = f8;
            } else {
                f4 = f8;
            }
        }
        return c1706;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static p079.C1706 m6961(int i) {
        return m6963(i, p079.C1693.f8867);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static p079.C1706 m6962(float f, float f2, float f3, p079.C1693 c1693) {
        double d = ((double) f) / 100.0d;
        float fM6916 = (4.0f / c1693.m6916()) * ((float) java.lang.Math.sqrt(d)) * (c1693.m6919() + 4.0f) * c1693.m6921();
        float fM6921 = c1693.m6921() * f2;
        float fSqrt = ((float) java.lang.Math.sqrt(((f2 / ((float) java.lang.Math.sqrt(d))) * c1693.m6916()) / (c1693.m6919() + 4.0f))) * 50.0f;
        float f4 = (1.7f * f) / ((0.007f * f) + 1.0f);
        float fLog = ((float) java.lang.Math.log((((double) fM6921) * 0.0228d) + 1.0d)) * 43.85965f;
        double d2 = (3.1415927f * f3) / 180.0f;
        return new p079.C1706(f3, f2, f, fM6916, fM6921, fSqrt, f4, ((float) java.lang.Math.cos(d2)) * fLog, fLog * ((float) java.lang.Math.sin(d2)));
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static p079.C1706 m6963(int i, p079.C1693 c1693) {
        float[] fArrM6927 = p079.C1694.m6927(i);
        float[][] fArr = p079.C1694.f8880;
        float f = fArrM6927[0];
        float[] fArr2 = fArr[0];
        float f2 = fArr2[0] * f;
        float f3 = fArrM6927[1];
        float f4 = f2 + (fArr2[1] * f3);
        float f5 = fArrM6927[2];
        float f6 = f4 + (fArr2[2] * f5);
        float[] fArr3 = fArr[1];
        float f7 = (fArr3[0] * f) + (fArr3[1] * f3) + (fArr3[2] * f5);
        float[] fArr4 = fArr[2];
        float f8 = (f * fArr4[0]) + (f3 * fArr4[1]) + (f5 * fArr4[2]);
        float f9 = c1693.m6915()[0] * f6;
        float f10 = c1693.m6915()[1] * f7;
        float f11 = c1693.m6915()[2] * f8;
        float fPow = (float) java.lang.Math.pow(((double) (c1693.m6917() * java.lang.Math.abs(f9))) / 100.0d, 0.42d);
        float fPow2 = (float) java.lang.Math.pow(((double) (c1693.m6917() * java.lang.Math.abs(f10))) / 100.0d, 0.42d);
        float fPow3 = (float) java.lang.Math.pow(((double) (c1693.m6917() * java.lang.Math.abs(f11))) / 100.0d, 0.42d);
        float fSignum = ((java.lang.Math.signum(f9) * 400.0f) * fPow) / (fPow + 27.13f);
        float fSignum2 = ((java.lang.Math.signum(f10) * 400.0f) * fPow2) / (fPow2 + 27.13f);
        float fSignum3 = ((java.lang.Math.signum(f11) * 400.0f) * fPow3) / (fPow3 + 27.13f);
        double d = fSignum3;
        float f12 = ((float) (((((double) fSignum) * 11.0d) + (((double) fSignum2) * (-12.0d))) + d)) / 11.0f;
        float f13 = ((float) (((double) (fSignum + fSignum2)) - (d * 2.0d))) / 9.0f;
        float f14 = fSignum2 * 20.0f;
        float f15 = (((fSignum * 20.0f) + f14) + (21.0f * fSignum3)) / 20.0f;
        float f16 = (((fSignum * 40.0f) + f14) + fSignum3) / 20.0f;
        float fAtan2 = (((float) java.lang.Math.atan2(f13, f12)) * 180.0f) / 3.1415927f;
        if (fAtan2 < 0.0f) {
            fAtan2 += 360.0f;
        } else if (fAtan2 >= 360.0f) {
            fAtan2 -= 360.0f;
        }
        float f17 = fAtan2;
        float f18 = (3.1415927f * f17) / 180.0f;
        float fPow4 = ((float) java.lang.Math.pow((f16 * c1693.m6918()) / c1693.m6919(), c1693.m6916() * c1693.m6922())) * 100.0f;
        float fM6916 = (4.0f / c1693.m6916()) * ((float) java.lang.Math.sqrt(fPow4 / 100.0f)) * (c1693.m6919() + 4.0f) * c1693.m6921();
        float fPow5 = ((float) java.lang.Math.pow(1.64d - java.lang.Math.pow(0.29d, c1693.m6923()), 0.73d)) * ((float) java.lang.Math.pow((((((((float) (java.lang.Math.cos(((((double) (((double) f17) < 20.14d ? 360.0f + f17 : f17)) * 3.141592653589793d) / 180.0d) + 2.0d) + 3.8d)) * 0.25f) * 3846.1538f) * c1693.m6920()) * c1693.m6914()) * ((float) java.lang.Math.sqrt((f12 * f12) + (f13 * f13)))) / (f15 + 0.305f), 0.9d));
        float fSqrt = fPow5 * ((float) java.lang.Math.sqrt(((double) fPow4) / 100.0d));
        float fM6921 = fSqrt * c1693.m6921();
        float fSqrt2 = ((float) java.lang.Math.sqrt((fPow5 * c1693.m6916()) / (c1693.m6919() + 4.0f))) * 50.0f;
        float f19 = (1.7f * fPow4) / ((0.007f * fPow4) + 1.0f);
        float fLog = ((float) java.lang.Math.log((0.0228f * fM6921) + 1.0f)) * 43.85965f;
        double d2 = f18;
        return new p079.C1706(f17, fSqrt, fPow4, fM6916, fM6921, fSqrt2, f19, fLog * ((float) java.lang.Math.cos(d2)), fLog * ((float) java.lang.Math.sin(d2)));
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public static int m6964(float f, float f2, float f3) {
        return m6959(f, f2, f3, p079.C1693.f8867);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static p079.C1706 m6965(float f, float f2, float f3) {
        return m6962(f, f2, f3, p079.C1693.f8867);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public float m6966() {
        return this.f8898;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public int m6967() {
        return m6968(p079.C1693.f8867);
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public int m6968(p079.C1693 c1693) {
        float fPow = (float) java.lang.Math.pow(((double) ((((double) m6969()) == 0.0d || ((double) m6972()) == 0.0d) ? 0.0f : m6969() / ((float) java.lang.Math.sqrt(((double) m6972()) / 100.0d)))) / java.lang.Math.pow(1.64d - java.lang.Math.pow(0.29d, c1693.m6923()), 0.73d), 1.1111111111111112d);
        double dM6974 = (m6974() * 3.1415927f) / 180.0f;
        float fCos = ((float) (java.lang.Math.cos(2.0d + dM6974) + 3.8d)) * 0.25f;
        float fM6919 = c1693.m6919() * ((float) java.lang.Math.pow(((double) m6972()) / 100.0d, (1.0d / ((double) c1693.m6916())) / ((double) c1693.m6922())));
        float fM6920 = fCos * 3846.1538f * c1693.m6920() * c1693.m6914();
        float fM6918 = fM6919 / c1693.m6918();
        float fSin = (float) java.lang.Math.sin(dM6974);
        float fCos2 = (float) java.lang.Math.cos(dM6974);
        float f = (((0.305f + fM6918) * 23.0f) * fPow) / (((fM6920 * 23.0f) + ((11.0f * fPow) * fCos2)) + ((fPow * 108.0f) * fSin));
        float f2 = fCos2 * f;
        float f3 = f * fSin;
        float f4 = fM6918 * 460.0f;
        float f5 = (((451.0f * f2) + f4) + (288.0f * f3)) / 1403.0f;
        float f6 = ((f4 - (891.0f * f2)) - (261.0f * f3)) / 1403.0f;
        float f7 = ((f4 - (f2 * 220.0f)) - (f3 * 6300.0f)) / 1403.0f;
        float fSignum = java.lang.Math.signum(f5) * (100.0f / c1693.m6917()) * ((float) java.lang.Math.pow((float) java.lang.Math.max(0.0d, (((double) java.lang.Math.abs(f5)) * 27.13d) / (400.0d - ((double) java.lang.Math.abs(f5)))), 2.380952380952381d));
        float fSignum2 = java.lang.Math.signum(f6) * (100.0f / c1693.m6917()) * ((float) java.lang.Math.pow((float) java.lang.Math.max(0.0d, (((double) java.lang.Math.abs(f6)) * 27.13d) / (400.0d - ((double) java.lang.Math.abs(f6)))), 2.380952380952381d));
        float fSignum3 = java.lang.Math.signum(f7) * (100.0f / c1693.m6917()) * ((float) java.lang.Math.pow((float) java.lang.Math.max(0.0d, (((double) java.lang.Math.abs(f7)) * 27.13d) / (400.0d - ((double) java.lang.Math.abs(f7)))), 2.380952380952381d));
        float f8 = fSignum / c1693.m6915()[0];
        float f9 = fSignum2 / c1693.m6915()[1];
        float f10 = fSignum3 / c1693.m6915()[2];
        float[][] fArr = p079.C1694.f8878;
        float[] fArr2 = fArr[0];
        float f11 = (fArr2[0] * f8) + (fArr2[1] * f9) + (fArr2[2] * f10);
        float[] fArr3 = fArr[1];
        float f12 = (fArr3[0] * f8) + (fArr3[1] * f9) + (fArr3[2] * f10);
        float[] fArr4 = fArr[2];
        return p029.C1106.m5251(f11, f12, (f8 * fArr4[0]) + (f9 * fArr4[1]) + (f10 * fArr4[2]));
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public float m6969() {
        return this.f8899;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public float m6970(p079.C1706 c1706) {
        float fM6973 = m6973() - c1706.m6973();
        float fM6971 = m6971() - c1706.m6971();
        float fM6966 = m6966() - c1706.m6966();
        return (float) (java.lang.Math.pow(java.lang.Math.sqrt((fM6973 * fM6973) + (fM6971 * fM6971) + (fM6966 * fM6966)), 0.63d) * 1.41d);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public float m6971() {
        return this.f8897;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public float m6972() {
        return this.f8900;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public float m6973() {
        return this.f8903;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public float m6974() {
        return this.f8902;
    }
}
