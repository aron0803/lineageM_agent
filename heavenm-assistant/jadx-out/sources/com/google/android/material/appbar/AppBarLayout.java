package com.google.android.material.appbar;

/* JADX INFO: loaded from: classes.dex */
public class AppBarLayout extends android.widget.LinearLayout implements androidx.coordinatorlayout.widget.CoordinatorLayout.InterfaceC0164 {

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public static final int f2462 = p012.C0876.f4206;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public p116.C2488 f2463;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public android.animation.ValueAnimator f2464;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f2465;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.view.View> f2466;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public java.util.List<com.google.android.material.appbar.AppBarLayout.InterfaceC0567> f2467;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public int f2468;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f2469;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f2470;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean f2471;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f2472;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public boolean f2473;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f2474;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean f2475;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public int[] f2476;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean f2477;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public boolean f2478;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f2479;

    public static class Behavior extends com.google.android.material.appbar.AppBarLayout.BaseBehavior<com.google.android.material.appbar.AppBarLayout> {
        public Behavior() {
        }

        @Override // com.google.android.material.appbar.AppBarLayout.BaseBehavior
        /* JADX INFO: renamed from: ڙ */
        public /* bridge */ /* synthetic */ void mo727(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.appbar.AppBarLayout appBarLayout, android.view.View view, int i, int i2, int i3, int i4, int i5, int[] iArr) {
            super.mo727(coordinatorLayout, appBarLayout, view, i, i2, i3, i4, i5, iArr);
        }

        @Override // com.google.android.material.appbar.AppBarLayout.BaseBehavior
        /* JADX INFO: renamed from: ᑯ */
        public /* bridge */ /* synthetic */ boolean mo736(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.appbar.AppBarLayout appBarLayout, int i, int i2, int i3, int i4) {
            return super.mo736(coordinatorLayout, appBarLayout, i, i2, i3, i4);
        }

        @Override // com.google.android.material.appbar.AppBarLayout.BaseBehavior
        /* JADX INFO: renamed from: ᱼ */
        public /* bridge */ /* synthetic */ android.os.Parcelable mo711(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.appbar.AppBarLayout appBarLayout) {
            return super.mo711(coordinatorLayout, appBarLayout);
        }

        @Override // p056.C1334
        /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
        public /* bridge */ /* synthetic */ boolean mo2817(int i) {
            return super.mo2817(i);
        }

        @Override // com.google.android.material.appbar.AppBarLayout.BaseBehavior
        /* JADX INFO: renamed from: 㡅 */
        public /* bridge */ /* synthetic */ void mo734(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.appbar.AppBarLayout appBarLayout, android.view.View view, int i, int i2, int[] iArr, int i3) {
            super.mo734(coordinatorLayout, appBarLayout, view, i, i2, iArr, i3);
        }

        @Override // com.google.android.material.appbar.AppBarLayout.BaseBehavior
        /* JADX INFO: renamed from: 㵑 */
        public /* bridge */ /* synthetic */ void mo715(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.appbar.AppBarLayout appBarLayout, android.os.Parcelable parcelable) {
            super.mo715(coordinatorLayout, appBarLayout, parcelable);
        }

        @Override // p056.C1334
        /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
        public /* bridge */ /* synthetic */ int mo2818() {
            return super.mo2818();
        }

        @Override // com.google.android.material.appbar.AppBarLayout.BaseBehavior
        /* JADX INFO: renamed from: 䄒 */
        public /* bridge */ /* synthetic */ void mo714(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.appbar.AppBarLayout appBarLayout, android.view.View view, int i) {
            super.mo714(coordinatorLayout, appBarLayout, view, i);
        }

        @Override // com.google.android.material.appbar.AppBarLayout.BaseBehavior
        /* JADX INFO: renamed from: 䆚 */
        public /* bridge */ /* synthetic */ boolean mo733(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.appbar.AppBarLayout appBarLayout, int i) {
            return super.mo733(coordinatorLayout, appBarLayout, i);
        }

        @Override // com.google.android.material.appbar.AppBarLayout.BaseBehavior
        /* JADX INFO: renamed from: 䈻 */
        public /* bridge */ /* synthetic */ boolean mo737(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.appbar.AppBarLayout appBarLayout, android.view.View view, android.view.View view2, int i, int i2) {
            return super.mo737(coordinatorLayout, appBarLayout, view, view2, i, i2);
        }

        public Behavior(android.content.Context context, android.util.AttributeSet attributeSet) {
            super(context, attributeSet);
        }
    }

    public static class ScrollingViewBehavior extends p056.AbstractC1333 {
        public ScrollingViewBehavior() {
        }

