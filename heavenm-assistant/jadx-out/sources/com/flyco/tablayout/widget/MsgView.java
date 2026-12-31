package com.flyco.tablayout.widget;

/* JADX INFO: loaded from: classes.dex */
public class MsgView extends android.widget.TextView {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean f2174;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean f2175;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.content.Context f2176;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.graphics.drawable.GradientDrawable f2177;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f2178;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f2179;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f2180;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f2181;

    public MsgView(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public int getBackgroundColor() {
        return this.f2180;
    }

    public int getCornerRadius() {
        return this.f2181;
    }

    public int getStrokeColor() {
        return this.f2179;
    }

    public int getStrokeWidth() {
        return this.f2178;
    }

    @Override // android.widget.TextView, android.view.View
    public void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        if (m2548()) {
            setCornerRadius(getHeight() / 2);
        } else {
            m2553();
        }
    }

    @Override // android.widget.TextView, android.view.View
    public void onMeasure(int i, int i2) {
        if (!m2549() || getWidth() <= 0 || getHeight() <= 0) {
            super.onMeasure(i, i2);
        } else {
            int iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(java.lang.Math.max(getWidth(), getHeight()), 1073741824);
            super.onMeasure(iMakeMeasureSpec, iMakeMeasureSpec);
        }
    }

    @Override // android.view.View
    public void setBackgroundColor(int i) {
        this.f2180 = i;
        m2553();
    }

    public void setCornerRadius(int i) {
        this.f2181 = m2551(i);
        m2553();
    }

    public void setIsRadiusHalfHeight(boolean z) {
        this.f2174 = z;
        m2553();
    }

    public void setIsWidthHeightEqual(boolean z) {
        this.f2175 = z;
        m2553();
    }

    public void setStrokeColor(int i) {
        this.f2179 = i;
        m2553();
    }

    public void setStrokeWidth(int i) {
        this.f2178 = m2551(i);
        m2553();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean m2548() {
        return this.f2174;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean m2549() {
        return this.f2175;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final void m2550(android.graphics.drawable.GradientDrawable gradientDrawable, int i, int i2) {
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(this.f2181);
        gradientDrawable.setStroke(this.f2178, i2);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int m2551(float f) {
        return (int) ((f * this.f2176.getResources().getDisplayMetrics().density) + 0.5f);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final void m2552(android.content.Context context, android.util.AttributeSet attributeSet) {
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p140.C2654.f11509);
        this.f2180 = typedArrayObtainStyledAttributes.getColor(p140.C2654.f11501, 0);
        this.f2181 = typedArrayObtainStyledAttributes.getDimensionPixelSize(p140.C2654.f11454, 0);
        this.f2178 = typedArrayObtainStyledAttributes.getDimensionPixelSize(p140.C2654.f11441, 0);
        this.f2179 = typedArrayObtainStyledAttributes.getColor(p140.C2654.f11387, 0);
        this.f2174 = typedArrayObtainStyledAttributes.getBoolean(p140.C2654.f11457, false);
        this.f2175 = typedArrayObtainStyledAttributes.getBoolean(p140.C2654.f11475, false);
        typedArrayObtainStyledAttributes.recycle();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m2553() {
        android.graphics.drawable.StateListDrawable stateListDrawable = new android.graphics.drawable.StateListDrawable();
        m2550(this.f2177, this.f2180, this.f2179);
        stateListDrawable.addState(new int[]{-16842919}, this.f2177);
        setBackground(stateListDrawable);
    }

    public MsgView(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.f2177 = new android.graphics.drawable.GradientDrawable();
        this.f2176 = context;
        m2552(context, attributeSet);
    }
}
