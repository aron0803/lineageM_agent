package com.google.android.material.snackbar;

/* JADX INFO: loaded from: classes.dex */
public class SnackbarContentLayout extends android.widget.LinearLayout {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.widget.TextView f2968;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.widget.Button f2969;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f2970;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f2971;

    public SnackbarContentLayout(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p012.C0874.f3945);
        this.f2970 = typedArrayObtainStyledAttributes.getDimensionPixelSize(p012.C0874.f4102, -1);
        this.f2971 = typedArrayObtainStyledAttributes.getDimensionPixelSize(p012.C0874.f3917, -1);
        typedArrayObtainStyledAttributes.recycle();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m3415(android.view.View view, int i, int i2) {
        if (p116.C2415.m8652(view)) {
            p116.C2415.m8697(view, p116.C2415.m8695(view), i, p116.C2415.m8660(view), i2);
        } else {
            view.setPadding(view.getPaddingLeft(), i, view.getPaddingRight(), i2);
        }
    }

    public android.widget.Button getActionView() {
        return this.f2969;
    }

    public android.widget.TextView getMessageView() {
        return this.f2968;
    }

    @Override // android.view.View
    public void onFinishInflate() {
        super.onFinishInflate();
        this.f2968 = (android.widget.TextView) findViewById(p012.C0871.f3842);
        this.f2969 = (android.widget.Button) findViewById(p012.C0871.f3839);
    }

    @Override // android.widget.LinearLayout, android.view.View
    public void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        if (this.f2970 > 0) {
            int measuredWidth = getMeasuredWidth();
            int i3 = this.f2970;
            if (measuredWidth > i3) {
                i = android.view.View.MeasureSpec.makeMeasureSpec(i3, 1073741824);
                super.onMeasure(i, i2);
            }
        }
        int dimensionPixelSize = getResources().getDimensionPixelSize(p012.C0875.f4189);
        int dimensionPixelSize2 = getResources().getDimensionPixelSize(p012.C0875.f4183);
        boolean z = this.f2968.getLayout().getLineCount() > 1;
        if (!z || this.f2971 <= 0 || this.f2969.getMeasuredWidth() <= this.f2971) {
            if (!z) {
                dimensionPixelSize = dimensionPixelSize2;
            }
            if (!m3416(0, dimensionPixelSize, dimensionPixelSize)) {
                return;
            }
        } else if (!m3416(1, dimensionPixelSize, dimensionPixelSize - dimensionPixelSize2)) {
            return;
        }
        super.onMeasure(i, i2);
    }

    public void setMaxInlineActionWidth(int i) {
        this.f2971 = i;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final boolean m3416(int i, int i2, int i3) {
        boolean z;
        if (i != getOrientation()) {
            setOrientation(i);
            z = true;
        } else {
            z = false;
        }
        if (this.f2968.getPaddingTop() == i2 && this.f2968.getPaddingBottom() == i3) {
            return z;
        }
        m3415(this.f2968, i2, i3);
        return true;
    }
}
