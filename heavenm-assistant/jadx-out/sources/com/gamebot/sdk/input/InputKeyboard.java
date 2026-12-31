package com.gamebot.sdk.input;

/* JADX INFO: loaded from: classes.dex */
public class InputKeyboard extends android.inputmethodservice.InputMethodService {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.inputmethodservice.KeyboardView f2189;

    @Override // android.inputmethodservice.InputMethodService, android.app.Service
    public void onCreate() {
        super.onCreate();
        p086.C1745.m7115(this);
    }

    @Override // android.inputmethodservice.InputMethodService
    public android.view.View onCreateInputView() {
        return this.f2189;
    }

    @Override // android.inputmethodservice.InputMethodService, android.inputmethodservice.AbstractInputMethodService, android.app.Service
    public void onDestroy() {
        super.onDestroy();
        p086.C1745.m7116();
    }
}
