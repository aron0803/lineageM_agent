package com.google.android.material.datepicker;

/* JADX INFO: renamed from: com.google.android.material.datepicker.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C0632 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.content.res.ColorStateList f2808;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.content.res.ColorStateList f2809;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final p124.C2548 f2810;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.graphics.Rect f2811;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final android.content.res.ColorStateList f2812;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final int f2813;

    public C0632(android.content.res.ColorStateList colorStateList, android.content.res.ColorStateList colorStateList2, android.content.res.ColorStateList colorStateList3, int i, p124.C2548 c2548, android.graphics.Rect rect) {
        p132.C2588.m9305(rect.left);
        p132.C2588.m9305(rect.top);
        p132.C2588.m9305(rect.right);
        p132.C2588.m9305(rect.bottom);
        this.f2811 = rect;
        this.f2808 = colorStateList2;
        this.f2809 = colorStateList;
        this.f2812 = colorStateList3;
        this.f2813 = i;
        this.f2810 = c2548;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static com.google.android.material.datepicker.C0632 m3207(android.content.Context context, int i) {
        p132.C2588.m9307(i != 0, "Cannot create a CalendarItemStyle with a styleResId of 0");
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(i, p012.C0874.f4029);
        android.graphics.Rect rect = new android.graphics.Rect(typedArrayObtainStyledAttributes.getDimensionPixelOffset(p012.C0874.f3951, 0), typedArrayObtainStyledAttributes.getDimensionPixelOffset(p012.C0874.f4086, 0), typedArrayObtainStyledAttributes.getDimensionPixelOffset(p012.C0874.f3976, 0), typedArrayObtainStyledAttributes.getDimensionPixelOffset(p012.C0874.f4100, 0));
        android.content.res.ColorStateList colorStateListM6177 = p058.C1345.m6177(context, typedArrayObtainStyledAttributes, p012.C0874.f4110);
        android.content.res.ColorStateList colorStateListM6178 = p058.C1345.m6177(context, typedArrayObtainStyledAttributes, p012.C0874.f4020);
        android.content.res.ColorStateList colorStateListM6179 = p058.C1345.m6177(context, typedArrayObtainStyledAttributes, p012.C0874.f4057);
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(p012.C0874.f4018, 0);
        p124.C2548 c2548M9200 = p124.C2548.m9147(context, typedArrayObtainStyledAttributes.getResourceId(p012.C0874.f3981, 0), typedArrayObtainStyledAttributes.getResourceId(p012.C0874.f3873, 0)).m9200();
        typedArrayObtainStyledAttributes.recycle();
        return new com.google.android.material.datepicker.C0632(colorStateListM6177, colorStateListM6178, colorStateListM6179, dimensionPixelSize, c2548M9200, rect);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int m3208() {
        return this.f2811.bottom;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int m3209() {
        return this.f2811.top;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m3210(android.widget.TextView textView) {
        p124.C2544 c2544 = new p124.C2544();
        p124.C2544 c2545 = new p124.C2544();
        c2544.setShapeAppearanceModel(this.f2810);
        c2545.setShapeAppearanceModel(this.f2810);
        c2544.m9113(this.f2809);
        c2544.m9116(this.f2813, this.f2812);
        textView.setTextColor(this.f2808);
        android.graphics.drawable.RippleDrawable rippleDrawable = new android.graphics.drawable.RippleDrawable(this.f2808.withAlpha(30), c2544, c2545);
        android.graphics.Rect rect = this.f2811;
        p116.C2415.m8717(textView, new android.graphics.drawable.InsetDrawable((android.graphics.drawable.Drawable) rippleDrawable, rect.left, rect.top, rect.right, rect.bottom));
    }
}
