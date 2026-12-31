package com.google.android.material.textfield;

/* JADX INFO: renamed from: com.google.android.material.textfield.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0690 extends p069.AbstractC1502 {

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public static final boolean f3065 = true;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    @android.annotation.SuppressLint({"ClickableViewAccessibility"})
    public final com.google.android.material.textfield.TextInputLayout.InterfaceC0687 f3066;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public android.animation.ValueAnimator f3067;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public android.animation.ValueAnimator f3068;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean f3069;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public android.view.accessibility.AccessibilityManager f3070;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final com.google.android.material.textfield.TextInputLayout.C0689 f3071;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final com.google.android.material.textfield.TextInputLayout.InterfaceC0685 f3072;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public long f3073;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final android.text.TextWatcher f3074;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public android.graphics.drawable.StateListDrawable f3075;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean f3076;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public p124.C2544 f3077;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final android.view.View.OnFocusChangeListener f3078;

    /* JADX INFO: renamed from: com.google.android.material.textfield.ᡋ$Խ, reason: contains not printable characters */
    public class ViewOnTouchListenerC0691 implements android.view.View.OnTouchListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.widget.AutoCompleteTextView f3079;

        public ViewOnTouchListenerC0691(android.widget.AutoCompleteTextView autoCompleteTextView) {
            this.f3079 = autoCompleteTextView;
        }

        @Override // android.view.View.OnTouchListener
        public boolean onTouch(android.view.View view, android.view.MotionEvent motionEvent) {
            if (motionEvent.getAction() == 1) {
                if (com.google.android.material.textfield.C0690.this.m3528()) {
                    com.google.android.material.textfield.C0690.this.f3069 = false;
                }
                com.google.android.material.textfield.C0690.this.m3526(this.f3079);
            }
            return false;
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.textfield.ᡋ$ᜩ, reason: contains not printable characters */
    public class C0692 implements android.widget.AutoCompleteTextView.OnDismissListener {
        public C0692() {
        }

        @Override // android.widget.AutoCompleteTextView.OnDismissListener
        public void onDismiss() {
            com.google.android.material.textfield.C0690.this.f3069 = true;
            com.google.android.material.textfield.C0690.this.f3073 = java.lang.System.currentTimeMillis();
            com.google.android.material.textfield.C0690.this.m3518(false);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.textfield.ᡋ$ᡋ, reason: contains not printable characters */
    public class C0693 implements android.animation.ValueAnimator.AnimatorUpdateListener {
        public C0693() {
        }

        @Override // android.animation.ValueAnimator.AnimatorUpdateListener
        public void onAnimationUpdate(android.animation.ValueAnimator valueAnimator) {
            com.google.android.material.textfield.C0690.this.f8050.setAlpha(((java.lang.Float) valueAnimator.getAnimatedValue()).floatValue());
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.textfield.ᡋ$ⰼ, reason: contains not printable characters */
    public class ViewOnFocusChangeListenerC0694 implements android.view.View.OnFocusChangeListener {
        public ViewOnFocusChangeListenerC0694() {
        }

        @Override // android.view.View.OnFocusChangeListener
        public void onFocusChange(android.view.View view, boolean z) {
            com.google.android.material.textfield.C0690.this.f8051.setEndIconActivated(z);
            if (z) {
                return;
            }
            com.google.android.material.textfield.C0690.this.m3518(false);
            com.google.android.material.textfield.C0690.this.f3069 = false;
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.textfield.ᡋ$ⱍ, reason: contains not printable characters */
    public class C0695 implements com.google.android.material.textfield.TextInputLayout.InterfaceC0687 {
        public C0695() {
        }

        @Override // com.google.android.material.textfield.TextInputLayout.InterfaceC0687
        /* JADX INFO: renamed from: Ⲩ */
        public void mo3498(com.google.android.material.textfield.TextInputLayout textInputLayout, int i) {
            android.widget.AutoCompleteTextView autoCompleteTextView = (android.widget.AutoCompleteTextView) textInputLayout.getEditText();
            if (autoCompleteTextView == null || i != 3) {
                return;
            }
            autoCompleteTextView.removeTextChangedListener(com.google.android.material.textfield.C0690.this.f3074);
            if (autoCompleteTextView.getOnFocusChangeListener() == com.google.android.material.textfield.C0690.this.f3078) {
                autoCompleteTextView.setOnFocusChangeListener(null);
            }
            autoCompleteTextView.setOnTouchListener(null);
            if (com.google.android.material.textfield.C0690.f3065) {
                autoCompleteTextView.setOnDismissListener(null);
            }
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.textfield.ᡋ$Ⲩ, reason: contains not printable characters */
    public class C0696 implements android.text.TextWatcher {

        /* JADX INFO: renamed from: com.google.android.material.textfield.ᡋ$Ⲩ$Ⲩ, reason: contains not printable characters */
        public class RunnableC0697 implements java.lang.Runnable {

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public final /* synthetic */ android.widget.AutoCompleteTextView f3086;

            public RunnableC0697(android.widget.AutoCompleteTextView autoCompleteTextView) {
                this.f3086 = autoCompleteTextView;
            }

            @Override // java.lang.Runnable
            public void run() {
                boolean zIsPopupShowing = this.f3086.isPopupShowing();
                com.google.android.material.textfield.C0690.this.m3518(zIsPopupShowing);
                com.google.android.material.textfield.C0690.this.f3069 = zIsPopupShowing;
            }
        }

        public C0696() {
        }

        @Override // android.text.TextWatcher
        public void afterTextChanged(android.text.Editable editable) {
            com.google.android.material.textfield.C0690 c0690 = com.google.android.material.textfield.C0690.this;
            android.widget.AutoCompleteTextView autoCompleteTextViewM3519 = c0690.m3519(c0690.f8051.getEditText());
            autoCompleteTextViewM3519.post(new com.google.android.material.textfield.C0690.C0696.RunnableC0697(autoCompleteTextViewM3519));
        }

        @Override // android.text.TextWatcher
        public void beforeTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.textfield.ᡋ$㫗, reason: contains not printable characters */
    public class ViewOnClickListenerC0698 implements android.view.View.OnClickListener {
        public ViewOnClickListenerC0698() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(android.view.View view) {
            com.google.android.material.textfield.C0690.this.m3526((android.widget.AutoCompleteTextView) com.google.android.material.textfield.C0690.this.f8051.getEditText());
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.textfield.ᡋ$㷘, reason: contains not printable characters */
    public class C0699 extends com.google.android.material.textfield.TextInputLayout.C0689 {
        public C0699(com.google.android.material.textfield.TextInputLayout textInputLayout) {
            super(textInputLayout);
        }

        @Override // p116.C2459
        /* JADX INFO: renamed from: Խ */
        public void mo2205(android.view.View view, android.view.accessibility.AccessibilityEvent accessibilityEvent) {
            super.mo2205(view, accessibilityEvent);
            com.google.android.material.textfield.C0690 c0690 = com.google.android.material.textfield.C0690.this;
            android.widget.AutoCompleteTextView autoCompleteTextViewM3519 = c0690.m3519(c0690.f8051.getEditText());
            if (accessibilityEvent.getEventType() == 1 && com.google.android.material.textfield.C0690.this.f3070.isTouchExplorationEnabled()) {
                com.google.android.material.textfield.C0690.this.m3526(autoCompleteTextViewM3519);
            }
        }

        @Override // com.google.android.material.textfield.TextInputLayout.C0689, p116.C2459
        /* JADX INFO: renamed from: 㫗 */
        public void mo829(android.view.View view, p098.C2044 c2044) {
            super.mo829(view, c2044);
            if (com.google.android.material.textfield.C0690.this.f8051.getEditText().getKeyListener() == null) {
                c2044.m7391(android.widget.Spinner.class.getName());
            }
            if (c2044.m7375()) {
                c2044.m7413(null);
            }
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.textfield.ᡋ$䅮, reason: contains not printable characters */
    public class C0700 extends android.animation.AnimatorListenerAdapter {
        public C0700() {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            com.google.android.material.textfield.C0690 c0690 = com.google.android.material.textfield.C0690.this;
            c0690.f8050.setChecked(c0690.f3076);
            com.google.android.material.textfield.C0690.this.f3067.start();
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.textfield.ᡋ$䊌, reason: contains not printable characters */
    public class C0701 implements com.google.android.material.textfield.TextInputLayout.InterfaceC0685 {
        public C0701() {
        }

        @Override // com.google.android.material.textfield.TextInputLayout.InterfaceC0685
        /* JADX INFO: renamed from: Ⲩ */
        public void mo3497(com.google.android.material.textfield.TextInputLayout textInputLayout) {
            android.widget.AutoCompleteTextView autoCompleteTextViewM3519 = com.google.android.material.textfield.C0690.this.m3519(textInputLayout.getEditText());
            com.google.android.material.textfield.C0690.this.m3524(autoCompleteTextViewM3519);
            com.google.android.material.textfield.C0690.this.m3525(autoCompleteTextViewM3519);
            com.google.android.material.textfield.C0690.this.m3529(autoCompleteTextViewM3519);
            autoCompleteTextViewM3519.setThreshold(0);
            autoCompleteTextViewM3519.removeTextChangedListener(com.google.android.material.textfield.C0690.this.f3074);
            autoCompleteTextViewM3519.addTextChangedListener(com.google.android.material.textfield.C0690.this.f3074);
            textInputLayout.setEndIconCheckable(true);
            textInputLayout.setErrorIconDrawable((android.graphics.drawable.Drawable) null);
            textInputLayout.setTextInputAccessibilityDelegate(com.google.android.material.textfield.C0690.this.f3071);
            textInputLayout.setEndIconVisible(true);
        }
    }

    public C0690(com.google.android.material.textfield.TextInputLayout textInputLayout) {
        super(textInputLayout);
        this.f3074 = new com.google.android.material.textfield.C0690.C0696();
        this.f3078 = new com.google.android.material.textfield.C0690.ViewOnFocusChangeListenerC0694();
        this.f3071 = new com.google.android.material.textfield.C0690.C0699(this.f8051);
        this.f3072 = new com.google.android.material.textfield.C0690.C0701();
        this.f3066 = new com.google.android.material.textfield.C0690.C0695();
        this.f3069 = false;
        this.f3076 = false;
        this.f3073 = Long.MAX_VALUE;
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    private void m3514() {
        this.f3067 = m3517(67, 0.0f, 1.0f);
        android.animation.ValueAnimator valueAnimatorM3517 = m3517(50, 1.0f, 0.0f);
        this.f3068 = valueAnimatorM3517;
        valueAnimatorM3517.addListener(new com.google.android.material.textfield.C0690.C0700());
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final p124.C2544 m3516(float f, float f2, float f3, int i) {
        p124.C2548 c2548M9200 = p124.C2548.m9150().m9184(f).m9194(f).m9187(f2).m9191(f2).m9200();
        p124.C2544 c2544M9091 = p124.C2544.m9091(this.f8049, f3);
        c2544M9091.setShapeAppearanceModel(c2548M9200);
        c2544M9091.m9118(0, i, 0, i);
        return c2544M9091;
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final android.animation.ValueAnimator m3517(int i, float... fArr) {
        android.animation.ValueAnimator valueAnimatorOfFloat = android.animation.ValueAnimator.ofFloat(fArr);
        valueAnimatorOfFloat.setInterpolator(p018.C0991.f4549);
        valueAnimatorOfFloat.setDuration(i);
        valueAnimatorOfFloat.addUpdateListener(new com.google.android.material.textfield.C0690.C0693());
        return valueAnimatorOfFloat;
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public final void m3518(boolean z) {
        if (this.f3076 != z) {
            this.f3076 = z;
            this.f3067.cancel();
            this.f3068.start();
        }
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public final android.widget.AutoCompleteTextView m3519(android.widget.EditText editText) {
        if (editText instanceof android.widget.AutoCompleteTextView) {
            return (android.widget.AutoCompleteTextView) editText;
        }
        throw new java.lang.RuntimeException("EditText needs to be an AutoCompleteTextView if an Exposed Dropdown Menu is being used.");
    }

    @Override // p069.AbstractC1502
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean mo3520(int i) {
        return i != 0;
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public final void m3521(android.widget.AutoCompleteTextView autoCompleteTextView, int i, int[][] iArr, p124.C2544 c2544) {
        int boxBackgroundColor = this.f8051.getBoxBackgroundColor();
        int[] iArr2 = {p100.C2077.m7472(i, boxBackgroundColor, 0.1f), boxBackgroundColor};
        if (f3065) {
            p116.C2415.m8717(autoCompleteTextView, new android.graphics.drawable.RippleDrawable(new android.content.res.ColorStateList(iArr, iArr2), c2544, c2544));
            return;
        }
        p124.C2544 c2545 = new p124.C2544(c2544.m9103());
        c2545.m9113(new android.content.res.ColorStateList(iArr, iArr2));
        android.graphics.drawable.LayerDrawable layerDrawable = new android.graphics.drawable.LayerDrawable(new android.graphics.drawable.Drawable[]{c2544, c2545});
        int iM8695 = p116.C2415.m8695(autoCompleteTextView);
        int paddingTop = autoCompleteTextView.getPaddingTop();
        int iM8660 = p116.C2415.m8660(autoCompleteTextView);
        int paddingBottom = autoCompleteTextView.getPaddingBottom();
        p116.C2415.m8717(autoCompleteTextView, layerDrawable);
        p116.C2415.m8697(autoCompleteTextView, iM8695, paddingTop, iM8660, paddingBottom);
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public final void m3522(android.widget.AutoCompleteTextView autoCompleteTextView, int i, int[][] iArr, p124.C2544 c2544) {
        android.graphics.drawable.LayerDrawable layerDrawable;
        int iM7471 = p100.C2077.m7471(autoCompleteTextView, p012.C0869.f3814);
        p124.C2544 c2545 = new p124.C2544(c2544.m9103());
        int iM7472 = p100.C2077.m7472(i, iM7471, 0.1f);
        c2545.m9113(new android.content.res.ColorStateList(iArr, new int[]{iM7472, 0}));
        if (f3065) {
            c2545.setTint(iM7471);
            android.content.res.ColorStateList colorStateList = new android.content.res.ColorStateList(iArr, new int[]{iM7472, iM7471});
            p124.C2544 c2546 = new p124.C2544(c2544.m9103());
            c2546.setTint(-1);
            layerDrawable = new android.graphics.drawable.LayerDrawable(new android.graphics.drawable.Drawable[]{new android.graphics.drawable.RippleDrawable(colorStateList, c2545, c2546), c2544});
        } else {
            layerDrawable = new android.graphics.drawable.LayerDrawable(new android.graphics.drawable.Drawable[]{c2545, c2544});
        }
        p116.C2415.m8717(autoCompleteTextView, layerDrawable);
    }

    @Override // p069.AbstractC1502
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void mo3523() {
        float dimensionPixelOffset = this.f8049.getResources().getDimensionPixelOffset(p012.C0875.f4172);
        float dimensionPixelOffset2 = this.f8049.getResources().getDimensionPixelOffset(p012.C0875.f4181);
        int dimensionPixelOffset3 = this.f8049.getResources().getDimensionPixelOffset(p012.C0875.f4184);
        p124.C2544 c2544M3516 = m3516(dimensionPixelOffset, dimensionPixelOffset, dimensionPixelOffset2, dimensionPixelOffset3);
        p124.C2544 c2544M3517 = m3516(0.0f, dimensionPixelOffset, dimensionPixelOffset2, dimensionPixelOffset3);
        this.f3077 = c2544M3516;
        android.graphics.drawable.StateListDrawable stateListDrawable = new android.graphics.drawable.StateListDrawable();
        this.f3075 = stateListDrawable;
        stateListDrawable.addState(new int[]{android.R.attr.state_above_anchor}, c2544M3516);
        this.f3075.addState(new int[0], c2544M3517);
        this.f8051.setEndIconDrawable(p002.C0824.m4338(this.f8049, f3065 ? p012.C0877.f4222 : p012.C0877.f4223));
        com.google.android.material.textfield.TextInputLayout textInputLayout = this.f8051;
        textInputLayout.setEndIconContentDescription(textInputLayout.getResources().getText(p012.C0868.f3786));
        this.f8051.setEndIconOnClickListener(new com.google.android.material.textfield.C0690.ViewOnClickListenerC0698());
        this.f8051.m3493(this.f3072);
        this.f8051.m3459(this.f3066);
        m3514();
        p116.C2415.m8654(this.f8050, 2);
        this.f3070 = (android.view.accessibility.AccessibilityManager) this.f8049.getSystemService("accessibility");
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public final void m3524(android.widget.AutoCompleteTextView autoCompleteTextView) {
        if (f3065) {
            int boxBackgroundMode = this.f8051.getBoxBackgroundMode();
            if (boxBackgroundMode == 2) {
                autoCompleteTextView.setDropDownBackgroundDrawable(this.f3077);
            } else if (boxBackgroundMode == 1) {
                autoCompleteTextView.setDropDownBackgroundDrawable(this.f3075);
            }
        }
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public final void m3525(android.widget.AutoCompleteTextView autoCompleteTextView) {
        if (autoCompleteTextView.getKeyListener() != null) {
            return;
        }
        int boxBackgroundMode = this.f8051.getBoxBackgroundMode();
        p124.C2544 boxBackground = this.f8051.getBoxBackground();
        int iM7471 = p100.C2077.m7471(autoCompleteTextView, p012.C0869.f3812);
        int[][] iArr = {new int[]{android.R.attr.state_pressed}, new int[0]};
        if (boxBackgroundMode == 2) {
            m3522(autoCompleteTextView, iM7471, iArr, boxBackground);
        } else if (boxBackgroundMode == 1) {
            m3521(autoCompleteTextView, iM7471, iArr, boxBackground);
        }
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public final void m3526(android.widget.AutoCompleteTextView autoCompleteTextView) {
        if (autoCompleteTextView == null) {
            return;
        }
        if (m3528()) {
            this.f3069 = false;
        }
        if (this.f3069) {
            this.f3069 = false;
            return;
        }
        if (f3065) {
            m3518(!this.f3076);
        } else {
            this.f3076 = !this.f3076;
            this.f8050.toggle();
        }
        if (!this.f3076) {
            autoCompleteTextView.dismissDropDown();
        } else {
            autoCompleteTextView.requestFocus();
            autoCompleteTextView.showDropDown();
        }
    }

    @Override // p069.AbstractC1502
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean mo3527() {
        return true;
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public final boolean m3528() {
        long jCurrentTimeMillis = java.lang.System.currentTimeMillis() - this.f3073;
        return jCurrentTimeMillis < 0 || jCurrentTimeMillis > 300;
    }

    @android.annotation.SuppressLint({"ClickableViewAccessibility"})
    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public final void m3529(android.widget.AutoCompleteTextView autoCompleteTextView) {
        autoCompleteTextView.setOnTouchListener(new com.google.android.material.textfield.C0690.ViewOnTouchListenerC0691(autoCompleteTextView));
        autoCompleteTextView.setOnFocusChangeListener(this.f3078);
        if (f3065) {
            autoCompleteTextView.setOnDismissListener(new com.google.android.material.textfield.C0690.C0692());
        }
    }
}
