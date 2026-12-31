package com.google.android.material.button;

/* JADX INFO: loaded from: classes.dex */
public class MaterialButton extends androidx.appcompat.widget.AppCompatButton implements android.widget.Checkable, p124.InterfaceC2539 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public android.content.res.ColorStateList f2624;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public int f2625;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f2626;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean f2627;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final java.util.LinkedHashSet<com.google.android.material.button.MaterialButton.InterfaceC0596> f2628;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public android.graphics.PorterDuff.Mode f2629;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int f2630;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public int f2631;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public int f2632;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public boolean f2633;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p033.C1161 f2634;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public static final int[] f2621 = {android.R.attr.state_checkable};

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public static final int[] f2623 = {android.R.attr.state_checked};

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public static final int f2622 = p012.C0876.f4203;

    /* JADX INFO: renamed from: com.google.android.material.button.MaterialButton$ᡋ, reason: contains not printable characters */
    public interface InterfaceC0593 {
    }

    /* JADX INFO: renamed from: com.google.android.material.button.MaterialButton$ⰼ, reason: contains not printable characters */
    public static class C0594 extends p025.AbstractC1050 {
        public static final android.os.Parcelable.Creator<com.google.android.material.button.MaterialButton.C0594> CREATOR = new com.google.android.material.button.MaterialButton.C0594.C0595();

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public boolean f2635;

        /* JADX INFO: renamed from: com.google.android.material.button.MaterialButton$ⰼ$Ⲩ, reason: contains not printable characters */
        public static class C0595 implements android.os.Parcelable.ClassLoaderCreator<com.google.android.material.button.MaterialButton.C0594> {
            @Override // android.os.Parcelable.ClassLoaderCreator
            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public com.google.android.material.button.MaterialButton.C0594 createFromParcel(android.os.Parcel parcel, java.lang.ClassLoader classLoader) {
                return new com.google.android.material.button.MaterialButton.C0594(parcel, classLoader);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public com.google.android.material.button.MaterialButton.C0594[] newArray(int i) {
                return new com.google.android.material.button.MaterialButton.C0594[i];
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public com.google.android.material.button.MaterialButton.C0594 createFromParcel(android.os.Parcel parcel) {
                return new com.google.android.material.button.MaterialButton.C0594(parcel, null);
            }
        }

        public C0594(android.os.Parcelable parcelable) {
            super(parcelable);
        }

        @Override // p025.AbstractC1050, android.os.Parcelable
        public void writeToParcel(android.os.Parcel parcel, int i) {
            super.writeToParcel(parcel, i);
            parcel.writeInt(this.f2635 ? 1 : 0);
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final void m2956(android.os.Parcel parcel) {
            this.f2635 = parcel.readInt() == 1;
        }

        public C0594(android.os.Parcel parcel, java.lang.ClassLoader classLoader) {
            super(parcel, classLoader);
            if (classLoader == null) {
                getClass().getClassLoader();
            }
            m2956(parcel);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.button.MaterialButton$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC0596 {
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        void m2960(com.google.android.material.button.MaterialButton materialButton, boolean z);
    }

    public MaterialButton(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, p012.C0869.f3798);
    }

    private java.lang.String getA11yClassName() {
        return (m2953() ? android.widget.CompoundButton.class : android.widget.Button.class).getName();
    }

    @Override // android.view.View
    public android.content.res.ColorStateList getBackgroundTintList() {
        return getSupportBackgroundTintList();
    }

    @Override // android.view.View
    public android.graphics.PorterDuff.Mode getBackgroundTintMode() {
        return getSupportBackgroundTintMode();
    }

    public int getCornerRadius() {
        if (m2951()) {
            return this.f2634.m5504();
        }
        return 0;
    }

    public android.graphics.drawable.Drawable getIcon() {
        return this.f2626;
    }

    public int getIconGravity() {
        return this.f2625;
    }

    public int getIconPadding() {
        return this.f2631;
    }

    public int getIconSize() {
        return this.f2632;
    }

    public android.content.res.ColorStateList getIconTint() {
        return this.f2624;
    }

    public android.graphics.PorterDuff.Mode getIconTintMode() {
        return this.f2629;
    }

    public android.content.res.ColorStateList getRippleColor() {
        if (m2951()) {
            return this.f2634.m5507();
        }
        return null;
    }

    public p124.C2548 getShapeAppearanceModel() {
        if (m2951()) {
            return this.f2634.m5512();
        }
        throw new java.lang.IllegalStateException("Attempted to get ShapeAppearanceModel from a MaterialButton which has an overwritten background.");
    }

    public android.content.res.ColorStateList getStrokeColor() {
        if (m2951()) {
            return this.f2634.m5495();
        }
        return null;
    }

    public int getStrokeWidth() {
        if (m2951()) {
            return this.f2634.m5502();
        }
        return 0;
    }

    @Override // androidx.appcompat.widget.AppCompatButton
    public android.content.res.ColorStateList getSupportBackgroundTintList() {
        return m2951() ? this.f2634.m5519() : super.getSupportBackgroundTintList();
    }

    @Override // androidx.appcompat.widget.AppCompatButton
    public android.graphics.PorterDuff.Mode getSupportBackgroundTintMode() {
        return m2951() ? this.f2634.m5514() : super.getSupportBackgroundTintMode();
    }

    @Override // android.widget.Checkable
    public boolean isChecked() {
        return this.f2633;
    }

    @Override // android.widget.TextView, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (m2951()) {
            p124.C2537.m9081(this, this.f2634.m5515());
        }
    }

    @Override // android.widget.TextView, android.view.View
    public int[] onCreateDrawableState(int i) {
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i + 2);
        if (m2953()) {
            android.view.View.mergeDrawableStates(iArrOnCreateDrawableState, f2621);
        }
        if (isChecked()) {
            android.view.View.mergeDrawableStates(iArrOnCreateDrawableState, f2623);
        }
        return iArrOnCreateDrawableState;
    }

    @Override // androidx.appcompat.widget.AppCompatButton, android.view.View
    public void onInitializeAccessibilityEvent(android.view.accessibility.AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(accessibilityEvent);
        accessibilityEvent.setClassName(getA11yClassName());
        accessibilityEvent.setChecked(isChecked());
    }

    @Override // androidx.appcompat.widget.AppCompatButton, android.view.View
    public void onInitializeAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setClassName(getA11yClassName());
        accessibilityNodeInfo.setCheckable(m2953());
        accessibilityNodeInfo.setChecked(isChecked());
        accessibilityNodeInfo.setClickable(isClickable());
    }

    @Override // androidx.appcompat.widget.AppCompatButton, android.widget.TextView, android.view.View
    public void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
    }

    @Override // android.widget.TextView, android.view.View
    public void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        m2952();
    }

    @Override // android.widget.TextView, android.view.View
    public void onRestoreInstanceState(android.os.Parcelable parcelable) {
        if (!(parcelable instanceof com.google.android.material.button.MaterialButton.C0594)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        com.google.android.material.button.MaterialButton.C0594 c0594 = (com.google.android.material.button.MaterialButton.C0594) parcelable;
        super.onRestoreInstanceState(c0594.m5067());
        setChecked(c0594.f2635);
    }

    @Override // android.widget.TextView, android.view.View
    public android.os.Parcelable onSaveInstanceState() {
        com.google.android.material.button.MaterialButton.C0594 c0594 = new com.google.android.material.button.MaterialButton.C0594(super.onSaveInstanceState());
        c0594.f2635 = this.f2633;
        return c0594;
    }

    @Override // androidx.appcompat.widget.AppCompatButton, android.widget.TextView
    public void onTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
        super.onTextChanged(charSequence, i, i2, i3);
        m2952();
    }

    @Override // android.view.View
    public boolean performClick() {
        toggle();
        return super.performClick();
    }

    @Override // android.view.View
    public void setBackground(android.graphics.drawable.Drawable drawable) {
        setBackgroundDrawable(drawable);
    }

    @Override // android.view.View
    public void setBackgroundColor(int i) {
        if (m2951()) {
            this.f2634.m5497(i);
        } else {
            super.setBackgroundColor(i);
        }
    }

    @Override // androidx.appcompat.widget.AppCompatButton, android.view.View
    public void setBackgroundDrawable(android.graphics.drawable.Drawable drawable) {
        if (!m2951()) {
            super.setBackgroundDrawable(drawable);
        } else if (drawable == getBackground()) {
            getBackground().setState(drawable.getState());
        } else {
            this.f2634.m5518();
            super.setBackgroundDrawable(drawable);
        }
    }

    @Override // androidx.appcompat.widget.AppCompatButton, android.view.View
    public void setBackgroundResource(int i) {
        setBackgroundDrawable(i != 0 ? p002.C0824.m4338(getContext(), i) : null);
    }

    @Override // android.view.View
    public void setBackgroundTintList(android.content.res.ColorStateList colorStateList) {
        setSupportBackgroundTintList(colorStateList);
    }

    @Override // android.view.View
    public void setBackgroundTintMode(android.graphics.PorterDuff.Mode mode) {
        setSupportBackgroundTintMode(mode);
    }

    public void setCheckable(boolean z) {
        if (m2951()) {
            this.f2634.m5498(z);
        }
    }

    @Override // android.widget.Checkable
    public void setChecked(boolean z) {
        if (m2953() && isEnabled() && this.f2633 != z) {
            this.f2633 = z;
            refreshDrawableState();
            if (this.f2627) {
                return;
            }
            this.f2627 = true;
            java.util.Iterator<com.google.android.material.button.MaterialButton.InterfaceC0596> it = this.f2628.iterator();
            while (it.hasNext()) {
                it.next().m2960(this, this.f2633);
            }
            this.f2627 = false;
        }
    }

    public void setCornerRadius(int i) {
        if (m2951()) {
            this.f2634.m5510(i);
        }
    }

    public void setCornerRadiusResource(int i) {
        if (m2951()) {
            setCornerRadius(getResources().getDimensionPixelSize(i));
        }
    }

    @Override // android.view.View
    public void setElevation(float f) {
        super.setElevation(f);
        if (m2951()) {
            this.f2634.m5515().m9096(f);
        }
    }

    public void setIcon(android.graphics.drawable.Drawable drawable) {
        if (this.f2626 != drawable) {
            this.f2626 = drawable;
            m2955(true);
        }
    }

    public void setIconGravity(int i) {
        if (this.f2625 != i) {
            this.f2625 = i;
            m2952();
        }
    }

    public void setIconPadding(int i) {
        if (this.f2631 != i) {
            this.f2631 = i;
            setCompoundDrawablePadding(i);
        }
    }

    public void setIconResource(int i) {
        setIcon(i != 0 ? p002.C0824.m4338(getContext(), i) : null);
    }

    public void setIconSize(int i) {
        if (i < 0) {
            throw new java.lang.IllegalArgumentException("iconSize cannot be less than 0");
        }
        if (this.f2632 != i) {
            this.f2632 = i;
            m2955(true);
        }
    }

    public void setIconTint(android.content.res.ColorStateList colorStateList) {
        if (this.f2624 != colorStateList) {
            this.f2624 = colorStateList;
            m2955(false);
        }
    }

    public void setIconTintMode(android.graphics.PorterDuff.Mode mode) {
        if (this.f2629 != mode) {
            this.f2629 = mode;
            m2955(false);
        }
    }

    public void setIconTintResource(int i) {
        setIconTint(p002.C0824.m4339(getContext(), i));
    }

    public void setInternalBackground(android.graphics.drawable.Drawable drawable) {
        super.setBackgroundDrawable(drawable);
    }

    public void setOnPressedChangeListenerInternal(com.google.android.material.button.MaterialButton.InterfaceC0593 interfaceC0593) {
    }

    @Override // android.view.View
    public void setPressed(boolean z) {
        super.setPressed(z);
    }

    public void setRippleColor(android.content.res.ColorStateList colorStateList) {
        if (m2951()) {
            this.f2634.m5511(colorStateList);
        }
    }

    public void setRippleColorResource(int i) {
        if (m2951()) {
            setRippleColor(p002.C0824.m4339(getContext(), i));
        }
    }

    @Override // p124.InterfaceC2539
    public void setShapeAppearanceModel(p124.C2548 c2548) {
        if (!m2951()) {
            throw new java.lang.IllegalStateException("Attempted to set ShapeAppearanceModel on a MaterialButton which has an overwritten background.");
        }
        this.f2634.m5513(c2548);
    }

    public void setShouldDrawSurfaceColorStroke(boolean z) {
        if (m2951()) {
            this.f2634.m5505(z);
        }
    }

    public void setStrokeColor(android.content.res.ColorStateList colorStateList) {
        if (m2951()) {
            this.f2634.m5508(colorStateList);
        }
    }

    public void setStrokeColorResource(int i) {
        if (m2951()) {
            setStrokeColor(p002.C0824.m4339(getContext(), i));
        }
    }

    public void setStrokeWidth(int i) {
        if (m2951()) {
            this.f2634.m5500(i);
        }
    }

    public void setStrokeWidthResource(int i) {
        if (m2951()) {
            setStrokeWidth(getResources().getDimensionPixelSize(i));
        }
    }

    @Override // androidx.appcompat.widget.AppCompatButton
    public void setSupportBackgroundTintList(android.content.res.ColorStateList colorStateList) {
        if (m2951()) {
            this.f2634.m5496(colorStateList);
        } else {
            super.setSupportBackgroundTintList(colorStateList);
        }
    }

    @Override // androidx.appcompat.widget.AppCompatButton
    public void setSupportBackgroundTintMode(android.graphics.PorterDuff.Mode mode) {
        if (m2951()) {
            this.f2634.m5494(mode);
        } else {
            super.setSupportBackgroundTintMode(mode);
        }
    }

    @Override // android.widget.Checkable
    public void toggle() {
        setChecked(!this.f2633);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final boolean m2950() {
        return p116.C2415.m8647(this) == 1;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final boolean m2951() {
        p033.C1161 c1161 = this.f2634;
        return (c1161 == null || c1161.m5520()) ? false : true;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final void m2952() {
        if (this.f2626 == null || getLayout() == null) {
            return;
        }
        int i = this.f2625;
        if (i == 1 || i == 3) {
            this.f2630 = 0;
            m2955(false);
            return;
        }
        android.text.TextPaint paint = getPaint();
        java.lang.String string = getText().toString();
        if (getTransformationMethod() != null) {
            string = getTransformationMethod().getTransformation(string, this).toString();
        }
        int iMin = java.lang.Math.min((int) paint.measureText(string), getLayout().getEllipsizedWidth());
        int intrinsicWidth = this.f2632;
        if (intrinsicWidth == 0) {
            intrinsicWidth = this.f2626.getIntrinsicWidth();
        }
        int measuredWidth = (((((getMeasuredWidth() - iMin) - p116.C2415.m8660(this)) - intrinsicWidth) - this.f2631) - p116.C2415.m8695(this)) / 2;
        if (m2950() != (this.f2625 == 4)) {
            measuredWidth = -measuredWidth;
        }
        if (this.f2630 != measuredWidth) {
            this.f2630 = measuredWidth;
            m2955(false);
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public boolean m2953() {
        p033.C1161 c1161 = this.f2634;
        return c1161 != null && c1161.m5503();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final void m2954(boolean z) {
        if (z) {
            p110.C2243.m8036(this, this.f2626, null, null, null);
        } else {
            p110.C2243.m8036(this, null, null, this.f2626, null);
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final void m2955(boolean z) {
        android.graphics.drawable.Drawable drawable = this.f2626;
        if (drawable != null) {
            android.graphics.drawable.Drawable drawableMutate = p003.C0826.m4351(drawable).mutate();
            this.f2626 = drawableMutate;
            p003.C0826.m4343(drawableMutate, this.f2624);
            android.graphics.PorterDuff.Mode mode = this.f2629;
            if (mode != null) {
                p003.C0826.m4352(this.f2626, mode);
            }
            int intrinsicWidth = this.f2632;
            if (intrinsicWidth == 0) {
                intrinsicWidth = this.f2626.getIntrinsicWidth();
            }
            int intrinsicHeight = this.f2632;
            if (intrinsicHeight == 0) {
                intrinsicHeight = this.f2626.getIntrinsicHeight();
            }
            android.graphics.drawable.Drawable drawable2 = this.f2626;
            int i = this.f2630;
            drawable2.setBounds(i, 0, intrinsicWidth + i, intrinsicHeight);
        }
        int i2 = this.f2625;
        boolean z2 = true;
        if (i2 != 1 && i2 != 2) {
            z2 = false;
        }
        if (z) {
            m2954(z2);
            return;
        }
        android.graphics.drawable.Drawable[] drawableArrM8041 = p110.C2243.m8041(this);
        android.graphics.drawable.Drawable drawable3 = drawableArrM8041[0];
        android.graphics.drawable.Drawable drawable4 = drawableArrM8041[2];
        if ((!z2 || drawable3 == this.f2626) && (z2 || drawable4 == this.f2626)) {
            return;
        }
        m2954(z2);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public MaterialButton(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        int i2 = f2622;
        super(p118.C2517.m9047(context, attributeSet, i, i2), attributeSet, i);
        this.f2628 = new java.util.LinkedHashSet<>();
        this.f2633 = false;
        this.f2627 = false;
        android.content.Context context2 = getContext();
        android.content.res.TypedArray typedArrayM7487 = p101.C2081.m7487(context2, attributeSet, p012.C0874.f3948, i, i2, new int[0]);
        this.f2631 = typedArrayM7487.getDimensionPixelSize(p012.C0874.f4118, 0);
        this.f2629 = p101.C2093.m7571(typedArrayM7487.getInt(p012.C0874.f3935, -1), android.graphics.PorterDuff.Mode.SRC_IN);
        this.f2624 = p058.C1345.m6177(getContext(), typedArrayM7487, p012.C0874.f3953);
        this.f2626 = p058.C1345.m6178(getContext(), typedArrayM7487, p012.C0874.f4028);
        this.f2625 = typedArrayM7487.getInteger(p012.C0874.f3918, 1);
        this.f2632 = typedArrayM7487.getDimensionPixelSize(p012.C0874.f3865, 0);
        p033.C1161 c1161 = new p033.C1161(this, p124.C2548.m9154(context2, attributeSet, i, i2).m9200());
        this.f2634 = c1161;
        c1161.m5501(typedArrayM7487);
        typedArrayM7487.recycle();
        setCompoundDrawablePadding(this.f2631);
        m2955(this.f2626 != null);
    }
}
