package com.google.android.material.snackbar;

/* JADX INFO: loaded from: classes.dex */
public final class Snackbar$SnackbarLayout extends p028.C1089 {
    public Snackbar$SnackbarLayout(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    @Override // android.widget.FrameLayout, android.view.View
    public void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        int childCount = getChildCount();
        int measuredWidth = (getMeasuredWidth() - getPaddingLeft()) - getPaddingRight();
        for (int i3 = 0; i3 < childCount; i3++) {
            android.view.View childAt = getChildAt(i3);
            if (childAt.getLayoutParams().width == -1) {
                childAt.measure(android.view.View.MeasureSpec.makeMeasureSpec(measuredWidth, 1073741824), android.view.View.MeasureSpec.makeMeasureSpec(childAt.getMeasuredHeight(), 1073741824));
            }
        }
    }

    @Override // p028.C1089, android.view.View
    public /* bridge */ /* synthetic */ void setBackground(android.graphics.drawable.Drawable drawable) {
        super.setBackground(drawable);
    }

    @Override // p028.C1089, android.view.View
    public /* bridge */ /* synthetic */ void setBackgroundDrawable(android.graphics.drawable.Drawable drawable) {
        super.setBackgroundDrawable(drawable);
    }

    @Override // p028.C1089, android.view.View
    public /* bridge */ /* synthetic */ void setBackgroundTintList(android.content.res.ColorStateList colorStateList) {
        super.setBackgroundTintList(colorStateList);
    }

    @Override // p028.C1089, android.view.View
    public /* bridge */ /* synthetic */ void setBackgroundTintMode(android.graphics.PorterDuff.Mode mode) {
        super.setBackgroundTintMode(mode);
    }

    @Override // p028.C1089, android.view.View
    public /* bridge */ /* synthetic */ void setOnClickListener(android.view.View.OnClickListener onClickListener) {
        super.setOnClickListener(onClickListener);
    }
}
