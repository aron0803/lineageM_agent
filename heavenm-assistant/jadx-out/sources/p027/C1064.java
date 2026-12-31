package p027;

/* JADX INFO: renamed from: ኵ.Ṝ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1064 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.nio.charset.Charset f4751 = java.nio.charset.Charset.forName("UTF-8");

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m5131(long j, long j2, long j3) {
        if ((j2 | j3) < 0 || j2 > j || j - j2 < j3) {
            throw new java.lang.ArrayIndexOutOfBoundsException(java.lang.String.format("size=%s offset=%s byteCount=%s", java.lang.Long.valueOf(j), java.lang.Long.valueOf(j2), java.lang.Long.valueOf(j3)));
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static int m5132(int i) {
        return ((i & 255) << 24) | (((-16777216) & i) >>> 24) | ((16711680 & i) >>> 8) | ((65280 & i) << 8);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static boolean m5134(byte[] bArr, int i, byte[] bArr2, int i2, int i3) {
        for (int i4 = 0; i4 < i3; i4++) {
            if (bArr[i4 + i] != bArr2[i4 + i2]) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static short m5135(short s) {
        return (short) (((s & 255) << 8) | ((65280 & s) >>> 8));
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static void m5136(java.lang.Throwable th) throws java.lang.Throwable {
        m5133(th);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static <T extends java.lang.Throwable> void m5133(java.lang.Throwable th) throws java.lang.Throwable {
        throw th;
    }
}
