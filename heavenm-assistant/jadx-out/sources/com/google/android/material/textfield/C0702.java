package com.google.android.material.textfield;

/* JADX INFO: renamed from: com.google.android.material.textfield.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0702 extends p069.AbstractC1502 {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final com.google.android.material.textfield.TextInputLayout.InterfaceC0687 f3092;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final android.text.TextWatcher f3093;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final com.google.android.material.textfield.TextInputLayout.InterfaceC0685 f3094;

    /* JADX INFO: renamed from: com.google.android.material.textfield.ⰼ$ᡋ, reason: contains not printable characters */
    public class C0703 implements com.google.android.material.textfield.TextInputLayout.InterfaceC0685 {
        public C0703() {
        }

        @Override // com.google.android.material.textfield.TextInputLayout.InterfaceC0685
        /* JADX INFO: renamed from: Ⲩ */
        public void mo3497(com.google.android.material.textfield.TextInputLayout textInputLayout) {
            android.widget.EditText editText = textInputLayout.getEditText();
            textInputLayout.setEndIconVisible(true);
            textInputLayout.setEndIconCheckable(true);
            com.google.android.material.textfield.C0702 c0702 = com.google.android.material.textfield.C0702.this;
            c0702.f8050.setChecked(!c0702.m3533());
            editText.removeTextChangedListener(com.google.android.material.textfield.C0702.this.f3093);
            editText.addTextChangedListener(com.google.android.material.textfield.C0702.this.f3093);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.textfield.ⰼ$ⰼ, reason: contains not printable characters */
    public class C0704 implements com.google.android.material.textfield.TextInputLayout.InterfaceC0687 {
        public C0704() {
        }

        @Override // com.google.android.material.textfield.TextInputLayout.InterfaceC0687
        /* JADX INFO: renamed from: Ⲩ */
        public void mo3498(com.google.android.material.textfield.TextInputLayout textInputLayout, int i) {
            android.widget.EditText editText = textInputLayout.getEditText();
            if (editText == null || i != 1) {
                return;
            }
            editText.setTransformationMethod(android.text.method.PasswordTransformationMethod.getInstance());
            editText.removeTextChangedListener(com.google.android.material.textfield.C0702.this.f3093);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.textfield.ⰼ$Ⲩ, reason: contains not printable characters */
    public class C0705 implements android.text.TextWatcher {
        public C0705() {
        }

        @Override // android.text.TextWatcher
        public void afterTextChanged(android.text.Editable editable) {
        }

        @Override // android.text.TextWatcher
        public void beforeTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
            com.google.android.material.textfield.C0702 c0702 = com.google.android.material.textfield.C0702.this;
            c0702.f8050.setChecked(!c0702.m3533());
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.textfield.ⰼ$㷘, reason: contains not printable characters */
    public class ViewOnClickListenerC0706 implements android.view.View.OnClickListener {
        public ViewOnClickListenerC0706() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(android.view.View view) {
            android.widget.EditText editText = com.google.android.material.textfield.C0702.this.f8051.getEditText();
            if (editText == null) {
                return;
            }
            int selectionEnd = editText.getSelectionEnd();
            if (com.google.android.material.textfield.C0702.this.m3533()) {
                editText.setTransformationMethod(null);
            } else {
                editText.setTransformationMethod(android.text.method.PasswordTransformationMethod.getInstance());
            }
            if (selectionEnd >= 0) {
                editText.setSelection(selectionEnd);
            }
        }
    }

    public C0702(com.google.android.material.textfield.TextInputLayout textInputLayout) {
        super(textInputLayout);
        this.f3093 = new com.google.android.material.textfield.C0702.C0705();
        this.f3094 = new com.google.android.material.textfield.C0702.C0703();
        this.f3092 = new com.google.android.material.textfield.C0702.C0704();
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static boolean m3530(android.widget.EditText editText) {
        if (editText != null) {
            return editText.getInputType() == 16 || editText.getInputType() == 128 || editText.getInputType() == 144 || editText.getInputType() == 224;
        }
        return false;
    }

    @Override // p069.AbstractC1502
    /* JADX INFO: renamed from: Ⲩ */
    public void mo3523() {
        this.f8051.setEndIconDrawable(p002.C0824.m4338(this.f8049, p012.C0877.f4220));
        com.google.android.material.textfield.TextInputLayout textInputLayout = this.f8051;
        textInputLayout.setEndIconContentDescription(textInputLayout.getResources().getText(p012.C0868.f3781));
        this.f8051.setEndIconOnClickListener(new com.google.android.material.textfield.C0702.ViewOnClickListenerC0706());
        this.f8051.m3493(this.f3094);
        this.f8051.m3459(this.f3092);
        android.widget.EditText editText = this.f8051.getEditText();
        if (m3530(editText)) {
            editText.setTransformationMethod(android.text.method.PasswordTransformationMethod.getInstance());
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final boolean m3533() {
        android.widget.EditText editText = this.f8051.getEditText();
        return editText != null && (editText.getTransformationMethod() instanceof android.text.method.PasswordTransformationMethod);
    }
}
