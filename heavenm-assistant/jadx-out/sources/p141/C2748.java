package p141;

/* JADX INFO: renamed from: 䆛.䆚, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2748 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.lang.ThreadLocal<android.util.TypedValue> f11796 = new java.lang.ThreadLocal<>();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final int[] f11793 = {-16842910};

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final int[] f11794 = {android.R.attr.state_focused};

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final int[] f11798 = {android.R.attr.state_activated};

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final int[] f11800 = {android.R.attr.state_pressed};

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final int[] f11795 = {android.R.attr.state_checked};

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static final int[] f11797 = {android.R.attr.state_selected};

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static final int[] f11791 = {-16842919, -16842908};

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static final int[] f11792 = new int[0];

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static final int[] f11799 = new int[1];

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static int m9798(android.content.Context context, int i) {
        android.content.res.ColorStateList colorStateListM9803 = m9803(context, i);
        if (colorStateListM9803 != null && colorStateListM9803.isStateful()) {
            return colorStateListM9803.getColorForState(f11793, colorStateListM9803.getDefaultColor());
        }
        android.util.TypedValue typedValueM9800 = m9800();
        context.getTheme().resolveAttribute(android.R.attr.disabledAlpha, typedValueM9800, true);
        return m9802(context, i, typedValueM9800.getFloat());
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static int m9799(android.content.Context context, int i) {
        int[] iArr = f11799;
        iArr[0] = i;
        p141.C2689 c2689M9563 = p141.C2689.m9563(context, null, iArr);
        try {
            return c2689M9563.m9570(0, 0);
        } finally {
            c2689M9563.m9573();
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static android.util.TypedValue m9800() {
        java.lang.ThreadLocal<android.util.TypedValue> threadLocal = f11796;
        android.util.TypedValue typedValue = threadLocal.get();
        if (typedValue != null) {
            return typedValue;
        }
        android.util.TypedValue typedValue2 = new android.util.TypedValue();
        threadLocal.set(typedValue2);
        return typedValue2;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m9801(android.view.View view, android.content.Context context) {
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(p078.C1691.f8664);
        try {
            if (!typedArrayObtainStyledAttributes.hasValue(p078.C1691.f8739)) {
                view.getClass().toString();
            }
        } finally {
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static int m9802(android.content.Context context, int i, float f) {
        int iM9799 = m9799(context, i);
        return p029.C1106.m5250(iM9799, java.lang.Math.round(android.graphics.Color.alpha(iM9799) * f));
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static android.content.res.ColorStateList m9803(android.content.Context context, int i) {
        int[] iArr = f11799;
        iArr[0] = i;
        p141.C2689 c2689M9563 = p141.C2689.m9563(context, null, iArr);
        try {
            return c2689M9563.m9571(0);
        } finally {
            c2689M9563.m9573();
        }
    }
}
