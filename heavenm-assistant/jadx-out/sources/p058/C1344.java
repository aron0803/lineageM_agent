package p058;

/* JADX INFO: renamed from: ᬉ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1344 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m6170(android.content.Context context, int i, boolean z) {
        android.util.TypedValue typedValueM6172 = m6172(context, i);
        if (typedValueM6172 == null || typedValueM6172.type != 18) {
            return z;
        }
        return typedValueM6172.data != 0;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static int m6171(android.content.Context context, int i, java.lang.String str) {
        android.util.TypedValue typedValueM6172 = m6172(context, i);
        if (typedValueM6172 != null) {
            return typedValueM6172.data;
        }
        throw new java.lang.IllegalArgumentException(java.lang.String.format("%1$s requires a value for the %2$s attribute to be set in your app theme. You can either set the attribute in your theme or update your theme to inherit from Theme.MaterialComponents (or a descendant).", str, context.getResources().getResourceName(i)));
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static android.util.TypedValue m6172(android.content.Context context, int i) {
        android.util.TypedValue typedValue = new android.util.TypedValue();
        if (context.getTheme().resolveAttribute(i, typedValue, true)) {
            return typedValue;
        }
        return null;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static int m6173(android.view.View view, int i) {
        return m6171(view.getContext(), i, view.getClass().getCanonicalName());
    }
}
