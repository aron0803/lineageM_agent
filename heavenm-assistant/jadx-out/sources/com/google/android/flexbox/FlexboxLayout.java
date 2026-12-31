package com.google.android.flexbox;

/* JADX INFO: loaded from: classes.dex */
public class FlexboxLayout extends android.view.ViewGroup implements com.google.android.flexbox.InterfaceC0556 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f2349;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public com.google.android.flexbox.C0557 f2350;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public com.google.android.flexbox.C0557.C0558 f2351;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public android.util.SparseIntArray f2352;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f2353;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public int[] f2354;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f2355;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f2356;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f2357;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f2358;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int f2359;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f2360;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public int f2361;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public java.util.List<com.google.android.flexbox.C0555> f2362;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public int f2363;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public int f2364;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f2365;

    public FlexboxLayout(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    @Override // android.view.ViewGroup
    public void addView(android.view.View view, int i, android.view.ViewGroup.LayoutParams layoutParams) {
        if (this.f2352 == null) {
            this.f2352 = new android.util.SparseIntArray(getChildCount());
        }
        this.f2354 = this.f2350.m2721(view, i, layoutParams, this.f2352);
        super.addView(view, i, layoutParams);
    }

    @Override // android.view.ViewGroup
    public boolean checkLayoutParams(android.view.ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof com.google.android.flexbox.FlexboxLayout.C0545;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getAlignContent() {
        return this.f2357;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getAlignItems() {
        return this.f2365;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getChildHeightMeasureSpec(int i, int i2, int i3) {
        return android.view.ViewGroup.getChildMeasureSpec(i, i2, i3);
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getChildWidthMeasureSpec(int i, int i2, int i3) {
        return android.view.ViewGroup.getChildMeasureSpec(i, i2, i3);
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getDecorationLengthCrossAxis(android.view.View view) {
        return 0;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getDecorationLengthMainAxis(android.view.View view, int i, int i2) {
        int i3;
        int i4;
        if (isMainAxisDirectionHorizontal()) {
            i3 = m2605(i, i2) ? this.f2364 : 0;
            if ((this.f2359 & 4) <= 0) {
                return i3;
            }
            i4 = this.f2364;
        } else {
            i3 = m2605(i, i2) ? this.f2361 : 0;
            if ((this.f2363 & 4) <= 0) {
                return i3;
            }
            i4 = this.f2361;
        }
        return i3 + i4;
    }

    public android.graphics.drawable.Drawable getDividerDrawableHorizontal() {
        return this.f2349;
    }

    public android.graphics.drawable.Drawable getDividerDrawableVertical() {
        return this.f2353;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getFlexDirection() {
        return this.f2355;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public android.view.View getFlexItemAt(int i) {
        return getChildAt(i);
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getFlexItemCount() {
        return getChildCount();
    }

    public java.util.List<com.google.android.flexbox.C0555> getFlexLines() {
        java.util.ArrayList arrayList = new java.util.ArrayList(this.f2362.size());
        for (com.google.android.flexbox.C0555 c0555 : this.f2362) {
            if (c0555.m2701() != 0) {
                arrayList.add(c0555);
            }
        }
        return arrayList;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public java.util.List<com.google.android.flexbox.C0555> getFlexLinesInternal() {
        return this.f2362;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getFlexWrap() {
        return this.f2356;
    }

    public int getJustifyContent() {
        return this.f2360;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getLargestMainSize() {
        java.util.Iterator<com.google.android.flexbox.C0555> it = this.f2362.iterator();
        int iMax = Integer.MIN_VALUE;
        while (it.hasNext()) {
            iMax = java.lang.Math.max(iMax, it.next().f2422);
        }
        return iMax;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getMaxLine() {
        return this.f2358;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public android.view.View getReorderedFlexItemAt(int i) {
        return m2602(i);
    }

    public int getShowDividerHorizontal() {
        return this.f2363;
    }

    public int getShowDividerVertical() {
        return this.f2359;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getSumOfCrossSize() {
        int size = this.f2362.size();
        int i = 0;
        for (int i2 = 0; i2 < size; i2++) {
            com.google.android.flexbox.C0555 c0555 = this.f2362.get(i2);
            if (m2616(i2)) {
                i += isMainAxisDirectionHorizontal() ? this.f2361 : this.f2364;
            }
            if (m2612(i2)) {
                i += isMainAxisDirectionHorizontal() ? this.f2361 : this.f2364;
            }
            i += c0555.f2415;
        }
        return i;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public boolean isMainAxisDirectionHorizontal() {
        int i = this.f2355;
        return i == 0 || i == 1;
    }

    @Override // android.view.View
    public void onDraw(android.graphics.Canvas canvas) {
        if (this.f2353 == null && this.f2349 == null) {
            return;
        }
        if (this.f2363 == 0 && this.f2359 == 0) {
            return;
        }
        int iM8647 = p116.C2415.m8647(this);
        int i = this.f2355;
        if (i == 0) {
            m2608(canvas, iM8647 == 1, this.f2356 == 2);
            return;
        }
        if (i == 1) {
            m2608(canvas, iM8647 != 1, this.f2356 == 2);
            return;
        }
        if (i == 2) {
            boolean z = iM8647 == 1;
            if (this.f2356 == 2) {
                z = !z;
            }
            m2613(canvas, z, false);
            return;
        }
        if (i != 3) {
            return;
        }
        boolean z2 = iM8647 == 1;
        if (this.f2356 == 2) {
            z2 = !z2;
        }
        m2613(canvas, z2, true);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onLayout(boolean z, int i, int i2, int i3, int i4) {
        boolean z2;
        int iM8647 = p116.C2415.m8647(this);
        int i5 = this.f2355;
        if (i5 == 0) {
            m2614(iM8647 == 1, i, i2, i3, i4);
            return;
        }
        if (i5 == 1) {
            m2614(iM8647 != 1, i, i2, i3, i4);
            return;
        }
        if (i5 == 2) {
            z2 = iM8647 == 1;
            if (this.f2356 == 2) {
                z2 = !z2;
            }
            m2617(z2, false, i, i2, i3, i4);
            return;
        }
        if (i5 != 3) {
            throw new java.lang.IllegalStateException("Invalid flex direction is set: " + this.f2355);
        }
        z2 = iM8647 == 1;
        if (this.f2356 == 2) {
            z2 = !z2;
        }
        m2617(z2, true, i, i2, i3, i4);
    }

    @Override // android.view.View
    public void onMeasure(int i, int i2) {
        if (this.f2352 == null) {
            this.f2352 = new android.util.SparseIntArray(getChildCount());
        }
        if (this.f2350.m2710(this.f2352)) {
            this.f2354 = this.f2350.m2752(this.f2352);
        }
        int i3 = this.f2355;
        if (i3 == 0 || i3 == 1) {
            m2606(i, i2);
            return;
        }
        if (i3 == 2 || i3 == 3) {
            m2604(i, i2);
            return;
        }
        throw new java.lang.IllegalStateException("Invalid value for the flex direction is set: " + this.f2355);
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public void onNewFlexItemAdded(android.view.View view, int i, int i2, com.google.android.flexbox.C0555 c0555) {
        if (m2605(i, i2)) {
            if (isMainAxisDirectionHorizontal()) {
                int i3 = c0555.f2422;
                int i4 = this.f2364;
                c0555.f2422 = i3 + i4;
                c0555.f2413 += i4;
                return;
            }
            int i5 = c0555.f2422;
            int i6 = this.f2361;
            c0555.f2422 = i5 + i6;
            c0555.f2413 += i6;
        }
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public void onNewFlexLineAdded(com.google.android.flexbox.C0555 c0555) {
        if (isMainAxisDirectionHorizontal()) {
            if ((this.f2359 & 4) > 0) {
                int i = c0555.f2422;
                int i2 = this.f2364;
                c0555.f2422 = i + i2;
                c0555.f2413 += i2;
                return;
            }
            return;
        }
        if ((this.f2363 & 4) > 0) {
            int i3 = c0555.f2422;
            int i4 = this.f2361;
            c0555.f2422 = i3 + i4;
            c0555.f2413 += i4;
        }
    }

    public void setAlignContent(int i) {
        if (this.f2357 != i) {
            this.f2357 = i;
            requestLayout();
        }
    }

    public void setAlignItems(int i) {
        if (this.f2365 != i) {
            this.f2365 = i;
            requestLayout();
        }
    }

    public void setDividerDrawable(android.graphics.drawable.Drawable drawable) {
        setDividerDrawableHorizontal(drawable);
        setDividerDrawableVertical(drawable);
    }

    public void setDividerDrawableHorizontal(android.graphics.drawable.Drawable drawable) {
        if (drawable == this.f2349) {
            return;
        }
        this.f2349 = drawable;
        if (drawable != null) {
            this.f2361 = drawable.getIntrinsicHeight();
        } else {
            this.f2361 = 0;
        }
        m2615();
        requestLayout();
    }

    public void setDividerDrawableVertical(android.graphics.drawable.Drawable drawable) {
        if (drawable == this.f2353) {
            return;
        }
        this.f2353 = drawable;
        if (drawable != null) {
            this.f2364 = drawable.getIntrinsicWidth();
        } else {
            this.f2364 = 0;
        }
        m2615();
        requestLayout();
    }

    public void setFlexDirection(int i) {
        if (this.f2355 != i) {
            this.f2355 = i;
            requestLayout();
        }
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public void setFlexLines(java.util.List<com.google.android.flexbox.C0555> list) {
        this.f2362 = list;
    }

    public void setFlexWrap(int i) {
        if (this.f2356 != i) {
            this.f2356 = i;
            requestLayout();
        }
    }

    public void setJustifyContent(int i) {
        if (this.f2360 != i) {
            this.f2360 = i;
            requestLayout();
        }
    }

    public void setMaxLine(int i) {
        if (this.f2358 != i) {
            this.f2358 = i;
            requestLayout();
        }
    }

    public void setShowDivider(int i) {
        setShowDividerVertical(i);
        setShowDividerHorizontal(i);
    }

    public void setShowDividerHorizontal(int i) {
        if (i != this.f2363) {
            this.f2363 = i;
            requestLayout();
        }
    }

    public void setShowDividerVertical(int i) {
        if (i != this.f2359) {
            this.f2359 = i;
            requestLayout();
        }
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public void updateViewCache(int i, android.view.View view) {
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public android.view.View m2602(int i) {
        if (i < 0) {
            return null;
        }
        int[] iArr = this.f2354;
        if (i >= iArr.length) {
            return null;
        }
        return getChildAt(iArr[i]);
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final void m2603(int i, int i2, int i3, int i4) {
        int sumOfCrossSize;
        int largestMainSize;
        int iResolveSizeAndState;
        int iResolveSizeAndState2;
        int mode = android.view.View.MeasureSpec.getMode(i2);
        int size = android.view.View.MeasureSpec.getSize(i2);
        int mode2 = android.view.View.MeasureSpec.getMode(i3);
        int size2 = android.view.View.MeasureSpec.getSize(i3);
        if (i == 0 || i == 1) {
            sumOfCrossSize = getSumOfCrossSize() + getPaddingTop() + getPaddingBottom();
            largestMainSize = getLargestMainSize();
        } else {
            if (i != 2 && i != 3) {
                throw new java.lang.IllegalArgumentException("Invalid flex direction: " + i);
            }
            sumOfCrossSize = getLargestMainSize();
            largestMainSize = getSumOfCrossSize() + getPaddingLeft() + getPaddingRight();
        }
        if (mode == Integer.MIN_VALUE) {
            if (size < largestMainSize) {
                i4 = android.view.View.combineMeasuredStates(i4, 16777216);
            } else {
                size = largestMainSize;
            }
            iResolveSizeAndState = android.view.View.resolveSizeAndState(size, i2, i4);
        } else if (mode == 0) {
            iResolveSizeAndState = android.view.View.resolveSizeAndState(largestMainSize, i2, i4);
        } else {
            if (mode != 1073741824) {
                throw new java.lang.IllegalStateException("Unknown width mode is set: " + mode);
            }
            if (size < largestMainSize) {
                i4 = android.view.View.combineMeasuredStates(i4, 16777216);
            }
            iResolveSizeAndState = android.view.View.resolveSizeAndState(size, i2, i4);
        }
        if (mode2 == Integer.MIN_VALUE) {
            if (size2 < sumOfCrossSize) {
                i4 = android.view.View.combineMeasuredStates(i4, 256);
            } else {
                size2 = sumOfCrossSize;
            }
            iResolveSizeAndState2 = android.view.View.resolveSizeAndState(size2, i3, i4);
        } else if (mode2 == 0) {
            iResolveSizeAndState2 = android.view.View.resolveSizeAndState(sumOfCrossSize, i3, i4);
        } else {
            if (mode2 != 1073741824) {
                throw new java.lang.IllegalStateException("Unknown height mode is set: " + mode2);
            }
            if (size2 < sumOfCrossSize) {
                i4 = android.view.View.combineMeasuredStates(i4, 256);
            }
            iResolveSizeAndState2 = android.view.View.resolveSizeAndState(size2, i3, i4);
        }
        setMeasuredDimension(iResolveSizeAndState, iResolveSizeAndState2);
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public final void m2604(int i, int i2) {
        this.f2362.clear();
        this.f2351.m2756();
        this.f2350.m2730(this.f2351, i, i2);
        this.f2362 = this.f2351.f2429;
        this.f2350.m2708(i, i2);
        this.f2350.m2717(i, i2, getPaddingLeft() + getPaddingRight());
        this.f2350.m2727();
        m2603(this.f2355, i, i2, this.f2351.f2428);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final boolean m2605(int i, int i2) {
        if (m2607(i, i2)) {
            if (isMainAxisDirectionHorizontal()) {
                return (this.f2359 & 1) != 0;
            }
            return (this.f2363 & 1) != 0;
        }
        if (isMainAxisDirectionHorizontal()) {
            return (this.f2359 & 2) != 0;
        }
        return (this.f2363 & 2) != 0;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public final void m2606(int i, int i2) {
        this.f2362.clear();
        this.f2351.m2756();
        this.f2350.m2729(this.f2351, i, i2);
        this.f2362 = this.f2351.f2429;
        this.f2350.m2708(i, i2);
        if (this.f2365 == 3) {
            for (com.google.android.flexbox.C0555 c0555 : this.f2362) {
                int iMax = Integer.MIN_VALUE;
                for (int i3 = 0; i3 < c0555.f2405; i3++) {
                    android.view.View viewM2602 = m2602(c0555.f2408 + i3);
                    if (viewM2602 != null && viewM2602.getVisibility() != 8) {
                        com.google.android.flexbox.FlexboxLayout.C0545 c0545 = (com.google.android.flexbox.FlexboxLayout.C0545) viewM2602.getLayoutParams();
                        iMax = this.f2356 != 2 ? java.lang.Math.max(iMax, viewM2602.getMeasuredHeight() + java.lang.Math.max(c0555.f2418 - viewM2602.getBaseline(), ((android.view.ViewGroup.MarginLayoutParams) c0545).topMargin) + ((android.view.ViewGroup.MarginLayoutParams) c0545).bottomMargin) : java.lang.Math.max(iMax, viewM2602.getMeasuredHeight() + ((android.view.ViewGroup.MarginLayoutParams) c0545).topMargin + java.lang.Math.max((c0555.f2418 - viewM2602.getMeasuredHeight()) + viewM2602.getBaseline(), ((android.view.ViewGroup.MarginLayoutParams) c0545).bottomMargin));
                    }
                }
                c0555.f2415 = iMax;
            }
        }
        this.f2350.m2717(i, i2, getPaddingTop() + getPaddingBottom());
        this.f2350.m2727();
        m2603(this.f2355, i, i2, this.f2351.f2428);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final boolean m2607(int i, int i2) {
        for (int i3 = 1; i3 <= i2; i3++) {
            android.view.View viewM2602 = m2602(i - i3);
            if (viewM2602 != null && viewM2602.getVisibility() != 8) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final void m2608(android.graphics.Canvas canvas, boolean z, boolean z2) {
        int paddingLeft = getPaddingLeft();
        int iMax = java.lang.Math.max(0, (getWidth() - getPaddingRight()) - paddingLeft);
        int size = this.f2362.size();
        for (int i = 0; i < size; i++) {
            com.google.android.flexbox.C0555 c0555 = this.f2362.get(i);
            for (int i2 = 0; i2 < c0555.f2405; i2++) {
                int i3 = c0555.f2408 + i2;
                android.view.View viewM2602 = m2602(i3);
                if (viewM2602 != null && viewM2602.getVisibility() != 8) {
                    com.google.android.flexbox.FlexboxLayout.C0545 c0545 = (com.google.android.flexbox.FlexboxLayout.C0545) viewM2602.getLayoutParams();
                    if (m2605(i3, i2)) {
                        m2609(canvas, z ? viewM2602.getRight() + ((android.view.ViewGroup.MarginLayoutParams) c0545).rightMargin : (viewM2602.getLeft() - ((android.view.ViewGroup.MarginLayoutParams) c0545).leftMargin) - this.f2364, c0555.f2411, c0555.f2415);
                    }
                    if (i2 == c0555.f2405 - 1 && (this.f2359 & 4) > 0) {
                        m2609(canvas, z ? (viewM2602.getLeft() - ((android.view.ViewGroup.MarginLayoutParams) c0545).leftMargin) - this.f2364 : viewM2602.getRight() + ((android.view.ViewGroup.MarginLayoutParams) c0545).rightMargin, c0555.f2411, c0555.f2415);
                    }
                }
            }
            if (m2616(i)) {
                m2618(canvas, paddingLeft, z2 ? c0555.f2417 : c0555.f2411 - this.f2361, iMax);
            }
            if (m2612(i) && (this.f2363 & 4) > 0) {
                m2618(canvas, paddingLeft, z2 ? c0555.f2411 - this.f2361 : c0555.f2417, iMax);
            }
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final void m2609(android.graphics.Canvas canvas, int i, int i2, int i3) {
        android.graphics.drawable.Drawable drawable = this.f2353;
        if (drawable == null) {
            return;
        }
        drawable.setBounds(i, i2, this.f2364 + i, i3 + i2);
        this.f2353.draw(canvas);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final boolean m2610(int i) {
        for (int i2 = 0; i2 < i; i2++) {
            if (this.f2362.get(i2).m2701() > 0) {
                return false;
            }
        }
        return true;
    }

    @Override // android.view.ViewGroup
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public com.google.android.flexbox.FlexboxLayout.C0545 generateLayoutParams(android.util.AttributeSet attributeSet) {
        return new com.google.android.flexbox.FlexboxLayout.C0545(getContext(), attributeSet);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final boolean m2612(int i) {
        if (i >= 0 && i < this.f2362.size()) {
            for (int i2 = i + 1; i2 < this.f2362.size(); i2++) {
                if (this.f2362.get(i2).m2701() > 0) {
                    return false;
                }
            }
            if (isMainAxisDirectionHorizontal()) {
                return (this.f2363 & 4) != 0;
            }
            if ((this.f2359 & 4) != 0) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final void m2613(android.graphics.Canvas canvas, boolean z, boolean z2) {
        int paddingTop = getPaddingTop();
        int iMax = java.lang.Math.max(0, (getHeight() - getPaddingBottom()) - paddingTop);
        int size = this.f2362.size();
        for (int i = 0; i < size; i++) {
            com.google.android.flexbox.C0555 c0555 = this.f2362.get(i);
            for (int i2 = 0; i2 < c0555.f2405; i2++) {
                int i3 = c0555.f2408 + i2;
                android.view.View viewM2602 = m2602(i3);
                if (viewM2602 != null && viewM2602.getVisibility() != 8) {
                    com.google.android.flexbox.FlexboxLayout.C0545 c0545 = (com.google.android.flexbox.FlexboxLayout.C0545) viewM2602.getLayoutParams();
                    if (m2605(i3, i2)) {
                        m2618(canvas, c0555.f2414, z2 ? viewM2602.getBottom() + ((android.view.ViewGroup.MarginLayoutParams) c0545).bottomMargin : (viewM2602.getTop() - ((android.view.ViewGroup.MarginLayoutParams) c0545).topMargin) - this.f2361, c0555.f2415);
                    }
                    if (i2 == c0555.f2405 - 1 && (this.f2363 & 4) > 0) {
                        m2618(canvas, c0555.f2414, z2 ? (viewM2602.getTop() - ((android.view.ViewGroup.MarginLayoutParams) c0545).topMargin) - this.f2361 : viewM2602.getBottom() + ((android.view.ViewGroup.MarginLayoutParams) c0545).bottomMargin, c0555.f2415);
                    }
                }
            }
            if (m2616(i)) {
                m2609(canvas, z ? c0555.f2412 : c0555.f2414 - this.f2364, paddingTop, iMax);
            }
            if (m2612(i) && (this.f2359 & 4) > 0) {
                m2609(canvas, z ? c0555.f2414 - this.f2364 : c0555.f2412, paddingTop, iMax);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:41:0x00d8  */
    /* JADX WARN: Code duplicated, block: B:43:0x00e3  */
    /* JADX WARN: Code duplicated, block: B:45:0x00ed  */
    /* JADX WARN: Code duplicated, block: B:47:0x00f7  */
    /* JADX WARN: Code duplicated, block: B:49:0x010b  */
    /* JADX WARN: Code duplicated, block: B:51:0x0115  */
    /* JADX WARN: Code duplicated, block: B:57:0x0129  */
    /* JADX WARN: Code duplicated, block: B:60:0x012f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:61:0x0131  */
    /* JADX WARN: Code duplicated, block: B:63:0x0159  */
    /* JADX WARN: Code duplicated, block: B:64:0x017d  */
    /* JADX WARN: Code duplicated, block: B:66:0x018b  */
    /* JADX WARN: Code duplicated, block: B:67:0x01a5  */
    /* JADX WARN: Code duplicated, block: B:70:0x01d8  */
    /* JADX WARN: Code duplicated, block: B:72:0x01e4  */
    /* JADX WARN: Code duplicated, block: B:74:0x01f5  */
    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final void m2614(boolean z, int i, int i2, int i3, int i4) {
        float measuredWidth;
        float f;
        float f2;
        float fMax;
        int i5;
        int i6;
        android.view.View viewM2602;
        boolean z2;
        int i7;
        int i8;
        float f3;
        float f4;
        int i9;
        float f5;
        int i10;
        android.view.View view;
        com.google.android.flexbox.C0555 c0555;
        int paddingLeft = getPaddingLeft();
        int paddingRight = getPaddingRight();
        int i11 = i3 - i;
        int paddingBottom = (i4 - i2) - getPaddingBottom();
        int paddingTop = getPaddingTop();
        int size = this.f2362.size();
        for (int i12 = 0; i12 < size; i12++) {
            com.google.android.flexbox.C0555 c0556 = this.f2362.get(i12);
            if (m2616(i12)) {
                int i13 = this.f2361;
                paddingBottom -= i13;
                paddingTop += i13;
            }
            int i14 = paddingBottom;
            int i15 = this.f2360;
            char c = 4;
            int i16 = 2;
            boolean z3 = true;
            if (i15 == 0) {
                measuredWidth = paddingLeft;
                f = i11 - paddingRight;
            } else if (i15 != 1) {
                if (i15 == 2) {
                    int i17 = c0556.f2422;
                    measuredWidth = paddingLeft + ((i11 - i17) / 2.0f);
                    f = (i11 - paddingRight) - ((i11 - i17) / 2.0f);
                } else if (i15 == 3) {
                    measuredWidth = paddingLeft;
                    int iM2701 = c0556.m2701();
                    f2 = (i11 - c0556.f2422) / (iM2701 != 1 ? iM2701 - 1 : 1.0f);
                    f = i11 - paddingRight;
                } else if (i15 == 4) {
                    int iM2702 = c0556.m2701();
                    float f6 = iM2702 != 0 ? (i11 - c0556.f2422) / iM2702 : 0.0f;
                    float f7 = f6 / 2.0f;
                    measuredWidth = paddingLeft + f7;
                    float f8 = (i11 - paddingRight) - f7;
                    f2 = f6;
                    f = f8;
                } else {
                    if (i15 != 5) {
                        throw new java.lang.IllegalStateException("Invalid justifyContent is set: " + this.f2360);
                    }
                    int iM2703 = c0556.m2701();
                    f2 = iM2703 != 0 ? (i11 - c0556.f2422) / (iM2703 + 1) : 0.0f;
                    measuredWidth = paddingLeft + f2;
                    f = (i11 - paddingRight) - f2;
                }
                fMax = java.lang.Math.max(f2, 0.0f);
                i5 = 0;
                while (i5 < c0556.f2405) {
                    i6 = c0556.f2408 + i5;
                    viewM2602 = m2602(i6);
                    char c2 = c;
                    if (viewM2602 != null) {
                        z2 = z3;
                        if (viewM2602.getVisibility() == 8) {
                            z2 = z2;
                        } else {
                            com.google.android.flexbox.FlexboxLayout.C0545 c0545 = (com.google.android.flexbox.FlexboxLayout.C0545) viewM2602.getLayoutParams();
                            f3 = measuredWidth + ((android.view.ViewGroup.MarginLayoutParams) c0545).leftMargin;
                            f4 = f - ((android.view.ViewGroup.MarginLayoutParams) c0545).rightMargin;
                            if (m2605(i6, i5)) {
                                int i18 = this.f2364;
                                float f9 = i18;
                                f3 += f9;
                                f4 -= f9;
                                i9 = i18;
                            } else {
                                i9 = 0;
                            }
                            f5 = f4;
                            if (i5 == c0556.f2405 - 1 || (this.f2359 & 4) <= 0) {
                                i10 = 0;
                            } else {
                                i10 = this.f2364;
                            }
                            if (this.f2356 == i16) {
                                if (z) {
                                    i8 = i16;
                                    view = viewM2602;
                                    this.f2350.m2709(view, c0556, java.lang.Math.round(f5) - viewM2602.getMeasuredWidth(), i14 - viewM2602.getMeasuredHeight(), java.lang.Math.round(f5), i14);
                                } else {
                                    view = viewM2602;
                                    i8 = i16;
                                    this.f2350.m2709(view, c0556, java.lang.Math.round(f3), i14 - view.getMeasuredHeight(), java.lang.Math.round(f3) + view.getMeasuredWidth(), i14);
                                }
                                i7 = i14;
                            } else {
                                i5 = i5;
                                view = viewM2602;
                                z2 = z2;
                                i8 = i16;
                                i7 = i14;
                                if (z) {
                                    this.f2350.m2709(view, c0556, java.lang.Math.round(f5) - view.getMeasuredWidth(), paddingTop, java.lang.Math.round(f5), paddingTop + view.getMeasuredHeight());
                                } else {
                                    int i19 = paddingTop;
                                    this.f2350.m2709(view, c0556, java.lang.Math.round(f3), i19, view.getMeasuredWidth() + java.lang.Math.round(f3), i19 + view.getMeasuredHeight());
                                    paddingTop = i19;
                                }
                            }
                            measuredWidth = f3 + view.getMeasuredWidth() + fMax + ((android.view.ViewGroup.MarginLayoutParams) c0545).rightMargin;
                            float measuredWidth2 = f5 - ((view.getMeasuredWidth() + fMax) + ((android.view.ViewGroup.MarginLayoutParams) c0545).leftMargin);
                            if (z) {
                                c0555 = c0556;
                                c0555.m2703(view, i10, 0, i9, 0);
                            } else {
                                c0555 = c0556;
                                c0555.m2703(view, i9, 0, i10, 0);
                            }
                            c0556 = c0555;
                            f = measuredWidth2;
                        }
                        i5++;
                        c = c2;
                        i16 = i8;
                        z3 = z2;
                        i14 = i7;
                    } else {
                        z2 = z3;
                    }
                    i8 = i16;
                    i5 = i5;
                    i7 = i14;
                    i5++;
                    c = c2;
                    i16 = i8;
                    z3 = z2;
                    i14 = i7;
                }
                int i20 = c0556.f2415;
                paddingTop += i20;
                paddingBottom = i14 - i20;
            } else {
                int i21 = c0556.f2422;
                f = i21 - paddingLeft;
                measuredWidth = (i11 - i21) + paddingRight;
            }
            f2 = 0.0f;
            fMax = java.lang.Math.max(f2, 0.0f);
            i5 = 0;
            while (i5 < c0556.f2405) {
                i6 = c0556.f2408 + i5;
                viewM2602 = m2602(i6);
                char c3 = c;
                if (viewM2602 != null) {
                    z2 = z3;
                    if (viewM2602.getVisibility() == 8) {
                        z2 = z2;
                    } else {
                        com.google.android.flexbox.FlexboxLayout.C0545 c0546 = (com.google.android.flexbox.FlexboxLayout.C0545) viewM2602.getLayoutParams();
                        f3 = measuredWidth + ((android.view.ViewGroup.MarginLayoutParams) c0546).leftMargin;
                        f4 = f - ((android.view.ViewGroup.MarginLayoutParams) c0546).rightMargin;
                        if (m2605(i6, i5)) {
                            int i110 = this.f2364;
                            float f10 = i110;
                            f3 += f10;
                            f4 -= f10;
                            i9 = i110;
                        } else {
                            i9 = 0;
                        }
                        f5 = f4;
                        if (i5 == c0556.f2405 - 1) {
                            i10 = 0;
                        } else {
                            i10 = 0;
                        }
                        if (this.f2356 == i16) {
                            if (z) {
                                i8 = i16;
                                view = viewM2602;
                                this.f2350.m2709(view, c0556, java.lang.Math.round(f5) - viewM2602.getMeasuredWidth(), i14 - viewM2602.getMeasuredHeight(), java.lang.Math.round(f5), i14);
                            } else {
                                view = viewM2602;
                                i8 = i16;
                                this.f2350.m2709(view, c0556, java.lang.Math.round(f3), i14 - view.getMeasuredHeight(), java.lang.Math.round(f3) + view.getMeasuredWidth(), i14);
                            }
                            i7 = i14;
                        } else {
                            i5 = i5;
                            view = viewM2602;
                            z2 = z2;
                            i8 = i16;
                            i7 = i14;
                            if (z) {
                                this.f2350.m2709(view, c0556, java.lang.Math.round(f5) - view.getMeasuredWidth(), paddingTop, java.lang.Math.round(f5), paddingTop + view.getMeasuredHeight());
                            } else {
                                int i111 = paddingTop;
                                this.f2350.m2709(view, c0556, java.lang.Math.round(f3), i111, view.getMeasuredWidth() + java.lang.Math.round(f3), i111 + view.getMeasuredHeight());
                                paddingTop = i111;
                            }
                        }
                        measuredWidth = f3 + view.getMeasuredWidth() + fMax + ((android.view.ViewGroup.MarginLayoutParams) c0546).rightMargin;
                        float measuredWidth3 = f5 - ((view.getMeasuredWidth() + fMax) + ((android.view.ViewGroup.MarginLayoutParams) c0546).leftMargin);
                        if (z) {
                            c0555 = c0556;
                            c0555.m2703(view, i10, 0, i9, 0);
                        } else {
                            c0555 = c0556;
                            c0555.m2703(view, i9, 0, i10, 0);
                        }
                        c0556 = c0555;
                        f = measuredWidth3;
                    }
                    i5++;
                    c = c3;
                    i16 = i8;
                    z3 = z2;
                    i14 = i7;
                } else {
                    z2 = z3;
                }
                i8 = i16;
                i5 = i5;
                i7 = i14;
                i5++;
                c = c3;
                i16 = i8;
                z3 = z2;
                i14 = i7;
            }
            int i22 = c0556.f2415;
            paddingTop += i22;
            paddingBottom = i14 - i22;
        }
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public final void m2615() {
        if (this.f2349 == null && this.f2353 == null) {
            setWillNotDraw(true);
        } else {
            setWillNotDraw(false);
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final boolean m2616(int i) {
        if (i >= 0 && i < this.f2362.size()) {
            if (m2610(i)) {
                if (isMainAxisDirectionHorizontal()) {
                    return (this.f2363 & 1) != 0;
                }
                return (this.f2359 & 1) != 0;
            }
            if (isMainAxisDirectionHorizontal()) {
                return (this.f2363 & 2) != 0;
            }
            if ((this.f2359 & 2) != 0) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:41:0x00d9  */
    /* JADX WARN: Code duplicated, block: B:43:0x00e3  */
    /* JADX WARN: Code duplicated, block: B:46:0x00f5  */
    /* JADX WARN: Code duplicated, block: B:48:0x0109  */
    /* JADX WARN: Code duplicated, block: B:50:0x0111  */
    /* JADX WARN: Code duplicated, block: B:56:0x0123  */
    /* JADX WARN: Code duplicated, block: B:58:0x0127 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:59:0x0129  */
    /* JADX WARN: Code duplicated, block: B:61:0x014d  */
    /* JADX WARN: Code duplicated, block: B:62:0x016c  */
    /* JADX WARN: Code duplicated, block: B:64:0x0174  */
    /* JADX WARN: Code duplicated, block: B:65:0x0190  */
    /* JADX WARN: Code duplicated, block: B:68:0x01c7  */
    /* JADX WARN: Code duplicated, block: B:70:0x01d2  */
    /* JADX WARN: Code duplicated, block: B:72:0x01df  */
    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final void m2617(boolean z, boolean z2, int i, int i2, int i3, int i4) {
        float measuredHeight;
        float f;
        float f2;
        float fMax;
        int i5;
        int i6;
        int i7;
        android.view.View viewM2602;
        char c;
        int i8;
        int i9;
        float f3;
        float f4;
        int i10;
        float f5;
        int i11;
        com.google.android.flexbox.C0555 c0555;
        int paddingTop = getPaddingTop();
        int paddingBottom = getPaddingBottom();
        int paddingRight = getPaddingRight();
        int paddingLeft = getPaddingLeft();
        int i12 = i4 - i2;
        int i13 = (i3 - i) - paddingRight;
        int size = this.f2362.size();
        for (int i14 = 0; i14 < size; i14++) {
            com.google.android.flexbox.C0555 c0556 = this.f2362.get(i14);
            if (m2616(i14)) {
                int i15 = this.f2364;
                paddingLeft += i15;
                i13 -= i15;
            }
            int i16 = i13;
            int i17 = this.f2360;
            char c2 = 4;
            int i18 = 1;
            if (i17 == 0) {
                measuredHeight = paddingTop;
                f = i12 - paddingBottom;
            } else if (i17 != 1) {
                if (i17 == 2) {
                    int i19 = c0556.f2422;
                    measuredHeight = paddingTop + ((i12 - i19) / 2.0f);
                    f = (i12 - paddingBottom) - ((i12 - i19) / 2.0f);
                } else if (i17 == 3) {
                    measuredHeight = paddingTop;
                    int iM2701 = c0556.m2701();
                    f2 = (i12 - c0556.f2422) / (iM2701 != 1 ? iM2701 - 1 : 1.0f);
                    f = i12 - paddingBottom;
                } else if (i17 == 4) {
                    int iM2702 = c0556.m2701();
                    f2 = iM2702 != 0 ? (i12 - c0556.f2422) / iM2702 : 0.0f;
                    float f6 = f2 / 2.0f;
                    measuredHeight = paddingTop + f6;
                    f = (i12 - paddingBottom) - f6;
                } else {
                    if (i17 != 5) {
                        throw new java.lang.IllegalStateException("Invalid justifyContent is set: " + this.f2360);
                    }
                    int iM2703 = c0556.m2701();
                    f2 = iM2703 != 0 ? (i12 - c0556.f2422) / (iM2703 + 1) : 0.0f;
                    measuredHeight = paddingTop + f2;
                    f = (i12 - paddingBottom) - f2;
                }
                fMax = java.lang.Math.max(f2, 0.0f);
                i5 = 0;
                while (i5 < c0556.f2405) {
                    i6 = c0556.f2408 + i5;
                    i7 = i18;
                    viewM2602 = m2602(i6);
                    if (viewM2602 != null) {
                        c = c2;
                        if (viewM2602.getVisibility() == 8) {
                            com.google.android.flexbox.FlexboxLayout.C0545 c0545 = (com.google.android.flexbox.FlexboxLayout.C0545) viewM2602.getLayoutParams();
                            f3 = measuredHeight + ((android.view.ViewGroup.MarginLayoutParams) c0545).topMargin;
                            f4 = f - ((android.view.ViewGroup.MarginLayoutParams) c0545).bottomMargin;
                            if (m2605(i6, i5)) {
                                i10 = this.f2361;
                                float f7 = i10;
                                f3 += f7;
                                f4 -= f7;
                            } else {
                                i10 = 0;
                            }
                            f5 = f4;
                            if (i5 == c0556.f2405 - i7 || (this.f2363 & 4) <= 0) {
                                i11 = 0;
                            } else {
                                i11 = this.f2361;
                            }
                            if (z) {
                                if (z2) {
                                    i9 = i5;
                                    this.f2350.m2749(viewM2602, c0556, true, i16 - viewM2602.getMeasuredWidth(), java.lang.Math.round(f5) - viewM2602.getMeasuredHeight(), i16, java.lang.Math.round(f5));
                                } else {
                                    i9 = i5;
                                    this.f2350.m2749(viewM2602, c0556, true, i16 - viewM2602.getMeasuredWidth(), java.lang.Math.round(f3), i16, java.lang.Math.round(f3) + viewM2602.getMeasuredHeight());
                                }
                                i8 = i16;
                            } else {
                                i9 = i5;
                                i7 = i7;
                                i8 = i16;
                                if (z2) {
                                    this.f2350.m2749(viewM2602, c0556, false, paddingLeft, java.lang.Math.round(f5) - viewM2602.getMeasuredHeight(), paddingLeft + viewM2602.getMeasuredWidth(), java.lang.Math.round(f5));
                                } else {
                                    int i20 = paddingLeft;
                                    this.f2350.m2749(viewM2602, c0556, false, i20, java.lang.Math.round(f3), i20 + viewM2602.getMeasuredWidth(), java.lang.Math.round(f3) + viewM2602.getMeasuredHeight());
                                    paddingLeft = i20;
                                }
                            }
                            measuredHeight = f3 + viewM2602.getMeasuredHeight() + fMax + ((android.view.ViewGroup.MarginLayoutParams) c0545).bottomMargin;
                            float measuredHeight2 = f5 - ((viewM2602.getMeasuredHeight() + fMax) + ((android.view.ViewGroup.MarginLayoutParams) c0545).topMargin);
                            if (z2) {
                                c0555 = c0556;
                                c0555.m2703(viewM2602, 0, i11, 0, i10);
                            } else {
                                c0555 = c0556;
                                c0555.m2703(viewM2602, 0, i10, 0, i11);
                            }
                            c0556 = c0555;
                            f = measuredHeight2;
                        }
                        i5 = i9 + 1;
                        c2 = c;
                        i18 = i7;
                        i16 = i8;
                    } else {
                        c = c2;
                    }
                    i9 = i5;
                    i7 = i7;
                    i8 = i16;
                    i5 = i9 + 1;
                    c2 = c;
                    i18 = i7;
                    i16 = i8;
                }
                int i21 = c0556.f2415;
                paddingLeft += i21;
                i13 = i16 - i21;
            } else {
                int i22 = c0556.f2422;
                f = i22 - paddingTop;
                measuredHeight = (i12 - i22) + paddingBottom;
            }
            f2 = 0.0f;
            fMax = java.lang.Math.max(f2, 0.0f);
            i5 = 0;
            while (i5 < c0556.f2405) {
                i6 = c0556.f2408 + i5;
                i7 = i18;
                viewM2602 = m2602(i6);
                if (viewM2602 != null) {
                    c = c2;
                    if (viewM2602.getVisibility() == 8) {
                        com.google.android.flexbox.FlexboxLayout.C0545 c0546 = (com.google.android.flexbox.FlexboxLayout.C0545) viewM2602.getLayoutParams();
                        f3 = measuredHeight + ((android.view.ViewGroup.MarginLayoutParams) c0546).topMargin;
                        f4 = f - ((android.view.ViewGroup.MarginLayoutParams) c0546).bottomMargin;
                        if (m2605(i6, i5)) {
                            i10 = this.f2361;
                            float f8 = i10;
                            f3 += f8;
                            f4 -= f8;
                        } else {
                            i10 = 0;
                        }
                        f5 = f4;
                        if (i5 == c0556.f2405 - i7) {
                            i11 = 0;
                        } else {
                            i11 = 0;
                        }
                        if (z) {
                            if (z2) {
                                i9 = i5;
                                this.f2350.m2749(viewM2602, c0556, true, i16 - viewM2602.getMeasuredWidth(), java.lang.Math.round(f5) - viewM2602.getMeasuredHeight(), i16, java.lang.Math.round(f5));
                            } else {
                                i9 = i5;
                                this.f2350.m2749(viewM2602, c0556, true, i16 - viewM2602.getMeasuredWidth(), java.lang.Math.round(f3), i16, java.lang.Math.round(f3) + viewM2602.getMeasuredHeight());
                            }
                            i8 = i16;
                        } else {
                            i9 = i5;
                            i7 = i7;
                            i8 = i16;
                            if (z2) {
                                this.f2350.m2749(viewM2602, c0556, false, paddingLeft, java.lang.Math.round(f5) - viewM2602.getMeasuredHeight(), paddingLeft + viewM2602.getMeasuredWidth(), java.lang.Math.round(f5));
                            } else {
                                int i23 = paddingLeft;
                                this.f2350.m2749(viewM2602, c0556, false, i23, java.lang.Math.round(f3), i23 + viewM2602.getMeasuredWidth(), java.lang.Math.round(f3) + viewM2602.getMeasuredHeight());
                                paddingLeft = i23;
                            }
                        }
                        measuredHeight = f3 + viewM2602.getMeasuredHeight() + fMax + ((android.view.ViewGroup.MarginLayoutParams) c0546).bottomMargin;
                        float measuredHeight3 = f5 - ((viewM2602.getMeasuredHeight() + fMax) + ((android.view.ViewGroup.MarginLayoutParams) c0546).topMargin);
                        if (z2) {
                            c0555 = c0556;
                            c0555.m2703(viewM2602, 0, i11, 0, i10);
                        } else {
                            c0555 = c0556;
                            c0555.m2703(viewM2602, 0, i10, 0, i11);
                        }
                        c0556 = c0555;
                        f = measuredHeight3;
                    }
                    i5 = i9 + 1;
                    c2 = c;
                    i18 = i7;
                    i16 = i8;
                } else {
                    c = c2;
                }
                i9 = i5;
                i7 = i7;
                i8 = i16;
                i5 = i9 + 1;
                c2 = c;
                i18 = i7;
                i16 = i8;
            }
            int i24 = c0556.f2415;
            paddingLeft += i24;
            i13 = i16 - i24;
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final void m2618(android.graphics.Canvas canvas, int i, int i2, int i3) {
        android.graphics.drawable.Drawable drawable = this.f2349;
        if (drawable == null) {
            return;
        }
        drawable.setBounds(i, i2, i3 + i, this.f2361 + i2);
        this.f2349.draw(canvas);
    }

    public FlexboxLayout(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.f2358 = -1;
        this.f2350 = new com.google.android.flexbox.C0557(this);
        this.f2362 = new java.util.ArrayList();
        this.f2351 = new com.google.android.flexbox.C0557.C0558();
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, com.google.android.flexbox.C0561.f2442, i, 0);
        this.f2355 = typedArrayObtainStyledAttributes.getInt(com.google.android.flexbox.C0561.f2433, 0);
        this.f2356 = typedArrayObtainStyledAttributes.getInt(com.google.android.flexbox.C0561.f2440, 0);
        this.f2360 = typedArrayObtainStyledAttributes.getInt(com.google.android.flexbox.C0561.f2458, 0);
        this.f2365 = typedArrayObtainStyledAttributes.getInt(com.google.android.flexbox.C0561.f2454, 0);
        this.f2357 = typedArrayObtainStyledAttributes.getInt(com.google.android.flexbox.C0561.f2444, 0);
        this.f2358 = typedArrayObtainStyledAttributes.getInt(com.google.android.flexbox.C0561.f2453, -1);
        android.graphics.drawable.Drawable drawable = typedArrayObtainStyledAttributes.getDrawable(com.google.android.flexbox.C0561.f2461);
        if (drawable != null) {
            setDividerDrawableHorizontal(drawable);
            setDividerDrawableVertical(drawable);
        }
        android.graphics.drawable.Drawable drawable2 = typedArrayObtainStyledAttributes.getDrawable(com.google.android.flexbox.C0561.f2445);
        if (drawable2 != null) {
            setDividerDrawableHorizontal(drawable2);
        }
        android.graphics.drawable.Drawable drawable3 = typedArrayObtainStyledAttributes.getDrawable(com.google.android.flexbox.C0561.f2451);
        if (drawable3 != null) {
            setDividerDrawableVertical(drawable3);
        }
        int i2 = typedArrayObtainStyledAttributes.getInt(com.google.android.flexbox.C0561.f2456, 0);
        if (i2 != 0) {
            this.f2359 = i2;
            this.f2363 = i2;
        }
        int i3 = typedArrayObtainStyledAttributes.getInt(com.google.android.flexbox.C0561.f2441, 0);
        if (i3 != 0) {
            this.f2359 = i3;
        }
        int i4 = typedArrayObtainStyledAttributes.getInt(com.google.android.flexbox.C0561.f2459, 0);
        if (i4 != 0) {
            this.f2363 = i4;
        }
        typedArrayObtainStyledAttributes.recycle();
    }

    @Override // android.view.ViewGroup
    public android.view.ViewGroup.LayoutParams generateLayoutParams(android.view.ViewGroup.LayoutParams layoutParams) {
        if (layoutParams instanceof com.google.android.flexbox.FlexboxLayout.C0545) {
            return new com.google.android.flexbox.FlexboxLayout.C0545((com.google.android.flexbox.FlexboxLayout.C0545) layoutParams);
        }
        return layoutParams instanceof android.view.ViewGroup.MarginLayoutParams ? new com.google.android.flexbox.FlexboxLayout.C0545((android.view.ViewGroup.MarginLayoutParams) layoutParams) : new com.google.android.flexbox.FlexboxLayout.C0545(layoutParams);
    }

    /* JADX INFO: renamed from: com.google.android.flexbox.FlexboxLayout$Ⲩ, reason: contains not printable characters */
    public static class C0545 extends android.view.ViewGroup.MarginLayoutParams implements com.google.android.flexbox.InterfaceC0554 {
        public static final android.os.Parcelable.Creator<com.google.android.flexbox.FlexboxLayout.C0545> CREATOR = new com.google.android.flexbox.FlexboxLayout.C0545.C0546();

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public int f2366;

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public int f2367;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f2368;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public float f2369;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public float f2370;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public int f2371;

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public boolean f2372;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public float f2373;

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public int f2374;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int f2375;

        /* JADX INFO: renamed from: com.google.android.flexbox.FlexboxLayout$Ⲩ$Ⲩ, reason: contains not printable characters */
        public class C0546 implements android.os.Parcelable.Creator<com.google.android.flexbox.FlexboxLayout.C0545> {
            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public com.google.android.flexbox.FlexboxLayout.C0545[] newArray(int i) {
                return new com.google.android.flexbox.FlexboxLayout.C0545[i];
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public com.google.android.flexbox.FlexboxLayout.C0545 createFromParcel(android.os.Parcel parcel) {
                return new com.google.android.flexbox.FlexboxLayout.C0545(parcel);
            }
        }

        public C0545(android.content.Context context, android.util.AttributeSet attributeSet) {
            super(context, attributeSet);
            this.f2368 = 1;
            this.f2369 = 0.0f;
            this.f2373 = 1.0f;
            this.f2375 = -1;
            this.f2370 = -1.0f;
            this.f2371 = -1;
            this.f2366 = -1;
            this.f2367 = 16777215;
            this.f2374 = 16777215;
            android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, com.google.android.flexbox.C0561.f2439);
            this.f2368 = typedArrayObtainStyledAttributes.getInt(com.google.android.flexbox.C0561.f2438, 1);
            this.f2369 = typedArrayObtainStyledAttributes.getFloat(com.google.android.flexbox.C0561.f2436, 0.0f);
            this.f2373 = typedArrayObtainStyledAttributes.getFloat(com.google.android.flexbox.C0561.f2448, 1.0f);
            this.f2375 = typedArrayObtainStyledAttributes.getInt(com.google.android.flexbox.C0561.f2435, -1);
            this.f2370 = typedArrayObtainStyledAttributes.getFraction(com.google.android.flexbox.C0561.f2457, 1, 1, -1.0f);
            this.f2371 = typedArrayObtainStyledAttributes.getDimensionPixelSize(com.google.android.flexbox.C0561.f2446, -1);
            this.f2366 = typedArrayObtainStyledAttributes.getDimensionPixelSize(com.google.android.flexbox.C0561.f2443, -1);
            this.f2367 = typedArrayObtainStyledAttributes.getDimensionPixelSize(com.google.android.flexbox.C0561.f2452, 16777215);
            this.f2374 = typedArrayObtainStyledAttributes.getDimensionPixelSize(com.google.android.flexbox.C0561.f2450, 16777215);
            this.f2372 = typedArrayObtainStyledAttributes.getBoolean(com.google.android.flexbox.C0561.f2434, false);
            typedArrayObtainStyledAttributes.recycle();
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        public int getOrder() {
            return this.f2368;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(android.os.Parcel parcel, int i) {
            parcel.writeInt(this.f2368);
            parcel.writeFloat(this.f2369);
            parcel.writeFloat(this.f2373);
            parcel.writeInt(this.f2375);
            parcel.writeFloat(this.f2370);
            parcel.writeInt(this.f2371);
            parcel.writeInt(this.f2366);
            parcel.writeInt(this.f2367);
            parcel.writeInt(this.f2374);
            parcel.writeByte(this.f2372 ? (byte) 1 : (byte) 0);
            parcel.writeInt(((android.view.ViewGroup.MarginLayoutParams) this).bottomMargin);
            parcel.writeInt(((android.view.ViewGroup.MarginLayoutParams) this).leftMargin);
            parcel.writeInt(((android.view.ViewGroup.MarginLayoutParams) this).rightMargin);
            parcel.writeInt(((android.view.ViewGroup.MarginLayoutParams) this).topMargin);
            parcel.writeInt(((android.view.ViewGroup.MarginLayoutParams) this).height);
            parcel.writeInt(((android.view.ViewGroup.MarginLayoutParams) this).width);
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
        public int mo2619() {
            return ((android.view.ViewGroup.MarginLayoutParams) this).bottomMargin;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public int mo2620() {
            return ((android.view.ViewGroup.MarginLayoutParams) this).height;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: խ, reason: contains not printable characters */
        public void mo2621(int i) {
            this.f2371 = i;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
        public int mo2622() {
            return this.f2374;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public float mo2623() {
            return this.f2373;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public int mo2624() {
            return this.f2375;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void mo2625(int i) {
            this.f2366 = i;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
        public int mo2626() {
            return ((android.view.ViewGroup.MarginLayoutParams) this).width;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: わ, reason: contains not printable characters */
        public int mo2627() {
            return this.f2366;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
        public int mo2628() {
            return this.f2367;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
        public int mo2629() {
            return this.f2371;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public boolean mo2630() {
            return this.f2372;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public float mo2631() {
            return this.f2370;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
        public int mo2632() {
            return ((android.view.ViewGroup.MarginLayoutParams) this).topMargin;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public int mo2633() {
            return ((android.view.ViewGroup.MarginLayoutParams) this).rightMargin;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
        public int mo2634() {
            return ((android.view.ViewGroup.MarginLayoutParams) this).leftMargin;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public float mo2635() {
            return this.f2369;
        }

        public C0545(com.google.android.flexbox.FlexboxLayout.C0545 c0545) {
            super((android.view.ViewGroup.MarginLayoutParams) c0545);
            this.f2368 = 1;
            this.f2369 = 0.0f;
            this.f2373 = 1.0f;
            this.f2375 = -1;
            this.f2370 = -1.0f;
            this.f2371 = -1;
            this.f2366 = -1;
            this.f2367 = 16777215;
            this.f2374 = 16777215;
            this.f2368 = c0545.f2368;
            this.f2369 = c0545.f2369;
            this.f2373 = c0545.f2373;
            this.f2375 = c0545.f2375;
            this.f2370 = c0545.f2370;
            this.f2371 = c0545.f2371;
            this.f2366 = c0545.f2366;
            this.f2367 = c0545.f2367;
            this.f2374 = c0545.f2374;
            this.f2372 = c0545.f2372;
        }

        public C0545(android.view.ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
            this.f2368 = 1;
            this.f2369 = 0.0f;
            this.f2373 = 1.0f;
            this.f2375 = -1;
            this.f2370 = -1.0f;
            this.f2371 = -1;
            this.f2366 = -1;
            this.f2367 = 16777215;
            this.f2374 = 16777215;
        }

        public C0545(android.view.ViewGroup.MarginLayoutParams marginLayoutParams) {
            super(marginLayoutParams);
            this.f2368 = 1;
            this.f2369 = 0.0f;
            this.f2373 = 1.0f;
            this.f2375 = -1;
            this.f2370 = -1.0f;
            this.f2371 = -1;
            this.f2366 = -1;
            this.f2367 = 16777215;
            this.f2374 = 16777215;
        }

        public C0545(android.os.Parcel parcel) {
            super(0, 0);
            this.f2368 = 1;
            this.f2369 = 0.0f;
            this.f2373 = 1.0f;
            this.f2375 = -1;
            this.f2370 = -1.0f;
            this.f2371 = -1;
            this.f2366 = -1;
            this.f2367 = 16777215;
            this.f2374 = 16777215;
            this.f2368 = parcel.readInt();
            this.f2369 = parcel.readFloat();
            this.f2373 = parcel.readFloat();
            this.f2375 = parcel.readInt();
            this.f2370 = parcel.readFloat();
            this.f2371 = parcel.readInt();
            this.f2366 = parcel.readInt();
            this.f2367 = parcel.readInt();
            this.f2374 = parcel.readInt();
            this.f2372 = parcel.readByte() != 0;
            ((android.view.ViewGroup.MarginLayoutParams) this).bottomMargin = parcel.readInt();
            ((android.view.ViewGroup.MarginLayoutParams) this).leftMargin = parcel.readInt();
            ((android.view.ViewGroup.MarginLayoutParams) this).rightMargin = parcel.readInt();
            ((android.view.ViewGroup.MarginLayoutParams) this).topMargin = parcel.readInt();
            ((android.view.ViewGroup.MarginLayoutParams) this).height = parcel.readInt();
            ((android.view.ViewGroup.MarginLayoutParams) this).width = parcel.readInt();
        }
    }
}
