package p101;

/* JADX INFO: renamed from: 㛩.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2083 extends android.view.ViewGroup {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f9826;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f9827;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean f9828;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f9829;

    public C2083(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static int m7499(int i, int i2, int i3) {
        if (i2 != Integer.MIN_VALUE) {
            return i2 != 1073741824 ? i3 : i;
        }
        return java.lang.Math.min(i3, i);
    }

    public int getItemSpacing() {
        return this.f9827;
    }

    public int getLineSpacing() {
        return this.f9826;
    }

    public int getRowCount() {
        return this.f9829;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onLayout(boolean z, int i, int i2, int i3, int i4) {
        int iM8918;
        int iM8916;
        if (getChildCount() == 0) {
            this.f9829 = 0;
            return;
        }
        this.f9829 = 1;
        boolean z2 = p116.C2415.m8647(this) == 1;
        int paddingRight = z2 ? getPaddingRight() : getPaddingLeft();
        int paddingLeft = z2 ? getPaddingLeft() : getPaddingRight();
        int paddingTop = getPaddingTop();
        int i5 = (i3 - i) - paddingLeft;
        int measuredWidth = paddingRight;
        int i6 = paddingTop;
        for (int i7 = 0; i7 < getChildCount(); i7++) {
            android.view.View childAt = getChildAt(i7);
            if (childAt.getVisibility() == 8) {
                childAt.setTag(p012.C0871.f3847, -1);
            } else {
                android.view.ViewGroup.LayoutParams layoutParams = childAt.getLayoutParams();
                if (layoutParams instanceof android.view.ViewGroup.MarginLayoutParams) {
                    android.view.ViewGroup.MarginLayoutParams marginLayoutParams = (android.view.ViewGroup.MarginLayoutParams) layoutParams;
                    iM8916 = p116.C2458.m8916(marginLayoutParams);
                    iM8918 = p116.C2458.m8918(marginLayoutParams);
                } else {
                    iM8918 = 0;
                    iM8916 = 0;
                }
                int measuredWidth2 = measuredWidth + iM8916 + childAt.getMeasuredWidth();
                if (!this.f9828 && measuredWidth2 > i5) {
                    i6 = this.f9826 + paddingTop;
                    this.f9829++;
                    measuredWidth = paddingRight;
                }
                childAt.setTag(p012.C0871.f3847, java.lang.Integer.valueOf(this.f9829 - 1));
                int i8 = measuredWidth + iM8916;
                int measuredWidth3 = childAt.getMeasuredWidth() + i8;
                int measuredHeight = childAt.getMeasuredHeight() + i6;
                if (z2) {
                    childAt.layout(i5 - measuredWidth3, i6, (i5 - measuredWidth) - iM8916, measuredHeight);
                } else {
                    childAt.layout(i8, i6, measuredWidth3, measuredHeight);
                }
                measuredWidth += iM8916 + iM8918 + childAt.getMeasuredWidth() + this.f9827;
                paddingTop = measuredHeight;
            }
        }
    }

    @Override // android.view.View
    public void onMeasure(int i, int i2) {
        int i3;
        int i4;
        int paddingLeft;
        int size = android.view.View.MeasureSpec.getSize(i);
        int mode = android.view.View.MeasureSpec.getMode(i);
        int size2 = android.view.View.MeasureSpec.getSize(i2);
        int mode2 = android.view.View.MeasureSpec.getMode(i2);
        int i5 = (mode == Integer.MIN_VALUE || mode == 1073741824) ? size : Integer.MAX_VALUE;
        int paddingLeft2 = getPaddingLeft();
        int paddingTop = getPaddingTop();
        int paddingRight = i5 - getPaddingRight();
        int i6 = paddingTop;
        int i7 = 0;
        for (int i8 = 0; i8 < getChildCount(); i8++) {
            android.view.View childAt = getChildAt(i8);
            if (childAt.getVisibility() != 8) {
                measureChild(childAt, i, i2);
                android.view.ViewGroup.LayoutParams layoutParams = childAt.getLayoutParams();
                if (layoutParams instanceof android.view.ViewGroup.MarginLayoutParams) {
                    android.view.ViewGroup.MarginLayoutParams marginLayoutParams = (android.view.ViewGroup.MarginLayoutParams) layoutParams;
                    i3 = marginLayoutParams.leftMargin;
                    i4 = marginLayoutParams.rightMargin;
                } else {
                    i3 = 0;
                    i4 = 0;
                }
                int i9 = paddingLeft2;
                if (paddingLeft2 + i3 + childAt.getMeasuredWidth() <= paddingRight || mo3009()) {
                    paddingLeft = i9;
                } else {
                    paddingLeft = getPaddingLeft();
                    i6 = this.f9826 + paddingTop;
                }
                int measuredWidth = paddingLeft + i3 + childAt.getMeasuredWidth();
                int measuredHeight = i6 + childAt.getMeasuredHeight();
                if (measuredWidth > i7) {
                    i7 = measuredWidth;
                }
                paddingLeft2 = paddingLeft + i3 + i4 + childAt.getMeasuredWidth() + this.f9827;
                if (i8 == getChildCount() - 1) {
                    i7 += i4;
                }
                paddingTop = measuredHeight;
            }
        }
        setMeasuredDimension(m7499(size, mode, i7 + getPaddingRight()), m7499(size2, mode2, paddingTop + getPaddingBottom()));
    }

    public void setItemSpacing(int i) {
        this.f9827 = i;
    }

    public void setLineSpacing(int i) {
        this.f9826 = i;
    }

    public void setSingleLine(boolean z) {
        this.f9828 = z;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int m7500(android.view.View view) {
        java.lang.Object tag = view.getTag(p012.C0871.f3847);
        if (tag instanceof java.lang.Integer) {
            return ((java.lang.Integer) tag).intValue();
        }
        return -1;
    }

    /* JADX INFO: renamed from: ⰼ */
    public boolean mo3009() {
        return this.f9828;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final void m7501(android.content.Context context, android.util.AttributeSet attributeSet) {
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.getTheme().obtainStyledAttributes(attributeSet, p012.C0874.f4076, 0, 0);
        this.f9826 = typedArrayObtainStyledAttributes.getDimensionPixelSize(p012.C0874.f4014, 0);
        this.f9827 = typedArrayObtainStyledAttributes.getDimensionPixelSize(p012.C0874.f3974, 0);
        typedArrayObtainStyledAttributes.recycle();
    }

    public C2083(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.f9828 = false;
        m7501(context, attributeSet);
    }
}
