package p030;

/* JADX INFO: renamed from: ᐔ.ᔫ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1115 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static int f4839 = -1;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    @android.annotation.SuppressLint({"StaticFieldLeak"})
    public static android.content.Context f4840;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.Class<?> f4841;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m5285(java.lang.Throwable th) {
        m5288("LIBSU", th);
    }

    @android.annotation.SuppressLint({"PrivateApi"})
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static android.content.Context m5286() {
        if (f4840 == null) {
            try {
                f4840 = m5290((android.content.Context) java.lang.Class.forName("android.app.ActivityThread").getMethod("currentApplication", null).invoke(null, null));
            } catch (java.lang.Exception e) {
                m5285(e);
            }
        }
        return f4840;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static boolean m5287(java.util.Collection<?> collection) {
        if (f4841 == null) {
            f4841 = java.util.Collections.synchronizedCollection(java.util.Collections.EMPTY_LIST).getClass();
        }
        return f4841.isInstance(collection);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static synchronized void m5289(boolean z) {
        f4839 = z ? 2 : 0;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static android.content.Context m5290(android.content.Context context) {
        while (context instanceof android.content.ContextWrapper) {
            context = ((android.content.ContextWrapper) context).getBaseContext();
        }
        return context;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static synchronized java.lang.Boolean m5291() {
        int i = f4839;
        if (i >= 0) {
            if (i == 0) {
                return java.lang.Boolean.FALSE;
            }
            if (i != 2) {
                return null;
            }
            return java.lang.Boolean.TRUE;
        }
        if (android.os.Process.myUid() == 0) {
            f4839 = 2;
            return java.lang.Boolean.TRUE;
        }
        for (java.lang.String str : java.lang.System.getenv("PATH").split(":")) {
            if (new java.io.File(str, "su").canExecute()) {
                f4839 = 1;
                return null;
            }
        }
        f4839 = 0;
        return java.lang.Boolean.FALSE;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m5288(java.lang.String str, java.lang.Throwable th) {
    }
}
