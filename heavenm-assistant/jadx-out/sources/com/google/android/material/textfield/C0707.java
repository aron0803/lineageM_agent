package com.google.android.material.textfield;

/* JADX INFO: renamed from: com.google.android.material.textfield.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0707 extends p069.AbstractC1502 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public android.animation.AnimatorSet f3099;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public android.animation.ValueAnimator f3100;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final com.google.android.material.textfield.TextInputLayout.InterfaceC0685 f3101;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final com.google.android.material.textfield.TextInputLayout.InterfaceC0687 f3102;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final android.text.TextWatcher f3103;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final android.view.View.OnFocusChangeListener f3104;

    /* JADX INFO: renamed from: com.google.android.material.textfield.Ⲩ$Խ, reason: contains not printable characters */
    public class C0708 implements android.animation.ValueAnimator.AnimatorUpdateListener {
        public C0708() {
        }

        @Override // android.animation.ValueAnimator.AnimatorUpdateListener
        public void onAnimationUpdate(android.animation.ValueAnimator valueAnimator) {
            com.google.android.material.textfield.C0707.this.f8050.setAlpha(((java.lang.Float) valueAnimator.getAnimatedValue()).floatValue());
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.textfield.Ⲩ$ᜩ, reason: contains not printable characters */
    public class C0709 implements android.animation.ValueAnimator.AnimatorUpdateListener {
        public C0709() {
        }

        @Override // android.animation.ValueAnimator.AnimatorUpdateListener
        public void onAnimationUpdate(android.animation.ValueAnimator valueAnimator) {
            float fFloatValue = ((java.lang.Float) valueAnimator.getAnimatedValue()).floatValue();
            com.google.android.material.textfield.C0707.this.f8050.setScaleX(fFloatValue);
            com.google.android.material.textfield.C0707.this.f8050.setScaleY(fFloatValue);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.textfield.Ⲩ$ᡋ, reason: contains not printable characters */
    public class ViewOnFocusChangeListenerC0710 implements android.view.View.OnFocusChangeListener {
        public ViewOnFocusChangeListenerC0710() {
        }

        @Override // android.view.View.OnFocusChangeListener
        public void onFocusChange(android.view.View view, boolean z) {
            com.google.android.material.textfield.C0707.this.m3539(!android.text.TextUtils.isEmpty(((android.widget.EditText) view).getText()) && z);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.textfield.Ⲩ$ⰼ, reason: contains not printable characters */
    public class C0711 implements com.google.android.material.textfield.TextInputLayout.InterfaceC0685 {
        public C0711() {
        }

        @Override // com.google.android.material.textfield.TextInputLayout.InterfaceC0685
        /* JADX INFO: renamed from: Ⲩ */
        public void mo3497(com.google.android.material.textfield.TextInputLayout textInputLayout) {
            android.widget.EditText editText = textInputLayout.getEditText();
            textInputLayout.setEndIconVisible(editText.hasFocus() && com.google.android.material.textfield.C0707.m3537(editText.getText()));
            textInputLayout.setEndIconCheckable(false);
            editText.setOnFocusChangeListener(com.google.android.material.textfield.C0707.this.f3104);
            editText.removeTextChangedListener(com.google.android.material.textfield.C0707.this.f3103);
            editText.addTextChangedListener(com.google.android.material.textfield.C0707.this.f3103);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.textfield.Ⲩ$ⱍ, reason: contains not printable characters */
    public class C0712 extends android.animation.AnimatorListenerAdapter {
        public C0712() {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(android.animation.Animator animator) {
            com.google.android.material.textfield.C0707.this.f8051.setEndIconVisible(true);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.textfield.Ⲩ$Ⲩ, reason: contains not printable characters */
    public class C0713 implements android.text.TextWatcher {
        public C0713() {
        }

        @Override // android.text.TextWatcher
        public void afterTextChanged(android.text.Editable editable) {
            if (com.google.android.material.textfield.C0707.this.f8051.getSuffixText() != null) {
                return;
            }
            com.google.android.material.textfield.C0707.this.m3539(com.google.android.material.textfield.C0707.m3537(editable));
        }

        @Override // android.text.TextWatcher
        public void beforeTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.textfield.Ⲩ$㫗, reason: contains not printable characters */
    public class C0714 extends android.animation.AnimatorListenerAdapter {
        public C0714() {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            com.google.android.material.textfield.C0707.this.f8051.setEndIconVisible(false);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.textfield.Ⲩ$㷘, reason: contains not printable characters */
    public class C0715 implements com.google.android.material.textfield.TextInputLayout.InterfaceC0687 {
        public C0715() {
        }

        @Override // com.google.android.material.textfield.TextInputLayout.InterfaceC0687
        /* JADX INFO: renamed from: Ⲩ */
        public void mo3498(com.google.android.material.textfield.TextInputLayout textInputLayout, int i) {
            android.widget.EditText editText = textInputLayout.getEditText();
            if (editText == null || i != 2) {
                return;
            }
            editText.removeTextChangedListener(com.google.android.material.textfield.C0707.this.f3103);
            if (editText.getOnFocusChangeListener() == com.google.android.material.textfield.C0707.this.f3104) {
                editText.setOnFocusChangeListener(null);
            }
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.textfield.Ⲩ$䊌, reason: contains not printable characters */
    public class ViewOnClickListenerC0716 implements android.view.View.OnClickListener {
        public ViewOnClickListenerC0716() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(android.view.View view) {
            android.text.Editable text = com.google.android.material.textfield.C0707.this.f8051.getEditText().getText();
            if (text != null) {
                text.clear();
            }
        }
    }

    public C0707(com.google.android.material.textfield.TextInputLayout textInputLayout) {
        super(textInputLayout);
        this.f3103 = new com.google.android.material.textfield.C0707.C0713();
        this.f3104 = new com.google.android.material.textfield.C0707.ViewOnFocusChangeListenerC0710();
        this.f3101 = new com.google.android.material.textfield.C0707.C0711();
        this.f3102 = new com.google.android.material.textfield.C0707.C0715();
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static boolean m3537(android.text.Editable editable) {
        return editable.length() > 0;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final void m3539(boolean z) {
        boolean z2 = this.f8051.m3453() == z;
        if (z) {
            this.f3100.cancel();
            this.f3099.start();
            if (z2) {
                this.f3099.end();
                return;
            }
            return;
        }
        this.f3099.cancel();
        this.f3100.start();
        if (z2) {
            this.f3100.end();
        }
    }

    @Override // p069.AbstractC1502
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void mo3540(boolean z) {
        if (this.f8051.getSuffixText() == null) {
            return;
        }
        m3539(z);
    }

    @Override // p069.AbstractC1502
    /* JADX INFO: renamed from: Ⲩ */
    public void mo3523() {
        this.f8051.setEndIconDrawable(p002.C0824.m4338(this.f8049, p012.C0877.f4219));
        com.google.android.material.textfield.TextInputLayout textInputLayout = this.f8051;
        textInputLayout.setEndIconContentDescription(textInputLayout.getResources().getText(p012.C0868.f3790));
        this.f8051.setEndIconOnClickListener(new com.google.android.material.textfield.C0707.ViewOnClickListenerC0716());
        this.f8051.m3493(this.f3101);
        this.f8051.m3459(this.f3102);
        m3543();
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final android.animation.ValueAnimator m3541() {
        android.animation.ValueAnimator valueAnimatorOfFloat = android.animation.ValueAnimator.ofFloat(0.8f, 1.0f);
        valueAnimatorOfFloat.setInterpolator(p018.C0991.f4550);
        valueAnimatorOfFloat.setDuration(150L);
        valueAnimatorOfFloat.addUpdateListener(new com.google.android.material.textfield.C0707.C0709());
        return valueAnimatorOfFloat;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final android.animation.ValueAnimator m3542(float... fArr) {
        android.animation.ValueAnimator valueAnimatorOfFloat = android.animation.ValueAnimator.ofFloat(fArr);
        valueAnimatorOfFloat.setInterpolator(p018.C0991.f4549);
        valueAnimatorOfFloat.setDuration(100L);
        valueAnimatorOfFloat.addUpdateListener(new com.google.android.material.textfield.C0707.C0708());
        return valueAnimatorOfFloat;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final void m3543() {
        android.animation.ValueAnimator valueAnimatorM3541 = m3541();
        android.animation.ValueAnimator valueAnimatorM3542 = m3542(0.0f, 1.0f);
        android.animation.AnimatorSet animatorSet = new android.animation.AnimatorSet();
        this.f3099 = animatorSet;
        animatorSet.playTogether(valueAnimatorM3541, valueAnimatorM3542);
        this.f3099.addListener(new com.google.android.material.textfield.C0707.C0712());
        android.animation.ValueAnimator valueAnimatorM3543 = m3542(1.0f, 0.0f);
        this.f3100 = valueAnimatorM3543;
        valueAnimatorM3543.addListener(new com.google.android.material.textfield.C0707.C0714());
    }
}
