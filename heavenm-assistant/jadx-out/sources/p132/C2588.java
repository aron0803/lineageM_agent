package p132;

/* JADX INFO: renamed from: 䀻.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2588 {
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static void m9303(boolean z, java.lang.String str) {
        if (!z) {
            throw new java.lang.IllegalStateException(str);
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static int m9304(int i, int i2, int i3, java.lang.String str) {
        if (i < i2) {
            throw new java.lang.IllegalArgumentException(java.lang.String.format(java.util.Locale.US, "%s is out of range of [%d, %d] (too low)", str, java.lang.Integer.valueOf(i2), java.lang.Integer.valueOf(i3)));
        }
        if (i <= i3) {
            return i;
        }
        throw new java.lang.IllegalArgumentException(java.lang.String.format(java.util.Locale.US, "%s is out of range of [%d, %d] (too high)", str, java.lang.Integer.valueOf(i2), java.lang.Integer.valueOf(i3)));
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static int m9305(int i) {
        if (i >= 0) {
            return i;
        }
        throw new java.lang.IllegalArgumentException();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static <T> T m9306(T t) {
        t.getClass();
        return t;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m9307(boolean z, java.lang.Object obj) {
        if (!z) {
            throw new java.lang.IllegalArgumentException(java.lang.String.valueOf(obj));
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static <T> T m9308(T t, java.lang.Object obj) {
        if (t != null) {
            return t;
        }
        throw new java.lang.NullPointerException(java.lang.String.valueOf(obj));
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static int m9309(int i, java.lang.String str) {
        if (i >= 0) {
            return i;
        }
        throw new java.lang.IllegalArgumentException(str);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static int m9310(int i, int i2) {
        if ((i & i2) == i) {
            return i;
        }
        throw new java.lang.IllegalArgumentException("Requested flags 0x" + java.lang.Integer.toHexString(i) + ", but only 0x" + java.lang.Integer.toHexString(i2) + " are allowed");
    }
}
