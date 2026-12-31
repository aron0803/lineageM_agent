package p066;

/* JADX INFO: renamed from: Ṝ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
@android.annotation.SuppressLint({"PrivateConstructorForUtilityClass"})
public class C1488 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.lang.Object f7913 = new java.lang.Object();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final java.lang.Object f7912 = new java.lang.Object();

    /* JADX INFO: renamed from: Ṝ.Ⲩ$ᡋ, reason: contains not printable characters */
    public static class C1489 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static java.io.File[] m6516(android.content.Context context, java.lang.String str) {
            return context.getExternalFilesDirs(str);
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static java.io.File[] m6517(android.content.Context context) {
            return context.getObbDirs();
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static java.io.File[] m6518(android.content.Context context) {
            return context.getExternalCacheDirs();
        }
    }

    /* JADX INFO: renamed from: Ṝ.Ⲩ$ⰼ, reason: contains not printable characters */
    public static class C1490 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static android.graphics.drawable.Drawable m6519(android.content.Context context, int i) {
            return context.getDrawable(i);
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static java.io.File m6520(android.content.Context context) {
            return context.getNoBackupFilesDir();
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static java.io.File m6521(android.content.Context context) {
            return context.getCodeCacheDir();
        }
    }

    /* JADX INFO: renamed from: Ṝ.Ⲩ$Ⲩ, reason: contains not printable characters */
    public static class C1491 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static void m6522(android.content.Context context, android.content.Intent intent, android.os.Bundle bundle) {
            context.startActivity(intent, bundle);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static void m6523(android.content.Context context, android.content.Intent[] intentArr, android.os.Bundle bundle) {
            context.startActivities(intentArr, bundle);
        }
    }

    /* JADX INFO: renamed from: Ṝ.Ⲩ$㷘, reason: contains not printable characters */
    public static class C1492 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static <T> T m6524(android.content.Context context, java.lang.Class<T> cls) {
            return (T) context.getSystemService(cls);
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static java.lang.String m6525(android.content.Context context, java.lang.Class<?> cls) {
            return context.getSystemServiceName(cls);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static int m6526(android.content.Context context, int i) {
            return context.getColor(i);
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static android.content.res.ColorStateList m6510(android.content.Context context, int i) {
        return p079.C1696.m6942(context.getResources(), i, context.getTheme());
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static android.graphics.drawable.Drawable m6511(android.content.Context context, int i) {
        return p066.C1488.C1490.m6519(context, i);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static boolean m6512(android.content.Context context, android.content.Intent[] intentArr, android.os.Bundle bundle) {
        p066.C1488.C1491.m6523(context, intentArr, bundle);
        return true;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static int m6513(android.content.Context context, int i) {
        return p066.C1488.C1492.m6526(context, i);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.io.File[] m6514(android.content.Context context) {
        return p066.C1488.C1489.m6518(context);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static java.io.File[] m6515(android.content.Context context, java.lang.String str) {
        return p066.C1488.C1489.m6516(context, str);
    }
}
