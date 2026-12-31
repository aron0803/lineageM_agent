package com.google.android.material.textview;

/* JADX INFO: loaded from: classes.dex */
public class MaterialTextView extends p141.C2688 {
    public MaterialTextView(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, android.R.attr.textViewStyle);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static int m3544(android.content.res.Resources.Theme theme, android.util.AttributeSet attributeSet, int i, int i2) {
        android.content.res.TypedArray typedArrayObtainStyledAttributes = theme.obtainStyledAttributes(attributeSet, p012.C0874.f4132, i, i2);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(p012.C0874.f3871, -1);
        typedArrayObtainStyledAttributes.recycle();
        return resourceId;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static int m3545(android.content.Context context, android.content.res.TypedArray typedArray, int... iArr) {
        int iM6175 = -1;
        for (int i = 0; i < iArr.length && iM6175 < 0; i++) {
            iM6175 = p058.C1345.m6175(context, typedArray, iArr[i], -1);
        }
        return iM6175;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static boolean m3546(android.content.Context context) {
        return p058.C1344.m6170(context, p012.C0869.f3797, true);
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static boolean m3547(android.content.Context context, android.content.res.Resources.Theme theme, android.util.AttributeSet attributeSet, int i, int i2) {
        android.content.res.TypedArray typedArrayObtainStyledAttributes = theme.obtainStyledAttributes(attributeSet, p012.C0874.f4132, i, i2);
        int iM3545 = m3545(context, typedArrayObtainStyledAttributes, p012.C0874.f3956, p012.C0874.f4106);
        typedArrayObtainStyledAttributes.recycle();
        return iM3545 != -1;
    }

    @Override // p141.C2688, android.widget.TextView
    public void setTextAppearance(android.content.Context context, int i) {
        super.setTextAppearance(context, i);
        if (m3546(context)) {
            m3548(context.getTheme(), i);
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final void m3548(android.content.res.Resources.Theme theme, int i) {
        android.content.res.TypedArray typedArrayObtainStyledAttributes = theme.obtainStyledAttributes(i, p012.C0874.f4071);
        int iM3545 = m3545(getContext(), typedArrayObtainStyledAttributes, p012.C0874.f3902, p012.C0874.f4147);
        typedArrayObtainStyledAttributes.recycle();
        if (iM3545 >= 0) {
            setLineHeight(iM3545);
        }
    }

    public MaterialTextView(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        this(context, attributeSet, i, 0);
    }

    public MaterialTextView(android.content.Context context, android.util.AttributeSet attributeSet, int i, int i2) {
        int iM3544;
        super(p118.C2517.m9047(context, attributeSet, i, i2), attributeSet, i);
        android.content.Context context2 = getContext();
        if (m3546(context2)) {
            android.content.res.Resources.Theme theme = context2.getTheme();
            if (m3547(context2, theme, attributeSet, i, i2) || (iM3544 = m3544(theme, attributeSet, i, i2)) == -1) {
                return;
            }
            m3548(theme, iM3544);
        }
    }
}
