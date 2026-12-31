package p079;

/* JADX INFO: renamed from: ⲏ.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1713 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static <T> T[] m6995(T[] tArr, int i, T t) {
        if (i + 1 > tArr.length) {
            java.lang.Object[] objArr = (java.lang.Object[]) java.lang.reflect.Array.newInstance(tArr.getClass().getComponentType(), m6996(i));
            java.lang.System.arraycopy(tArr, 0, objArr, 0, i);
            tArr = (T[]) objArr;
        }
        tArr[i] = t;
        return tArr;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static int m6996(int i) {
        if (i <= 4) {
            return 8;
        }
        return i * 2;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static int[] m6997(int[] iArr, int i, int i2) {
        if (i + 1 > iArr.length) {
            int[] iArr2 = new int[m6996(i)];
            java.lang.System.arraycopy(iArr, 0, iArr2, 0, i);
            iArr = iArr2;
        }
        iArr[i] = i2;
        return iArr;
    }
}
