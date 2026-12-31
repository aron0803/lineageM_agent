package com.google.android.material.textfield;

/* JADX INFO: loaded from: classes.dex */
public class TextInputEditText extends p141.C2682 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean f2972;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final android.graphics.Rect f2973;

    public TextInputEditText(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, p012.C0869.f3817);
    }

    private java.lang.CharSequence getHintFromLayout() {
        com.google.android.material.textfield.TextInputLayout textInputLayout = getTextInputLayout();
        if (textInputLayout != null) {
            return textInputLayout.getHint();
        }
        return null;
    }

    private com.google.android.material.textfield.TextInputLayout getTextInputLayout() {
        for (android.view.ViewParent parent = getParent(); parent instanceof android.view.View; parent = parent.getParent()) {
            if (parent instanceof com.google.android.material.textfield.TextInputLayout) {
                return (com.google.android.material.textfield.TextInputLayout) parent;
            }
        }
        return null;
    }

    @Override // android.widget.TextView, android.view.View
    public void getFocusedRect(android.graphics.Rect rect) {
        super.getFocusedRect(rect);
        com.google.android.material.textfield.TextInputLayout textInputLayout = getTextInputLayout();
        if (textInputLayout == null || !this.f2972 || rect == null) {
            return;
        }
        textInputLayout.getFocusedRect(this.f2973);
        rect.bottom = this.f2973.bottom;
    }

    @Override // android.view.View
    public boolean getGlobalVisibleRect(android.graphics.Rect rect, android.graphics.Point point) {
        boolean globalVisibleRect = super.getGlobalVisibleRect(rect, point);
        com.google.android.material.textfield.TextInputLayout textInputLayout = getTextInputLayout();
        if (textInputLayout != null && this.f2972 && rect != null) {
            textInputLayout.getGlobalVisibleRect(this.f2973, point);
            rect.bottom = this.f2973.bottom;
        }
        return globalVisibleRect;
    }

    @Override // android.widget.TextView
    public java.lang.CharSequence getHint() {
        com.google.android.material.textfield.TextInputLayout textInputLayout = getTextInputLayout();
        return (textInputLayout == null || !textInputLayout.m3458()) ? super.getHint() : textInputLayout.getHint();
    }

    @Override // android.widget.TextView, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        com.google.android.material.textfield.TextInputLayout textInputLayout = getTextInputLayout();
        if (textInputLayout != null && textInputLayout.m3458() && super.getHint() == null && p101.C2098.m7572()) {
            setHint("");
        }
    }

    @Override // p141.C2682, android.widget.TextView, android.view.View
    public android.view.inputmethod.InputConnection onCreateInputConnection(android.view.inputmethod.EditorInfo editorInfo) {
        android.view.inputmethod.InputConnection inputConnectionOnCreateInputConnection = super.onCreateInputConnection(editorInfo);
        if (inputConnectionOnCreateInputConnection != null && editorInfo.hintText == null) {
            editorInfo.hintText = getHintFromLayout();
        }
        return inputConnectionOnCreateInputConnection;
    }

    @Override // android.view.View
    public void onInitializeAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        getTextInputLayout();
    }

    @Override // android.view.View
    public boolean requestRectangleOnScreen(android.graphics.Rect rect) {
        boolean zRequestRectangleOnScreen = super.requestRectangleOnScreen(rect);
        com.google.android.material.textfield.TextInputLayout textInputLayout = getTextInputLayout();
        if (textInputLayout != null && this.f2972) {
            this.f2973.set(0, textInputLayout.getHeight() - getResources().getDimensionPixelOffset(p012.C0875.f4190), textInputLayout.getWidth(), textInputLayout.getHeight());
            textInputLayout.requestRectangleOnScreen(this.f2973, true);
        }
        return zRequestRectangleOnScreen;
    }

    public void setTextInputLayoutFocusedRectEnabled(boolean z) {
        this.f2972 = z;
    }

    public TextInputEditText(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(p118.C2517.m9047(context, attributeSet, i, 0), attributeSet, i);
        this.f2973 = new android.graphics.Rect();
        android.content.res.TypedArray typedArrayM7487 = p101.C2081.m7487(context, attributeSet, p012.C0874.f4138, i, p012.C0876.f4207, new int[0]);
        setTextInputLayoutFocusedRectEnabled(typedArrayM7487.getBoolean(p012.C0874.f3904, false));
        typedArrayM7487.recycle();
    }
}
