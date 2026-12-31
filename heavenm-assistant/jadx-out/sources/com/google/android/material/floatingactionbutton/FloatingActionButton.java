package com.google.android.material.floatingactionbutton;

/* JADX INFO: loaded from: classes.dex */
public class FloatingActionButton extends p101.C2091 implements p126.InterfaceC2567, p124.InterfaceC2539, androidx.coordinatorlayout.widget.CoordinatorLayout.InterfaceC0164 {

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public static final int f2870 = p012.C0876.f4216;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int f2871;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public com.google.android.material.floatingactionbutton.C0664 f2872;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public final p141.C2684 f2873;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int f2874;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public final android.graphics.Rect f2875;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.content.res.ColorStateList f2876;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public android.graphics.PorterDuff.Mode f2877;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public android.content.res.ColorStateList f2878;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int f2879;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.graphics.PorterDuff.Mode f2880;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean f2881;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public int f2882;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final android.graphics.Rect f2883;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.content.res.ColorStateList f2884;

    public static class Behavior extends com.google.android.material.floatingactionbutton.FloatingActionButton.BaseBehavior<com.google.android.material.floatingactionbutton.FloatingActionButton> {
        public Behavior() {
        }

        @Override // com.google.android.material.floatingactionbutton.FloatingActionButton.BaseBehavior
        /* JADX INFO: renamed from: ᚑ */
        public /* bridge */ /* synthetic */ boolean mo710(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.floatingactionbutton.FloatingActionButton floatingActionButton, android.view.View view) {
            return super.mo710(coordinatorLayout, floatingActionButton, view);
        }

        @Override // com.google.android.material.floatingactionbutton.FloatingActionButton.BaseBehavior
        /* JADX INFO: renamed from: 㨒 */
        public /* bridge */ /* synthetic */ boolean mo733(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.floatingactionbutton.FloatingActionButton floatingActionButton, int i) {
            return super.mo733(coordinatorLayout, floatingActionButton, i);
        }

        @Override // com.google.android.material.floatingactionbutton.FloatingActionButton.BaseBehavior, androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: 㫗 */
        public /* bridge */ /* synthetic */ void mo728(androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166) {
            super.mo728(c0166);
        }

        @Override // com.google.android.material.floatingactionbutton.FloatingActionButton.BaseBehavior
        /* JADX INFO: renamed from: 䀻 */
        public /* bridge */ /* synthetic */ boolean mo719(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.floatingactionbutton.FloatingActionButton floatingActionButton, android.graphics.Rect rect) {
            return super.mo719(coordinatorLayout, floatingActionButton, rect);
        }

