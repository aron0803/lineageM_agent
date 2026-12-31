package androidx.appcompat.widget;

/* JADX INFO: loaded from: classes.dex */
public class AlertDialogLayout extends androidx.appcompat.widget.C0143 {
    public AlertDialogLayout(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public static int m454(android.view.View view) {
        int iM8645 = p116.C2415.m8645(view);
        if (iM8645 > 0) {
            return iM8645;
        }
        if (view instanceof android.view.ViewGroup) {
            android.view.ViewGroup viewGroup = (android.view.ViewGroup) view;
            if (viewGroup.getChildCount() == 1) {
                return m454(viewGroup.getChildAt(0));
            }
        }
        return 0;
    }

    /* JADX WARN: Code duplicated, block: B:32:0x00a0  */
    @Override // androidx.appcompat.widget.C0143, android.view.ViewGroup, android.view.View
    public void onLayout(boolean z, int i, int i2, int i3, int i4) {
        int i5;
        int i6;
        int i7;
        int paddingLeft = getPaddingLeft();
        int i8 = i3 - i;
        int paddingRight = i8 - getPaddingRight();
        int paddingRight2 = (i8 - paddingLeft) - getPaddingRight();
        int measuredHeight = getMeasuredHeight();
        int childCount = getChildCount();
        int gravity = getGravity();
        int i9 = gravity & 112;
        int i10 = gravity & 8388615;
        int paddingTop = i9 != 16 ? i9 != 80 ? getPaddingTop() : ((getPaddingTop() + i4) - i2) - measuredHeight : getPaddingTop() + (((i4 - i2) - measuredHeight) / 2);
        android.graphics.drawable.Drawable dividerDrawable = getDividerDrawable();
        int intrinsicHeight = dividerDrawable == null ? 0 : dividerDrawable.getIntrinsicHeight();
        for (int i11 = 0; i11 < childCount; i11++) {
            android.view.View childAt = getChildAt(i11);
            if (childAt != null && childAt.getVisibility() != 8) {
                int measuredWidth = childAt.getMeasuredWidth();
                int measuredHeight2 = childAt.getMeasuredHeight();
                androidx.appcompat.widget.C0143.C0144 c0144 = (androidx.appcompat.widget.C0143.C0144) childAt.getLayoutParams();
                int i12 = ((android.widget.LinearLayout.LayoutParams) c0144).gravity;
                if (i12 < 0) {
                    i12 = i10;
                }
                int iM8950 = p116.C2478.m8950(i12, p116.C2415.m8647(this)) & 7;
                if (iM8950 != 1) {
                    if (iM8950 != 5) {
                        i7 = ((android.widget.LinearLayout.LayoutParams) c0144).leftMargin + paddingLeft;
                    } else {
                        i5 = paddingRight - measuredWidth;
                        i6 = ((android.widget.LinearLayout.LayoutParams) c0144).rightMargin;
                    }
                    int i13 = i7;
                    if (m581(i11)) {
                        paddingTop += intrinsicHeight;
                    }
                    int i14 = paddingTop + ((android.widget.LinearLayout.LayoutParams) c0144).topMargin;
                    m455(childAt, i13, i14, measuredWidth, measuredHeight2);
                    paddingTop = i14 + measuredHeight2 + ((android.widget.LinearLayout.LayoutParams) c0144).bottomMargin;
                } else {
                    i5 = ((paddingRight2 - measuredWidth) / 2) + paddingLeft + ((android.widget.LinearLayout.LayoutParams) c0144).leftMargin;
                    i6 = ((android.widget.LinearLayout.LayoutParams) c0144).rightMargin;
                }
                i7 = i5 - i6;
                int i15 = i7;
                if (m581(i11)) {
                    paddingTop += intrinsicHeight;
                }
                int i16 = paddingTop + ((android.widget.LinearLayout.LayoutParams) c0144).topMargin;
                m455(childAt, i15, i16, measuredWidth, measuredHeight2);
                paddingTop = i16 + measuredHeight2 + ((android.widget.LinearLayout.LayoutParams) c0144).bottomMargin;
            }
        }
    }

    @Override // androidx.appcompat.widget.C0143, android.view.View
    public void onMeasure(int i, int i2) {
        if (m457(i, i2)) {
            return;
        }
        super.onMeasure(i, i2);
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final void m455(android.view.View view, int i, int i2, int i3, int i4) {
        view.layout(i, i2, i3 + i, i4 + i2);
    }

    /* JADX WARN: Code duplicated, block: B:9:0x0036  */
    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final void m456(int i, int i2) {
        int i3;
        int iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(getMeasuredWidth(), 1073741824);
        int i4 = 0;
        while (i4 < i) {
            android.view.View childAt = getChildAt(i4);
            if (childAt.getVisibility() != 8) {
                androidx.appcompat.widget.C0143.C0144 c0144 = (androidx.appcompat.widget.C0143.C0144) childAt.getLayoutParams();
                if (((android.widget.LinearLayout.LayoutParams) c0144).width == -1) {
                    int i5 = ((android.widget.LinearLayout.LayoutParams) c0144).height;
                    ((android.widget.LinearLayout.LayoutParams) c0144).height = childAt.getMeasuredHeight();
                    i3 = i2;
                    measureChildWithMargins(childAt, iMakeMeasureSpec, 0, i3, 0);
                    ((android.widget.LinearLayout.LayoutParams) c0144).height = i5;
                } else {
                    i3 = i2;
                }
            } else {
                i3 = i2;
            }
            i4++;
            i2 = i3;
        }
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public final boolean m457(int i, int i2) {
        int iCombineMeasuredStates;
        int iM454;
        int measuredHeight;
        int measuredHeight2;
        int childCount = getChildCount();
        android.view.View view = null;
        android.view.View view2 = null;
        android.view.View view3 = null;
        for (int i3 = 0; i3 < childCount; i3++) {
            android.view.View childAt = getChildAt(i3);
            if (childAt.getVisibility() != 8) {
                int id = childAt.getId();
                if (id == p078.C1687.f8507) {
                    view = childAt;
                } else if (id == p078.C1687.f8498) {
                    view2 = childAt;
                } else {
                    if ((id != p078.C1687.f8506 && id != p078.C1687.f8478) || view3 != null) {
                        return false;
                    }
                    view3 = childAt;
                }
            }
        }
        int mode = android.view.View.MeasureSpec.getMode(i2);
        int size = android.view.View.MeasureSpec.getSize(i2);
        int mode2 = android.view.View.MeasureSpec.getMode(i);
        int paddingTop = getPaddingTop() + getPaddingBottom();
        if (view != null) {
            view.measure(i, 0);
            paddingTop += view.getMeasuredHeight();
            iCombineMeasuredStates = android.view.View.combineMeasuredStates(0, view.getMeasuredState());
        } else {
            iCombineMeasuredStates = 0;
        }
        if (view2 != null) {
            view2.measure(i, 0);
            iM454 = m454(view2);
            measuredHeight = view2.getMeasuredHeight() - iM454;
            paddingTop += iM454;
            iCombineMeasuredStates = android.view.View.combineMeasuredStates(iCombineMeasuredStates, view2.getMeasuredState());
        } else {
            iM454 = 0;
            measuredHeight = 0;
        }
        if (view3 != null) {
            view3.measure(i, mode == 0 ? 0 : android.view.View.MeasureSpec.makeMeasureSpec(java.lang.Math.max(0, size - paddingTop), mode));
            measuredHeight2 = view3.getMeasuredHeight();
            paddingTop += measuredHeight2;
            iCombineMeasuredStates = android.view.View.combineMeasuredStates(iCombineMeasuredStates, view3.getMeasuredState());
        } else {
            measuredHeight2 = 0;
        }
        int i4 = size - paddingTop;
        if (view2 != null) {
            int i5 = paddingTop - iM454;
            int iMin = java.lang.Math.min(i4, measuredHeight);
            if (iMin > 0) {
                i4 -= iMin;
                iM454 += iMin;
            }
            view2.measure(i, android.view.View.MeasureSpec.makeMeasureSpec(iM454, 1073741824));
            paddingTop = i5 + view2.getMeasuredHeight();
            iCombineMeasuredStates = android.view.View.combineMeasuredStates(iCombineMeasuredStates, view2.getMeasuredState());
        }
        if (view3 != null && i4 > 0) {
            view3.measure(i, android.view.View.MeasureSpec.makeMeasureSpec(measuredHeight2 + i4, mode));
            paddingTop = (paddingTop - measuredHeight2) + view3.getMeasuredHeight();
            iCombineMeasuredStates = android.view.View.combineMeasuredStates(iCombineMeasuredStates, view3.getMeasuredState());
        }
        int iMax = 0;
        for (int i6 = 0; i6 < childCount; i6++) {
            android.view.View childAt2 = getChildAt(i6);
            if (childAt2.getVisibility() != 8) {
                iMax = java.lang.Math.max(iMax, childAt2.getMeasuredWidth());
            }
        }
        setMeasuredDimension(android.view.View.resolveSizeAndState(iMax + getPaddingLeft() + getPaddingRight(), i, iCombineMeasuredStates), android.view.View.resolveSizeAndState(paddingTop, i2, 0));
        if (mode2 == 1073741824) {
            return true;
        }
        m456(childCount, i2);
        return true;
    }
}
