package p094;

/* JADX INFO: renamed from: 㖝.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2003 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.lang.reflect.Method f9670;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static long f9671;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m7235() {
        p094.C2004.m7240();
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static void m7236(java.lang.String str, java.lang.Exception exc) {
        if (exc instanceof java.lang.reflect.InvocationTargetException) {
            java.lang.Throwable cause = exc.getCause();
            if (!(cause instanceof java.lang.RuntimeException)) {
                throw new java.lang.RuntimeException(cause);
            }
            throw ((java.lang.RuntimeException) cause);
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m7237(java.lang.String str) {
        p094.C2004.m7241(str);
    }

    @android.annotation.SuppressLint({"NewApi"})
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static boolean m7238() {
        try {
            if (f9670 == null) {
                return android.os.Trace.isEnabled();
            }
        } catch (java.lang.NoClassDefFoundError | java.lang.NoSuchMethodError unused) {
        }
        return m7239();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static boolean m7239() {
        try {
            if (f9670 == null) {
                f9671 = android.os.Trace.class.getField("TRACE_TAG_APP").getLong(null);
                f9670 = android.os.Trace.class.getMethod("isTagEnabled", java.lang.Long.TYPE);
            }
            return ((java.lang.Boolean) f9670.invoke(null, java.lang.Long.valueOf(f9671))).booleanValue();
        } catch (java.lang.Exception e) {
            m7236("isTagEnabled", e);
            return false;
        }
    }
}