        public Behavior(android.content.Context context, android.util.AttributeSet attributeSet) {
            super(context, attributeSet);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.floatingactionbutton.FloatingActionButton$ᡋ, reason: contains not printable characters */
    public static abstract class AbstractC0659 {
        /* JADX INFO: renamed from: ᡋ */
        public void mo2892(com.google.android.material.floatingactionbutton.FloatingActionButton floatingActionButton) {
        }

        /* JADX INFO: renamed from: Ⲩ */
        public void mo2891(com.google.android.material.floatingactionbutton.FloatingActionButton floatingActionButton) {
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.floatingactionbutton.FloatingActionButton$ⰼ, reason: contains not printable characters */
    public class C0660 implements p089.InterfaceC1773 {
        public C0660() {
        }

        @Override // p089.InterfaceC1773
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void mo3336(android.graphics.drawable.Drawable drawable) {
            if (drawable != null) {
                com.google.android.material.floatingactionbutton.FloatingActionButton.super.setBackgroundDrawable(drawable);
            }
        }

        @Override // p089.InterfaceC1773
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean mo3337() {
            return com.google.android.material.floatingactionbutton.FloatingActionButton.this.f2881;
        }

        @Override // p089.InterfaceC1773
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo3338(int i, int i2, int i3, int i4) {
            com.google.android.material.floatingactionbutton.FloatingActionButton.this.f2883.set(i, i2, i3, i4);
            com.google.android.material.floatingactionbutton.FloatingActionButton floatingActionButton = com.google.android.material.floatingactionbutton.FloatingActionButton.this;
            floatingActionButton.setPadding(i + floatingActionButton.f2882, i2 + com.google.android.material.floatingactionbutton.FloatingActionButton.this.f2882, i3 + com.google.android.material.floatingactionbutton.FloatingActionButton.this.f2882, i4 + com.google.android.material.floatingactionbutton.FloatingActionButton.this.f2882);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.floatingactionbutton.FloatingActionButton$Ⲩ, reason: contains not printable characters */
    public class C0661 implements com.google.android.material.floatingactionbutton.C0664.InterfaceC0675 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ com.google.android.material.floatingactionbutton.FloatingActionButton.AbstractC0659 f2890;

        public C0661(com.google.android.material.floatingactionbutton.FloatingActionButton.AbstractC0659 abstractC0659) {
            this.f2890 = abstractC0659;
        }

        @Override // com.google.android.material.floatingactionbutton.C0664.InterfaceC0675
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void mo3339() {
            this.f2890.mo2891(com.google.android.material.floatingactionbutton.FloatingActionButton.this);
        }

        @Override // com.google.android.material.floatingactionbutton.C0664.InterfaceC0675
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo3340() {
            this.f2890.mo2892(com.google.android.material.floatingactionbutton.FloatingActionButton.this);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.floatingactionbutton.FloatingActionButton$㷘, reason: contains not printable characters */
    public class C0662<T extends com.google.android.material.floatingactionbutton.FloatingActionButton> implements com.google.android.material.floatingactionbutton.C0664.InterfaceC0666 {
        public C0662(p018.InterfaceC0993<T> interfaceC0993) {
        }

        public boolean equals(java.lang.Object obj) {
            if (obj instanceof com.google.android.material.floatingactionbutton.FloatingActionButton.C0662) {
                throw null;
            }
            return false;
        }

        public int hashCode() {
            throw null;
        }

        @Override // com.google.android.material.floatingactionbutton.C0664.InterfaceC0666
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void mo3341() {
            throw null;
        }

        @Override // com.google.android.material.floatingactionbutton.C0664.InterfaceC0666
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo3342() {
            throw null;
        }
    }

    private com.google.android.material.floatingactionbutton.C0664 getImpl() {
        if (this.f2872 == null) {
            this.f2872 = m3311();
        }
        return this.f2872;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public static int m3308(int i, int i2) {
        int mode = android.view.View.MeasureSpec.getMode(i2);
        int size = android.view.View.MeasureSpec.getSize(i2);
        if (mode == Integer.MIN_VALUE) {
            return java.lang.Math.min(i, size);
        }
        if (mode == 0) {
            return i;
        }
        if (mode == 1073741824) {
            return size;
        }
        throw new java.lang.IllegalArgumentException();
    }

    @Override // android.widget.ImageView, android.view.View
    public void drawableStateChanged() {
        super.drawableStateChanged();
        getImpl().mo3360(getDrawableState());
    }

    @Override // android.view.View
    public android.content.res.ColorStateList getBackgroundTintList() {
        return this.f2876;
    }

    @Override // android.view.View
    public android.graphics.PorterDuff.Mode getBackgroundTintMode() {
        return this.f2880;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.InterfaceC0164
    public androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165<com.google.android.material.floatingactionbutton.FloatingActionButton> getBehavior() {
        return new com.google.android.material.floatingactionbutton.FloatingActionButton.Behavior();
    }

    public float getCompatElevation() {
        return getImpl().mo3400();
    }

    public float getCompatHoveredFocusedTranslationZ() {
        return getImpl().m3355();
    }

    public float getCompatPressedTranslationZ() {
        return getImpl().m3380();
    }

    public android.graphics.drawable.Drawable getContentBackground() {
        return getImpl().m3399();
    }

    public int getCustomSize() {
        return this.f2874;
    }

    public int getExpandedComponentIdHint() {
        throw null;
    }

    public p018.C0986 getHideMotionSpec() {
        return getImpl().m3365();
    }

    @java.lang.Deprecated
    public int getRippleColor() {
        android.content.res.ColorStateList colorStateList = this.f2878;
        if (colorStateList != null) {
            return colorStateList.getDefaultColor();
        }
        return 0;
    }

    public android.content.res.ColorStateList getRippleColorStateList() {
        return this.f2878;
    }

    public p124.C2548 getShapeAppearanceModel() {
        return (p124.C2548) p132.C2588.m9306(getImpl().m3386());
    }

    public p018.C0986 getShowMotionSpec() {
        return getImpl().m3389();
    }

    public int getSize() {
        return this.f2871;
    }

    public int getSizeDimension() {
        return m3322(this.f2871);
    }

    public android.content.res.ColorStateList getSupportBackgroundTintList() {
        return getBackgroundTintList();
    }

    public android.graphics.PorterDuff.Mode getSupportBackgroundTintMode() {
        return getBackgroundTintMode();
    }

    public android.content.res.ColorStateList getSupportImageTintList() {
        return this.f2884;
    }

    public android.graphics.PorterDuff.Mode getSupportImageTintMode() {
        return this.f2877;
    }

    public boolean getUseCompatPadding() {
        return this.f2881;
    }

    @Override // android.widget.ImageView, android.view.View
    public void jumpDrawablesToCurrentState() {
        super.jumpDrawablesToCurrentState();
        getImpl().mo3353();
    }

    @Override // android.widget.ImageView, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        getImpl().m3351();
    }

    @Override // android.widget.ImageView, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        getImpl().m3394();
    }

    @Override // android.widget.ImageView, android.view.View
    public void onMeasure(int i, int i2) {
        int sizeDimension = getSizeDimension();
        this.f2882 = (sizeDimension - this.f2879) / 2;
        getImpl().m3385();
        int iMin = java.lang.Math.min(m3308(sizeDimension, i), m3308(sizeDimension, i2));
        android.graphics.Rect rect = this.f2883;
        setMeasuredDimension(rect.left + iMin + rect.right, iMin + rect.top + rect.bottom);
    }

    @Override // android.view.View
    public void onRestoreInstanceState(android.os.Parcelable parcelable) {
        if (!(parcelable instanceof p115.C2381)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        p115.C2381 c2381 = (p115.C2381) parcelable;
        super.onRestoreInstanceState(c2381.m5067());
        throw null;
    }

    @Override // android.view.View
    public android.os.Parcelable onSaveInstanceState() {
        android.os.Parcelable parcelableOnSaveInstanceState = super.onSaveInstanceState();
        if (parcelableOnSaveInstanceState == null) {
            parcelableOnSaveInstanceState = new android.os.Bundle();
        }
        new p115.C2381(parcelableOnSaveInstanceState);
        throw null;
    }

    @Override // android.view.View
    public boolean onTouchEvent(android.view.MotionEvent motionEvent) {
        if (motionEvent.getAction() == 0 && m3314(this.f2875) && !this.f2875.contains((int) motionEvent.getX(), (int) motionEvent.getY())) {
            return false;
        }
        return super.onTouchEvent(motionEvent);
    }

    @Override // android.view.View
    public void setBackgroundColor(int i) {
    }

    @Override // android.view.View
    public void setBackgroundDrawable(android.graphics.drawable.Drawable drawable) {
    }

    @Override // android.view.View
    public void setBackgroundResource(int i) {
    }

    @Override // android.view.View
    public void setBackgroundTintList(android.content.res.ColorStateList colorStateList) {
        if (this.f2876 != colorStateList) {
            this.f2876 = colorStateList;
            getImpl().m3372(colorStateList);
        }
    }

    @Override // android.view.View
    public void setBackgroundTintMode(android.graphics.PorterDuff.Mode mode) {
        if (this.f2880 != mode) {
            this.f2880 = mode;
            getImpl().m3361(mode);
        }
    }

    public void setCompatElevation(float f) {
        getImpl().m3363(f);
    }

    public void setCompatElevationResource(int i) {
        setCompatElevation(getResources().getDimension(i));
    }

    public void setCompatHoveredFocusedTranslationZ(float f) {
        getImpl().m3357(f);
    }

    public void setCompatHoveredFocusedTranslationZResource(int i) {
        setCompatHoveredFocusedTranslationZ(getResources().getDimension(i));
    }

    public void setCompatPressedTranslationZ(float f) {
        getImpl().m3356(f);
    }

    public void setCompatPressedTranslationZResource(int i) {
        setCompatPressedTranslationZ(getResources().getDimension(i));
    }

    public void setCustomSize(int i) {
        if (i < 0) {
            throw new java.lang.IllegalArgumentException("Custom size must be non-negative");
        }
        if (i != this.f2874) {
            this.f2874 = i;
            requestLayout();
        }
    }

    @Override // android.view.View
    public void setElevation(float f) {
        super.setElevation(f);
        getImpl().m3379(f);
    }

    public void setEnsureMinTouchTargetSize(boolean z) {
        if (z != getImpl().m3369()) {
            getImpl().m3383(z);
            requestLayout();
        }
    }

    public void setExpandedComponentIdHint(int i) {
        throw null;
    }

    public void setHideMotionSpec(p018.C0986 c0986) {
        getImpl().m3376(c0986);
    }

    public void setHideMotionSpecResource(int i) {
        setHideMotionSpec(p018.C0986.m4891(getContext(), i));
    }

    @Override // android.widget.ImageView
    public void setImageDrawable(android.graphics.drawable.Drawable drawable) {
        if (getDrawable() != drawable) {
            super.setImageDrawable(drawable);
            getImpl().m3373();
            if (this.f2884 != null) {
                m3324();
            }
        }
    }

    @Override // android.widget.ImageView
    public void setImageResource(int i) {
        this.f2873.m9547(i);
        m3324();
    }

    public void setRippleColor(int i) {
        setRippleColor(android.content.res.ColorStateList.valueOf(i));
    }

    @Override // android.view.View
    public void setScaleX(float f) {
        super.setScaleX(f);
        getImpl().m3384();
    }

    @Override // android.view.View
    public void setScaleY(float f) {
        super.setScaleY(f);
        getImpl().m3384();
    }

    public void setShadowPaddingEnabled(boolean z) {
        getImpl().m3371(z);
    }

    @Override // p124.InterfaceC2539
    public void setShapeAppearanceModel(p124.C2548 c2548) {
        getImpl().m3393(c2548);
    }

    public void setShowMotionSpec(p018.C0986 c0986) {
        getImpl().m3354(c0986);
    }

    public void setShowMotionSpecResource(int i) {
        setShowMotionSpec(p018.C0986.m4891(getContext(), i));
    }

    public void setSize(int i) {
        this.f2874 = 0;
        if (i != this.f2871) {
            this.f2871 = i;
            requestLayout();
        }
    }

    public void setSupportBackgroundTintList(android.content.res.ColorStateList colorStateList) {
        setBackgroundTintList(colorStateList);
    }

    public void setSupportBackgroundTintMode(android.graphics.PorterDuff.Mode mode) {
        setBackgroundTintMode(mode);
    }

    public void setSupportImageTintList(android.content.res.ColorStateList colorStateList) {
        if (this.f2884 != colorStateList) {
            this.f2884 = colorStateList;
            m3324();
        }
    }

    public void setSupportImageTintMode(android.graphics.PorterDuff.Mode mode) {
        if (this.f2877 != mode) {
            this.f2877 = mode;
            m3324();
        }
    }

    @Override // android.view.View
    public void setTranslationX(float f) {
        super.setTranslationX(f);
        getImpl().m3366();
    }

    @Override // android.view.View
    public void setTranslationY(float f) {
        super.setTranslationY(f);
        getImpl().m3366();
    }

    @Override // android.view.View
    public void setTranslationZ(float f) {
        super.setTranslationZ(f);
        getImpl().m3366();
    }

    public void setUseCompatPadding(boolean z) {
        if (this.f2881 != z) {
            this.f2881 = z;
            getImpl().mo3402();
        }
    }

    @Override // p101.C2091, android.widget.ImageView, android.view.View
    public void setVisibility(int i) {
        super.setVisibility(i);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final com.google.android.material.floatingactionbutton.C0664 m3311() {
        return new p063.C1475(this, new com.google.android.material.floatingactionbutton.FloatingActionButton.C0660());
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final void m3312(android.graphics.Rect rect) {
        int i = rect.left;
        android.graphics.Rect rect2 = this.f2883;
        rect.left = i + rect2.left;
        rect.top += rect2.top;
        rect.right -= rect2.right;
        rect.bottom -= rect2.bottom;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean m3313() {
        return getImpl().m3362();
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean m3314(android.graphics.Rect rect) {
        if (!p116.C2415.m8656(this)) {
            return false;
        }
        rect.set(0, 0, getWidth(), getHeight());
        m3312(rect);
        return true;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean m3315() {
        return getImpl().m3378();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m3316(android.animation.Animator.AnimatorListener animatorListener) {
        getImpl().m3403(animatorListener);
    }

    @Override // p126.InterfaceC2567
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public boolean mo3317() {
        throw null;
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void m3318(com.google.android.material.floatingactionbutton.FloatingActionButton.AbstractC0659 abstractC0659) {
        m3319(abstractC0659, true);
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public void m3319(com.google.android.material.floatingactionbutton.FloatingActionButton.AbstractC0659 abstractC0659, boolean z) {
        getImpl().m3368(m3321(abstractC0659), z);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m3320(p018.InterfaceC0993<? extends com.google.android.material.floatingactionbutton.FloatingActionButton> interfaceC0993) {
        getImpl().m3377(new com.google.android.material.floatingactionbutton.FloatingActionButton.C0662(interfaceC0993));
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public final com.google.android.material.floatingactionbutton.C0664.InterfaceC0675 m3321(com.google.android.material.floatingactionbutton.FloatingActionButton.AbstractC0659 abstractC0659) {
        if (abstractC0659 == null) {
            return null;
        }
        return new com.google.android.material.floatingactionbutton.FloatingActionButton.C0661(abstractC0659);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final int m3322(int i) {
        int i2 = this.f2874;
        if (i2 != 0) {
            return i2;
        }
        android.content.res.Resources resources = getResources();
        if (i != -1) {
            return i != 1 ? resources.getDimensionPixelSize(p012.C0875.f4192) : resources.getDimensionPixelSize(p012.C0875.f4182);
        }
        return java.lang.Math.max(resources.getConfiguration().screenWidthDp, resources.getConfiguration().screenHeightDp) < 470 ? m3322(1) : m3322(0);
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public void m3323(com.google.android.material.floatingactionbutton.FloatingActionButton.AbstractC0659 abstractC0659) {
        m3326(abstractC0659, true);
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public final void m3324() {
        android.graphics.drawable.Drawable drawable = getDrawable();
        if (drawable == null) {
            return;
        }
        android.content.res.ColorStateList colorStateList = this.f2884;
        if (colorStateList == null) {
            p003.C0826.m4347(drawable);
            return;
        }
        int colorForState = colorStateList.getColorForState(getDrawableState(), 0);
        android.graphics.PorterDuff.Mode mode = this.f2877;
        if (mode == null) {
            mode = android.graphics.PorterDuff.Mode.SRC_IN;
        }
        drawable.mutate().setColorFilter(p141.C2657.m9467(colorForState, mode));
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m3325(android.graphics.Rect rect) {
        rect.set(0, 0, getMeasuredWidth(), getMeasuredHeight());
        m3312(rect);
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public void m3326(com.google.android.material.floatingactionbutton.FloatingActionButton.AbstractC0659 abstractC0659, boolean z) {
        getImpl().m3374(m3321(abstractC0659), z);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m3327(android.animation.Animator.AnimatorListener animatorListener) {
        getImpl().m3392(animatorListener);
    }

    public static class BaseBehavior<T extends com.google.android.material.floatingactionbutton.FloatingActionButton> extends androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165<T> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public com.google.android.material.floatingactionbutton.FloatingActionButton.AbstractC0659 f2885;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean f2886;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public android.graphics.Rect f2887;

        public BaseBehavior() {
            this.f2886 = true;
        }

        /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
        private static boolean m3328(android.view.View view) {
            android.view.ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
            if (layoutParams instanceof androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) {
                return ((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) layoutParams).m747() instanceof com.google.android.material.bottomsheet.BottomSheetBehavior;
            }
            return false;
        }

        /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
        public final boolean m3329(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.appbar.AppBarLayout appBarLayout, com.google.android.material.floatingactionbutton.FloatingActionButton floatingActionButton) {
            if (!m3332(appBarLayout, floatingActionButton)) {
                return false;
            }
            if (this.f2887 == null) {
                this.f2887 = new android.graphics.Rect();
            }
            android.graphics.Rect rect = this.f2887;
            p101.C2082.m7498(coordinatorLayout, appBarLayout, rect);
            if (rect.bottom <= appBarLayout.getMinimumHeightForVisibleOverlappingContent()) {
                floatingActionButton.m3326(this.f2885, false);
                return true;
            }
            floatingActionButton.m3319(this.f2885, false);
            return true;
        }

        /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
        public final boolean m3330(android.view.View view, com.google.android.material.floatingactionbutton.FloatingActionButton floatingActionButton) {
            if (!m3332(view, floatingActionButton)) {
                return false;
            }
            if (view.getTop() < (floatingActionButton.getHeight() / 2) + ((android.view.ViewGroup.MarginLayoutParams) ((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) floatingActionButton.getLayoutParams())).topMargin) {
                floatingActionButton.m3326(this.f2885, false);
                return true;
            }
            floatingActionButton.m3319(this.f2885, false);
            return true;
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public boolean mo710(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.floatingactionbutton.FloatingActionButton floatingActionButton, android.view.View view) {
            if (view instanceof com.google.android.material.appbar.AppBarLayout) {
                m3329(coordinatorLayout, (com.google.android.material.appbar.AppBarLayout) view, floatingActionButton);
                return false;
            }
            if (!m3328(view)) {
                return false;
            }
            m3330(view, floatingActionButton);
            return false;
        }

        /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
        public final boolean m3332(android.view.View view, com.google.android.material.floatingactionbutton.FloatingActionButton floatingActionButton) {
            return this.f2886 && ((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) floatingActionButton.getLayoutParams()).m758() == view.getId() && floatingActionButton.getUserSetVisibility() == 0;
        }

        /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
        public final void m3333(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.floatingactionbutton.FloatingActionButton floatingActionButton) {
            int i;
            android.graphics.Rect rect = floatingActionButton.f2883;
            if (rect == null || rect.centerX() <= 0 || rect.centerY() <= 0) {
                return;
            }
            androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) floatingActionButton.getLayoutParams();
            int i2 = 0;
            if (floatingActionButton.getRight() >= coordinatorLayout.getWidth() - ((android.view.ViewGroup.MarginLayoutParams) c0166).rightMargin) {
                i = rect.right;
            } else {
                i = floatingActionButton.getLeft() <= ((android.view.ViewGroup.MarginLayoutParams) c0166).leftMargin ? -rect.left : 0;
            }
            if (floatingActionButton.getBottom() >= coordinatorLayout.getHeight() - ((android.view.ViewGroup.MarginLayoutParams) c0166).bottomMargin) {
                i2 = rect.bottom;
            } else if (floatingActionButton.getTop() <= ((android.view.ViewGroup.MarginLayoutParams) c0166).topMargin) {
                i2 = -rect.top;
            }
            if (i2 != 0) {
                p116.C2415.m8649(floatingActionButton, i2);
            }
            if (i != 0) {
                p116.C2415.m8711(floatingActionButton, i);
            }
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: 㨒, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public boolean mo733(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.floatingactionbutton.FloatingActionButton floatingActionButton, int i) {
            java.util.List<android.view.View> listM673 = coordinatorLayout.m673(floatingActionButton);
            int size = listM673.size();
            for (int i2 = 0; i2 < size; i2++) {
                android.view.View view = listM673.get(i2);
                if (!(view instanceof com.google.android.material.appbar.AppBarLayout)) {
                    if (m3328(view) && m3330(view, floatingActionButton)) {
                        break;
                    }
                } else {
                    if (m3329(coordinatorLayout, (com.google.android.material.appbar.AppBarLayout) view, floatingActionButton)) {
                        break;
                    }
                }
            }
            coordinatorLayout.m692(floatingActionButton, i);
            m3333(coordinatorLayout, floatingActionButton);
            return true;
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: 㫗 */
        public void mo728(androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166) {
            if (c0166.f800 == 0) {
                c0166.f800 = 80;
            }
        }

        @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
        /* JADX INFO: renamed from: 䀻, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public boolean mo719(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, com.google.android.material.floatingactionbutton.FloatingActionButton floatingActionButton, android.graphics.Rect rect) {
            android.graphics.Rect rect2 = floatingActionButton.f2883;
            rect.set(floatingActionButton.getLeft() + rect2.left, floatingActionButton.getTop() + rect2.top, floatingActionButton.getRight() - rect2.right, floatingActionButton.getBottom() - rect2.bottom);
            return true;
        }

        public BaseBehavior(android.content.Context context, android.util.AttributeSet attributeSet) {
            super(context, attributeSet);
            android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p012.C0874.f3913);
            this.f2886 = typedArrayObtainStyledAttributes.getBoolean(p012.C0874.f4073, true);
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    public void setRippleColor(android.content.res.ColorStateList colorStateList) {
        if (this.f2878 != colorStateList) {
            this.f2878 = colorStateList;
            getImpl().mo3397(this.f2878);
        }
    }
}
