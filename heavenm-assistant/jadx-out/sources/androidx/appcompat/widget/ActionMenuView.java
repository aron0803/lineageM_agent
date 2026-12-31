package androidx.appcompat.widget;

/* JADX INFO: loaded from: classes.dex */
public class ActionMenuView extends androidx.appcompat.widget.C0143 implements androidx.appcompat.view.menu.C0090.InterfaceC0091, androidx.appcompat.view.menu.InterfaceC0088 {

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public int f491;

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public int f492;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public android.content.Context f493;

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public boolean f494;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 f495;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0090.InterfaceC0092 f496;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public int f497;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public boolean f498;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public androidx.appcompat.widget.C0150 f499;

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public androidx.appcompat.widget.ActionMenuView.InterfaceC0103 f500;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0090 f501;

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public int f502;

    /* JADX INFO: renamed from: androidx.appcompat.widget.ActionMenuView$ᡋ, reason: contains not printable characters */
    public static class C0099 implements androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 {
        @Override // androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070
        /* JADX INFO: renamed from: ᡋ */
        public boolean mo262(androidx.appcompat.view.menu.C0090 c0090) {
            return false;
        }

        @Override // androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070
        /* JADX INFO: renamed from: Ⲩ */
        public void mo263(androidx.appcompat.view.menu.C0090 c0090, boolean z) {
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.ActionMenuView$ⰼ, reason: contains not printable characters */
    public static class C0100 extends androidx.appcompat.widget.C0143.C0144 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        @android.view.ViewDebug.ExportedProperty
        public int f503;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        @android.view.ViewDebug.ExportedProperty
        public int f504;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public boolean f505;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        @android.view.ViewDebug.ExportedProperty
        public boolean f506;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        @android.view.ViewDebug.ExportedProperty
        public boolean f507;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        @android.view.ViewDebug.ExportedProperty
        public boolean f508;

        public C0100(android.content.Context context, android.util.AttributeSet attributeSet) {
            super(context, attributeSet);
        }

        public C0100(android.view.ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
        }

        public C0100(androidx.appcompat.widget.ActionMenuView.C0100 c0100) {
            super(c0100);
            this.f506 = c0100.f506;
        }

        public C0100(int i, int i2) {
            super(i, i2);
            this.f506 = false;
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.ActionMenuView$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC0101 {
        /* JADX INFO: renamed from: ᡋ */
        boolean mo223();

        /* JADX INFO: renamed from: Ⲩ */
        boolean mo226();
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.ActionMenuView$㷘, reason: contains not printable characters */
    public class C0102 implements androidx.appcompat.view.menu.C0090.InterfaceC0092 {
        public C0102() {
        }

        @Override // androidx.appcompat.view.menu.C0090.InterfaceC0092
        /* JADX INFO: renamed from: ᡋ */
        public void mo391(androidx.appcompat.view.menu.C0090 c0090) {
            androidx.appcompat.view.menu.C0090.InterfaceC0092 interfaceC0092 = androidx.appcompat.widget.ActionMenuView.this.f496;
            if (interfaceC0092 != null) {
                interfaceC0092.mo391(c0090);
            }
        }

        @Override // androidx.appcompat.view.menu.C0090.InterfaceC0092
        /* JADX INFO: renamed from: Ⲩ */
        public boolean mo392(androidx.appcompat.view.menu.C0090 c0090, android.view.MenuItem menuItem) {
            androidx.appcompat.widget.ActionMenuView.InterfaceC0103 interfaceC0103 = androidx.appcompat.widget.ActionMenuView.this.f500;
            return interfaceC0103 != null && interfaceC0103.onMenuItemClick(menuItem);
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.ActionMenuView$䊌, reason: contains not printable characters */
    public interface InterfaceC0103 {
        boolean onMenuItemClick(android.view.MenuItem menuItem);
    }

    public ActionMenuView(android.content.Context context) {
        this(context, null);
    }

    /* JADX WARN: Code duplicated, block: B:23:0x004c  */
    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public static int m436(android.view.View view, int i, int i2, int i3, int i4) {
        int i5;
        androidx.appcompat.widget.ActionMenuView.C0100 c0100 = (androidx.appcompat.widget.ActionMenuView.C0100) view.getLayoutParams();
        int iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(android.view.View.MeasureSpec.getSize(i3) - i4, android.view.View.MeasureSpec.getMode(i3));
        androidx.appcompat.view.menu.ActionMenuItemView actionMenuItemView = view instanceof androidx.appcompat.view.menu.ActionMenuItemView ? (androidx.appcompat.view.menu.ActionMenuItemView) view : null;
        boolean z = false;
        boolean z2 = actionMenuItemView != null && actionMenuItemView.m225();
        if (i2 > 0) {
            i5 = 2;
            if (!z2 || i2 >= 2) {
                view.measure(android.view.View.MeasureSpec.makeMeasureSpec(i2 * i, Integer.MIN_VALUE), iMakeMeasureSpec);
                int measuredWidth = view.getMeasuredWidth();
                int i6 = measuredWidth / i;
                if (measuredWidth % i != 0) {
                    i6++;
                }
                if (!z2 || i6 >= 2) {
                    i5 = i6;
                }
            } else {
                i5 = 0;
            }
        } else {
            i5 = 0;
        }
        if (!c0100.f506 && z2) {
            z = true;
        }
        c0100.f507 = z;
        c0100.f503 = i5;
        view.measure(android.view.View.MeasureSpec.makeMeasureSpec(i * i5, 1073741824), iMakeMeasureSpec);
        return i5;
    }

    @Override // androidx.appcompat.widget.C0143, android.view.ViewGroup
    public boolean checkLayoutParams(android.view.ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof androidx.appcompat.widget.ActionMenuView.C0100;
    }

    @Override // android.view.View
    public boolean dispatchPopulateAccessibilityEvent(android.view.accessibility.AccessibilityEvent accessibilityEvent) {
        return false;
    }

    public android.view.Menu getMenu() {
        if (this.f501 == null) {
            android.content.Context context = getContext();
            androidx.appcompat.view.menu.C0090 c0090 = new androidx.appcompat.view.menu.C0090(context);
            this.f501 = c0090;
            c0090.mo343(new androidx.appcompat.widget.ActionMenuView.C0102());
            androidx.appcompat.widget.C0150 c0150 = new androidx.appcompat.widget.C0150(context);
            this.f499 = c0150;
            c0150.m616(true);
            androidx.appcompat.widget.C0150 c0151 = this.f499;
            androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 c0099 = this.f495;
            if (c0099 == null) {
                c0099 = new androidx.appcompat.widget.ActionMenuView.C0099();
            }
            c0151.mo259(c0099);
            this.f501.m370(this.f499, this.f493);
            this.f499.m615(this);
        }
        return this.f501;
    }

    public android.graphics.drawable.Drawable getOverflowIcon() {
        getMenu();
        return this.f499.m623();
    }

    public int getPopupTheme() {
        return this.f497;
    }

    public int getWindowAnimations() {
        return 0;
    }

    @Override // android.view.View
    public void onConfigurationChanged(android.content.res.Configuration configuration) {
        super.onConfigurationChanged(configuration);
        androidx.appcompat.widget.C0150 c0150 = this.f499;
        if (c0150 != null) {
            c0150.mo256(false);
            if (this.f499.m622()) {
                this.f499.m621();
                this.f499.m614();
            }
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        m437();
    }

    @Override // androidx.appcompat.widget.C0143, android.view.ViewGroup, android.view.View
    public void onLayout(boolean z, int i, int i2, int i3, int i4) {
        int width;
        int paddingLeft;
        if (!this.f494) {
            super.onLayout(z, i, i2, i3, i4);
            return;
        }
        int childCount = getChildCount();
        int i5 = (i4 - i2) / 2;
        int dividerWidth = getDividerWidth();
        int i6 = i3 - i;
        int paddingRight = (i6 - getPaddingRight()) - getPaddingLeft();
        boolean zM9611 = p141.C2695.m9611(this);
        int i7 = 0;
        int i8 = 0;
        for (int i9 = 0; i9 < childCount; i9++) {
            android.view.View childAt = getChildAt(i9);
            if (childAt.getVisibility() != 8) {
                androidx.appcompat.widget.ActionMenuView.C0100 c0100 = (androidx.appcompat.widget.ActionMenuView.C0100) childAt.getLayoutParams();
                if (c0100.f506) {
                    int measuredWidth = childAt.getMeasuredWidth();
                    if (m451(i9)) {
                        measuredWidth += dividerWidth;
                    }
                    int measuredHeight = childAt.getMeasuredHeight();
                    if (zM9611) {
                        paddingLeft = getPaddingLeft() + ((android.widget.LinearLayout.LayoutParams) c0100).leftMargin;
                        width = paddingLeft + measuredWidth;
                    } else {
                        width = (getWidth() - getPaddingRight()) - ((android.widget.LinearLayout.LayoutParams) c0100).rightMargin;
                        paddingLeft = width - measuredWidth;
                    }
                    int i10 = i5 - (measuredHeight / 2);
                    childAt.layout(paddingLeft, i10, width, measuredHeight + i10);
                    paddingRight -= measuredWidth;
                    i7 = 1;
                } else {
                    paddingRight -= (childAt.getMeasuredWidth() + ((android.widget.LinearLayout.LayoutParams) c0100).leftMargin) + ((android.widget.LinearLayout.LayoutParams) c0100).rightMargin;
                    m451(i9);
                    i8++;
                }
            }
        }
        if (childCount == 1 && i7 == 0) {
            android.view.View childAt2 = getChildAt(0);
            int measuredWidth2 = childAt2.getMeasuredWidth();
            int measuredHeight2 = childAt2.getMeasuredHeight();
            int i11 = (i6 / 2) - (measuredWidth2 / 2);
            int i12 = i5 - (measuredHeight2 / 2);
            childAt2.layout(i11, i12, measuredWidth2 + i11, measuredHeight2 + i12);
            return;
        }
        int i13 = i8 - (i7 ^ 1);
        int iMax = java.lang.Math.max(0, i13 > 0 ? paddingRight / i13 : 0);
        if (zM9611) {
            int width2 = getWidth() - getPaddingRight();
            for (int i14 = 0; i14 < childCount; i14++) {
                android.view.View childAt3 = getChildAt(i14);
                androidx.appcompat.widget.ActionMenuView.C0100 c0101 = (androidx.appcompat.widget.ActionMenuView.C0100) childAt3.getLayoutParams();
                if (childAt3.getVisibility() != 8 && !c0101.f506) {
                    int i15 = width2 - ((android.widget.LinearLayout.LayoutParams) c0101).rightMargin;
                    int measuredWidth3 = childAt3.getMeasuredWidth();
                    int measuredHeight3 = childAt3.getMeasuredHeight();
                    int i16 = i5 - (measuredHeight3 / 2);
                    childAt3.layout(i15 - measuredWidth3, i16, i15, measuredHeight3 + i16);
                    width2 = i15 - ((measuredWidth3 + ((android.widget.LinearLayout.LayoutParams) c0101).leftMargin) + iMax);
                }
            }
            return;
        }
        int paddingLeft2 = getPaddingLeft();
        for (int i17 = 0; i17 < childCount; i17++) {
            android.view.View childAt4 = getChildAt(i17);
            androidx.appcompat.widget.ActionMenuView.C0100 c0102 = (androidx.appcompat.widget.ActionMenuView.C0100) childAt4.getLayoutParams();
            if (childAt4.getVisibility() != 8 && !c0102.f506) {
                int i18 = paddingLeft2 + ((android.widget.LinearLayout.LayoutParams) c0102).leftMargin;
                int measuredWidth4 = childAt4.getMeasuredWidth();
                int measuredHeight4 = childAt4.getMeasuredHeight();
                int i19 = i5 - (measuredHeight4 / 2);
                childAt4.layout(i18, i19, i18 + measuredWidth4, measuredHeight4 + i19);
                paddingLeft2 = i18 + measuredWidth4 + ((android.widget.LinearLayout.LayoutParams) c0102).rightMargin + iMax;
            }
        }
    }

    @Override // androidx.appcompat.widget.C0143, android.view.View
    public void onMeasure(int i, int i2) {
        androidx.appcompat.view.menu.C0090 c0090;
        boolean z = this.f494;
        boolean z2 = android.view.View.MeasureSpec.getMode(i) == 1073741824;
        this.f494 = z2;
        if (z != z2) {
            this.f492 = 0;
        }
        int size = android.view.View.MeasureSpec.getSize(i);
        if (this.f494 && (c0090 = this.f501) != null && size != this.f492) {
            this.f492 = size;
            c0090.m355(true);
        }
        int childCount = getChildCount();
        if (this.f494 && childCount > 0) {
            m439(i, i2);
            return;
        }
        for (int i3 = 0; i3 < childCount; i3++) {
            androidx.appcompat.widget.ActionMenuView.C0100 c0100 = (androidx.appcompat.widget.ActionMenuView.C0100) getChildAt(i3).getLayoutParams();
            ((android.widget.LinearLayout.LayoutParams) c0100).rightMargin = 0;
            ((android.widget.LinearLayout.LayoutParams) c0100).leftMargin = 0;
        }
        super.onMeasure(i, i2);
    }

    public void setExpandedActionViewsExclusive(boolean z) {
        this.f499.m618(z);
    }

    public void setOnMenuItemClickListener(androidx.appcompat.widget.ActionMenuView.InterfaceC0103 interfaceC0103) {
        this.f500 = interfaceC0103;
    }

    public void setOverflowIcon(android.graphics.drawable.Drawable drawable) {
        getMenu();
        this.f499.m619(drawable);
    }

    public void setOverflowReserved(boolean z) {
        this.f498 = z;
    }

    public void setPopupTheme(int i) {
        if (this.f497 != i) {
            this.f497 = i;
            if (i == 0) {
                this.f493 = getContext();
            } else {
                this.f493 = new android.view.ContextThemeWrapper(getContext(), i);
            }
        }
    }

    public void setPresenter(androidx.appcompat.widget.C0150 c0150) {
        this.f499 = c0150;
        c0150.m615(this);
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public void m437() {
        androidx.appcompat.widget.C0150 c0150 = this.f499;
        if (c0150 != null) {
            c0150.m612();
        }
    }

    @Override // androidx.appcompat.widget.C0143
    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public androidx.appcompat.widget.ActionMenuView.C0100 generateLayoutParams(android.view.ViewGroup.LayoutParams layoutParams) {
        if (layoutParams == null) {
            return generateDefaultLayoutParams();
        }
        androidx.appcompat.widget.ActionMenuView.C0100 c0100 = layoutParams instanceof androidx.appcompat.widget.ActionMenuView.C0100 ? new androidx.appcompat.widget.ActionMenuView.C0100((androidx.appcompat.widget.ActionMenuView.C0100) layoutParams) : new androidx.appcompat.widget.ActionMenuView.C0100(layoutParams);
        if (((android.widget.LinearLayout.LayoutParams) c0100).gravity <= 0) {
            ((android.widget.LinearLayout.LayoutParams) c0100).gravity = 16;
        }
        return c0100;
    }

    /* JADX WARN: Type inference failed for: r3v33 */
    /* JADX WARN: Type inference failed for: r3v34, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r3v48 */
    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public final void m439(int i, int i2) {
        long j;
        int i3;
        boolean z;
        ?? r3;
        int i4;
        int mode = android.view.View.MeasureSpec.getMode(i2);
        int size = android.view.View.MeasureSpec.getSize(i);
        int size2 = android.view.View.MeasureSpec.getSize(i2);
        int paddingLeft = getPaddingLeft() + getPaddingRight();
        int paddingTop = getPaddingTop() + getPaddingBottom();
        int childMeasureSpec = android.view.ViewGroup.getChildMeasureSpec(i2, paddingTop, -2);
        int i5 = size - paddingLeft;
        int i6 = this.f491;
        int i7 = i5 / i6;
        int i8 = i5 % i6;
        if (i7 == 0) {
            setMeasuredDimension(i5, 0);
            return;
        }
        int i9 = i6 + (i8 / i7);
        int childCount = getChildCount();
        int iMax = 0;
        int i10 = 0;
        boolean z2 = false;
        int i11 = 0;
        int iMax2 = 0;
        int i12 = 0;
        long j2 = 0;
        while (i10 < childCount) {
            android.view.View childAt = getChildAt(i10);
            int i13 = size2;
            if (childAt.getVisibility() == 8) {
                i4 = i9;
            } else {
                boolean z3 = childAt instanceof androidx.appcompat.view.menu.ActionMenuItemView;
                i11++;
                if (z3) {
                    int i14 = this.f502;
                    r3 = 0;
                    childAt.setPadding(i14, 0, i14, 0);
                } else {
                    r3 = 0;
                }
                androidx.appcompat.widget.ActionMenuView.C0100 c0100 = (androidx.appcompat.widget.ActionMenuView.C0100) childAt.getLayoutParams();
                c0100.f505 = r3;
                c0100.f504 = r3;
                c0100.f503 = r3;
                c0100.f507 = r3;
                ((android.widget.LinearLayout.LayoutParams) c0100).leftMargin = r3;
                ((android.widget.LinearLayout.LayoutParams) c0100).rightMargin = r3;
                c0100.f508 = z3 && ((androidx.appcompat.view.menu.ActionMenuItemView) childAt).m225();
                int iM436 = m436(childAt, i9, c0100.f506 ? 1 : i7, childMeasureSpec, paddingTop);
                iMax2 = java.lang.Math.max(iMax2, iM436);
                i4 = i9;
                if (c0100.f507) {
                    i12++;
                }
                if (c0100.f506) {
                    z2 = true;
                }
                i7 -= iM436;
                iMax = java.lang.Math.max(iMax, childAt.getMeasuredHeight());
                if (iM436 == 1) {
                    j2 |= (long) (1 << i10);
                }
            }
            i10++;
            size2 = i13;
            i9 = i4;
        }
        int i15 = size2;
        int i16 = i9;
        char c = 2;
        boolean z4 = z2 && i11 == 2;
        boolean z5 = false;
        while (true) {
            if (i12 <= 0 || i7 <= 0) {
                j = 1;
                break;
            }
            int i17 = Integer.MAX_VALUE;
            long j3 = 0;
            char c2 = c;
            int i18 = 0;
            int i19 = 0;
            j = 1;
            while (i19 < childCount) {
                androidx.appcompat.widget.ActionMenuView.C0100 c0101 = (androidx.appcompat.widget.ActionMenuView.C0100) getChildAt(i19).getLayoutParams();
                boolean z6 = z4;
                if (c0101.f507) {
                    int i20 = c0101.f503;
                    if (i20 < i17) {
                        j3 = 1 << i19;
                        i17 = i20;
                        i18 = 1;
                    } else if (i20 == i17) {
                        j3 |= 1 << i19;
                        i18++;
                    }
                }
                i19++;
                z4 = z6;
            }
            boolean z7 = z4;
            j2 |= j3;
            if (i18 > i7) {
                break;
            }
            int i21 = i17 + 1;
            int i22 = 0;
            while (i22 < childCount) {
                android.view.View childAt2 = getChildAt(i22);
                androidx.appcompat.widget.ActionMenuView.C0100 c0102 = (androidx.appcompat.widget.ActionMenuView.C0100) childAt2.getLayoutParams();
                long j4 = 1 << i22;
                if ((j3 & j4) == 0) {
                    if (c0102.f503 == i21) {
                        j2 |= j4;
                    }
                    i22 = i22;
                } else {
                    if (!z7 || !c0102.f508) {
                        z = true;
                    } else if (i7 == 1) {
                        int i23 = this.f502;
                        z = true;
                        childAt2.setPadding(i23 + i16, 0, i23, 0);
                    } else {
                        z = true;
                    }
                    c0102.f503++;
                    c0102.f505 = z;
                    i7--;
                }
                i22++;
            }
            c = c2;
            z4 = z7;
            z5 = true;
        }
        boolean z8 = !z2 && i11 == 1;
        if (i7 <= 0 || j2 == 0 || (i7 >= i11 - 1 && !z8 && iMax2 <= 1)) {
            i3 = 0;
        } else {
            float fBitCount = java.lang.Long.bitCount(j2);
            if (z8) {
                i3 = 0;
            } else {
                if ((j2 & j) != 0) {
                    i3 = 0;
                    if (!((androidx.appcompat.widget.ActionMenuView.C0100) getChildAt(0).getLayoutParams()).f508) {
                        fBitCount -= 0.5f;
                    }
                } else {
                    i3 = 0;
                }
                int i24 = childCount - 1;
                if ((j2 & ((long) (1 << i24))) != 0 && !((androidx.appcompat.widget.ActionMenuView.C0100) getChildAt(i24).getLayoutParams()).f508) {
                    fBitCount -= 0.5f;
                }
            }
            int i25 = fBitCount > 0.0f ? (int) ((i7 * i16) / fBitCount) : i3;
            boolean z9 = z5;
            for (int i26 = i3; i26 < childCount; i26++) {
                if ((j2 & ((long) (1 << i26))) != 0) {
                    android.view.View childAt3 = getChildAt(i26);
                    androidx.appcompat.widget.ActionMenuView.C0100 c0103 = (androidx.appcompat.widget.ActionMenuView.C0100) childAt3.getLayoutParams();
                    if (childAt3 instanceof androidx.appcompat.view.menu.ActionMenuItemView) {
                        c0103.f504 = i25;
                        c0103.f505 = true;
                        if (i26 == 0 && !c0103.f508) {
                            ((android.widget.LinearLayout.LayoutParams) c0103).leftMargin = (-i25) / 2;
                        }
                        z9 = true;
                    } else if (c0103.f506) {
                        c0103.f504 = i25;
                        c0103.f505 = true;
                        ((android.widget.LinearLayout.LayoutParams) c0103).rightMargin = (-i25) / 2;
                        z9 = true;
                    } else {
                        if (i26 != 0) {
                            ((android.widget.LinearLayout.LayoutParams) c0103).leftMargin = i25 / 2;
                        }
                        if (i26 != childCount - 1) {
                            ((android.widget.LinearLayout.LayoutParams) c0103).rightMargin = i25 / 2;
                        }
                    }
                }
            }
            z5 = z9;
        }
        if (z5) {
            for (int i27 = i3; i27 < childCount; i27++) {
                android.view.View childAt4 = getChildAt(i27);
                androidx.appcompat.widget.ActionMenuView.C0100 c0104 = (androidx.appcompat.widget.ActionMenuView.C0100) childAt4.getLayoutParams();
                if (c0104.f505) {
                    childAt4.measure(android.view.View.MeasureSpec.makeMeasureSpec((c0104.f503 * i16) + c0104.f504, 1073741824), childMeasureSpec);
                }
            }
        }
        setMeasuredDimension(i5, mode != 1073741824 ? iMax : i15);
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0090 m440() {
        return this.f501;
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public boolean m441() {
        androidx.appcompat.widget.C0150 c0150 = this.f499;
        return c0150 != null && c0150.m622();
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0088
    /* JADX INFO: renamed from: ᡋ */
    public void mo232(androidx.appcompat.view.menu.C0090 c0090) {
        this.f501 = c0090;
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public boolean m442() {
        androidx.appcompat.widget.C0150 c0150 = this.f499;
        return c0150 != null && c0150.m614();
    }

    @Override // androidx.appcompat.view.menu.C0090.InterfaceC0091
    /* JADX INFO: renamed from: Ⲩ */
    public boolean mo233(androidx.appcompat.view.menu.C0081 c0081) {
        return this.f501.m357(c0081, 0);
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public androidx.appcompat.widget.ActionMenuView.C0100 m443() {
        androidx.appcompat.widget.ActionMenuView.C0100 c0100GenerateDefaultLayoutParams = generateDefaultLayoutParams();
        c0100GenerateDefaultLayoutParams.f506 = true;
        return c0100GenerateDefaultLayoutParams;
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public void m444(androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 interfaceC0070, androidx.appcompat.view.menu.C0090.InterfaceC0092 interfaceC0092) {
        this.f495 = interfaceC0070;
        this.f496 = interfaceC0092;
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public boolean m445() {
        androidx.appcompat.widget.C0150 c0150 = this.f499;
        return c0150 != null && c0150.m617();
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public boolean m446() {
        return this.f498;
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public boolean m448() {
        androidx.appcompat.widget.C0150 c0150 = this.f499;
        return c0150 != null && c0150.m621();
    }

    @Override // androidx.appcompat.widget.C0143
    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public androidx.appcompat.widget.ActionMenuView.C0100 generateLayoutParams(android.util.AttributeSet attributeSet) {
        return new androidx.appcompat.widget.ActionMenuView.C0100(getContext(), attributeSet);
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public boolean m451(int i) {
        boolean zMo226 = false;
        if (i == 0) {
            return false;
        }
        android.view.KeyEvent.Callback childAt = getChildAt(i - 1);
        android.view.KeyEvent.Callback childAt2 = getChildAt(i);
        if (i < getChildCount() && (childAt instanceof androidx.appcompat.widget.ActionMenuView.InterfaceC0101)) {
            zMo226 = ((androidx.appcompat.widget.ActionMenuView.InterfaceC0101) childAt).mo226();
        }
        return (i <= 0 || !(childAt2 instanceof androidx.appcompat.widget.ActionMenuView.InterfaceC0101)) ? zMo226 : ((androidx.appcompat.widget.ActionMenuView.InterfaceC0101) childAt2).mo223() | zMo226;
    }

    @Override // androidx.appcompat.widget.C0143
    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public androidx.appcompat.widget.ActionMenuView.C0100 generateDefaultLayoutParams() {
        androidx.appcompat.widget.ActionMenuView.C0100 c0100 = new androidx.appcompat.widget.ActionMenuView.C0100(-2, -2);
        ((android.widget.LinearLayout.LayoutParams) c0100).gravity = 16;
        return c0100;
    }

    public ActionMenuView(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        setBaselineAligned(false);
        float f = context.getResources().getDisplayMetrics().density;
        this.f491 = (int) (56.0f * f);
        this.f502 = (int) (f * 4.0f);
        this.f493 = context;
        this.f497 = 0;
    }
}
