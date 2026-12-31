package p116;

/* JADX INFO: renamed from: 㳪.ឡ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2408 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.reflect.Method f10968;

    static {
        if (android.os.Build.VERSION.SDK_INT == 25) {
            try {
                f10968 = android.view.ViewConfiguration.class.getDeclaredMethod("getScaledScrollFactor", null);
            } catch (java.lang.Exception unused) {
            }
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static float m8627(android.view.ViewConfiguration viewConfiguration, android.content.Context context) {
        return android.os.Build.VERSION.SDK_INT >= 26 ? viewConfiguration.getScaledHorizontalScrollFactor() : m8629(viewConfiguration, context);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static int m8628(android.view.ViewConfiguration viewConfiguration) {
        return android.os.Build.VERSION.SDK_INT >= 28 ? viewConfiguration.getScaledHoverSlop() : viewConfiguration.getScaledTouchSlop() / 2;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static float m8629(android.view.ViewConfiguration viewConfiguration, android.content.Context context) {
        java.lang.reflect.Method method;
        if (android.os.Build.VERSION.SDK_INT >= 25 && (method = f10968) != null) {
            try {
                return ((java.lang.Integer) method.invoke(viewConfiguration, null)).intValue();
            } catch (java.lang.Exception unused) {
            }
        }
        android.util.TypedValue typedValue = new android.util.TypedValue();
        if (context.getTheme().resolveAttribute(android.R.attr.listPreferredItemHeight, typedValue, true)) {
            return typedValue.getDimension(context.getResources().getDisplayMetrics());
        }
        return 0.0f;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static float m8630(android.view.ViewConfiguration viewConfiguration, android.content.Context context) {
        return android.os.Build.VERSION.SDK_INT >= 26 ? viewConfiguration.getScaledVerticalScrollFactor() : m8629(viewConfiguration, context);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static boolean m8631(android.view.ViewConfiguration viewConfiguration, android.content.Context context) {
        if (android.os.Build.VERSION.SDK_INT >= 28) {
            return viewConfiguration.shouldShowMenuShortcutsWhenKeyboardPresent();
        }
        android.content.res.Resources resources = context.getResources();
        int identifier = resources.getIdentifier("config_showMenuShortcutsWhenKeyboardPresent", "bool", "android");
        return identifier != 0 && resources.getBoolean(identifier);
    }
}
