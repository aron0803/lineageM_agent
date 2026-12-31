package p099;

/* JADX INFO: renamed from: 㚠.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2069 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static <T> boolean m7450(T[] tArr, T t) {
        return m7455(tArr, t) >= 0;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static boolean m7451(java.lang.String[] strArr, java.lang.String str) {
        return m7452(strArr, str) >= 0;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static int m7452(java.lang.String[] strArr, java.lang.String str) {
        for (int i = 0; i < strArr.length; i++) {
            if (!p099.C2074.m7465(strArr[i].trim()) && str.trim().equals(strArr[i].trim())) {
                return i;
            }
        }
        return -1;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static boolean m7453(int[] iArr, int i) {
        return m7454(iArr, i) >= 0;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static int m7454(int[] iArr, int i) {
        for (int i2 = 0; i2 < iArr.length; i2++) {
            if (i == iArr[i2]) {
                return i2;
            }
        }
        return -1;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static <T> int m7455(T[] tArr, T t) {
        for (int i = 0; i < tArr.length; i++) {
            if (t.equals(tArr[i])) {
                return i;
            }
        }
        return -1;
    }
}
