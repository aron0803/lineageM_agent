package p042;

/* JADX INFO: renamed from: ᕎ.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1221 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static int m5749(int i, int i2) {
        int i3 = i + i2;
        if ((i ^ i3) >= 0 || (i ^ i2) < 0) {
            return i3;
        }
        throw new java.lang.ArithmeticException("The calculation caused an overflow: " + i + " + " + i2);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static long m5750(long j, long j2) {
        long j3 = j + j2;
        if ((j ^ j3) >= 0 || (j ^ j2) < 0) {
            return j3;
        }
        throw new java.lang.ArithmeticException("The calculation caused an overflow: " + j + " + " + j2);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static int m5751(long j) {
        if (-2147483648L <= j && j <= 2147483647L) {
            return (int) j;
        }
        throw new java.lang.ArithmeticException("Value cannot fit in an int: " + j);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static boolean m5752(java.lang.Object obj, java.lang.Object obj2) {
        if (obj == obj2) {
            return true;
        }
        if (obj == null || obj2 == null) {
            return false;
        }
        return obj.equals(obj2);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static void m5753(p145.AbstractC2774 abstractC2774, int i, int i2, int i3) {
        if (i < i2 || i > i3) {
            throw new p145.C2787(abstractC2774.mo5724(), java.lang.Integer.valueOf(i), java.lang.Integer.valueOf(i2), java.lang.Integer.valueOf(i3));
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static long m5754(long j, int i) {
        if (i == -1) {
            if (j != Long.MIN_VALUE) {
                return -j;
            }
            throw new java.lang.ArithmeticException("Multiplication overflows a long: " + j + " * " + i);
        }
        if (i == 0) {
            return 0L;
        }
        if (i == 1) {
            return j;
        }
        long j2 = i;
        long j3 = j * j2;
        if (j3 / j2 == j) {
            return j3;
        }
        throw new java.lang.ArithmeticException("Multiplication overflows a long: " + j + " * " + i);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static long m5755(long j, long j2) {
        if (j2 == 1) {
            return j;
        }
        if (j == 1) {
            return j2;
        }
        if (j == 0 || j2 == 0) {
            return 0L;
        }
        long j3 = j * j2;
        if (j3 / j2 == j && ((j != Long.MIN_VALUE || j2 != -1) && (j2 != Long.MIN_VALUE || j != -1))) {
            return j3;
        }
        throw new java.lang.ArithmeticException("Multiplication overflows a long: " + j + " * " + j2);
    }
}
