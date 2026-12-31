package p101;

/* JADX INFO: renamed from: 㛩.ᜩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2081 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final int[] f9823 = {p012.C0869.f3802};

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final int[] f9822 = {p012.C0869.f3819};

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static android.content.res.TypedArray m7487(android.content.Context context, android.util.AttributeSet attributeSet, int[] iArr, int i, int i2, int... iArr2) {
        m7489(context, attributeSet, i, i2);
        m7494(context, attributeSet, iArr, i, i2, iArr2);
        return context.obtainStyledAttributes(attributeSet, iArr, i, i2);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static p141.C2689 m7488(android.content.Context context, android.util.AttributeSet attributeSet, int[] iArr, int i, int i2, int... iArr2) {
        m7489(context, attributeSet, i, i2);
        m7494(context, attributeSet, iArr, i, i2, iArr2);
        return p141.C2689.m9561(context, attributeSet, iArr, i, i2);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m7489(android.content.Context context, android.util.AttributeSet attributeSet, int i, int i2) {
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p012.C0874.f4044, i, i2);
        boolean z = typedArrayObtainStyledAttributes.getBoolean(p012.C0874.f3968, false);
        typedArrayObtainStyledAttributes.recycle();
        if (z) {
            android.util.TypedValue typedValue = new android.util.TypedValue();
            if (!context.getTheme().resolveAttribute(p012.C0869.f3801, typedValue, true) || (typedValue.type == 18 && typedValue.data == 0)) {
                m7490(context);
            }
        }
        m7492(context);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static void m7490(android.content.Context context) {
        m7495(context, f9822, "Theme.MaterialComponents");
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static boolean m7491(android.content.Context context, android.util.AttributeSet attributeSet, int[] iArr, int i, int i2, int... iArr2) {
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, iArr, i, i2);
        for (int i3 : iArr2) {
            if (typedArrayObtainStyledAttributes.getResourceId(i3, -1) == -1) {
                typedArrayObtainStyledAttributes.recycle();
                return false;
            }
        }
        typedArrayObtainStyledAttributes.recycle();
        return true;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m7492(android.content.Context context) {
        m7495(context, f9823, "Theme.AppCompat");
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static boolean m7493(android.content.Context context, int[] iArr) {
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(iArr);
        for (int i = 0; i < iArr.length; i++) {
            if (!typedArrayObtainStyledAttributes.hasValue(i)) {
                typedArrayObtainStyledAttributes.recycle();
                return false;
            }
        }
        typedArrayObtainStyledAttributes.recycle();
        return true;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static void m7494(android.content.Context context, android.util.AttributeSet attributeSet, int[] iArr, int i, int i2, int... iArr2) {
        boolean zM7491;
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p012.C0874.f4044, i, i2);
        if (!typedArrayObtainStyledAttributes.getBoolean(p012.C0874.f3995, false)) {
            typedArrayObtainStyledAttributes.recycle();
            return;
        }
        if (iArr2 == null || iArr2.length == 0) {
            zM7491 = typedArrayObtainStyledAttributes.getResourceId(p012.C0874.f4004, -1) != -1;
        } else {
            zM7491 = m7491(context, attributeSet, iArr, i, i2, iArr2);
        }
        typedArrayObtainStyledAttributes.recycle();
        if (!zM7491) {
            throw new java.lang.IllegalArgumentException("This component requires that you specify a valid TextAppearance attribute. Update your app theme to inherit from Theme.MaterialComponents (or a descendant).");
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static void m7495(android.content.Context context, int[] iArr, java.lang.String str) {
        if (m7493(context, iArr)) {
            return;
        }
        throw new java.lang.IllegalArgumentException("The style on this component requires your app theme to be " + str + " (or a descendant).");
    }
}
