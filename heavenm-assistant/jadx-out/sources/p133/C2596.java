package p133;

/* JADX INFO: renamed from: 䂄.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2596 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m9318() {
        try {
            return java.lang.Class.forName("android.os.Looper").getDeclaredMethod("getMainLooper", null).invoke(null, null) != null;
        } catch (java.lang.ClassNotFoundException | java.lang.IllegalAccessException | java.lang.NoSuchMethodException | java.lang.reflect.InvocationTargetException unused) {
            return false;
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static p133.AbstractC2598 m9319() {
        try {
            int i = org.greenrobot.eventbus.android.AndroidComponentsImpl.f3655;
            return (p133.AbstractC2598) org.greenrobot.eventbus.android.AndroidComponentsImpl.class.getConstructor(null).newInstance(null);
        } catch (java.lang.Throwable unused) {
            return null;
        }
    }
}
