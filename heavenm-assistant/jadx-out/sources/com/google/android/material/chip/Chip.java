package com.google.android.material.chip;

/* JADX INFO: loaded from: classes.dex */
public class Chip extends androidx.appcompat.widget.AppCompatCheckBox implements com.google.android.material.chip.C0605.InterfaceC0606, p124.InterfaceC2539 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public android.graphics.drawable.RippleDrawable f2640;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public int f2641;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public final com.google.android.material.chip.Chip.C0598 f2642;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean f2643;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public android.view.View.OnClickListener f2644;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean f2645;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public com.google.android.material.chip.C0605 f2646;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public final android.graphics.Rect f2647;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public final android.graphics.RectF f2648;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public android.graphics.drawable.InsetDrawable f2649;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public final p058.AbstractC1346 f2650;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public boolean f2651;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean f2652;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public int f2653;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public android.widget.CompoundButton.OnCheckedChangeListener f2654;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public boolean f2655;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public static final int f2638 = p012.C0876.f4212;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public static final android.graphics.Rect f2639 = new android.graphics.Rect();

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public static final int[] f2637 = {android.R.attr.state_selected};

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public static final int[] f2636 = {android.R.attr.state_checkable};

    /* JADX INFO: renamed from: com.google.android.material.chip.Chip$ᡋ, reason: contains not printable characters */
    public class C0597 extends android.view.ViewOutlineProvider {
        public C0597() {
        }

        @Override // android.view.ViewOutlineProvider
        @android.annotation.TargetApi(21)
        public void getOutline(android.view.View view, android.graphics.Outline outline) {
            if (com.google.android.material.chip.Chip.this.f2646 != null) {
                com.google.android.material.chip.Chip.this.f2646.getOutline(outline);
            } else {
                outline.setAlpha(0.0f);
            }
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.chip.Chip$ⰼ, reason: contains not printable characters */
    public class C0598 extends p036.AbstractC1185 {
        public C0598(com.google.android.material.chip.Chip chip) {
            super(chip);
        }

        @Override // p036.AbstractC1185
        /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
        public void mo2990(int i, boolean z) {
            if (i == 1) {
                com.google.android.material.chip.Chip.this.f2645 = z;
                com.google.android.material.chip.Chip.this.refreshDrawableState();
            }
        }

        @Override // p036.AbstractC1185
        /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
        public void mo2991(java.util.List<java.lang.Integer> list) {
            list.add(0);
            if (com.google.android.material.chip.Chip.this.m2974() && com.google.android.material.chip.Chip.this.m2981() && com.google.android.material.chip.Chip.this.f2644 != null) {
                list.add(1);
            }
        }

        @Override // p036.AbstractC1185
        /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
        public boolean mo2992(int i, int i2, android.os.Bundle bundle) {
            if (i2 != 16) {
                return false;
            }
            if (i == 0) {
                return com.google.android.material.chip.Chip.this.performClick();
            }
            if (i == 1) {
                return com.google.android.material.chip.Chip.this.m2982();
            }
            return false;
        }

        @Override // p036.AbstractC1185
        /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
        public void mo2993(int i, p098.C2044 c2044) {
            if (i != 1) {
                c2044.m7377("");
                c2044.m7374(com.google.android.material.chip.Chip.f2639);
                return;
            }
            java.lang.CharSequence closeIconContentDescription = com.google.android.material.chip.Chip.this.getCloseIconContentDescription();
            if (closeIconContentDescription != null) {
                c2044.m7377(closeIconContentDescription);
            } else {
                java.lang.CharSequence text = com.google.android.material.chip.Chip.this.getText();
                c2044.m7377(com.google.android.material.chip.Chip.this.getContext().getString(p012.C0868.f3788, android.text.TextUtils.isEmpty(text) ? "" : text).trim());
            }
            c2044.m7374(com.google.android.material.chip.Chip.this.getCloseIconTouchBoundsInt());
            c2044.m7372(p098.C2044.C2047.f9770);
            c2044.m7393(com.google.android.material.chip.Chip.this.isEnabled());
        }

        @Override // p036.AbstractC1185
        /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
        public void mo2994(p098.C2044 c2044) {
            c2044.m7356(com.google.android.material.chip.Chip.this.m2979());
            c2044.m7380(com.google.android.material.chip.Chip.this.isClickable());
            if (com.google.android.material.chip.Chip.this.m2979() || com.google.android.material.chip.Chip.this.isClickable()) {
                c2044.m7391(com.google.android.material.chip.Chip.this.m2979() ? "android.widget.CompoundButton" : "android.widget.Button");
            } else {
                c2044.m7391("android.view.View");
            }
            c2044.m7355(com.google.android.material.chip.Chip.this.getText());
        }

        @Override // p036.AbstractC1185
        /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
        public int mo2995(float f, float f2) {
            return (com.google.android.material.chip.Chip.this.m2974() && com.google.android.material.chip.Chip.this.getCloseIconTouchBounds().contains(f, f2)) ? 1 : 0;
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.chip.Chip$Ⲩ, reason: contains not printable characters */
    public class C0599 extends p058.AbstractC1346 {
        public C0599() {
        }

        @Override // p058.AbstractC1346
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void mo2996(android.graphics.Typeface typeface, boolean z) {
            com.google.android.material.chip.Chip chip = com.google.android.material.chip.Chip.this;
            chip.setText(chip.f2646.m3121() ? com.google.android.material.chip.Chip.this.f2646.m3035() : com.google.android.material.chip.Chip.this.getText());
            com.google.android.material.chip.Chip.this.requestLayout();
            com.google.android.material.chip.Chip.this.invalidate();
        }

        @Override // p058.AbstractC1346
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo2997(int i) {
        }
    }

    public Chip(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, p012.C0869.f3822);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public android.graphics.RectF getCloseIconTouchBounds() {
        this.f2648.setEmpty();
        if (m2974()) {
            this.f2646.m3036(this.f2648);
        }
        return this.f2648;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public android.graphics.Rect getCloseIconTouchBoundsInt() {
        android.graphics.RectF closeIconTouchBounds = getCloseIconTouchBounds();
        this.f2647.set((int) closeIconTouchBounds.left, (int) closeIconTouchBounds.top, (int) closeIconTouchBounds.right, (int) closeIconTouchBounds.bottom);
        return this.f2647;
    }

    private p058.C1349 getTextAppearance() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3087();
        }
        return null;
    }

    private void setCloseIconHovered(boolean z) {
        if (this.f2655 != z) {
            this.f2655 = z;
            refreshDrawableState();
        }
    }

    private void setCloseIconPressed(boolean z) {
        if (this.f2652 != z) {
            this.f2652 = z;
            refreshDrawableState();
        }
    }

    @Override // android.view.View
    public boolean dispatchHoverEvent(android.view.MotionEvent motionEvent) {
        return m2975(motionEvent) || this.f2642.m5635(motionEvent) || super.dispatchHoverEvent(motionEvent);
    }

    @Override // android.view.View
    public boolean dispatchKeyEvent(android.view.KeyEvent keyEvent) {
        if (!this.f2642.m5636(keyEvent) || this.f2642.m5647() == Integer.MIN_VALUE) {
            return super.dispatchKeyEvent(keyEvent);
        }
        return true;
    }

    @Override // androidx.appcompat.widget.AppCompatCheckBox, android.widget.CompoundButton, android.widget.TextView, android.view.View
    public void drawableStateChanged() {
        super.drawableStateChanged();
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if ((c0605 == null || !c0605.m3095()) ? false : this.f2646.m3038(m2983())) {
            invalidate();
        }
    }

    public android.graphics.drawable.Drawable getBackgroundDrawable() {
        android.graphics.drawable.InsetDrawable insetDrawable = this.f2649;
        return insetDrawable == null ? this.f2646 : insetDrawable;
    }

    public android.graphics.drawable.Drawable getCheckedIcon() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3071();
        }
        return null;
    }

    public android.content.res.ColorStateList getCheckedIconTint() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3050();
        }
        return null;
    }

    public android.content.res.ColorStateList getChipBackgroundColor() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3105();
        }
        return null;
    }

    public float getChipCornerRadius() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return java.lang.Math.max(0.0f, c0605.m3138());
        }
        return 0.0f;
    }

    public android.graphics.drawable.Drawable getChipDrawable() {
        return this.f2646;
    }

    public float getChipEndPadding() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3149();
        }
        return 0.0f;
    }

    public android.graphics.drawable.Drawable getChipIcon() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3137();
        }
        return null;
    }

    public float getChipIconSize() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3135();
        }
        return 0.0f;
    }

    public android.content.res.ColorStateList getChipIconTint() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3069();
        }
        return null;
    }

    public float getChipMinHeight() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3106();
        }
        return 0.0f;
    }

    public float getChipStartPadding() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3124();
        }
        return 0.0f;
    }

    public android.content.res.ColorStateList getChipStrokeColor() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3148();
        }
        return null;
    }

    public float getChipStrokeWidth() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3064();
        }
        return 0.0f;
    }

    @java.lang.Deprecated
    public java.lang.CharSequence getChipText() {
        return getText();
    }

    public android.graphics.drawable.Drawable getCloseIcon() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3080();
        }
        return null;
    }

    public java.lang.CharSequence getCloseIconContentDescription() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3094();
        }
        return null;
    }

    public float getCloseIconEndPadding() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3133();
        }
        return 0.0f;
    }

    public float getCloseIconSize() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3042();
        }
        return 0.0f;
    }

    public float getCloseIconStartPadding() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3122();
        }
        return 0.0f;
    }

    public android.content.res.ColorStateList getCloseIconTint() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3126();
        }
        return null;
    }

    @Override // android.widget.TextView
    public android.text.TextUtils.TruncateAt getEllipsize() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3110();
        }
        return null;
    }

    @Override // android.widget.TextView, android.view.View
    public void getFocusedRect(android.graphics.Rect rect) {
        if (this.f2642.m5647() == 1 || this.f2642.m5628() == 1) {
            rect.set(getCloseIconTouchBoundsInt());
        } else {
            super.getFocusedRect(rect);
        }
    }

    public p018.C0986 getHideMotionSpec() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3111();
        }
        return null;
    }

    public float getIconEndPadding() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3065();
        }
        return 0.0f;
    }

    public float getIconStartPadding() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3082();
        }
        return 0.0f;
    }

    public android.content.res.ColorStateList getRippleColor() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3079();
        }
        return null;
    }

    public p124.C2548 getShapeAppearanceModel() {
        return this.f2646.m9103();
    }

    public p018.C0986 getShowMotionSpec() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3063();
        }
        return null;
    }

    public float getTextEndPadding() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3061();
        }
        return 0.0f;
    }

    public float getTextStartPadding() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            return c0605.m3075();
        }
        return 0.0f;
    }

    @Override // android.widget.TextView, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        p124.C2537.m9081(this, this.f2646);
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public int[] onCreateDrawableState(int i) {
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i + 2);
        if (isChecked()) {
            android.view.View.mergeDrawableStates(iArrOnCreateDrawableState, f2637);
        }
        if (m2979()) {
            android.view.View.mergeDrawableStates(iArrOnCreateDrawableState, f2636);
        }
        return iArrOnCreateDrawableState;
    }

    @Override // android.widget.TextView, android.view.View
    public void onFocusChanged(boolean z, int i, android.graphics.Rect rect) {
        super.onFocusChanged(z, i, rect);
        this.f2642.m5640(z, i, rect);
    }

    @Override // android.view.View
    public boolean onHoverEvent(android.view.MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 7) {
            setCloseIconHovered(getCloseIconTouchBounds().contains(motionEvent.getX(), motionEvent.getY()));
        } else if (actionMasked == 10) {
            setCloseIconHovered(false);
        }
        return super.onHoverEvent(motionEvent);
    }

    @Override // android.view.View
    public void onInitializeAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        if (m2979() || isClickable()) {
            accessibilityNodeInfo.setClassName(m2979() ? "android.widget.CompoundButton" : "android.widget.Button");
        } else {
            accessibilityNodeInfo.setClassName("android.view.View");
        }
        accessibilityNodeInfo.setCheckable(m2979());
        accessibilityNodeInfo.setClickable(isClickable());
        if (getParent() instanceof com.google.android.material.chip.ChipGroup) {
            com.google.android.material.chip.ChipGroup chipGroup = (com.google.android.material.chip.ChipGroup) getParent();
            p098.C2044.m7347(accessibilityNodeInfo).m7367(p098.C2044.C2046.m7420(chipGroup.m7500(this), 1, chipGroup.mo3009() ? chipGroup.m3008(this) : -1, 1, false, isChecked()));
        }
    }

    @Override // android.widget.Button, android.widget.TextView, android.view.View
    @android.annotation.TargetApi(24)
    public android.view.PointerIcon onResolvePointerIcon(android.view.MotionEvent motionEvent, int i) {
        if (getCloseIconTouchBounds().contains(motionEvent.getX(), motionEvent.getY()) && isEnabled()) {
            return android.view.PointerIcon.getSystemIcon(getContext(), 1002);
        }
        return null;
    }

    @Override // android.widget.TextView, android.view.View
    @android.annotation.TargetApi(17)
    public void onRtlPropertiesChanged(int i) {
        super.onRtlPropertiesChanged(i);
        if (this.f2641 != i) {
            this.f2641 = i;
            m2984();
        }
    }

    @Override // android.widget.TextView, android.view.View
    @android.annotation.SuppressLint({"ClickableViewAccessibility"})
    public boolean onTouchEvent(android.view.MotionEvent motionEvent) {
        boolean z;
        int actionMasked = motionEvent.getActionMasked();
        boolean zContains = getCloseIconTouchBounds().contains(motionEvent.getX(), motionEvent.getY());
        if (actionMasked != 0) {
            if (actionMasked != 1) {
                if (actionMasked != 2) {
                    if (actionMasked != 3) {
                    }
                } else if (this.f2652) {
                    if (!zContains) {
                        setCloseIconPressed(false);
                    }
                    z = true;
                }
                z = false;
            } else {
                if (this.f2652) {
                    m2982();
                    z = true;
                }
                setCloseIconPressed(false);
            }
            z = false;
            setCloseIconPressed(false);
        } else if (zContains) {
            setCloseIconPressed(true);
            z = true;
        } else {
            z = false;
        }
        return z || super.onTouchEvent(motionEvent);
    }

    @Override // android.view.View
    public void setBackground(android.graphics.drawable.Drawable drawable) {
        if (drawable == getBackgroundDrawable() || drawable == this.f2640) {
            super.setBackground(drawable);
        }
    }

    @Override // android.view.View
    public void setBackgroundColor(int i) {
    }

    @Override // androidx.appcompat.widget.AppCompatCheckBox, android.view.View
    public void setBackgroundDrawable(android.graphics.drawable.Drawable drawable) {
        if (drawable == getBackgroundDrawable() || drawable == this.f2640) {
            super.setBackgroundDrawable(drawable);
        }
    }

    @Override // androidx.appcompat.widget.AppCompatCheckBox, android.view.View
    public void setBackgroundResource(int i) {
    }

    @Override // android.view.View
    public void setBackgroundTintList(android.content.res.ColorStateList colorStateList) {
    }

    @Override // android.view.View
    public void setBackgroundTintMode(android.graphics.PorterDuff.Mode mode) {
    }

    public void setCheckable(boolean z) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3144(z);
        }
    }

    public void setCheckableResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3104(i);
        }
    }

    @Override // android.widget.CompoundButton, android.widget.Checkable
    public void setChecked(boolean z) {
        android.widget.CompoundButton.OnCheckedChangeListener onCheckedChangeListener;
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 == null) {
            this.f2651 = z;
            return;
        }
        if (c0605.m3092()) {
            boolean zIsChecked = isChecked();
            super.setChecked(z);
            if (zIsChecked == z || (onCheckedChangeListener = this.f2654) == null) {
                return;
            }
            onCheckedChangeListener.onCheckedChanged(this, z);
        }
    }

    public void setCheckedIcon(android.graphics.drawable.Drawable drawable) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3097(drawable);
        }
    }

    @java.lang.Deprecated
    public void setCheckedIconEnabled(boolean z) {
        setCheckedIconVisible(z);
    }

    @java.lang.Deprecated
    public void setCheckedIconEnabledResource(int i) {
        setCheckedIconVisible(i);
    }

    public void setCheckedIconResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3040(i);
        }
    }

    public void setCheckedIconTint(android.content.res.ColorStateList colorStateList) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3024(colorStateList);
        }
    }

    public void setCheckedIconTintResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3043(i);
        }
    }

    public void setCheckedIconVisible(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3142(i);
        }
    }

    public void setChipBackgroundColor(android.content.res.ColorStateList colorStateList) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3027(colorStateList);
        }
    }

    public void setChipBackgroundColorResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3089(i);
        }
    }

    @java.lang.Deprecated
    public void setChipCornerRadius(float f) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3037(f);
        }
    }

    @java.lang.Deprecated
    public void setChipCornerRadiusResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3131(i);
        }
    }

    public void setChipDrawable(com.google.android.material.chip.C0605 c0605) {
        com.google.android.material.chip.C0605 c0606 = this.f2646;
        if (c0606 != c0605) {
            m2973(c0606);
            this.f2646 = c0605;
            c0605.m3123(false);
            m2987(this.f2646);
            m2985(this.f2653);
        }
    }

    public void setChipEndPadding(float f) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3018(f);
        }
    }

    public void setChipEndPaddingResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3057(i);
        }
    }

    public void setChipIcon(android.graphics.drawable.Drawable drawable) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3048(drawable);
        }
    }

    @java.lang.Deprecated
    public void setChipIconEnabled(boolean z) {
        setChipIconVisible(z);
    }

    @java.lang.Deprecated
    public void setChipIconEnabledResource(int i) {
        setChipIconVisible(i);
    }

    public void setChipIconResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3128(i);
        }
    }

    public void setChipIconSize(float f) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3049(f);
        }
    }

    public void setChipIconSizeResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3041(i);
        }
    }

    public void setChipIconTint(android.content.res.ColorStateList colorStateList) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3045(colorStateList);
        }
    }

    public void setChipIconTintResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3088(i);
        }
    }

    public void setChipIconVisible(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3129(i);
        }
    }

    public void setChipMinHeight(float f) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3147(f);
        }
    }

    public void setChipMinHeightResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3114(i);
        }
    }

    public void setChipStartPadding(float f) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3044(f);
        }
    }

    public void setChipStartPaddingResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3052(i);
        }
    }

    public void setChipStrokeColor(android.content.res.ColorStateList colorStateList) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3117(colorStateList);
        }
    }

    public void setChipStrokeColorResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3054(i);
        }
    }

    public void setChipStrokeWidth(float f) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3090(f);
        }
    }

    public void setChipStrokeWidthResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3056(i);
        }
    }

    @java.lang.Deprecated
    public void setChipText(java.lang.CharSequence charSequence) {
        setText(charSequence);
    }

    @java.lang.Deprecated
    public void setChipTextResource(int i) {
        setText(getResources().getString(i));
    }

    public void setCloseIcon(android.graphics.drawable.Drawable drawable) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3116(drawable);
        }
        m2969();
    }

    public void setCloseIconContentDescription(java.lang.CharSequence charSequence) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3120(charSequence);
        }
    }

    @java.lang.Deprecated
    public void setCloseIconEnabled(boolean z) {
        setCloseIconVisible(z);
    }

    @java.lang.Deprecated
    public void setCloseIconEnabledResource(int i) {
        setCloseIconVisible(i);
    }

    public void setCloseIconEndPadding(float f) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3125(f);
        }
    }

    public void setCloseIconEndPaddingResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3070(i);
        }
    }

    public void setCloseIconResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3022(i);
        }
        m2969();
    }

    public void setCloseIconSize(float f) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3103(f);
        }
    }

    public void setCloseIconSizeResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3083(i);
        }
    }

    public void setCloseIconStartPadding(float f) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3084(f);
        }
    }

    public void setCloseIconStartPaddingResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3132(i);
        }
    }

    public void setCloseIconTint(android.content.res.ColorStateList colorStateList) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3139(colorStateList);
        }
    }

    public void setCloseIconTintResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3034(i);
        }
    }

    public void setCloseIconVisible(int i) {
        setCloseIconVisible(getResources().getBoolean(i));
    }

    @Override // android.widget.TextView
    public void setCompoundDrawables(android.graphics.drawable.Drawable drawable, android.graphics.drawable.Drawable drawable2, android.graphics.drawable.Drawable drawable3, android.graphics.drawable.Drawable drawable4) {
        if (drawable != null) {
            throw new java.lang.UnsupportedOperationException("Please set start drawable using R.attr#chipIcon.");
        }
        if (drawable3 != null) {
            throw new java.lang.UnsupportedOperationException("Please set end drawable using R.attr#closeIcon.");
        }
        super.setCompoundDrawables(drawable, drawable2, drawable3, drawable4);
    }

    @Override // android.widget.TextView
    public void setCompoundDrawablesRelative(android.graphics.drawable.Drawable drawable, android.graphics.drawable.Drawable drawable2, android.graphics.drawable.Drawable drawable3, android.graphics.drawable.Drawable drawable4) {
        if (drawable != null) {
            throw new java.lang.UnsupportedOperationException("Please set start drawable using R.attr#chipIcon.");
        }
        if (drawable3 != null) {
            throw new java.lang.UnsupportedOperationException("Please set end drawable using R.attr#closeIcon.");
        }
        super.setCompoundDrawablesRelative(drawable, drawable2, drawable3, drawable4);
    }

    @Override // android.widget.TextView
    public void setCompoundDrawablesRelativeWithIntrinsicBounds(int i, int i2, int i3, int i4) {
        if (i != 0) {
            throw new java.lang.UnsupportedOperationException("Please set start drawable using R.attr#chipIcon.");
        }
        if (i3 != 0) {
            throw new java.lang.UnsupportedOperationException("Please set end drawable using R.attr#closeIcon.");
        }
        super.setCompoundDrawablesRelativeWithIntrinsicBounds(i, i2, i3, i4);
    }

    @Override // android.widget.TextView
    public void setCompoundDrawablesWithIntrinsicBounds(int i, int i2, int i3, int i4) {
        if (i != 0) {
            throw new java.lang.UnsupportedOperationException("Please set start drawable using R.attr#chipIcon.");
        }
        if (i3 != 0) {
            throw new java.lang.UnsupportedOperationException("Please set end drawable using R.attr#closeIcon.");
        }
        super.setCompoundDrawablesWithIntrinsicBounds(i, i2, i3, i4);
    }

    @Override // android.view.View
    public void setElevation(float f) {
        super.setElevation(f);
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m9096(f);
        }
    }

    @Override // android.widget.TextView
    public void setEllipsize(android.text.TextUtils.TruncateAt truncateAt) {
        if (this.f2646 == null) {
            return;
        }
        if (truncateAt == android.text.TextUtils.TruncateAt.MARQUEE) {
            throw new java.lang.UnsupportedOperationException("Text within a chip are not allowed to scroll.");
        }
        super.setEllipsize(truncateAt);
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3029(truncateAt);
        }
    }

    public void setEnsureMinTouchTargetSize(boolean z) {
        this.f2643 = z;
        m2985(this.f2653);
    }

    @Override // android.widget.TextView
    public void setGravity(int i) {
        if (i != 8388627) {
            return;
        }
        super.setGravity(i);
    }

    public void setHideMotionSpec(p018.C0986 c0986) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3020(c0986);
        }
    }

    public void setHideMotionSpecResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3074(i);
        }
    }

    public void setIconEndPadding(float f) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3073(f);
        }
    }

    public void setIconEndPaddingResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3109(i);
        }
    }

    public void setIconStartPadding(float f) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3033(f);
        }
    }

    public void setIconStartPaddingResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3141(i);
        }
    }

    @Override // android.view.View
    public void setLayoutDirection(int i) {
        if (this.f2646 == null) {
            return;
        }
        super.setLayoutDirection(i);
    }

    @Override // android.widget.TextView
    public void setLines(int i) {
        if (i > 1) {
            throw new java.lang.UnsupportedOperationException("Chip does not support multi-line text");
        }
        super.setLines(i);
    }

    @Override // android.widget.TextView
    public void setMaxLines(int i) {
        if (i > 1) {
            throw new java.lang.UnsupportedOperationException("Chip does not support multi-line text");
        }
        super.setMaxLines(i);
    }

    @Override // android.widget.TextView
    public void setMaxWidth(int i) {
        super.setMaxWidth(i);
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3134(i);
        }
    }

    @Override // android.widget.TextView
    public void setMinLines(int i) {
        if (i > 1) {
            throw new java.lang.UnsupportedOperationException("Chip does not support multi-line text");
        }
        super.setMinLines(i);
    }

    public void setOnCheckedChangeListenerInternal(android.widget.CompoundButton.OnCheckedChangeListener onCheckedChangeListener) {
        this.f2654 = onCheckedChangeListener;
    }

    public void setOnCloseIconClickListener(android.view.View.OnClickListener onClickListener) {
        this.f2644 = onClickListener;
        m2969();
    }

    public void setRippleColor(android.content.res.ColorStateList colorStateList) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3021(colorStateList);
        }
        if (this.f2646.m3068()) {
            return;
        }
        m2989();
    }

    public void setRippleColorResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3059(i);
            if (this.f2646.m3068()) {
                return;
            }
            m2989();
        }
    }

    @Override // p124.InterfaceC2539
    public void setShapeAppearanceModel(p124.C2548 c2548) {
        this.f2646.setShapeAppearanceModel(c2548);
    }

    public void setShowMotionSpec(p018.C0986 c0986) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3130(c0986);
        }
    }

    public void setShowMotionSpecResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3099(i);
        }
    }

    @Override // android.widget.TextView
    public void setSingleLine(boolean z) {
        if (!z) {
            throw new java.lang.UnsupportedOperationException("Chip does not support multi-line text");
        }
        super.setSingleLine(z);
    }

    @Override // android.widget.TextView
    public void setText(java.lang.CharSequence charSequence, android.widget.TextView.BufferType bufferType) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 == null) {
            return;
        }
        if (charSequence == null) {
            charSequence = "";
        }
        super.setText(c0605.m3121() ? null : charSequence, bufferType);
        com.google.android.material.chip.C0605 c0606 = this.f2646;
        if (c0606 != null) {
            c0606.m3077(charSequence);
        }
    }

    public void setTextAppearance(p058.C1349 c1349) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3030(c1349);
        }
        m2972();
    }

    public void setTextAppearanceResource(int i) {
        setTextAppearance(getContext(), i);
    }

    public void setTextEndPadding(float f) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3118(f);
        }
    }

    public void setTextEndPaddingResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3100(i);
        }
    }

    public void setTextStartPadding(float f) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3019(f);
        }
    }

    public void setTextStartPaddingResource(int i) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3093(i);
        }
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final void m2968() {
        if (p073.C1601.f8278) {
            m2989();
            return;
        }
        this.f2646.m3115(true);
        p116.C2415.m8717(this, getBackgroundDrawable());
        m2984();
        m2988();
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final void m2969() {
        if (m2974() && m2981() && this.f2644 != null) {
            p116.C2415.m8650(this, this.f2642);
        } else {
            p116.C2415.m8650(this, null);
        }
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final void m2970(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        android.content.res.TypedArray typedArrayM7487 = p101.C2081.m7487(context, attributeSet, p012.C0874.f4056, i, f2638, new int[0]);
        this.f2643 = typedArrayM7487.getBoolean(p012.C0874.f3877, false);
        this.f2653 = (int) java.lang.Math.ceil(typedArrayM7487.getDimension(p012.C0874.f4136, (float) java.lang.Math.ceil(p101.C2093.m7566(getContext(), 48))));
        typedArrayM7487.recycle();
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public final void m2971(int i, int i2, int i3, int i4) {
        this.f2649 = new android.graphics.drawable.InsetDrawable((android.graphics.drawable.Drawable) this.f2646, i, i2, i3, i4);
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public final void m2972() {
        android.text.TextPaint paint = getPaint();
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            paint.drawableState = c0605.getState();
        }
        p058.C1349 textAppearance = getTextAppearance();
        if (textAppearance != null) {
            textAppearance.m6187(getContext(), paint, this.f2650);
        }
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public final void m2973(com.google.android.material.chip.C0605 c0605) {
        if (c0605 != null) {
            c0605.m3023(null);
        }
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public final boolean m2974() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        return (c0605 == null || c0605.m3080() == null) ? false : true;
    }

    @android.annotation.SuppressLint({"PrivateApi"})
    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public final boolean m2975(android.view.MotionEvent motionEvent) {
        if (motionEvent.getAction() != 10) {
            return false;
        }
        try {
            java.lang.reflect.Field declaredField = p036.AbstractC1185.class.getDeclaredField("䆛");
            declaredField.setAccessible(true);
            if (((java.lang.Integer) declaredField.get(this.f2642)).intValue() == Integer.MIN_VALUE) {
                return false;
            }
            java.lang.reflect.Method declaredMethod = p036.AbstractC1185.class.getDeclaredMethod("ᤖ", java.lang.Integer.TYPE);
            declaredMethod.setAccessible(true);
            declaredMethod.invoke(this.f2642, Integer.MIN_VALUE);
            return true;
        } catch (java.lang.IllegalAccessException | java.lang.NoSuchFieldException | java.lang.NoSuchMethodException | java.lang.reflect.InvocationTargetException unused) {
            return false;
        }
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public final void m2976() {
        if (this.f2649 != null) {
            this.f2649 = null;
            setMinWidth(0);
            setMinHeight((int) getChipMinHeight());
            m2968();
        }
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public boolean m2977() {
        return this.f2643;
    }

    @Override // com.google.android.material.chip.C0605.InterfaceC0606
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void mo2978() {
        m2985(this.f2653);
        requestLayout();
        invalidateOutline();
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public boolean m2979() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        return c0605 != null && c0605.m3092();
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public final void m2980(android.util.AttributeSet attributeSet) {
        if (attributeSet == null) {
            return;
        }
        attributeSet.getAttributeValue("http://schemas.android.com/apk/res/android", "background");
        if (attributeSet.getAttributeValue("http://schemas.android.com/apk/res/android", "drawableLeft") != null) {
            throw new java.lang.UnsupportedOperationException("Please set left drawable using R.attr#chipIcon.");
        }
        if (attributeSet.getAttributeValue("http://schemas.android.com/apk/res/android", "drawableStart") != null) {
            throw new java.lang.UnsupportedOperationException("Please set start drawable using R.attr#chipIcon.");
        }
        if (attributeSet.getAttributeValue("http://schemas.android.com/apk/res/android", "drawableEnd") != null) {
            throw new java.lang.UnsupportedOperationException("Please set end drawable using R.attr#closeIcon.");
        }
        if (attributeSet.getAttributeValue("http://schemas.android.com/apk/res/android", "drawableRight") != null) {
            throw new java.lang.UnsupportedOperationException("Please set end drawable using R.attr#closeIcon.");
        }
        if (!attributeSet.getAttributeBooleanValue("http://schemas.android.com/apk/res/android", "singleLine", true) || attributeSet.getAttributeIntValue("http://schemas.android.com/apk/res/android", "lines", 1) != 1 || attributeSet.getAttributeIntValue("http://schemas.android.com/apk/res/android", "minLines", 1) != 1 || attributeSet.getAttributeIntValue("http://schemas.android.com/apk/res/android", "maxLines", 1) != 1) {
            throw new java.lang.UnsupportedOperationException("Chip does not support multi-line text");
        }
        attributeSet.getAttributeIntValue("http://schemas.android.com/apk/res/android", "gravity", 8388627);
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public boolean m2981() {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        return c0605 != null && c0605.m3101();
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public boolean m2982() {
        boolean z = false;
        playSoundEffect(0);
        android.view.View.OnClickListener onClickListener = this.f2644;
        if (onClickListener != null) {
            onClickListener.onClick(this);
            z = true;
        }
        this.f2642.m5623(1, 1);
        return z;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0, types: [boolean, int] */
    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final int[] m2983() {
        ?? IsEnabled = isEnabled();
        int i = IsEnabled;
        if (this.f2645) {
            i = IsEnabled + 1;
        }
        int i2 = i;
        if (this.f2655) {
            i2 = i + 1;
        }
        int i3 = i2;
        if (this.f2652) {
            i3 = i2 + 1;
        }
        int i4 = i3;
        if (isChecked()) {
            i4 = i3 + 1;
        }
        int[] iArr = new int[i4];
        int i5 = 0;
        if (isEnabled()) {
            iArr[0] = 16842910;
            i5 = 1;
        }
        if (this.f2645) {
            iArr[i5] = 16842908;
            i5++;
        }
        if (this.f2655) {
            iArr[i5] = 16843623;
            i5++;
        }
        if (this.f2652) {
            iArr[i5] = 16842919;
            i5++;
        }
        if (isChecked()) {
            iArr[i5] = 16842913;
        }
        return iArr;
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public final void m2984() {
        com.google.android.material.chip.C0605 c0605;
        if (android.text.TextUtils.isEmpty(getText()) || (c0605 = this.f2646) == null) {
            return;
        }
        int iM3149 = (int) (c0605.m3149() + this.f2646.m3061() + this.f2646.m3146());
        int iM3124 = (int) (this.f2646.m3124() + this.f2646.m3075() + this.f2646.m3112());
        if (this.f2649 != null) {
            android.graphics.Rect rect = new android.graphics.Rect();
            this.f2649.getPadding(rect);
            iM3124 += rect.left;
            iM3149 += rect.right;
        }
        p116.C2415.m8697(this, iM3124, getPaddingTop(), iM3149, getPaddingBottom());
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean m2985(int i) {
        this.f2653 = i;
        if (!m2977()) {
            if (this.f2649 != null) {
                m2976();
            } else {
                m2968();
            }
            return false;
        }
        int iMax = java.lang.Math.max(0, i - this.f2646.getIntrinsicHeight());
        int iMax2 = java.lang.Math.max(0, i - this.f2646.getIntrinsicWidth());
        if (iMax2 <= 0 && iMax <= 0) {
            if (this.f2649 != null) {
                m2976();
            } else {
                m2968();
            }
            return false;
        }
        int i2 = iMax2 > 0 ? iMax2 / 2 : 0;
        int i3 = iMax > 0 ? iMax / 2 : 0;
        if (this.f2649 != null) {
            android.graphics.Rect rect = new android.graphics.Rect();
            this.f2649.getPadding(rect);
            if (rect.top == i3 && rect.bottom == i3 && rect.left == i2 && rect.right == i2) {
                m2968();
                return true;
            }
        }
        if (getMinHeight() != i) {
            setMinHeight(i);
        }
        if (getMinWidth() != i) {
            setMinWidth(i);
        }
        m2971(i2, i3, i2, i3);
        m2968();
        return true;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public final void m2986() {
        setOutlineProvider(new com.google.android.material.chip.Chip.C0597());
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final void m2987(com.google.android.material.chip.C0605 c0605) {
        c0605.m3023(this);
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final void m2988() {
        if (getBackgroundDrawable() == this.f2649 && this.f2646.getCallback() == null) {
            this.f2646.setCallback(this.f2649);
        }
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public final void m2989() {
        this.f2640 = new android.graphics.drawable.RippleDrawable(p073.C1601.m6781(this.f2646.m3079()), getBackgroundDrawable(), null);
        this.f2646.m3115(false);
        p116.C2415.m8717(this, this.f2640);
        m2984();
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public Chip(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        int i2 = f2638;
        super(p118.C2517.m9047(context, attributeSet, i, i2), attributeSet, i);
        this.f2647 = new android.graphics.Rect();
        this.f2648 = new android.graphics.RectF();
        this.f2650 = new com.google.android.material.chip.Chip.C0599();
        android.content.Context context2 = getContext();
        m2980(attributeSet);
        com.google.android.material.chip.C0605 c0605M3013 = com.google.android.material.chip.C0605.m3013(context2, attributeSet, i, i2);
        m2970(context2, attributeSet, i);
        setChipDrawable(c0605M3013);
        c0605M3013.m9096(p116.C2415.m8703(this));
        android.content.res.TypedArray typedArrayM7487 = p101.C2081.m7487(context2, attributeSet, p012.C0874.f4056, i, i2, new int[0]);
        boolean zHasValue = typedArrayM7487.hasValue(p012.C0874.f4055);
        typedArrayM7487.recycle();
        this.f2642 = new com.google.android.material.chip.Chip.C0598(this);
        m2969();
        if (!zHasValue) {
            m2986();
        }
        setChecked(this.f2651);
        setText(c0605M3013.m3035());
        setEllipsize(c0605M3013.m3110());
        m2972();
        if (!this.f2646.m3121()) {
            setLines(1);
            setHorizontallyScrolling(true);
        }
        setGravity(8388627);
        m2984();
        if (m2977()) {
            setMinHeight(this.f2653);
        }
        this.f2641 = p116.C2415.m8647(this);
    }

    public void setCloseIconVisible(boolean z) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3098(z);
        }
        m2969();
    }

    public void setCheckedIconVisible(boolean z) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3107(z);
        }
    }

    public void setChipIconVisible(boolean z) {
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3140(z);
        }
    }

    @Override // android.widget.TextView
    public void setCompoundDrawablesRelativeWithIntrinsicBounds(android.graphics.drawable.Drawable drawable, android.graphics.drawable.Drawable drawable2, android.graphics.drawable.Drawable drawable3, android.graphics.drawable.Drawable drawable4) {
        if (drawable != null) {
            throw new java.lang.UnsupportedOperationException("Please set start drawable using R.attr#chipIcon.");
        }
        if (drawable3 == null) {
            super.setCompoundDrawablesRelativeWithIntrinsicBounds(drawable, drawable2, drawable3, drawable4);
            return;
        }
        throw new java.lang.UnsupportedOperationException("Please set end drawable using R.attr#closeIcon.");
    }

    @Override // android.widget.TextView
    public void setCompoundDrawablesWithIntrinsicBounds(android.graphics.drawable.Drawable drawable, android.graphics.drawable.Drawable drawable2, android.graphics.drawable.Drawable drawable3, android.graphics.drawable.Drawable drawable4) {
        if (drawable != null) {
            throw new java.lang.UnsupportedOperationException("Please set left drawable using R.attr#chipIcon.");
        }
        if (drawable3 == null) {
            super.setCompoundDrawablesWithIntrinsicBounds(drawable, drawable2, drawable3, drawable4);
            return;
        }
        throw new java.lang.UnsupportedOperationException("Please set right drawable using R.attr#closeIcon.");
    }

    @Override // android.widget.TextView
    public void setTextAppearance(android.content.Context context, int i) {
        super.setTextAppearance(context, i);
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3072(i);
        }
        m2972();
    }

    @Override // android.widget.TextView
    public void setTextAppearance(int i) {
        super.setTextAppearance(i);
        com.google.android.material.chip.C0605 c0605 = this.f2646;
        if (c0605 != null) {
            c0605.m3072(i);
        }
        m2972();
    }
}
