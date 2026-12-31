package p027;

/* JADX INFO: renamed from: ኵ.䅗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1082 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static long f4785;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    @javax.annotation.Nullable
    public static p027.C1058 f4786;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p027.C1058 m5197() {
        synchronized (p027.C1082.class) {
            try {
                p027.C1058 c1058 = f4786;
                if (c1058 == null) {
                    return new p027.C1058();
                }
                f4786 = c1058.f4735;
                c1058.f4735 = null;
                f4785 -= 8192;
                return c1058;
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m5198(p027.C1058 c1058) {
        if (c1058.f4735 != null || c1058.f4737 != null) {
            throw new java.lang.IllegalArgumentException();
        }
        if (c1058.f4738) {
            return;
        }
        synchronized (p027.C1082.class) {
            try {
                long j = f4785;
                if (j + 8192 > 65536) {
                    return;
                }
                f4785 = j + 8192;
                c1058.f4735 = f4786;
                c1058.f4734 = 0;
                c1058.f4733 = 0;
                f4786 = c1058;
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }
}