        /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
        public static int m2819(com.google.android.material.appbar.AppBarLayout appBarLayout) {
            androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165M747 = ((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) appBarLayout.getLayoutParams()).m747();
            if (abstractC0165M747 instanceof com.google.android.material.appbar.AppBarLayout.BaseBehavior) {
                return ((com.google.android.material.appbar.AppBarLayout.BaseBehavior) abstractC0165M747).mo2803();
            }
            return 0;
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: Խ */
        public boolean mo710(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, android.view.View view, android.view.View view2) {
            m2823(view, view2);
            m2825(view, view2);
            return false;
        }

        @Override // p056.AbstractC1333
        /* JADX INFO: renamed from: ܟ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public com.google.android.material.appbar.AppBarLayout mo2822(java.util.List<android.view.View> list) {
            int size = list.size();
            for (int i = 0; i < size; i++) {
                android.view.View view = list.get(i);
                if (view instanceof com.google.android.material.appbar.AppBarLayout) {
                    return (com.google.android.material.appbar.AppBarLayout) view;
                }
            }
            return null;
        }

        @Override // p056.AbstractC1333
        /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
        public int mo2821(android.view.View view) {
            return view instanceof com.google.android.material.appbar.AppBarLayout ? ((com.google.android.material.appbar.AppBarLayout) view).getTotalScrollRange() : super.mo2821(view);
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: ᜩ */
        public void mo717(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, android.view.View view, android.view.View view2) {
            if (view2 instanceof com.google.android.material.appbar.AppBarLayout) {
                p116.C2415.m8659(coordinatorLayout, p098.C2044.C2047.f9790.m7421());
                p116.C2415.m8659(coordinatorLayout, p098.C2044.C2047.f9763.m7421());
            }
        }

        /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
        public final void m2823(android.view.View view, android.view.View view2) {
            androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165M747 = ((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view2.getLayoutParams()).m747();
            if (abstractC0165M747 instanceof com.google.android.material.appbar.AppBarLayout.BaseBehavior) {
                p116.C2415.m8649(view, (((view2.getBottom() - view.getTop()) + ((com.google.android.material.appbar.AppBarLayout.BaseBehavior) abstractC0165M747).f2483) + m6136()) - m6137(view2));
            }
        }

        @Override // p056.AbstractC1333
        /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
        public float mo2824(android.view.View view) {
            int i;
            if (view instanceof com.google.android.material.appbar.AppBarLayout) {
                com.google.android.material.appbar.AppBarLayout appBarLayout = (com.google.android.material.appbar.AppBarLayout) view;
                int totalScrollRange = appBarLayout.getTotalScrollRange();
                int downNestedPreScrollRange = appBarLayout.getDownNestedPreScrollRange();
                int iM2819 = m2819(appBarLayout);
                if ((downNestedPreScrollRange == 0 || totalScrollRange + iM2819 > downNestedPreScrollRange) && (i = totalScrollRange - downNestedPreScrollRange) != 0) {
                    return (iM2819 / i) + 1.0f;
                }
            }
            return 0.0f;
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: ⲏ */
        public boolean mo723(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, android.view.View view, android.graphics.Rect rect, boolean z) {
            com.google.android.material.appbar.AppBarLayout appBarLayoutMo2822 = mo2822(coordinatorLayout.m673(view));
            if (appBarLayoutMo2822 != null) {
                rect.offset(view.getLeft(), view.getTop());
                android.graphics.Rect rect2 = this.f6329;
                rect2.set(0, 0, coordinatorLayout.getWidth(), coordinatorLayout.getHeight());
                if (!rect2.contains(rect)) {
                    appBarLayoutMo2822.m2777(false, !z);
                    return true;
                }
            }
            return false;
        }

        /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
        public final void m2825(android.view.View view, android.view.View view2) {
            if (view2 instanceof com.google.android.material.appbar.AppBarLayout) {
                com.google.android.material.appbar.AppBarLayout appBarLayout = (com.google.android.material.appbar.AppBarLayout) view2;
                if (appBarLayout.m2776()) {
                    appBarLayout.m2759(appBarLayout.m2760(view));
                }
            }
        }

        @Override // p056.C1334, androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: 㿊 */
        public /* bridge */ /* synthetic */ boolean mo733(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, android.view.View view, int i) {
            return super.mo733(coordinatorLayout, view, i);
        }

        @Override // p056.AbstractC1333, androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: 䆛 */
        public /* bridge */ /* synthetic */ boolean mo736(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, android.view.View view, int i, int i2, int i3, int i4) {
            return super.mo736(coordinatorLayout, view, i, i2, i3, i4);
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: 䊌 */
        public boolean mo738(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, android.view.View view, android.view.View view2) {
            return view2 instanceof com.google.android.material.appbar.AppBarLayout;
        }

        public ScrollingViewBehavior(android.content.Context context, android.util.AttributeSet attributeSet) {
            super(context, attributeSet);
            android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p012.C0874.f4103);
            m6134(typedArrayObtainStyledAttributes.getDimensionPixelSize(p012.C0874.f4099, 0));
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.appbar.AppBarLayout$ᡋ, reason: contains not printable characters */
    public interface InterfaceC0567<T extends com.google.android.material.appbar.AppBarLayout> {
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        void m2826(T t, int i);
    }

    /* JADX INFO: renamed from: com.google.android.material.appbar.AppBarLayout$Ⲩ, reason: contains not printable characters */
    public class C0569 implements android.animation.ValueAnimator.AnimatorUpdateListener {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ p124.C2544 f2504;

        public C0569(p124.C2544 c2544) {
            this.f2504 = c2544;
        }

        @Override // android.animation.ValueAnimator.AnimatorUpdateListener
        public void onAnimationUpdate(android.animation.ValueAnimator valueAnimator) {
            this.f2504.m9096(((java.lang.Float) valueAnimator.getAnimatedValue()).floatValue());
        }
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    public boolean checkLayoutParams(android.view.ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof com.google.android.material.appbar.AppBarLayout.C0568;
    }

    @Override // android.view.View
    public void draw(android.graphics.Canvas canvas) {
        super.draw(canvas);
        if (m2775()) {
            int iSave = canvas.save();
            canvas.translate(0.0f, -this.f2469);
            this.f2465.draw(canvas);
            canvas.restoreToCount(iSave);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void drawableStateChanged() {
        super.drawableStateChanged();
        int[] drawableState = getDrawableState();
        android.graphics.drawable.Drawable drawable = this.f2465;
        if (drawable != null && drawable.isStateful() && drawable.setState(drawableState)) {
            invalidateDrawable(drawable);
        }
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.InterfaceC0164
    public androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165<com.google.android.material.appbar.AppBarLayout> getBehavior() {
        return new com.google.android.material.appbar.AppBarLayout.Behavior();
    }

    public int getDownNestedPreScrollRange() {
        int iMin;
        int iM8645;
        int i = this.f2474;
        if (i != -1) {
            return i;
        }
        int i2 = 0;
        for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
            android.view.View childAt = getChildAt(childCount);
            com.google.android.material.appbar.AppBarLayout.C0568 c0568 = (com.google.android.material.appbar.AppBarLayout.C0568) childAt.getLayoutParams();
            int measuredHeight = childAt.getMeasuredHeight();
            int i3 = c0568.f2502;
            if ((i3 & 5) != 5) {
                if (i2 > 0) {
                    break;
                }
            } else {
                int i4 = ((android.widget.LinearLayout.LayoutParams) c0568).topMargin + ((android.widget.LinearLayout.LayoutParams) c0568).bottomMargin;
                if ((i3 & 8) != 0) {
                    iM8645 = p116.C2415.m8645(childAt);
                } else {
                    if ((i3 & 2) != 0) {
                        iM8645 = measuredHeight - p116.C2415.m8645(childAt);
                    } else {
                        iMin = i4 + measuredHeight;
                    }
                    if (childCount == 0 && p116.C2415.m8682(childAt)) {
                        iMin = java.lang.Math.min(iMin, measuredHeight - getTopInset());
                    }
                    i2 += iMin;
                }
                iMin = i4 + iM8645;
                if (childCount == 0) {
                    iMin = java.lang.Math.min(iMin, measuredHeight - getTopInset());
                }
                i2 += iMin;
            }
        }
        int iMax = java.lang.Math.max(0, i2);
        this.f2474 = iMax;
        return iMax;
    }

    public int getDownNestedScrollRange() {
        int i = this.f2479;
        if (i != -1) {
            return i;
        }
        int childCount = getChildCount();
        int iM8645 = 0;
        for (int i2 = 0; i2 < childCount; i2++) {
            android.view.View childAt = getChildAt(i2);
            com.google.android.material.appbar.AppBarLayout.C0568 c0568 = (com.google.android.material.appbar.AppBarLayout.C0568) childAt.getLayoutParams();
            int measuredHeight = childAt.getMeasuredHeight() + ((android.widget.LinearLayout.LayoutParams) c0568).topMargin + ((android.widget.LinearLayout.LayoutParams) c0568).bottomMargin;
            int i3 = c0568.f2502;
            if ((i3 & 1) == 0) {
                break;
            }
            iM8645 += measuredHeight;
            if ((i3 & 2) != 0) {
                iM8645 -= p116.C2415.m8645(childAt);
                break;
            }
        }
        int iMax = java.lang.Math.max(0, iM8645);
        this.f2479 = iMax;
        return iMax;
    }

    public int getLiftOnScrollTargetViewId() {
        return this.f2468;
    }

    public final int getMinimumHeightForVisibleOverlappingContent() {
        int topInset = getTopInset();
        int iM8645 = p116.C2415.m8645(this);
        if (iM8645 == 0) {
            int childCount = getChildCount();
            iM8645 = childCount >= 1 ? p116.C2415.m8645(getChildAt(childCount - 1)) : 0;
            if (iM8645 == 0) {
                return getHeight() / 3;
            }
        }
        return (iM8645 * 2) + topInset;
    }

    public int getPendingAction() {
        return this.f2472;
    }

    public android.graphics.drawable.Drawable getStatusBarForeground() {
        return this.f2465;
    }

    @java.lang.Deprecated
    public float getTargetElevation() {
        return 0.0f;
    }

    public final int getTopInset() {
        p116.C2488 c2488 = this.f2463;
        if (c2488 != null) {
            return c2488.m8987();
        }
        return 0;
    }

    public final int getTotalScrollRange() {
        int i = this.f2470;
        if (i != -1) {
            return i;
        }
        int childCount = getChildCount();
        int iM8645 = 0;
        for (int i2 = 0; i2 < childCount; i2++) {
            android.view.View childAt = getChildAt(i2);
            com.google.android.material.appbar.AppBarLayout.C0568 c0568 = (com.google.android.material.appbar.AppBarLayout.C0568) childAt.getLayoutParams();
            int measuredHeight = childAt.getMeasuredHeight();
            int i3 = c0568.f2502;
            if ((i3 & 1) == 0) {
                break;
            }
            iM8645 += measuredHeight + ((android.widget.LinearLayout.LayoutParams) c0568).topMargin + ((android.widget.LinearLayout.LayoutParams) c0568).bottomMargin;
            if (i2 == 0 && p116.C2415.m8682(childAt)) {
                iM8645 -= getTopInset();
            }
            if ((i3 & 2) != 0) {
                iM8645 -= p116.C2415.m8645(childAt);
                break;
            }
        }
        int iMax = java.lang.Math.max(0, iM8645);
        this.f2470 = iMax;
        return iMax;
    }

    public int getUpNestedPreScrollRange() {
        return getTotalScrollRange();
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        p124.C2537.m9084(this);
    }

    @Override // android.view.ViewGroup, android.view.View
    public int[] onCreateDrawableState(int i) {
        if (this.f2476 == null) {
            this.f2476 = new int[4];
        }
        int[] iArr = this.f2476;
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i + iArr.length);
        boolean z = this.f2473;
        int i2 = p012.C0869.f3808;
        if (!z) {
            i2 = -i2;
        }
        iArr[0] = i2;
        iArr[1] = (z && this.f2475) ? p012.C0869.f3800 : -p012.C0869.f3800;
        int i3 = p012.C0869.f3813;
        if (!z) {
            i3 = -i3;
        }
        iArr[2] = i3;
        iArr[3] = (z && this.f2475) ? p012.C0869.f3811 : -p012.C0869.f3811;
        return android.view.View.mergeDrawableStates(iArrOnCreateDrawableState, iArr);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        m2767();
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup, android.view.View
    public void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        boolean z2 = true;
        if (p116.C2415.m8682(this) && m2768()) {
            int topInset = getTopInset();
            for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
                p116.C2415.m8649(getChildAt(childCount), topInset);
            }
        }
        m2762();
        this.f2471 = false;
        int childCount2 = getChildCount();
        for (int i5 = 0; i5 < childCount2; i5++) {
            if (((com.google.android.material.appbar.AppBarLayout.C0568) getChildAt(i5).getLayoutParams()).m2827() != null) {
                this.f2471 = true;
                break;
            }
        }
        android.graphics.drawable.Drawable drawable = this.f2465;
        if (drawable != null) {
            drawable.setBounds(0, 0, getWidth(), getTopInset());
        }
        if (this.f2477) {
            return;
        }
        if (!this.f2478 && !m2770()) {
            z2 = false;
        }
        m2761(z2);
    }

    @Override // android.widget.LinearLayout, android.view.View
    public void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        int mode = android.view.View.MeasureSpec.getMode(i2);
        if (mode != 1073741824 && p116.C2415.m8682(this) && m2768()) {
            int measuredHeight = getMeasuredHeight();
            if (mode == Integer.MIN_VALUE) {
                measuredHeight = p143.C2758.m9805(getMeasuredHeight() + getTopInset(), 0, android.view.View.MeasureSpec.getSize(i2));
            } else if (mode == 0) {
                measuredHeight += getTopInset();
            }
            setMeasuredDimension(getMeasuredWidth(), measuredHeight);
        }
        m2762();
    }

    @Override // android.view.View
    public void setElevation(float f) {
        super.setElevation(f);
        p124.C2537.m9083(this, f);
    }

    public void setExpanded(boolean z) {
        m2777(z, p116.C2415.m8656(this));
    }

    public void setLiftOnScroll(boolean z) {
        this.f2478 = z;
    }

    public void setLiftOnScrollTargetViewId(int i) {
        this.f2468 = i;
        m2767();
    }

    @Override // android.widget.LinearLayout
    public void setOrientation(int i) {
        if (i != 1) {
            throw new java.lang.IllegalArgumentException("AppBarLayout is always vertical and does not support horizontal orientation");
        }
        super.setOrientation(i);
    }

    public void setStatusBarForeground(android.graphics.drawable.Drawable drawable) {
        android.graphics.drawable.Drawable drawable2 = this.f2465;
        if (drawable2 != drawable) {
            if (drawable2 != null) {
                drawable2.setCallback(null);
            }
            android.graphics.drawable.Drawable drawableMutate = drawable != null ? drawable.mutate() : null;
            this.f2465 = drawableMutate;
            if (drawableMutate != null) {
                if (drawableMutate.isStateful()) {
                    this.f2465.setState(getDrawableState());
                }
                p003.C0826.m4348(this.f2465, p116.C2415.m8647(this));
                this.f2465.setVisible(getVisibility() == 0, false);
                this.f2465.setCallback(this);
            }
            m2771();
            p116.C2415.m8681(this);
        }
    }

    public void setStatusBarForegroundColor(int i) {
        setStatusBarForeground(new android.graphics.drawable.ColorDrawable(i));
    }

    public void setStatusBarForegroundResource(int i) {
        setStatusBarForeground(p002.C0824.m4338(getContext(), i));
    }

    @java.lang.Deprecated
    public void setTargetElevation(float f) {
        p056.C1338.m6149(this, f);
    }

    @Override // android.view.View
    public void setVisibility(int i) {
        super.setVisibility(i);
        boolean z = i == 0;
        android.graphics.drawable.Drawable drawable = this.f2465;
        if (drawable != null) {
            drawable.setVisible(z, false);
        }
    }

    @Override // android.view.View
    public boolean verifyDrawable(android.graphics.drawable.Drawable drawable) {
        return super.verifyDrawable(drawable) || drawable == this.f2465;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean m2758() {
        return getTotalScrollRange() != 0;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public boolean m2759(boolean z) {
        if (this.f2475 == z) {
            return false;
        }
        this.f2475 = z;
        refreshDrawableState();
        if (!this.f2478 || !(getBackground() instanceof p124.C2544)) {
            return true;
        }
        m2769((p124.C2544) getBackground(), z);
        return true;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public boolean m2760(android.view.View view) {
        android.view.View viewM2764 = m2764(view);
        if (viewM2764 != null) {
            view = viewM2764;
        }
        if (view != null) {
            return view.canScrollVertically(-1) || view.getScrollY() > 0;
        }
        return false;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public final boolean m2761(boolean z) {
        if (this.f2473 == z) {
            return false;
        }
        this.f2473 = z;
        refreshDrawableState();
        return true;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final void m2762() {
        this.f2470 = -1;
        this.f2474 = -1;
        this.f2479 = -1;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public final void m2763(boolean z, boolean z2, boolean z3) {
        this.f2472 = (z ? 1 : 2) | (z2 ? 4 : 0) | (z3 ? 8 : 0);
        requestLayout();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.view.View m2764(android.view.View view) {
        int i;
        if (this.f2466 == null && (i = this.f2468) != -1) {
            android.view.View viewFindViewById = view != null ? view.findViewById(i) : null;
            if (viewFindViewById == null && (getParent() instanceof android.view.ViewGroup)) {
                viewFindViewById = ((android.view.ViewGroup) getParent()).findViewById(this.f2468);
            }
            if (viewFindViewById != null) {
                this.f2466 = new java.lang.ref.WeakReference<>(viewFindViewById);
            }
        }
        java.lang.ref.WeakReference<android.view.View> weakReference = this.f2466;
        if (weakReference != null) {
            return weakReference.get();
        }
        return null;
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public com.google.android.material.appbar.AppBarLayout.C0568 generateDefaultLayoutParams() {
        return new com.google.android.material.appbar.AppBarLayout.C0568(-1, -2);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean m2766() {
        return this.f2471;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m2767() {
        java.lang.ref.WeakReference<android.view.View> weakReference = this.f2466;
        if (weakReference != null) {
            weakReference.clear();
        }
        this.f2466 = null;
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public final boolean m2768() {
        if (getChildCount() > 0) {
            android.view.View childAt = getChildAt(0);
            if (childAt.getVisibility() != 8 && !p116.C2415.m8682(childAt)) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public final void m2769(p124.C2544 c2544, boolean z) {
        float dimension = getResources().getDimension(p012.C0875.f4185);
        float f = z ? 0.0f : dimension;
        if (!z) {
            dimension = 0.0f;
        }
        android.animation.ValueAnimator valueAnimator = this.f2464;
        if (valueAnimator != null) {
            valueAnimator.cancel();
        }
        android.animation.ValueAnimator valueAnimatorOfFloat = android.animation.ValueAnimator.ofFloat(f, dimension);
        this.f2464 = valueAnimatorOfFloat;
        valueAnimatorOfFloat.setDuration(getResources().getInteger(p012.C0873.f3862));
        this.f2464.setInterpolator(p018.C0991.f4549);
        this.f2464.addUpdateListener(new com.google.android.material.appbar.AppBarLayout.C0569(c2544));
        this.f2464.start();
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final boolean m2770() {
        int childCount = getChildCount();
        for (int i = 0; i < childCount; i++) {
            if (((com.google.android.material.appbar.AppBarLayout.C0568) getChildAt(i).getLayoutParams()).m2828()) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public final void m2771() {
        setWillNotDraw(!m2775());
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public void m2772(int i) {
        this.f2469 = i;
        if (!willNotDraw()) {
            p116.C2415.m8681(this);
        }
        java.util.List<com.google.android.material.appbar.AppBarLayout.InterfaceC0567> list = this.f2467;
        if (list != null) {
            int size = list.size();
            for (int i2 = 0; i2 < size; i2++) {
                com.google.android.material.appbar.AppBarLayout.InterfaceC0567 interfaceC0567 = this.f2467.get(i2);
                if (interfaceC0567 != null) {
                    interfaceC0567.m2826(this, i);
                }
            }
        }
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public com.google.android.material.appbar.AppBarLayout.C0568 generateLayoutParams(android.util.AttributeSet attributeSet) {
        return new com.google.android.material.appbar.AppBarLayout.C0568(getContext(), attributeSet);
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public void m2774() {
        this.f2472 = 0;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public final boolean m2775() {
        return this.f2465 != null && getTopInset() > 0;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean m2776() {
        return this.f2478;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public void m2777(boolean z, boolean z2) {
        m2763(z, z2, true);
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public com.google.android.material.appbar.AppBarLayout.C0568 generateLayoutParams(android.view.ViewGroup.LayoutParams layoutParams) {
        if (layoutParams instanceof android.widget.LinearLayout.LayoutParams) {
            return new com.google.android.material.appbar.AppBarLayout.C0568((android.widget.LinearLayout.LayoutParams) layoutParams);
        }
        return layoutParams instanceof android.view.ViewGroup.MarginLayoutParams ? new com.google.android.material.appbar.AppBarLayout.C0568((android.view.ViewGroup.MarginLayoutParams) layoutParams) : new com.google.android.material.appbar.AppBarLayout.C0568(layoutParams);
    }

    public static class BaseBehavior<T extends com.google.android.material.appbar.AppBarLayout> extends p056.AbstractC1335<T> {

        /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
        public float f2480;

        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public boolean f2481;

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public int f2482;

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public int f2483;

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public int f2484;

        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public java.lang.ref.WeakReference<android.view.View> f2485;

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public android.animation.ValueAnimator f2486;

        /* JADX INFO: renamed from: com.google.android.material.appbar.AppBarLayout$BaseBehavior$ᡋ, reason: contains not printable characters */
        public class C0562 implements p098.InterfaceC2032 {

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public final /* synthetic */ com.google.android.material.appbar.AppBarLayout f2487;

            /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
            public final /* synthetic */ android.view.View f2488;

            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
            public final /* synthetic */ androidx.coordinatorlayout.widget.CoordinatorLayout f2489;

            /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
            public final /* synthetic */ int f2490;

            public C0562(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.appbar.AppBarLayout appBarLayout, android.view.View view, int i) {
                this.f2489 = coordinatorLayout;
                this.f2487 = appBarLayout;
                this.f2488 = view;
                this.f2490 = i;
            }

            /* JADX WARN: Multi-variable type inference failed */
            /* JADX WARN: Type inference fix 'apply assigned field type' failed
            java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
            	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
            	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
            	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
             */
            @Override // p098.InterfaceC2032
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
            public boolean mo2813(android.view.View view, p098.InterfaceC2032.AbstractC2037 abstractC2037) {
                com.google.android.material.appbar.AppBarLayout.BaseBehavior.this.mo734(this.f2489, this.f2487, this.f2488, 0, this.f2490, new int[]{0, 0}, 1);
                return true;
            }
        }

        /* JADX INFO: renamed from: com.google.android.material.appbar.AppBarLayout$BaseBehavior$ⰼ, reason: contains not printable characters */
        public class C0563 implements p098.InterfaceC2032 {

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public final /* synthetic */ boolean f2492;

            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
            public final /* synthetic */ com.google.android.material.appbar.AppBarLayout f2494;

            public C0563(com.google.android.material.appbar.AppBarLayout appBarLayout, boolean z) {
                this.f2494 = appBarLayout;
                this.f2492 = z;
            }

            @Override // p098.InterfaceC2032
            /* JADX INFO: renamed from: Ⲩ */
            public boolean mo2813(android.view.View view, p098.InterfaceC2032.AbstractC2037 abstractC2037) {
                this.f2494.setExpanded(this.f2492);
                return true;
            }
        }

        /* JADX INFO: renamed from: com.google.android.material.appbar.AppBarLayout$BaseBehavior$Ⲩ, reason: contains not printable characters */
        public class C0564 implements android.animation.ValueAnimator.AnimatorUpdateListener {

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public final /* synthetic */ com.google.android.material.appbar.AppBarLayout f2495;

            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
            public final /* synthetic */ androidx.coordinatorlayout.widget.CoordinatorLayout f2497;

            public C0564(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.appbar.AppBarLayout appBarLayout) {
                this.f2497 = coordinatorLayout;
                this.f2495 = appBarLayout;
            }

            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(android.animation.ValueAnimator valueAnimator) {
                com.google.android.material.appbar.AppBarLayout.BaseBehavior.this.m6143(this.f2497, this.f2495, ((java.lang.Integer) valueAnimator.getAnimatedValue()).intValue());
            }
        }

        public BaseBehavior() {
            this.f2482 = -1;
        }

        /* JADX INFO: renamed from: ឡ, reason: contains not printable characters */
        public static boolean m2779(int i, int i2) {
            return (i & i2) == i2;
        }

        /* JADX INFO: renamed from: Ḙ, reason: contains not printable characters */
        public static android.view.View m2780(com.google.android.material.appbar.AppBarLayout appBarLayout, int i) {
            int iAbs = java.lang.Math.abs(i);
            int childCount = appBarLayout.getChildCount();
            for (int i2 = 0; i2 < childCount; i2++) {
                android.view.View childAt = appBarLayout.getChildAt(i2);
                if (iAbs >= childAt.getTop() && iAbs <= childAt.getBottom()) {
                    return childAt;
                }
            }
            return null;
        }

        /* JADX INFO: renamed from: ؋, reason: contains not printable characters */
        public final void m2782(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, T t) {
            p116.C2415.m8659(coordinatorLayout, p098.C2044.C2047.f9790.m7421());
            p116.C2415.m8659(coordinatorLayout, p098.C2044.C2047.f9763.m7421());
            android.view.View viewM2791 = m2791(coordinatorLayout);
            if (viewM2791 == null || t.getTotalScrollRange() == 0 || !(((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) viewM2791.getLayoutParams()).m747() instanceof com.google.android.material.appbar.AppBarLayout.ScrollingViewBehavior)) {
                return;
            }
            m2794(coordinatorLayout, t, viewM2791);
        }

        /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
        public final void m2783(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, T t, int i, float f) {
            int iAbs = java.lang.Math.abs(mo2803() - i);
            float fAbs = java.lang.Math.abs(f);
            m2793(coordinatorLayout, t, i, fAbs > 0.0f ? java.lang.Math.round((iAbs / fAbs) * 1000.0f) * 3 : (int) (((iAbs / t.getHeight()) + 1.0f) * 150.0f));
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: ڙ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void mo727(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, T t, android.view.View view, int i, int i2, int i3, int i4, int i5, int[] iArr) {
            androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout2;
            T t2;
            int i6;
            if (i4 < 0) {
                coordinatorLayout2 = coordinatorLayout;
                t2 = t;
                i6 = i4;
                iArr[1] = m6140(coordinatorLayout2, t2, i6, -t.getDownNestedScrollRange(), 0);
            } else {
                coordinatorLayout2 = coordinatorLayout;
                t2 = t;
                i6 = i4;
            }
            if (i6 == 0) {
                m2782(coordinatorLayout2, t2);
            }
        }

        /* JADX INFO: renamed from: ࠇ, reason: contains not printable characters */
        public final int m2786(T t, int i) {
            int iAbs = java.lang.Math.abs(i);
            int childCount = t.getChildCount();
            int topInset = 0;
            for (int i2 = 0; i2 < childCount; i2++) {
                android.view.View childAt = t.getChildAt(i2);
                com.google.android.material.appbar.AppBarLayout.C0568 c0568 = (com.google.android.material.appbar.AppBarLayout.C0568) childAt.getLayoutParams();
                android.view.animation.Interpolator interpolatorM2827 = c0568.m2827();
                if (iAbs >= childAt.getTop() && iAbs <= childAt.getBottom()) {
                    if (interpolatorM2827 == null) {
                        break;
                    }
                    int iM2829 = c0568.m2829();
                    if ((iM2829 & 1) != 0) {
                        topInset = childAt.getHeight() + ((android.widget.LinearLayout.LayoutParams) c0568).topMargin + ((android.widget.LinearLayout.LayoutParams) c0568).bottomMargin;
                        if ((iM2829 & 2) != 0) {
                            topInset -= p116.C2415.m8645(childAt);
                        }
                    }
                    if (p116.C2415.m8682(childAt)) {
                        topInset -= t.getTopInset();
                    }
                    if (topInset <= 0) {
                        break;
                    }
                    float f = topInset;
                    return java.lang.Integer.signum(i) * (childAt.getTop() + java.lang.Math.round(f * interpolatorM2827.getInterpolation((iAbs - childAt.getTop()) / f)));
                }
            }
            return i;
        }

        @Override // p056.AbstractC1335
        /* JADX INFO: renamed from: མ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public int mo2790(T t) {
            return t.getTotalScrollRange();
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: ᑯ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public boolean mo736(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, T t, int i, int i2, int i3, int i4) {
            if (((android.view.ViewGroup.MarginLayoutParams) ((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) t.getLayoutParams())).height != -2) {
                return super.mo736(coordinatorLayout, t, i, i2, i3, i4);
            }
            coordinatorLayout.m680(t, i, i2, android.view.View.MeasureSpec.makeMeasureSpec(0, 0), i4);
            return true;
        }

        /* JADX INFO: renamed from: ᓶ, reason: contains not printable characters */
        public final android.view.View m2791(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout) {
            int childCount = coordinatorLayout.getChildCount();
            for (int i = 0; i < childCount; i++) {
                android.view.View childAt = coordinatorLayout.getChildAt(i);
                if ((childAt instanceof p116.InterfaceC2479) || (childAt instanceof android.widget.ListView) || (childAt instanceof android.widget.ScrollView)) {
                    return childAt;
                }
            }
            return null;
        }

        /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
        public final void m2793(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, T t, int i, int i2) {
            int iMo2803 = mo2803();
            if (iMo2803 == i) {
                android.animation.ValueAnimator valueAnimator = this.f2486;
                if (valueAnimator == null || !valueAnimator.isRunning()) {
                    return;
                }
                this.f2486.cancel();
                return;
            }
            android.animation.ValueAnimator valueAnimator2 = this.f2486;
            if (valueAnimator2 == null) {
                android.animation.ValueAnimator valueAnimator3 = new android.animation.ValueAnimator();
                this.f2486 = valueAnimator3;
                valueAnimator3.setInterpolator(p018.C0991.f4551);
                this.f2486.addUpdateListener(new com.google.android.material.appbar.AppBarLayout.BaseBehavior.C0564(coordinatorLayout, t));
            } else {
                valueAnimator2.cancel();
            }
            this.f2486.setDuration(java.lang.Math.min(i2, 600));
            this.f2486.setIntValues(iMo2803, i);
            this.f2486.start();
        }

        /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
        public final void m2794(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, T t, android.view.View view) {
            if (mo2803() != (-t.getTotalScrollRange()) && view.canScrollVertically(1)) {
                m2808(coordinatorLayout, t, p098.C2044.C2047.f9790, false);
            }
            if (mo2803() != 0) {
                if (!view.canScrollVertically(-1)) {
                    m2808(coordinatorLayout, t, p098.C2044.C2047.f9763, true);
                    return;
                }
                int i = -t.getDownNestedPreScrollRange();
                if (i != 0) {
                    p116.C2415.m8712(coordinatorLayout, p098.C2044.C2047.f9763, null, new com.google.android.material.appbar.AppBarLayout.BaseBehavior.C0562(coordinatorLayout, t, view, i));
                }
            }
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: ᱼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public android.os.Parcelable mo711(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, T t) {
            android.os.Parcelable parcelableMo711 = super.mo711(coordinatorLayout, t);
            int iMo2818 = mo2818();
            int childCount = t.getChildCount();
            for (int i = 0; i < childCount; i++) {
                android.view.View childAt = t.getChildAt(i);
                int bottom = childAt.getBottom() + iMo2818;
                if (childAt.getTop() + iMo2818 <= 0 && bottom >= 0) {
                    com.google.android.material.appbar.AppBarLayout.BaseBehavior.C0565 c0565 = new com.google.android.material.appbar.AppBarLayout.BaseBehavior.C0565(parcelableMo711);
                    c0565.f2499 = i;
                    c0565.f2498 = bottom == p116.C2415.m8645(childAt) + t.getTopInset();
                    c0565.f2500 = bottom / childAt.getHeight();
                    return c0565;
                }
            }
            return parcelableMo711;
        }

        /* JADX INFO: renamed from: ỽ, reason: contains not printable characters */
        public final void m2796(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, T t, int i, int i2, boolean z) {
            android.view.View viewM2780 = m2780(t, i);
            if (viewM2780 != null) {
                int iM2829 = ((com.google.android.material.appbar.AppBarLayout.C0568) viewM2780.getLayoutParams()).m2829();
                boolean zM2760 = false;
                if ((iM2829 & 1) != 0) {
                    int iM8645 = p116.C2415.m8645(viewM2780);
                    if (i2 <= 0 || (iM2829 & 12) == 0 ? !((iM2829 & 2) == 0 || (-i) < (viewM2780.getBottom() - iM8645) - t.getTopInset()) : (-i) >= (viewM2780.getBottom() - iM8645) - t.getTopInset()) {
                        zM2760 = true;
                    }
                }
                if (t.m2776()) {
                    zM2760 = t.m2760(m2791(coordinatorLayout));
                }
                boolean zM2759 = t.m2759(zM2760);
                if (z || (zM2759 && m2801(coordinatorLayout, t))) {
                    t.jumpDrawablesToCurrentState();
                }
            }
        }

        /* JADX INFO: renamed from: Ὗ, reason: contains not printable characters */
        public final boolean m2797(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, T t, android.view.View view) {
            return t.m2758() && coordinatorLayout.getHeight() - view.getHeight() <= t.getHeight();
        }

        @Override // p056.AbstractC1335
        /* JADX INFO: renamed from: Ⲵ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public int mo2785(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, T t, int i, int i2, int i3) {
            androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout2;
            T t2;
            int iMo2803 = mo2803();
            int i4 = 0;
            if (i2 == 0 || iMo2803 < i2 || iMo2803 > i3) {
                coordinatorLayout2 = coordinatorLayout;
                t2 = t;
                this.f2483 = 0;
            } else {
                int iM9805 = p143.C2758.m9805(i, i2, i3);
                if (iMo2803 != iM9805) {
                    int iM2786 = t.m2766() ? m2786(t, iM9805) : iM9805;
                    boolean zMo2817 = mo2817(iM2786);
                    i4 = iMo2803 - iM9805;
                    this.f2483 = iM9805 - iM2786;
                    if (!zMo2817 && t.m2766()) {
                        coordinatorLayout.m684(t);
                    }
                    t.m2772(mo2818());
                    coordinatorLayout2 = coordinatorLayout;
                    t2 = t;
                    m2796(coordinatorLayout2, t2, iM9805, iM9805 < iMo2803 ? -1 : 1, false);
                } else {
                    coordinatorLayout2 = coordinatorLayout;
                    t2 = t;
                }
            }
            m2782(coordinatorLayout2, t2);
            return i4;
        }

        @Override // p056.AbstractC1335
        /* JADX INFO: renamed from: ⲻ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public int mo2788(T t) {
            return -t.getDownNestedScrollRange();
        }

        /* JADX INFO: renamed from: ⷞ, reason: contains not printable characters */
        public final boolean m2801(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, T t) {
            java.util.List<android.view.View> listM686 = coordinatorLayout.m686(t);
            int size = listM686.size();
            for (int i = 0; i < size; i++) {
                androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165M747 = ((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) listM686.get(i).getLayoutParams()).m747();
                if (abstractC0165M747 instanceof com.google.android.material.appbar.AppBarLayout.ScrollingViewBehavior) {
                    return ((com.google.android.material.appbar.AppBarLayout.ScrollingViewBehavior) abstractC0165M747).m6135() != 0;
                }
            }
            return false;
        }

        @Override // p056.AbstractC1335
        /* JADX INFO: renamed from: 㖝, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public boolean mo2792(T t) {
            java.lang.ref.WeakReference<android.view.View> weakReference = this.f2485;
            if (weakReference == null) {
                return true;
            }
            android.view.View view = weakReference.get();
            return (view == null || !view.isShown() || view.canScrollVertically(-1)) ? false : true;
        }

        @Override // p056.AbstractC1335
        /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
        public int mo2803() {
            return mo2818() + this.f2483;
        }

        /* JADX INFO: renamed from: 㜿, reason: contains not printable characters */
        public final int m2804(T t, int i) {
            int childCount = t.getChildCount();
            for (int i2 = 0; i2 < childCount; i2++) {
                android.view.View childAt = t.getChildAt(i2);
                int top = childAt.getTop();
                int bottom = childAt.getBottom();
                com.google.android.material.appbar.AppBarLayout.C0568 c0568 = (com.google.android.material.appbar.AppBarLayout.C0568) childAt.getLayoutParams();
                if (m2779(c0568.m2829(), 32)) {
                    top -= ((android.widget.LinearLayout.LayoutParams) c0568).topMargin;
                    bottom += ((android.widget.LinearLayout.LayoutParams) c0568).bottomMargin;
                }
                int i3 = -i;
                if (top <= i3 && bottom >= i3) {
                    return i2;
                }
            }
            return -1;
        }

        /* JADX INFO: renamed from: 㝬, reason: contains not printable characters */
        public final void m2805(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, T t) {
            int iMo2803 = mo2803();
            int iM2804 = m2804(t, iMo2803);
            if (iM2804 >= 0) {
                android.view.View childAt = t.getChildAt(iM2804);
                com.google.android.material.appbar.AppBarLayout.C0568 c0568 = (com.google.android.material.appbar.AppBarLayout.C0568) childAt.getLayoutParams();
                int iM2829 = c0568.m2829();
                if ((iM2829 & 17) == 17) {
                    int i = -childAt.getTop();
                    int iM8645 = -childAt.getBottom();
                    if (iM2804 == t.getChildCount() - 1) {
                        iM8645 += t.getTopInset();
                    }
                    if (m2779(iM2829, 2)) {
                        iM8645 += p116.C2415.m8645(childAt);
                    } else if (m2779(iM2829, 5)) {
                        int iM8646 = p116.C2415.m8645(childAt) + iM8645;
                        if (iMo2803 < iM8646) {
                            i = iM8646;
                        } else {
                            iM8645 = iM8646;
                        }
                    }
                    if (m2779(iM2829, 32)) {
                        i += ((android.widget.LinearLayout.LayoutParams) c0568).topMargin;
                        iM8645 -= ((android.widget.LinearLayout.LayoutParams) c0568).bottomMargin;
                    }
                    if (iMo2803 < (iM8645 + i) / 2) {
                        i = iM8645;
                    }
                    m2783(coordinatorLayout, t, p143.C2758.m9805(i, -t.getTotalScrollRange(), 0), 0.0f);
                }
            }
        }

        /* JADX WARN: Code duplicated, block: B:9:0x0026  */
        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: 㡅, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void mo734(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, T t, android.view.View view, int i, int i2, int[] iArr, int i3) {
            T t2;
            int i4;
            int downNestedPreScrollRange;
            if (i2 == 0) {
                t2 = t;
            } else {
                if (i2 < 0) {
                    i4 = -t.getTotalScrollRange();
                    downNestedPreScrollRange = t.getDownNestedPreScrollRange() + i4;
                } else {
                    i4 = -t.getUpNestedPreScrollRange();
                    downNestedPreScrollRange = 0;
                }
                int i5 = i4;
                int i6 = downNestedPreScrollRange;
                if (i5 != i6) {
                    t2 = t;
                    iArr[1] = m6140(coordinatorLayout, t2, i2, i5, i6);
                } else {
                    t2 = t;
                }
            }
            if (t2.m2776()) {
                t2.m2759(t2.m2760(view));
            }
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: 㵑, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void mo715(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, T t, android.os.Parcelable parcelable) {
            if (!(parcelable instanceof com.google.android.material.appbar.AppBarLayout.BaseBehavior.C0565)) {
                super.mo715(coordinatorLayout, t, parcelable);
                this.f2482 = -1;
                return;
            }
            com.google.android.material.appbar.AppBarLayout.BaseBehavior.C0565 c0565 = (com.google.android.material.appbar.AppBarLayout.BaseBehavior.C0565) parcelable;
            super.mo715(coordinatorLayout, t, c0565.m5067());
            this.f2482 = c0565.f2499;
            this.f2480 = c0565.f2500;
            this.f2481 = c0565.f2498;
        }

        /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
        public final void m2808(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, T t, p098.C2044.C2047 c2047, boolean z) {
            p116.C2415.m8712(coordinatorLayout, c2047, null, new com.google.android.material.appbar.AppBarLayout.BaseBehavior.C0563(t, z));
        }

        @Override // p056.AbstractC1335
        /* JADX INFO: renamed from: 㾪, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void mo2798(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, T t) {
            m2805(coordinatorLayout, t);
            if (t.m2776()) {
                t.m2759(t.m2760(m2791(coordinatorLayout)));
            }
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: 䄒, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void mo714(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, T t, android.view.View view, int i) {
            if (this.f2484 == 0 || i == 1) {
                m2805(coordinatorLayout, t);
                if (t.m2776()) {
                    t.m2759(t.m2760(view));
                }
            }
            this.f2485 = new java.lang.ref.WeakReference<>(view);
        }

        @Override // p056.C1334, androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: 䆚, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public boolean mo733(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, T t, int i) {
            boolean zMo733 = super.mo733(coordinatorLayout, t, i);
            int pendingAction = t.getPendingAction();
            int i2 = this.f2482;
            if (i2 >= 0 && (pendingAction & 8) == 0) {
                android.view.View childAt = t.getChildAt(i2);
                m6143(coordinatorLayout, t, (-childAt.getBottom()) + (this.f2481 ? p116.C2415.m8645(childAt) + t.getTopInset() : java.lang.Math.round(childAt.getHeight() * this.f2480)));
            } else if (pendingAction != 0) {
                boolean z = (pendingAction & 4) != 0;
                if ((pendingAction & 2) != 0) {
                    int i3 = -t.getUpNestedPreScrollRange();
                    if (z) {
                        m2783(coordinatorLayout, t, i3, 0.0f);
                    } else {
                        m6143(coordinatorLayout, t, i3);
                    }
                } else if ((pendingAction & 1) != 0) {
                    if (z) {
                        m2783(coordinatorLayout, t, 0, 0.0f);
                    } else {
                        m6143(coordinatorLayout, t, 0);
                    }
                }
            }
            t.m2774();
            this.f2482 = -1;
            mo2817(p143.C2758.m9805(mo2818(), -t.getTotalScrollRange(), 0));
            m2796(coordinatorLayout, t, mo2818(), 0, true);
            t.m2772(mo2818());
            m2782(coordinatorLayout, t);
            return zMo733;
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: 䈻, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public boolean mo737(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, T t, android.view.View view, android.view.View view2, int i, int i2) {
            android.animation.ValueAnimator valueAnimator;
            boolean z = (i & 2) != 0 && (t.m2776() || m2797(coordinatorLayout, t, view));
            if (z && (valueAnimator = this.f2486) != null) {
                valueAnimator.cancel();
            }
            this.f2485 = null;
            this.f2484 = i2;
            return z;
        }

        public BaseBehavior(android.content.Context context, android.util.AttributeSet attributeSet) {
            super(context, attributeSet);
            this.f2482 = -1;
        }

        /* JADX INFO: renamed from: com.google.android.material.appbar.AppBarLayout$BaseBehavior$㷘, reason: contains not printable characters */
        public static class C0565 extends p025.AbstractC1050 {
            public static final android.os.Parcelable.Creator<com.google.android.material.appbar.AppBarLayout.BaseBehavior.C0565> CREATOR = new com.google.android.material.appbar.AppBarLayout.BaseBehavior.C0565.C0566();

            /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
            public boolean f2498;

            /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
            public int f2499;

            /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
            public float f2500;

            /* JADX INFO: renamed from: com.google.android.material.appbar.AppBarLayout$BaseBehavior$㷘$Ⲩ, reason: contains not printable characters */
            public static class C0566 implements android.os.Parcelable.ClassLoaderCreator<com.google.android.material.appbar.AppBarLayout.BaseBehavior.C0565> {
                @Override // android.os.Parcelable.ClassLoaderCreator
                /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
                public com.google.android.material.appbar.AppBarLayout.BaseBehavior.C0565 createFromParcel(android.os.Parcel parcel, java.lang.ClassLoader classLoader) {
                    return new com.google.android.material.appbar.AppBarLayout.BaseBehavior.C0565(parcel, classLoader);
                }

                @Override // android.os.Parcelable.Creator
                /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
                public com.google.android.material.appbar.AppBarLayout.BaseBehavior.C0565[] newArray(int i) {
                    return new com.google.android.material.appbar.AppBarLayout.BaseBehavior.C0565[i];
                }

                @Override // android.os.Parcelable.Creator
                /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
                public com.google.android.material.appbar.AppBarLayout.BaseBehavior.C0565 createFromParcel(android.os.Parcel parcel) {
                    return new com.google.android.material.appbar.AppBarLayout.BaseBehavior.C0565(parcel, null);
                }
            }

            public C0565(android.os.Parcel parcel, java.lang.ClassLoader classLoader) {
                super(parcel, classLoader);
                this.f2499 = parcel.readInt();
                this.f2500 = parcel.readFloat();
                this.f2498 = parcel.readByte() != 0;
            }

            @Override // p025.AbstractC1050, android.os.Parcelable
            public void writeToParcel(android.os.Parcel parcel, int i) {
                super.writeToParcel(parcel, i);
                parcel.writeInt(this.f2499);
                parcel.writeFloat(this.f2500);
                parcel.writeByte(this.f2498 ? (byte) 1 : (byte) 0);
            }

            public C0565(android.os.Parcelable parcelable) {
                super(parcelable);
            }
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.appbar.AppBarLayout$ⰼ, reason: contains not printable characters */
    public static class C0568 extends android.widget.LinearLayout.LayoutParams {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public android.view.animation.Interpolator f2501;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int f2502;

        public C0568(android.content.Context context, android.util.AttributeSet attributeSet) {
            super(context, attributeSet);
            this.f2502 = 1;
            android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p012.C0874.f4159);
            this.f2502 = typedArrayObtainStyledAttributes.getInt(p012.C0874.f3960, 0);
            int i = p012.C0874.f3941;
            if (typedArrayObtainStyledAttributes.hasValue(i)) {
                this.f2501 = android.view.animation.AnimationUtils.loadInterpolator(context, typedArrayObtainStyledAttributes.getResourceId(i, 0));
            }
            typedArrayObtainStyledAttributes.recycle();
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public android.view.animation.Interpolator m2827() {
            return this.f2501;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean m2828() {
            int i = this.f2502;
            return (i & 1) == 1 && (i & 10) != 0;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int m2829() {
            return this.f2502;
        }

        public C0568(int i, int i2) {
            super(i, i2);
            this.f2502 = 1;
        }

        public C0568(android.view.ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
            this.f2502 = 1;
        }

        public C0568(android.view.ViewGroup.MarginLayoutParams marginLayoutParams) {
            super(marginLayoutParams);
            this.f2502 = 1;
        }

        public C0568(android.widget.LinearLayout.LayoutParams layoutParams) {
            super(layoutParams);
            this.f2502 = 1;
        }
    }
}
