package p141;

/* JADX INFO: renamed from: 䆛.ỽ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2695 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.reflect.Method f11595;

    static {
        try {
            java.lang.reflect.Method declaredMethod = android.view.View.class.getDeclaredMethod("computeFitSystemWindows", android.graphics.Rect.class, android.graphics.Rect.class);
            f11595 = declaredMethod;
            if (declaredMethod.isAccessible()) {
                return;
            }
            f11595.setAccessible(true);
        } catch (java.lang.NoSuchMethodException unused) {
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m9611(android.view.View view) {
        return p116.C2415.m8647(view) == 1;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static void m9612(android.view.View view) {
        try {
            java.lang.reflect.Method method = view.getClass().getMethod("makeOptionalFitsSystemWindows", null);
            if (!method.isAccessible()) {
                method.setAccessible(true);
            }
            method.invoke(view, null);
        } catch (java.lang.IllegalAccessException | java.lang.NoSuchMethodException | java.lang.reflect.InvocationTargetException unused) {
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m9613(android.view.View view, android.graphics.Rect rect, android.graphics.Rect rect2) {
        java.lang.reflect.Method method = f11595;
        if (method != null) {
            try {
                method.invoke(view, rect, rect2);
            } catch (java.lang.Exception unused) {
            }
        }
    }
}
