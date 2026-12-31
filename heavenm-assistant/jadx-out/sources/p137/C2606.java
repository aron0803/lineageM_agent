package p137;

/* JADX INFO: renamed from: 䅗.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2606 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final int[] f11309 = new int[0];

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final long[] f11307 = new long[0];

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final java.lang.Object[] f11308 = new java.lang.Object[0];

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static int m9368(long[] jArr, int i, long j) {
        int i2 = i - 1;
        int i3 = 0;
        while (i3 <= i2) {
            int i4 = (i3 + i2) >>> 1;
            long j2 = jArr[i4];
            if (j2 < j) {
                i3 = i4 + 1;
            } else {
                if (j2 <= j) {
                    return i4;
                }
                i2 = i4 - 1;
            }
        }
        return ~i3;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static boolean m9369(java.lang.Object obj, java.lang.Object obj2) {
        if (obj != obj2) {
            return obj != null && obj.equals(obj2);
        }
        return true;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static int m9370(int i) {
        return m9372(i * 8) / 8;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static int m9371(int[] iArr, int i, int i2) {
        int i3 = i - 1;
        int i4 = 0;
        while (i4 <= i3) {
            int i5 = (i4 + i3) >>> 1;
            int i6 = iArr[i5];
            if (i6 < i2) {
                i4 = i5 + 1;
            } else {
                if (i6 <= i2) {
                    return i5;
                }
                i3 = i5 - 1;
            }
        }
        return ~i4;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static int m9372(int i) {
        for (int i2 = 4; i2 < 32; i2++) {
            int i3 = (1 << i2) - 12;
            if (i <= i3) {
                return i3;
            }
        }
        return i;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static int m9373(int i) {
        return m9372(i * 4) / 4;
    }
}
