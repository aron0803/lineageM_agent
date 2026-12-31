package androidx.appcompat.widget;

/* JADX INFO: renamed from: androidx.appcompat.widget.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0143 extends android.view.ViewGroup {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public float f688;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public int f689;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public int f690;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean f691;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public int f692;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean f693;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f694;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f695;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f696;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int[] f697;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f698;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f699;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public int[] f700;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public int f701;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f702;

    /* JADX INFO: renamed from: androidx.appcompat.widget.ᡋ$Ⲩ, reason: contains not printable characters */
    public static class C0144 extends android.widget.LinearLayout.LayoutParams {
        public C0144(android.content.Context context, android.util.AttributeSet attributeSet) {
            super(context, attributeSet);
        }

        public C0144(int i, int i2) {
            super(i, i2);
        }

        public C0144(android.view.ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
        }
    }

    public C0143(android.content.Context context) {
        this(context, null);
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    private void m577(android.view.View view, int i, int i2, int i3, int i4) {
        view.layout(i, i2, i3 + i, i4 + i2);
    }

    /* JADX WARN: Code duplicated, block: B:9:0x0036  */
    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    private void m578(int i, int i2) {
        int i3;
        int iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(getMeasuredWidth(), 1073741824);
        int i4 = 0;
        while (i4 < i) {
            android.view.View viewM593 = m593(i4);
            if (viewM593.getVisibility() != 8) {
                androidx.appcompat.widget.C0143.C0144 c0144 = (androidx.appcompat.widget.C0143.C0144) viewM593.getLayoutParams();
                if (((android.widget.LinearLayout.LayoutParams) c0144).width == -1) {
                    int i5 = ((android.widget.LinearLayout.LayoutParams) c0144).height;
                    ((android.widget.LinearLayout.LayoutParams) c0144).height = viewM593.getMeasuredHeight();
                    i3 = i2;
                    measureChildWithMargins(viewM593, iMakeMeasureSpec, 0, i3, 0);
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

    @Override // android.view.ViewGroup
    public boolean checkLayoutParams(android.view.ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof androidx.appcompat.widget.C0143.C0144;
    }

    @Override // android.view.View
    public int getBaseline() {
        int i;
        if (this.f694 < 0) {
            return super.getBaseline();
        }
        int childCount = getChildCount();
        int i2 = this.f694;
        if (childCount <= i2) {
            throw new java.lang.RuntimeException("mBaselineAlignedChildIndex of LinearLayout set to an index that is out of bounds.");
        }
        android.view.View childAt = getChildAt(i2);
        int baseline = childAt.getBaseline();
        if (baseline == -1) {
            if (this.f694 == 0) {
                return -1;
            }
            throw new java.lang.RuntimeException("mBaselineAlignedChildIndex of LinearLayout points to a View that doesn't know how to get its baseline.");
        }
        int bottom = this.f698;
        if (this.f702 == 1 && (i = this.f695 & 112) != 48) {
            if (i == 16) {
                bottom += ((((getBottom() - getTop()) - getPaddingTop()) - getPaddingBottom()) - this.f696) / 2;
            } else if (i == 80) {
                bottom = ((getBottom() - getTop()) - getPaddingBottom()) - this.f696;
            }
        }
        return bottom + ((android.widget.LinearLayout.LayoutParams) ((androidx.appcompat.widget.C0143.C0144) childAt.getLayoutParams())).topMargin + baseline;
    }

    public int getBaselineAlignedChildIndex() {
        return this.f694;
    }

    public android.graphics.drawable.Drawable getDividerDrawable() {
        return this.f699;
    }

    public int getDividerPadding() {
        return this.f689;
    }

    public int getDividerWidth() {
        return this.f701;
    }

    public int getGravity() {
        return this.f695;
    }

    public int getOrientation() {
        return this.f702;
    }

    public int getShowDividers() {
        return this.f690;
    }

    public int getVirtualChildCount() {
        return getChildCount();
    }

    public float getWeightSum() {
        return this.f688;
    }

    @Override // android.view.View
    public void onDraw(android.graphics.Canvas canvas) {
        if (this.f699 == null) {
            return;
        }
        if (this.f702 == 1) {
            m587(canvas);
        } else {
            m594(canvas);
        }
    }

    @Override // android.view.View
    public void onInitializeAccessibilityEvent(android.view.accessibility.AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(accessibilityEvent);
        accessibilityEvent.setClassName("androidx.appcompat.widget.LinearLayoutCompat");
    }

    @Override // android.view.View
    public void onInitializeAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setClassName("androidx.appcompat.widget.LinearLayoutCompat");
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onLayout(boolean z, int i, int i2, int i3, int i4) {
        if (this.f702 == 1) {
            m590(i, i2, i3, i4);
        } else {
            m589(i, i2, i3, i4);
        }
    }

    @Override // android.view.View
    public void onMeasure(int i, int i2) {
        if (this.f702 == 1) {
            m582(i, i2);
        } else {
            m586(i, i2);
        }
    }

    public void setBaselineAligned(boolean z) {
        this.f693 = z;
    }

    public void setBaselineAlignedChildIndex(int i) {
        if (i >= 0 && i < getChildCount()) {
            this.f694 = i;
            return;
        }
        throw new java.lang.IllegalArgumentException("base aligned child index out of range (0, " + getChildCount() + ")");
    }

    public void setDividerDrawable(android.graphics.drawable.Drawable drawable) {
        if (drawable == this.f699) {
            return;
        }
        this.f699 = drawable;
        if (drawable != null) {
            this.f701 = drawable.getIntrinsicWidth();
            this.f692 = drawable.getIntrinsicHeight();
        } else {
            this.f701 = 0;
            this.f692 = 0;
        }
        setWillNotDraw(drawable == null);
        requestLayout();
    }

    public void setDividerPadding(int i) {
        this.f689 = i;
    }

    public void setGravity(int i) {
        if (this.f695 != i) {
            if ((8388615 & i) == 0) {
                i |= 8388611;
            }
            if ((i & 112) == 0) {
                i |= 48;
            }
            this.f695 = i;
            requestLayout();
        }
    }

    public void setHorizontalGravity(int i) {
        int i2 = i & 8388615;
        int i3 = this.f695;
        if ((8388615 & i3) != i2) {
            this.f695 = i2 | ((-8388616) & i3);
            requestLayout();
        }
    }

    public void setMeasureWithLargestChildEnabled(boolean z) {
        this.f691 = z;
    }

    public void setOrientation(int i) {
        if (this.f702 != i) {
            this.f702 = i;
            requestLayout();
        }
    }

    public void setShowDividers(int i) {
        if (i != this.f690) {
            requestLayout();
        }
        this.f690 = i;
    }

    public void setVerticalGravity(int i) {
        int i2 = i & 112;
        int i3 = this.f695;
        if ((i3 & 112) != i2) {
            this.f695 = i2 | (i3 & (-113));
            requestLayout();
        }
    }

    public void setWeightSum(float f) {
        this.f688 = java.lang.Math.max(0.0f, f);
    }

    @Override // android.view.ViewGroup
    public boolean shouldDelayChildPressedState() {
        return false;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m579(android.graphics.Canvas canvas, int i) {
        this.f699.setBounds(i, getPaddingTop() + this.f689, this.f701 + i, (getHeight() - getPaddingBottom()) - this.f689);
        this.f699.draw(canvas);
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public int m580(android.view.View view) {
        return 0;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public boolean m581(int i) {
        if (i == 0) {
            return (this.f690 & 1) != 0;
        }
        if (i == getChildCount()) {
            return (this.f690 & 4) != 0;
        }
        if ((this.f690 & 2) != 0) {
            for (int i2 = i - 1; i2 >= 0; i2--) {
                if (getChildAt(i2).getVisibility() != 8) {
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:64:0x0156 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:66:0x0159  */
    /* JADX WARN: Code duplicated, block: B:68:0x0160 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:70:0x0163  */
    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public void m582(int i, int i2) {
        int i3;
        int iMax;
        int i4;
        int i5;
        int i6;
        int i7;
        int i8;
        int i9;
        int i10;
        int i11;
        int i12;
        android.view.View view;
        boolean z;
        int iMax2;
        boolean z2;
        int iMax3;
        int i13;
        this.f696 = 0;
        int virtualChildCount = getVirtualChildCount();
        int mode = android.view.View.MeasureSpec.getMode(i);
        int mode2 = android.view.View.MeasureSpec.getMode(i2);
        int i14 = this.f694;
        boolean z3 = this.f691;
        int iM585 = 0;
        int i15 = 0;
        int iMax4 = 0;
        int i16 = 0;
        int i17 = 0;
        int iMax5 = 0;
        boolean z4 = false;
        boolean z5 = false;
        float f = 0.0f;
        boolean z6 = true;
        while (true) {
            int i18 = 8;
            if (iM585 >= virtualChildCount) {
                float f2 = f;
                int i19 = i15;
                int i20 = virtualChildCount;
                int i21 = mode2;
                boolean z7 = z3;
                int i22 = iMax4;
                int iMax6 = i16;
                int iCombineMeasuredStates = i17;
                if (this.f696 > 0) {
                    i3 = i20;
                    if (m581(i3)) {
                        this.f696 += this.f692;
                    }
                } else {
                    i3 = i20;
                }
                int i23 = i21;
                if (z7 && (i23 == Integer.MIN_VALUE || i23 == 0)) {
                    this.f696 = 0;
                    int iM586 = 0;
                    while (iM586 < i3) {
                        android.view.View viewM593 = m593(iM586);
                        if (viewM593 == null) {
                            this.f696 += m588(iM586);
                        } else if (viewM593.getVisibility() == i18) {
                            iM586 += m585(viewM593, iM586);
                        } else {
                            androidx.appcompat.widget.C0143.C0144 c0144 = (androidx.appcompat.widget.C0143.C0144) viewM593.getLayoutParams();
                            int i24 = this.f696;
                            this.f696 = java.lang.Math.max(i24, i24 + i22 + ((android.widget.LinearLayout.LayoutParams) c0144).topMargin + ((android.widget.LinearLayout.LayoutParams) c0144).bottomMargin + m580(viewM593));
                        }
                        iM586++;
                        i18 = 8;
                    }
                }
                int paddingTop = this.f696 + getPaddingTop() + getPaddingBottom();
                this.f696 = paddingTop;
                int iResolveSizeAndState = android.view.View.resolveSizeAndState(java.lang.Math.max(paddingTop, getSuggestedMinimumHeight()), i2, 0);
                int i25 = (16777215 & iResolveSizeAndState) - this.f696;
                if (z4 || (i25 != 0 && f2 > 0.0f)) {
                    float f3 = this.f688;
                    if (f3 <= 0.0f) {
                        f3 = f2;
                    }
                    this.f696 = 0;
                    float f4 = f3;
                    int i26 = i25;
                    int i27 = 0;
                    while (i27 < i3) {
                        android.view.View viewM594 = m593(i27);
                        if (viewM594.getVisibility() == 8) {
                            i23 = i23;
                            i27 = i27;
                        } else {
                            androidx.appcompat.widget.C0143.C0144 c0145 = (androidx.appcompat.widget.C0143.C0144) viewM594.getLayoutParams();
                            float f5 = ((android.widget.LinearLayout.LayoutParams) c0145).weight;
                            if (f5 > 0.0f) {
                                int i28 = (int) ((i26 * f5) / f4);
                                f4 -= f5;
                                i26 -= i28;
                                int childMeasureSpec = android.view.ViewGroup.getChildMeasureSpec(i, getPaddingLeft() + getPaddingRight() + ((android.widget.LinearLayout.LayoutParams) c0145).leftMargin + ((android.widget.LinearLayout.LayoutParams) c0145).rightMargin, ((android.widget.LinearLayout.LayoutParams) c0145).width);
                                if (((android.widget.LinearLayout.LayoutParams) c0145).height == 0) {
                                    i5 = 1073741824;
                                    if (i23 == 1073741824) {
                                        viewM594.measure(childMeasureSpec, android.view.View.MeasureSpec.makeMeasureSpec(i28 > 0 ? i28 : 0, 1073741824));
                                    }
                                    iCombineMeasuredStates = android.view.View.combineMeasuredStates(iCombineMeasuredStates, viewM594.getMeasuredState() & (-256));
                                } else {
                                    i5 = 1073741824;
                                }
                                int measuredHeight = viewM594.getMeasuredHeight() + i28;
                                if (measuredHeight < 0) {
                                    measuredHeight = 0;
                                }
                                viewM594.measure(childMeasureSpec, android.view.View.MeasureSpec.makeMeasureSpec(measuredHeight, i5));
                                iCombineMeasuredStates = android.view.View.combineMeasuredStates(iCombineMeasuredStates, viewM594.getMeasuredState() & (-256));
                            } else {
                                i23 = i23;
                            }
                            int i29 = ((android.widget.LinearLayout.LayoutParams) c0145).leftMargin + ((android.widget.LinearLayout.LayoutParams) c0145).rightMargin;
                            int measuredWidth = viewM594.getMeasuredWidth() + i29;
                            iMax6 = java.lang.Math.max(iMax6, measuredWidth);
                            if (mode != 1073741824) {
                                i4 = -1;
                                if (((android.widget.LinearLayout.LayoutParams) c0145).width == -1) {
                                    measuredWidth = i29;
                                }
                            } else {
                                i4 = -1;
                            }
                            int iMax7 = java.lang.Math.max(iMax5, measuredWidth);
                            boolean z8 = z6 && ((android.widget.LinearLayout.LayoutParams) c0145).width == i4;
                            int i30 = this.f696;
                            this.f696 = java.lang.Math.max(i30, i30 + viewM594.getMeasuredHeight() + ((android.widget.LinearLayout.LayoutParams) c0145).topMargin + ((android.widget.LinearLayout.LayoutParams) c0145).bottomMargin + m580(viewM594));
                            iMax5 = iMax7;
                            z6 = z8;
                        }
                        i27++;
                        i23 = i23;
                    }
                    this.f696 += getPaddingTop() + getPaddingBottom();
                    iMax = iMax5;
                } else {
                    iMax = java.lang.Math.max(iMax5, i19);
                    if (z7 && i23 != 1073741824) {
                        for (int i31 = 0; i31 < i3; i31++) {
                            android.view.View viewM595 = m593(i31);
                            if (viewM595 != null && viewM595.getVisibility() != 8 && ((android.widget.LinearLayout.LayoutParams) ((androidx.appcompat.widget.C0143.C0144) viewM595.getLayoutParams())).weight > 0.0f) {
                                viewM595.measure(android.view.View.MeasureSpec.makeMeasureSpec(viewM595.getMeasuredWidth(), 1073741824), android.view.View.MeasureSpec.makeMeasureSpec(i22, 1073741824));
                            }
                        }
                    }
                }
                if (!z6 && mode != 1073741824) {
                    iMax6 = iMax;
                }
                setMeasuredDimension(android.view.View.resolveSizeAndState(java.lang.Math.max(iMax6 + getPaddingLeft() + getPaddingRight(), getSuggestedMinimumWidth()), i, iCombineMeasuredStates), iResolveSizeAndState);
                if (z5) {
                    m578(i3, i2);
                    return;
                }
                return;
            }
            float f6 = f;
            android.view.View viewM596 = m593(iM585);
            if (viewM596 == null) {
                this.f696 += m588(iM585);
            } else {
                if (viewM596.getVisibility() == 8) {
                    iM585 += m585(viewM596, iM585);
                } else {
                    if (m581(iM585)) {
                        this.f696 += this.f692;
                    }
                    androidx.appcompat.widget.C0143.C0144 c0146 = (androidx.appcompat.widget.C0143.C0144) viewM596.getLayoutParams();
                    float f7 = ((android.widget.LinearLayout.LayoutParams) c0146).weight;
                    float f8 = f6 + f7;
                    if (mode2 == 1073741824 && ((android.widget.LinearLayout.LayoutParams) c0146).height == 0 && f7 > 0.0f) {
                        int i32 = this.f696;
                        this.f696 = java.lang.Math.max(i32, ((android.widget.LinearLayout.LayoutParams) c0146).topMargin + i32 + ((android.widget.LinearLayout.LayoutParams) c0146).bottomMargin);
                        iMax2 = i15;
                        i9 = virtualChildCount;
                        i10 = mode2;
                        z4 = true;
                        view = viewM596;
                        i12 = i16;
                        i11 = i17;
                        z = z3;
                    } else {
                        if (((android.widget.LinearLayout.LayoutParams) c0146).height != 0 || f7 <= 0.0f) {
                            i6 = Integer.MIN_VALUE;
                        } else {
                            ((android.widget.LinearLayout.LayoutParams) c0146).height = -2;
                            i6 = 0;
                        }
                        if (f8 == 0.0f) {
                            int i33 = i17;
                            i8 = this.f696;
                            i7 = i33;
                        } else {
                            i7 = i17;
                            i8 = 0;
                        }
                        int i34 = iMax4;
                        i9 = virtualChildCount;
                        i10 = mode2;
                        i11 = i7;
                        i12 = i16;
                        view = viewM596;
                        z = z3;
                        iMax2 = i15;
                        m592(view, iM585, i, 0, i2, i8);
                        if (i6 != Integer.MIN_VALUE) {
                            ((android.widget.LinearLayout.LayoutParams) c0146).height = i6;
                        }
                        int measuredHeight2 = view.getMeasuredHeight();
                        int i35 = this.f696;
                        this.f696 = java.lang.Math.max(i35, i35 + measuredHeight2 + ((android.widget.LinearLayout.LayoutParams) c0146).topMargin + ((android.widget.LinearLayout.LayoutParams) c0146).bottomMargin + m580(view));
                        iMax4 = z ? java.lang.Math.max(measuredHeight2, i34) : i34;
                    }
                    if (i14 >= 0 && i14 == iM585 + 1) {
                        this.f698 = this.f696;
                    }
                    if (iM585 < i14 && ((android.widget.LinearLayout.LayoutParams) c0146).weight > 0.0f) {
                        throw new java.lang.RuntimeException("A child of LinearLayout with index less than mBaselineAlignedChildIndex has weight > 0, which won't work.  Either remove the weight, or don't set mBaselineAlignedChildIndex.");
                    }
                    if (mode == 1073741824 || ((android.widget.LinearLayout.LayoutParams) c0146).width != -1) {
                        z2 = false;
                    } else {
                        z2 = true;
                        z5 = true;
                    }
                    int i36 = ((android.widget.LinearLayout.LayoutParams) c0146).leftMargin + ((android.widget.LinearLayout.LayoutParams) c0146).rightMargin;
                    int measuredWidth2 = view.getMeasuredWidth() + i36;
                    iMax3 = java.lang.Math.max(i12, measuredWidth2);
                    int i37 = iMax4;
                    int iCombineMeasuredStates2 = android.view.View.combineMeasuredStates(i11, view.getMeasuredState());
                    if (z6) {
                        i13 = iCombineMeasuredStates2;
                        z6 = ((android.widget.LinearLayout.LayoutParams) c0146).width == -1;
                        if (((android.widget.LinearLayout.LayoutParams) c0146).weight > 0.0f) {
                            if (!z2) {
                                i36 = measuredWidth2;
                            }
                            iMax2 = java.lang.Math.max(iMax2, i36);
                        } else {
                            if (!z2) {
                                i36 = measuredWidth2;
                            }
                            iMax5 = java.lang.Math.max(iMax5, i36);
                        }
                        iM585 += m585(view, iM585);
                        f = f8;
                        iMax4 = i37;
                        i17 = i13;
                    } else {
                        i13 = iCombineMeasuredStates2;
                    }
                    if (((android.widget.LinearLayout.LayoutParams) c0146).weight > 0.0f) {
                        if (!z2) {
                            i36 = measuredWidth2;
                        }
                        iMax2 = java.lang.Math.max(iMax2, i36);
                    } else {
                        if (!z2) {
                            i36 = measuredWidth2;
                        }
                        iMax5 = java.lang.Math.max(iMax5, i36);
                    }
                    iM585 += m585(view, iM585);
                    f = f8;
                    iMax4 = i37;
                    i17 = i13;
                }
                iM585++;
                i16 = iMax3;
                i15 = iMax2;
                z3 = z;
                mode2 = i10;
                virtualChildCount = i9;
            }
            iMax2 = i15;
            i9 = virtualChildCount;
            i10 = mode2;
            z = z3;
            f = f6;
            iMax3 = i16;
            iM585++;
            i16 = iMax3;
            i15 = iMax2;
            z3 = z;
            mode2 = i10;
            virtualChildCount = i9;
        }
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public int m583(android.view.View view) {
        return 0;
    }

    /* JADX WARN: Code duplicated, block: B:9:0x0036  */
    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final void m584(int i, int i2) {
        int i3;
        int iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(getMeasuredHeight(), 1073741824);
        int i4 = 0;
        while (i4 < i) {
            android.view.View viewM593 = m593(i4);
            if (viewM593.getVisibility() != 8) {
                androidx.appcompat.widget.C0143.C0144 c0144 = (androidx.appcompat.widget.C0143.C0144) viewM593.getLayoutParams();
                if (((android.widget.LinearLayout.LayoutParams) c0144).height == -1) {
                    int i5 = ((android.widget.LinearLayout.LayoutParams) c0144).width;
                    ((android.widget.LinearLayout.LayoutParams) c0144).width = viewM593.getMeasuredWidth();
                    i3 = i2;
                    measureChildWithMargins(viewM593, i3, 0, iMakeMeasureSpec, 0);
                    ((android.widget.LinearLayout.LayoutParams) c0144).width = i5;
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

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public int m585(android.view.View view, int i) {
        return 0;
    }

    /* JADX WARN: Code duplicated, block: B:203:0x0461  */
    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public void m586(int i, int i2) {
        int i3;
        int i4;
        float f;
        int i5;
        int i6;
        int i7;
        int i8;
        int iMax;
        int i9;
        int baseline;
        int i10;
        int i11;
        byte b;
        int i12;
        int i13;
        int i14;
        boolean z;
        android.view.View view;
        boolean z2;
        int baseline2;
        this.f696 = 0;
        int virtualChildCount = getVirtualChildCount();
        int mode = android.view.View.MeasureSpec.getMode(i);
        int mode2 = android.view.View.MeasureSpec.getMode(i2);
        if (this.f700 == null || this.f697 == null) {
            this.f700 = new int[4];
            this.f697 = new int[4];
        }
        int[] iArr = this.f700;
        int[] iArr2 = this.f697;
        iArr[3] = -1;
        iArr[2] = -1;
        iArr[1] = -1;
        iArr[0] = -1;
        iArr2[3] = -1;
        iArr2[2] = -1;
        iArr2[1] = -1;
        iArr2[0] = -1;
        boolean z3 = this.f693;
        boolean z4 = this.f691;
        int i15 = 1073741824;
        boolean z5 = mode == 1073741824;
        boolean z6 = z4;
        int iM585 = 0;
        int i16 = 0;
        int iMax2 = 0;
        boolean z7 = false;
        int iCombineMeasuredStates = 0;
        boolean z8 = false;
        boolean z9 = true;
        float f2 = 0.0f;
        int iMax3 = 0;
        int iMax4 = 0;
        while (true) {
            i3 = i16;
            if (iM585 >= virtualChildCount) {
                break;
            }
            boolean z10 = z3;
            android.view.View viewM593 = m593(iM585);
            if (viewM593 == null) {
                this.f696 += m588(iM585);
            } else {
                if (viewM593.getVisibility() == 8) {
                    iM585 += m585(viewM593, iM585);
                } else {
                    if (m581(iM585)) {
                        this.f696 += this.f701;
                    }
                    androidx.appcompat.widget.C0143.C0144 c0144 = (androidx.appcompat.widget.C0143.C0144) viewM593.getLayoutParams();
                    float f3 = ((android.widget.LinearLayout.LayoutParams) c0144).weight;
                    float f4 = f2 + f3;
                    if (mode == i15 && ((android.widget.LinearLayout.LayoutParams) c0144).width == 0 && f3 > 0.0f) {
                        if (z5) {
                            this.f696 += ((android.widget.LinearLayout.LayoutParams) c0144).leftMargin + ((android.widget.LinearLayout.LayoutParams) c0144).rightMargin;
                        } else {
                            int i17 = this.f696;
                            this.f696 = java.lang.Math.max(i17, ((android.widget.LinearLayout.LayoutParams) c0144).leftMargin + i17 + ((android.widget.LinearLayout.LayoutParams) c0144).rightMargin);
                        }
                        if (z10) {
                            int iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(0, 0);
                            viewM593.measure(iMakeMeasureSpec, iMakeMeasureSpec);
                        } else {
                            z7 = true;
                        }
                        i13 = i3;
                        i14 = 1073741824;
                        z = z6;
                        view = viewM593;
                    } else {
                        if (((android.widget.LinearLayout.LayoutParams) c0144).width != 0 || f3 <= 0.0f) {
                            b = -2;
                            i12 = Integer.MIN_VALUE;
                        } else {
                            b = -2;
                            ((android.widget.LinearLayout.LayoutParams) c0144).width = -2;
                            i12 = 0;
                        }
                        virtualChildCount = virtualChildCount;
                        mode = mode;
                        iArr = iArr;
                        i13 = i3;
                        i14 = 1073741824;
                        z = z6;
                        iArr2 = iArr2;
                        int i18 = i12;
                        m592(viewM593, iM585, i, f4 == 0.0f ? this.f696 : 0, i2, 0);
                        view = viewM593;
                        if (i18 != Integer.MIN_VALUE) {
                            ((android.widget.LinearLayout.LayoutParams) c0144).width = i18;
                        }
                        int measuredWidth = view.getMeasuredWidth();
                        if (z5) {
                            this.f696 += ((android.widget.LinearLayout.LayoutParams) c0144).leftMargin + measuredWidth + ((android.widget.LinearLayout.LayoutParams) c0144).rightMargin + m580(view);
                        } else {
                            int i19 = this.f696;
                            this.f696 = java.lang.Math.max(i19, i19 + measuredWidth + ((android.widget.LinearLayout.LayoutParams) c0144).leftMargin + ((android.widget.LinearLayout.LayoutParams) c0144).rightMargin + m580(view));
                        }
                        if (z) {
                            iMax2 = java.lang.Math.max(measuredWidth, iMax2);
                        }
                    }
                    if (mode2 == i14 || ((android.widget.LinearLayout.LayoutParams) c0144).height != -1) {
                        z2 = false;
                    } else {
                        z2 = true;
                        z8 = true;
                    }
                    int i20 = ((android.widget.LinearLayout.LayoutParams) c0144).topMargin + ((android.widget.LinearLayout.LayoutParams) c0144).bottomMargin;
                    int measuredHeight = view.getMeasuredHeight() + i20;
                    iCombineMeasuredStates = android.view.View.combineMeasuredStates(iCombineMeasuredStates, view.getMeasuredState());
                    if (z10 && (baseline2 = view.getBaseline()) != -1) {
                        int i21 = ((android.widget.LinearLayout.LayoutParams) c0144).gravity;
                        if (i21 < 0) {
                            i21 = this.f695;
                        }
                        int i22 = (((i21 & 112) >> 4) & (-2)) >> 1;
                        iArr[i22] = java.lang.Math.max(iArr[i22], baseline2);
                        iArr2[i22] = java.lang.Math.max(iArr2[i22], measuredHeight - baseline2);
                    }
                    int iMax5 = java.lang.Math.max(i13, measuredHeight);
                    z9 = z9 && ((android.widget.LinearLayout.LayoutParams) c0144).height == -1;
                    if (((android.widget.LinearLayout.LayoutParams) c0144).weight > 0.0f) {
                        if (!z2) {
                            i20 = measuredHeight;
                        }
                        iMax4 = java.lang.Math.max(iMax4, i20);
                    } else {
                        if (z2 == 0) {
                            i20 = measuredHeight;
                        }
                        iMax3 = java.lang.Math.max(iMax3, i20);
                    }
                    iM585 += m585(view, iM585);
                    i16 = iMax5;
                    f2 = f4;
                }
                iM585++;
                z6 = z;
                iArr2 = iArr2;
                z3 = z10;
                mode = mode;
                iArr = iArr;
                virtualChildCount = virtualChildCount;
                i15 = 1073741824;
            }
            virtualChildCount = virtualChildCount;
            mode = mode;
            iArr = iArr;
            iArr2 = iArr2;
            i16 = i3;
            z = z6;
            iM585++;
            z6 = z;
            iArr2 = iArr2;
            z3 = z10;
            mode = mode;
            iArr = iArr;
            virtualChildCount = virtualChildCount;
            i15 = 1073741824;
        }
        boolean z11 = z3;
        int i23 = virtualChildCount;
        int i24 = mode;
        int[] iArr3 = iArr;
        int[] iArr4 = iArr2;
        int i25 = iCombineMeasuredStates;
        boolean z12 = z6;
        if (this.f696 > 0) {
            i4 = i23;
            if (m581(i4)) {
                this.f696 += this.f701;
            }
        } else {
            i4 = i23;
        }
        int i26 = iArr3[1];
        int iMax6 = (i26 == -1 && iArr3[0] == -1 && iArr3[2] == -1 && iArr3[3] == -1) ? i3 : java.lang.Math.max(i3, java.lang.Math.max(iArr3[3], java.lang.Math.max(iArr3[0], java.lang.Math.max(i26, iArr3[2]))) + java.lang.Math.max(iArr4[3], java.lang.Math.max(iArr4[0], java.lang.Math.max(iArr4[1], iArr4[2]))));
        if (z12) {
            i5 = i24;
            if (i5 == Integer.MIN_VALUE || i5 == 0) {
                this.f696 = 0;
                int iM586 = 0;
                while (iM586 < i4) {
                    android.view.View viewM594 = m593(iM586);
                    if (viewM594 == null) {
                        this.f696 += m588(iM586);
                    } else {
                        if (viewM594.getVisibility() == 8) {
                            iM586 += m585(viewM594, iM586);
                        } else {
                            androidx.appcompat.widget.C0143.C0144 c0145 = (androidx.appcompat.widget.C0143.C0144) viewM594.getLayoutParams();
                            if (z5) {
                                this.f696 += ((android.widget.LinearLayout.LayoutParams) c0145).leftMargin + iMax2 + ((android.widget.LinearLayout.LayoutParams) c0145).rightMargin + m580(viewM594);
                            } else {
                                f2 = f2;
                                int i27 = this.f696;
                                this.f696 = java.lang.Math.max(i27, i27 + iMax2 + ((android.widget.LinearLayout.LayoutParams) c0145).leftMargin + ((android.widget.LinearLayout.LayoutParams) c0145).rightMargin + m580(viewM594));
                            }
                        }
                        iM586++;
                        f2 = f2;
                        iMax6 = iMax6;
                    }
                    iM586++;
                    f2 = f2;
                    iMax6 = iMax6;
                }
            }
            f = f2;
        } else {
            f = f2;
            i5 = i24;
        }
        int iMax7 = iMax6;
        int paddingLeft = this.f696 + getPaddingLeft() + getPaddingRight();
        this.f696 = paddingLeft;
        int iResolveSizeAndState = android.view.View.resolveSizeAndState(java.lang.Math.max(paddingLeft, getSuggestedMinimumWidth()), i, 0);
        int i28 = (16777215 & iResolveSizeAndState) - this.f696;
        if (z7 || (i28 != 0 && f > 0.0f)) {
            float f5 = this.f688;
            if (f5 > 0.0f) {
                f = f5;
            }
            iArr3[3] = -1;
            iArr3[2] = -1;
            iArr3[1] = -1;
            iArr3[0] = -1;
            iArr4[3] = -1;
            iArr4[2] = -1;
            iArr4[1] = -1;
            iArr4[0] = -1;
            this.f696 = 0;
            int iCombineMeasuredStates2 = i25;
            int iMax8 = -1;
            int i29 = 0;
            while (i29 < i4) {
                android.view.View viewM595 = m593(i29);
                if (viewM595 == null || viewM595.getVisibility() == 8) {
                    iResolveSizeAndState = iResolveSizeAndState;
                } else {
                    androidx.appcompat.widget.C0143.C0144 c0146 = (androidx.appcompat.widget.C0143.C0144) viewM595.getLayoutParams();
                    float f6 = ((android.widget.LinearLayout.LayoutParams) c0146).weight;
                    if (f6 > 0.0f) {
                        int i30 = (int) ((i28 * f6) / f);
                        f -= f6;
                        i28 -= i30;
                        int childMeasureSpec = android.view.ViewGroup.getChildMeasureSpec(i2, getPaddingTop() + getPaddingBottom() + ((android.widget.LinearLayout.LayoutParams) c0146).topMargin + ((android.widget.LinearLayout.LayoutParams) c0146).bottomMargin, ((android.widget.LinearLayout.LayoutParams) c0146).height);
                        if (((android.widget.LinearLayout.LayoutParams) c0146).width == 0) {
                            i11 = 1073741824;
                            if (i5 == 1073741824) {
                                if (i30 <= 0) {
                                    i30 = 0;
                                }
                                viewM595.measure(android.view.View.MeasureSpec.makeMeasureSpec(i30, 1073741824), childMeasureSpec);
                            }
                            iCombineMeasuredStates2 = android.view.View.combineMeasuredStates(iCombineMeasuredStates2, viewM595.getMeasuredState() & (-16777216));
                        } else {
                            i11 = 1073741824;
                        }
                        int measuredWidth2 = viewM595.getMeasuredWidth() + i30;
                        if (measuredWidth2 < 0) {
                            measuredWidth2 = 0;
                        }
                        viewM595.measure(android.view.View.MeasureSpec.makeMeasureSpec(measuredWidth2, i11), childMeasureSpec);
                        iCombineMeasuredStates2 = android.view.View.combineMeasuredStates(iCombineMeasuredStates2, viewM595.getMeasuredState() & (-16777216));
                    }
                    if (z5) {
                        this.f696 += viewM595.getMeasuredWidth() + ((android.widget.LinearLayout.LayoutParams) c0146).leftMargin + ((android.widget.LinearLayout.LayoutParams) c0146).rightMargin + m580(viewM595);
                    } else {
                        int i31 = this.f696;
                        this.f696 = java.lang.Math.max(i31, viewM595.getMeasuredWidth() + i31 + ((android.widget.LinearLayout.LayoutParams) c0146).leftMargin + ((android.widget.LinearLayout.LayoutParams) c0146).rightMargin + m580(viewM595));
                    }
                    boolean z13 = mode2 != 1073741824 && ((android.widget.LinearLayout.LayoutParams) c0146).height == -1;
                    int i32 = ((android.widget.LinearLayout.LayoutParams) c0146).topMargin + ((android.widget.LinearLayout.LayoutParams) c0146).bottomMargin;
                    int measuredHeight2 = viewM595.getMeasuredHeight() + i32;
                    iMax8 = java.lang.Math.max(iMax8, measuredHeight2);
                    if (!z13) {
                        i32 = measuredHeight2;
                    }
                    int iMax9 = java.lang.Math.max(iMax3, i32);
                    if (z9) {
                        i9 = -1;
                        boolean z14 = ((android.widget.LinearLayout.LayoutParams) c0146).height == -1;
                        if (z11 && (baseline = viewM595.getBaseline()) != i9) {
                            i10 = ((android.widget.LinearLayout.LayoutParams) c0146).gravity;
                            if (i10 < 0) {
                                i10 = this.f695;
                            }
                            int i33 = (((i10 & 112) >> 4) & (-2)) >> 1;
                            iArr3[i33] = java.lang.Math.max(iArr3[i33], baseline);
                            iArr4[i33] = java.lang.Math.max(iArr4[i33], measuredHeight2 - baseline);
                        }
                        iMax3 = iMax9;
                        z9 = z14;
                    } else {
                        i9 = -1;
                    }
                    if (z11) {
                        i10 = ((android.widget.LinearLayout.LayoutParams) c0146).gravity;
                        if (i10 < 0) {
                            i10 = this.f695;
                        }
                        int i34 = (((i10 & 112) >> 4) & (-2)) >> 1;
                        iArr3[i34] = java.lang.Math.max(iArr3[i34], baseline);
                        iArr4[i34] = java.lang.Math.max(iArr4[i34], measuredHeight2 - baseline);
                    }
                    iMax3 = iMax9;
                    z9 = z14;
                }
                i29++;
                iResolveSizeAndState = iResolveSizeAndState;
            }
            i6 = iResolveSizeAndState;
            i7 = -16777216;
            this.f696 += getPaddingLeft() + getPaddingRight();
            int i35 = iArr3[1];
            iMax7 = (i35 == -1 && iArr3[0] == -1 && iArr3[2] == -1 && iArr3[3] == -1) ? iMax8 : java.lang.Math.max(iMax8, java.lang.Math.max(iArr3[3], java.lang.Math.max(iArr3[0], java.lang.Math.max(i35, iArr3[2]))) + java.lang.Math.max(iArr4[3], java.lang.Math.max(iArr4[0], java.lang.Math.max(iArr4[1], iArr4[2]))));
            i8 = iCombineMeasuredStates2;
            iMax = iMax3;
        } else {
            iMax = java.lang.Math.max(iMax3, iMax4);
            if (z12 && i5 != 1073741824) {
                for (int i36 = 0; i36 < i4; i36++) {
                    android.view.View viewM596 = m593(i36);
                    if (viewM596 != null && viewM596.getVisibility() != 8 && ((android.widget.LinearLayout.LayoutParams) ((androidx.appcompat.widget.C0143.C0144) viewM596.getLayoutParams())).weight > 0.0f) {
                        viewM596.measure(android.view.View.MeasureSpec.makeMeasureSpec(iMax2, 1073741824), android.view.View.MeasureSpec.makeMeasureSpec(viewM596.getMeasuredHeight(), 1073741824));
                    }
                }
            }
            i6 = iResolveSizeAndState;
            i8 = i25;
            i7 = -16777216;
        }
        if (z9 || mode2 == 1073741824) {
            iMax = iMax7;
        }
        setMeasuredDimension(i6 | (i8 & i7), android.view.View.resolveSizeAndState(java.lang.Math.max(iMax + getPaddingTop() + getPaddingBottom(), getSuggestedMinimumHeight()), i2, i8 << 16));
        if (z8) {
            m584(i4, i);
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m587(android.graphics.Canvas canvas) {
        int virtualChildCount = getVirtualChildCount();
        for (int i = 0; i < virtualChildCount; i++) {
            android.view.View viewM593 = m593(i);
            if (viewM593 != null && viewM593.getVisibility() != 8 && m581(i)) {
                m591(canvas, (viewM593.getTop() - ((android.widget.LinearLayout.LayoutParams) ((androidx.appcompat.widget.C0143.C0144) viewM593.getLayoutParams())).topMargin) - this.f692);
            }
        }
        if (m581(virtualChildCount)) {
            android.view.View viewM594 = m593(virtualChildCount - 1);
            m591(canvas, viewM594 == null ? (getHeight() - getPaddingBottom()) - this.f692 : viewM594.getBottom() + ((android.widget.LinearLayout.LayoutParams) ((androidx.appcompat.widget.C0143.C0144) viewM594.getLayoutParams())).bottomMargin);
        }
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public int m588(int i) {
        return 0;
    }

    /* JADX WARN: Code duplicated, block: B:29:0x00b6  */
    /* JADX WARN: Code duplicated, block: B:32:0x00bf  */
    /* JADX WARN: Code duplicated, block: B:34:0x00c3  */
    /* JADX WARN: Code duplicated, block: B:36:0x00c7  */
    /* JADX WARN: Code duplicated, block: B:37:0x00cb  */
    /* JADX WARN: Code duplicated, block: B:39:0x00d3  */
    /* JADX WARN: Code duplicated, block: B:41:0x00df  */
    /* JADX WARN: Code duplicated, block: B:43:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:44:0x00ed  */
    /* JADX WARN: Code duplicated, block: B:47:0x0100  */
    /* JADX WARN: Code duplicated, block: B:48:0x0105  */
    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void m589(int i, int i2, int i3, int i4) {
        int paddingLeft;
        int i5;
        int i6;
        char c;
        char c2;
        int i7;
        int iM585;
        int i8;
        int baseline;
        int i9;
        int i10;
        int i11;
        int measuredHeight;
        int i12;
        boolean zM9611 = p141.C2695.m9611(this);
        int paddingTop = getPaddingTop();
        int i13 = i4 - i2;
        int paddingBottom = i13 - getPaddingBottom();
        int paddingBottom2 = (i13 - paddingTop) - getPaddingBottom();
        int virtualChildCount = getVirtualChildCount();
        int i14 = this.f695;
        int i15 = i14 & 112;
        boolean z = this.f693;
        int[] iArr = this.f700;
        int[] iArr2 = this.f697;
        int iM8950 = p116.C2478.m8950(8388615 & i14, p116.C2415.m8647(this));
        char c3 = 2;
        char c4 = 1;
        if (iM8950 != 1) {
            paddingLeft = iM8950 != 5 ? getPaddingLeft() : ((getPaddingLeft() + i3) - i) - this.f696;
        } else {
            paddingLeft = getPaddingLeft() + (((i3 - i) - this.f696) / 2);
        }
        if (zM9611) {
            i5 = virtualChildCount - 1;
            i6 = -1;
        } else {
            i5 = 0;
            i6 = 1;
        }
        int i16 = 0;
        while (i16 < virtualChildCount) {
            int i17 = i5 + (i6 * i16);
            int i18 = i16;
            android.view.View viewM593 = m593(i17);
            if (viewM593 == null) {
                paddingLeft += m588(i17);
                iM585 = i18;
                i7 = paddingTop;
                c = c3;
                c2 = c4;
            } else {
                c = c3;
                c2 = c4;
                if (viewM593.getVisibility() != 8) {
                    int measuredWidth = viewM593.getMeasuredWidth();
                    int measuredHeight2 = viewM593.getMeasuredHeight();
                    androidx.appcompat.widget.C0143.C0144 c0144 = (androidx.appcompat.widget.C0143.C0144) viewM593.getLayoutParams();
                    int i19 = paddingLeft;
                    if (z) {
                        i8 = measuredHeight2;
                        baseline = ((android.widget.LinearLayout.LayoutParams) c0144).height != -1 ? viewM593.getBaseline() : -1;
                        i9 = ((android.widget.LinearLayout.LayoutParams) c0144).gravity;
                        if (i9 < 0) {
                            i9 = i15;
                        }
                        i10 = i9 & 112;
                        i7 = paddingTop;
                        if (i10 != 16) {
                            if (i10 != 48) {
                                i11 = i7 + ((android.widget.LinearLayout.LayoutParams) c0144).topMargin;
                                if (baseline != -1) {
                                    i11 += iArr[c2] - baseline;
                                }
                            } else if (i10 != 80) {
                                i11 = i7;
                            } else {
                                i11 = (paddingBottom - i8) - ((android.widget.LinearLayout.LayoutParams) c0144).bottomMargin;
                                if (baseline != -1) {
                                    measuredHeight = iArr2[c] - (viewM593.getMeasuredHeight() - baseline);
                                }
                            }
                            if (m581(i17)) {
                                i12 = i19 + this.f701;
                            } else {
                                i12 = i19;
                            }
                            int i20 = ((android.widget.LinearLayout.LayoutParams) c0144).leftMargin + i12;
                            m577(viewM593, m583(viewM593) + i20, i11, measuredWidth, i8);
                            int iM580 = i20 + ((android.widget.LinearLayout.LayoutParams) c0144).rightMargin + measuredWidth + m580(viewM593);
                            iM585 = m585(viewM593, i17) + i18;
                            paddingLeft = iM580;
                        } else {
                            i11 = i7 + ((paddingBottom2 - i8) / 2) + ((android.widget.LinearLayout.LayoutParams) c0144).topMargin;
                            measuredHeight = ((android.widget.LinearLayout.LayoutParams) c0144).bottomMargin;
                        }
                        i11 -= measuredHeight;
                        if (m581(i17)) {
                            i12 = i19 + this.f701;
                        } else {
                            i12 = i19;
                        }
                        int i21 = ((android.widget.LinearLayout.LayoutParams) c0144).leftMargin + i12;
                        m577(viewM593, m583(viewM593) + i21, i11, measuredWidth, i8);
                        int iM581 = i21 + ((android.widget.LinearLayout.LayoutParams) c0144).rightMargin + measuredWidth + m580(viewM593);
                        iM585 = m585(viewM593, i17) + i18;
                        paddingLeft = iM581;
                    } else {
                        i8 = measuredHeight2;
                    }
                    i9 = ((android.widget.LinearLayout.LayoutParams) c0144).gravity;
                    if (i9 < 0) {
                        i9 = i15;
                    }
                    i10 = i9 & 112;
                    i7 = paddingTop;
                    if (i10 != 16) {
                        if (i10 != 48) {
                            i11 = i7 + ((android.widget.LinearLayout.LayoutParams) c0144).topMargin;
                            if (baseline != -1) {
                                i11 += iArr[c2] - baseline;
                            }
                        } else if (i10 != 80) {
                            i11 = i7;
                        } else {
                            i11 = (paddingBottom - i8) - ((android.widget.LinearLayout.LayoutParams) c0144).bottomMargin;
                            if (baseline != -1) {
                                measuredHeight = iArr2[c] - (viewM593.getMeasuredHeight() - baseline);
                            }
                        }
                        if (m581(i17)) {
                            i12 = i19 + this.f701;
                        } else {
                            i12 = i19;
                        }
                        int i22 = ((android.widget.LinearLayout.LayoutParams) c0144).leftMargin + i12;
                        m577(viewM593, m583(viewM593) + i22, i11, measuredWidth, i8);
                        int iM582 = i22 + ((android.widget.LinearLayout.LayoutParams) c0144).rightMargin + measuredWidth + m580(viewM593);
                        iM585 = m585(viewM593, i17) + i18;
                        paddingLeft = iM582;
                    } else {
                        i11 = i7 + ((paddingBottom2 - i8) / 2) + ((android.widget.LinearLayout.LayoutParams) c0144).topMargin;
                        measuredHeight = ((android.widget.LinearLayout.LayoutParams) c0144).bottomMargin;
                    }
                    i11 -= measuredHeight;
                    if (m581(i17)) {
                        i12 = i19 + this.f701;
                    } else {
                        i12 = i19;
                    }
                    int i23 = ((android.widget.LinearLayout.LayoutParams) c0144).leftMargin + i12;
                    m577(viewM593, m583(viewM593) + i23, i11, measuredWidth, i8);
                    int iM583 = i23 + ((android.widget.LinearLayout.LayoutParams) c0144).rightMargin + measuredWidth + m580(viewM593);
                    iM585 = m585(viewM593, i17) + i18;
                    paddingLeft = iM583;
                } else {
                    i7 = paddingTop;
                    iM585 = i18;
                }
            }
            i16 = iM585 + 1;
            c3 = c;
            c4 = c2;
            paddingTop = i7;
        }
    }

    /* JADX WARN: Code duplicated, block: B:31:0x0099  */
    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public void m590(int i, int i2, int i3, int i4) {
        int paddingTop;
        int i5;
        int i6;
        int i7;
        int paddingLeft = getPaddingLeft();
        int i8 = i3 - i;
        int paddingRight = i8 - getPaddingRight();
        int paddingRight2 = (i8 - paddingLeft) - getPaddingRight();
        int virtualChildCount = getVirtualChildCount();
        int i9 = this.f695;
        int i10 = i9 & 112;
        int i11 = i9 & 8388615;
        if (i10 != 16) {
            paddingTop = i10 != 80 ? getPaddingTop() : ((getPaddingTop() + i4) - i2) - this.f696;
        } else {
            paddingTop = getPaddingTop() + (((i4 - i2) - this.f696) / 2);
        }
        int iM585 = 0;
        while (iM585 < virtualChildCount) {
            android.view.View viewM593 = m593(iM585);
            if (viewM593 == null) {
                paddingTop += m588(iM585);
            } else {
                if (viewM593.getVisibility() != 8) {
                    int measuredWidth = viewM593.getMeasuredWidth();
                    int measuredHeight = viewM593.getMeasuredHeight();
                    androidx.appcompat.widget.C0143.C0144 c0144 = (androidx.appcompat.widget.C0143.C0144) viewM593.getLayoutParams();
                    int i12 = ((android.widget.LinearLayout.LayoutParams) c0144).gravity;
                    if (i12 < 0) {
                        i12 = i11;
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
                        if (m581(iM585)) {
                            paddingTop += this.f692;
                        }
                        int i14 = paddingTop + ((android.widget.LinearLayout.LayoutParams) c0144).topMargin;
                        m577(viewM593, i13, i14 + m583(viewM593), measuredWidth, measuredHeight);
                        paddingTop = i14 + measuredHeight + ((android.widget.LinearLayout.LayoutParams) c0144).bottomMargin + m580(viewM593);
                        iM585 += m585(viewM593, iM585);
                    } else {
                        i5 = ((paddingRight2 - measuredWidth) / 2) + paddingLeft + ((android.widget.LinearLayout.LayoutParams) c0144).leftMargin;
                        i6 = ((android.widget.LinearLayout.LayoutParams) c0144).rightMargin;
                    }
                    i7 = i5 - i6;
                    int i15 = i7;
                    if (m581(iM585)) {
                        paddingTop += this.f692;
                    }
                    int i16 = paddingTop + ((android.widget.LinearLayout.LayoutParams) c0144).topMargin;
                    m577(viewM593, i15, i16 + m583(viewM593), measuredWidth, measuredHeight);
                    paddingTop = i16 + measuredHeight + ((android.widget.LinearLayout.LayoutParams) c0144).bottomMargin + m580(viewM593);
                    iM585 += m585(viewM593, iM585);
                }
                iM585++;
            }
            iM585++;
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m591(android.graphics.Canvas canvas, int i) {
        this.f699.setBounds(getPaddingLeft() + this.f689, i, (getWidth() - getPaddingRight()) - this.f689, this.f692 + i);
        this.f699.draw(canvas);
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public void m592(android.view.View view, int i, int i2, int i3, int i4, int i5) {
        measureChildWithMargins(view, i2, i3, i4, i5);
    }

    @Override // android.view.ViewGroup
    /* JADX INFO: renamed from: 㭈, reason: merged with bridge method [inline-methods] */
    public androidx.appcompat.widget.C0143.C0144 generateDefaultLayoutParams() {
        int i = this.f702;
        if (i == 0) {
            return new androidx.appcompat.widget.C0143.C0144(-2, -2);
        }
        if (i == 1) {
            return new androidx.appcompat.widget.C0143.C0144(-1, -2);
        }
        return null;
    }

    @Override // android.view.ViewGroup
    /* JADX INFO: renamed from: 㿊, reason: merged with bridge method [inline-methods] */
    public androidx.appcompat.widget.C0143.C0144 generateLayoutParams(android.util.AttributeSet attributeSet) {
        return new androidx.appcompat.widget.C0143.C0144(getContext(), attributeSet);
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public android.view.View m593(int i) {
        return getChildAt(i);
    }

    @Override // android.view.ViewGroup
    /* JADX INFO: renamed from: 䆛, reason: merged with bridge method [inline-methods] */
    public androidx.appcompat.widget.C0143.C0144 generateLayoutParams(android.view.ViewGroup.LayoutParams layoutParams) {
        return new androidx.appcompat.widget.C0143.C0144(layoutParams);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m594(android.graphics.Canvas canvas) {
        int right;
        int left;
        int i;
        int virtualChildCount = getVirtualChildCount();
        boolean zM9611 = p141.C2695.m9611(this);
        for (int i2 = 0; i2 < virtualChildCount; i2++) {
            android.view.View viewM593 = m593(i2);
            if (viewM593 != null && viewM593.getVisibility() != 8 && m581(i2)) {
                androidx.appcompat.widget.C0143.C0144 c0144 = (androidx.appcompat.widget.C0143.C0144) viewM593.getLayoutParams();
                m579(canvas, zM9611 ? viewM593.getRight() + ((android.widget.LinearLayout.LayoutParams) c0144).rightMargin : (viewM593.getLeft() - ((android.widget.LinearLayout.LayoutParams) c0144).leftMargin) - this.f701);
            }
        }
        if (m581(virtualChildCount)) {
            android.view.View viewM594 = m593(virtualChildCount - 1);
            if (viewM594 != null) {
                androidx.appcompat.widget.C0143.C0144 c0145 = (androidx.appcompat.widget.C0143.C0144) viewM594.getLayoutParams();
                if (zM9611) {
                    left = viewM594.getLeft() - ((android.widget.LinearLayout.LayoutParams) c0145).leftMargin;
                    i = this.f701;
                    right = left - i;
                } else {
                    right = viewM594.getRight() + ((android.widget.LinearLayout.LayoutParams) c0145).rightMargin;
                }
            } else if (zM9611) {
                right = getPaddingLeft();
            } else {
                left = getWidth() - getPaddingRight();
                i = this.f701;
                right = left - i;
            }
            m579(canvas, right);
        }
    }

    public C0143(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public C0143(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.f693 = true;
        this.f694 = -1;
        this.f698 = 0;
        this.f695 = 8388659;
        int[] iArr = p078.C1691.f8669;
        p141.C2689 c2689M9561 = p141.C2689.m9561(context, attributeSet, iArr, i, 0);
        p116.C2415.m8664(this, context, iArr, attributeSet, c2689M9561.m9566(), i, 0);
        int iM9577 = c2689M9561.m9577(p078.C1691.f8710, -1);
        if (iM9577 >= 0) {
            setOrientation(iM9577);
        }
        int iM9578 = c2689M9561.m9577(p078.C1691.f8622, -1);
        if (iM9578 >= 0) {
            setGravity(iM9578);
        }
        boolean zM9574 = c2689M9561.m9574(p078.C1691.f8666, true);
        if (!zM9574) {
            setBaselineAligned(zM9574);
        }
        this.f688 = c2689M9561.m9568(p078.C1691.f8612, -1.0f);
        this.f694 = c2689M9561.m9577(p078.C1691.f8688, -1);
        this.f691 = c2689M9561.m9574(p078.C1691.f8716, false);
        setDividerDrawable(c2689M9561.m9576(p078.C1691.f8675));
        this.f690 = c2689M9561.m9577(p078.C1691.f8722, 0);
        this.f689 = c2689M9561.m9572(p078.C1691.f8613, 0);
        c2689M9561.m9573();
    }
}
