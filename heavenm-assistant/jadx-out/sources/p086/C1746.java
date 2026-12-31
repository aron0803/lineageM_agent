package p086;

/* JADX INFO: renamed from: ⷞ.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1746 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.util.Random f9002;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static int m7117(android.graphics.Point point, android.graphics.Point point2) {
        return m7120(point.x, point.y, point2.x, point2.y);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.util.Random m7118() {
        if (f9002 == null) {
            f9002 = new java.util.Random();
        }
        return f9002;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static int m7119(int i, int i2) {
        return m7118().nextInt((i2 + 1) - i) + i;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static int m7120(int i, int i2, int i3, int i4) {
        return java.lang.Math.max(java.lang.Math.abs(i - i3) / 2, java.lang.Math.abs(i2 - i4));
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static boolean m7121(int i, int i2, int i3) {
        return i >= i2 && i <= i3;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static int m7122(java.lang.String str) {
        try {
            return java.lang.Integer.parseInt(str.trim());
        } catch (java.lang.NumberFormatException unused) {
            return 0;
        }
    }
}
