package p112;

/* JADX INFO: renamed from: 㫗.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2289 {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static p112.C2289 f10636;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public long f10637;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f10638;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public long f10639;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p112.C2289 m8342() {
        if (f10636 == null) {
            f10636 = new p112.C2289();
        }
        return f10636;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m8343(long j, double d, double d2) {
        float f = (j - 946728000000L) / 8.64E7f;
        float f2 = (0.01720197f * f) + 6.24006f;
        double d3 = f2;
        double dSin = (java.lang.Math.sin(d3) * 0.03341960161924362d) + d3 + (java.lang.Math.sin(2.0f * f2) * 3.4906598739326E-4d) + (java.lang.Math.sin(f2 * 3.0f) * 5.236000106378924E-6d) + 1.796593063d + 3.141592653589793d;
        double d4 = (-d2) / 360.0d;
        double dRound = ((double) (java.lang.Math.round(((double) (f - 9.0E-4f)) - d4) + 9.0E-4f)) + d4 + (java.lang.Math.sin(d3) * 0.0053d) + (java.lang.Math.sin(2.0d * dSin) * (-0.0069d));
        double dAsin = java.lang.Math.asin(java.lang.Math.sin(dSin) * java.lang.Math.sin(0.4092797040939331d));
        double d5 = 0.01745329238474369d * d;
        double dSin2 = (java.lang.Math.sin(-0.10471975803375244d) - (java.lang.Math.sin(d5) * java.lang.Math.sin(dAsin))) / (java.lang.Math.cos(d5) * java.lang.Math.cos(dAsin));
        if (dSin2 >= 1.0d) {
            this.f10638 = 1;
            this.f10639 = -1L;
            this.f10637 = -1L;
        } else {
            if (dSin2 <= -1.0d) {
                this.f10638 = 0;
                this.f10639 = -1L;
                this.f10637 = -1L;
                return;
            }
            double dAcos = (float) (java.lang.Math.acos(dSin2) / 6.283185307179586d);
            this.f10639 = java.lang.Math.round((dRound + dAcos) * 8.64E7d) + 946728000000L;
            long jRound = java.lang.Math.round((dRound - dAcos) * 8.64E7d) + 946728000000L;
            this.f10637 = jRound;
            if (jRound >= j || this.f10639 <= j) {
                this.f10638 = 1;
            } else {
                this.f10638 = 0;
            }
        }
    }
}
