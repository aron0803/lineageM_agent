package p116;

/* JADX INFO: renamed from: 㳪.㬸, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2481 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.lang.reflect.Method f11029 = null;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static boolean f11030 = false;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static boolean f11031 = false;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.lang.reflect.Field f11032;

    /* JADX INFO: renamed from: 㳪.㬸$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC2482 {
        /* JADX INFO: renamed from: 䊌 */
        boolean mo8341(android.view.KeyEvent keyEvent);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m8953(android.app.Activity activity, android.view.KeyEvent keyEvent) {
        activity.onUserInteraction();
        android.view.Window window = activity.getWindow();
        if (window.hasFeature(8)) {
            android.app.ActionBar actionBar = activity.getActionBar();
            if (keyEvent.getKeyCode() == 82 && actionBar != null && m8956(actionBar, keyEvent)) {
                return true;
            }
        }
        if (window.superDispatchKeyEvent(keyEvent)) {
            return true;
        }
        android.view.View decorView = window.getDecorView();
        if (p116.C2415.m8705(decorView, keyEvent)) {
            return true;
        }
        return keyEvent.dispatch(activity, decorView != null ? decorView.getKeyDispatcherState() : null, activity);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static boolean m8954(android.app.Dialog dialog, android.view.KeyEvent keyEvent) {
        android.content.DialogInterface.OnKeyListener onKeyListenerM8955 = m8955(dialog);
        if (onKeyListenerM8955 != null && onKeyListenerM8955.onKey(dialog, keyEvent.getKeyCode(), keyEvent)) {
            return true;
        }
        android.view.Window window = dialog.getWindow();
        if (window.superDispatchKeyEvent(keyEvent)) {
            return true;
        }
        android.view.View decorView = window.getDecorView();
        if (p116.C2415.m8705(decorView, keyEvent)) {
            return true;
        }
        return keyEvent.dispatch(dialog, decorView != null ? decorView.getKeyDispatcherState() : null, dialog);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static android.content.DialogInterface.OnKeyListener m8955(android.app.Dialog dialog) {
        if (!f11030) {
            try {
                java.lang.reflect.Field declaredField = android.app.Dialog.class.getDeclaredField("mOnKeyListener");
                f11032 = declaredField;
                declaredField.setAccessible(true);
            } catch (java.lang.NoSuchFieldException unused) {
            }
            f11030 = true;
        }
        java.lang.reflect.Field field = f11032;
        if (field == null) {
            return null;
        }
        try {
            return (android.content.DialogInterface.OnKeyListener) field.get(dialog);
        } catch (java.lang.IllegalAccessException unused2) {
            return null;
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static boolean m8956(android.app.ActionBar actionBar, android.view.KeyEvent keyEvent) {
        if (!f11031) {
            try {
                f11029 = actionBar.getClass().getMethod("onMenuKeyEvent", android.view.KeyEvent.class);
            } catch (java.lang.NoSuchMethodException unused) {
            }
            f11031 = true;
        }
        java.lang.reflect.Method method = f11029;
        if (method == null) {
            return false;
        }
        try {
            return ((java.lang.Boolean) method.invoke(actionBar, keyEvent)).booleanValue();
        } catch (java.lang.IllegalAccessException | java.lang.reflect.InvocationTargetException unused2) {
            return false;
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static boolean m8957(android.view.View view, android.view.KeyEvent keyEvent) {
        return p116.C2415.m8646(view, keyEvent);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static boolean m8958(p116.C2481.InterfaceC2482 interfaceC2482, android.view.View view, android.view.Window.Callback callback, android.view.KeyEvent keyEvent) {
        if (interfaceC2482 == null) {
            return false;
        }
        if (android.os.Build.VERSION.SDK_INT >= 28) {
            return interfaceC2482.mo8341(keyEvent);
        }
        if (callback instanceof android.app.Activity) {
            return m8953((android.app.Activity) callback, keyEvent);
        }
        if (callback instanceof android.app.Dialog) {
            return m8954((android.app.Dialog) callback, keyEvent);
        }
        return (view != null && p116.C2415.m8705(view, keyEvent)) || interfaceC2482.mo8341(keyEvent);
    }
}
