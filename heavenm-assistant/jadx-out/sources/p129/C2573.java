package p129;

/* JADX INFO: renamed from: 㾾.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
@java.lang.Deprecated
public final class C2573 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.lang.reflect.Method f11225;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.lang.reflect.Method f11226;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static long f11227;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.lang.reflect.Method f11228;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static java.lang.reflect.Method f11229;

    static {
        if (android.os.Build.VERSION.SDK_INT < 29) {
            try {
                f11227 = android.os.Trace.class.getField("TRACE_TAG_APP").getLong(null);
                java.lang.Class cls = java.lang.Long.TYPE;
                f11225 = android.os.Trace.class.getMethod("isTagEnabled", cls);
                java.lang.Class cls2 = java.lang.Integer.TYPE;
                f11226 = android.os.Trace.class.getMethod("asyncTraceBegin", cls, java.lang.String.class, cls2);
                f11228 = android.os.Trace.class.getMethod("asyncTraceEnd", cls, java.lang.String.class, cls2);
                f11229 = android.os.Trace.class.getMethod("traceCounter", cls, java.lang.String.class, cls2);
            } catch (java.lang.Exception unused) {
            }
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m9282() {
        android.os.Trace.endSection();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m9283(java.lang.String str) {
        android.os.Trace.beginSection(str);
    }
}
