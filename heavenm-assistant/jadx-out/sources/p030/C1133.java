package p030;

/* JADX INFO: renamed from: ᐔ.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1133 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean f4877;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static p030.C1123 f4878;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final p030.C1127[] f4879 = new p030.C1127[1];

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p030.C1127 m5321() {
        p030.C1127 c1127;
        p030.C1127[] c1127Arr = f4879;
        synchronized (c1127Arr) {
            try {
                c1127 = c1127Arr[0];
                if (c1127 != null && c1127.mo4368() < 0) {
                    c1127 = null;
                    c1127Arr[0] = null;
                }
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
        return c1127;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static p005.AbstractC0836.AbstractC0838 m5322(java.lang.String... strArr) {
        return new p030.C1124().m5308(strArr);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static synchronized p030.C1127 m5323() {
        p030.C1127 c1127M5321;
        try {
            c1127M5321 = m5321();
            if (c1127M5321 == null) {
                if (f4877) {
                    throw new p005.C0844("The main shell died during initialization");
                }
                f4877 = true;
                if (f4878 == null) {
                    f4878 = new p030.C1123();
                }
                c1127M5321 = f4878.m5300();
                f4877 = false;
            }
        } catch (java.lang.Throwable th) {
            throw th;
        }
        return c1127M5321;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static synchronized void m5324(p005.AbstractC0836.AbstractC0840 abstractC0840) {
        if (f4877 || m5321() != null) {
            throw new java.lang.IllegalStateException("The main shell was already created");
        }
        f4878 = (p030.C1123) abstractC0840;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static synchronized void m5325(p030.C1127 c1127) {
        if (f4877) {
            p030.C1127[] c1127Arr = f4879;
            synchronized (c1127Arr) {
                c1127Arr[0] = c1127;
            }
        }
    }
}
