package p112;

/* JADX INFO: renamed from: 㫗.䅮, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2315 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static boolean f10744;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean f10745;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.lang.Class<?> f10746;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static boolean f10747;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.reflect.Field f10748;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static java.lang.reflect.Field f10749;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static boolean f10750;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static java.lang.reflect.Field f10751;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m8431(android.content.res.Resources resources) {
        java.lang.Object obj;
        if (!f10744) {
            try {
                java.lang.reflect.Field declaredField = android.content.res.Resources.class.getDeclaredField("mResourcesImpl");
                f10749 = declaredField;
                declaredField.setAccessible(true);
            } catch (java.lang.NoSuchFieldException unused) {
            }
            f10744 = true;
        }
        java.lang.reflect.Field field = f10749;
        if (field == null) {
            return;
        }
        java.lang.Object obj2 = null;
        try {
            obj = field.get(resources);
        } catch (java.lang.IllegalAccessException unused2) {
            obj = null;
        }
        if (obj == null) {
            return;
        }
        if (!f10745) {
            try {
                java.lang.reflect.Field declaredField2 = obj.getClass().getDeclaredField("mDrawableCache");
                f10748 = declaredField2;
                declaredField2.setAccessible(true);
            } catch (java.lang.NoSuchFieldException unused3) {
            }
            f10745 = true;
        }
        java.lang.reflect.Field field2 = f10748;
        if (field2 != null) {
            try {
                obj2 = field2.get(obj);
            } catch (java.lang.IllegalAccessException unused4) {
            }
        }
        if (obj2 != null) {
            m8432(obj2);
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static void m8432(java.lang.Object obj) {
        android.util.LongSparseArray longSparseArray;
        if (!f10750) {
            try {
                f10746 = java.lang.Class.forName("android.content.res.ThemedResourceCache");
            } catch (java.lang.ClassNotFoundException unused) {
            }
            f10750 = true;
        }
        java.lang.Class<?> cls = f10746;
        if (cls == null) {
            return;
        }
        if (!f10747) {
            try {
                java.lang.reflect.Field declaredField = cls.getDeclaredField("mUnthemedEntries");
                f10751 = declaredField;
                declaredField.setAccessible(true);
            } catch (java.lang.NoSuchFieldException unused2) {
            }
            f10747 = true;
        }
        java.lang.reflect.Field field = f10751;
        if (field == null) {
            return;
        }
        try {
            longSparseArray = (android.util.LongSparseArray) field.get(obj);
        } catch (java.lang.IllegalAccessException unused3) {
            longSparseArray = null;
        }
        if (longSparseArray != null) {
            longSparseArray.clear();
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m8433(android.content.res.Resources resources) {
        if (android.os.Build.VERSION.SDK_INT >= 28) {
            return;
        }
        m8431(resources);
    }
}
