package p141;

/* JADX INFO: renamed from: 䆛.ᯤ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2688 extends android.widget.TextView implements p110.InterfaceC2230 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p141.C2733 f11575;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p141.C2724 f11576;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean f11577;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public java.util.concurrent.Future<p093.C1997> f11578;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p141.C2670 f11579;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public p141.C2730 f11580;

    public C2688(android.content.Context context) {
        this(context, null);
    }

    private p141.C2730 getEmojiTextViewHelper() {
        if (this.f11580 == null) {
            this.f11580 = new p141.C2730(this);
        }
        return this.f11580;
    }

    @Override // android.widget.TextView, android.view.View
    public void drawableStateChanged() {
        super.drawableStateChanged();
        p141.C2733 c2733 = this.f11575;
        if (c2733 != null) {
            c2733.m9741();
        }
        p141.C2724 c2724 = this.f11576;
        if (c2724 != null) {
            c2724.m9703();
        }
    }

    @Override // android.widget.TextView
    public int getAutoSizeMaxTextSize() {
        if (p110.InterfaceC2230.f10447) {
            return super.getAutoSizeMaxTextSize();
        }
        p141.C2724 c2724 = this.f11576;
        if (c2724 != null) {
            return c2724.m9720();
        }
        return -1;
    }

    @Override // android.widget.TextView
    public int getAutoSizeMinTextSize() {
        if (p110.InterfaceC2230.f10447) {
            return super.getAutoSizeMinTextSize();
        }
        p141.C2724 c2724 = this.f11576;
        if (c2724 != null) {
            return c2724.m9706();
        }
        return -1;
    }

    @Override // android.widget.TextView
    public int getAutoSizeStepGranularity() {
        if (p110.InterfaceC2230.f10447) {
            return super.getAutoSizeStepGranularity();
        }
        p141.C2724 c2724 = this.f11576;
        if (c2724 != null) {
            return c2724.m9711();
        }
        return -1;
    }

    @Override // android.widget.TextView
    public int[] getAutoSizeTextAvailableSizes() {
        if (p110.InterfaceC2230.f10447) {
            return super.getAutoSizeTextAvailableSizes();
        }
        p141.C2724 c2724 = this.f11576;
        return c2724 != null ? c2724.m9694() : new int[0];
    }

    @Override // android.widget.TextView
    @android.annotation.SuppressLint({"WrongConstant"})
    public int getAutoSizeTextType() {
        if (p110.InterfaceC2230.f10447) {
            return super.getAutoSizeTextType() == 1 ? 1 : 0;
        }
        p141.C2724 c2724 = this.f11576;
        if (c2724 != null) {
            return c2724.m9701();
        }
        return 0;
    }

    @Override // android.widget.TextView
    public android.view.ActionMode.Callback getCustomSelectionActionModeCallback() {
        return p110.C2243.m8034(super.getCustomSelectionActionModeCallback());
    }

    @Override // android.widget.TextView
    public int getFirstBaselineToTopHeight() {
        return p110.C2243.m8038(this);
    }

    @Override // android.widget.TextView
    public int getLastBaselineToBottomHeight() {
        return p110.C2243.m8039(this);
    }

    public android.content.res.ColorStateList getSupportBackgroundTintList() {
        p141.C2733 c2733 = this.f11575;
        if (c2733 != null) {
            return c2733.m9742();
        }
        return null;
    }

    public android.graphics.PorterDuff.Mode getSupportBackgroundTintMode() {
        p141.C2733 c2733 = this.f11575;
        if (c2733 != null) {
            return c2733.m9747();
        }
        return null;
    }

    public android.content.res.ColorStateList getSupportCompoundDrawablesTintList() {
        return this.f11576.m9717();
    }

    public android.graphics.PorterDuff.Mode getSupportCompoundDrawablesTintMode() {
        return this.f11576.m9713();
    }

    @Override // android.widget.TextView
    public java.lang.CharSequence getText() {
        m9560();
        return super.getText();
    }

    @Override // android.widget.TextView
    public android.view.textclassifier.TextClassifier getTextClassifier() {
        p141.C2670 c2670;
        return (android.os.Build.VERSION.SDK_INT >= 28 || (c2670 = this.f11579) == null) ? super.getTextClassifier() : c2670.m9504();
    }

    public p093.C1997.C1998 getTextMetricsParamsCompat() {
        return p110.C2243.m8040(this);
    }

    @Override // android.widget.TextView, android.view.View
    public android.view.inputmethod.InputConnection onCreateInputConnection(android.view.inputmethod.EditorInfo editorInfo) {
        android.view.inputmethod.InputConnection inputConnectionOnCreateInputConnection = super.onCreateInputConnection(editorInfo);
        this.f11576.m9697(this, inputConnectionOnCreateInputConnection, editorInfo);
        return p141.C2740.m9776(inputConnectionOnCreateInputConnection, editorInfo, this);
    }

    @Override // android.widget.TextView, android.view.View
    public void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        p141.C2724 c2724 = this.f11576;
        if (c2724 != null) {
            c2724.m9700(z, i, i2, i3, i4);
        }
    }

    @Override // android.widget.TextView, android.view.View
    public void onMeasure(int i, int i2) {
        m9560();
        super.onMeasure(i, i2);
    }

    @Override // android.widget.TextView
    public void onTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
        super.onTextChanged(charSequence, i, i2, i3);
        p141.C2724 c2724 = this.f11576;
        if (c2724 == null || p110.InterfaceC2230.f10447 || !c2724.m9715()) {
            return;
        }
        this.f11576.m9705();
    }

    @Override // android.widget.TextView
    public void setAllCaps(boolean z) {
        super.setAllCaps(z);
        getEmojiTextViewHelper().m9735(z);
    }

    @Override // android.widget.TextView
    public void setAutoSizeTextTypeUniformWithConfiguration(int i, int i2, int i3, int i4) {
        if (p110.InterfaceC2230.f10447) {
            super.setAutoSizeTextTypeUniformWithConfiguration(i, i2, i3, i4);
            return;
        }
        p141.C2724 c2724 = this.f11576;
        if (c2724 != null) {
            c2724.m9710(i, i2, i3, i4);
        }
    }

    @Override // android.widget.TextView
    public void setAutoSizeTextTypeUniformWithPresetSizes(int[] iArr, int i) {
        if (p110.InterfaceC2230.f10447) {
            super.setAutoSizeTextTypeUniformWithPresetSizes(iArr, i);
            return;
        }
        p141.C2724 c2724 = this.f11576;
        if (c2724 != null) {
            c2724.m9712(iArr, i);
        }
    }

    @Override // android.widget.TextView
    public void setAutoSizeTextTypeWithDefaults(int i) {
        if (p110.InterfaceC2230.f10447) {
            super.setAutoSizeTextTypeWithDefaults(i);
            return;
        }
        p141.C2724 c2724 = this.f11576;
        if (c2724 != null) {
            c2724.m9704(i);
        }
    }

    @Override // android.view.View
    public void setBackgroundDrawable(android.graphics.drawable.Drawable drawable) {
        super.setBackgroundDrawable(drawable);
        p141.C2733 c2733 = this.f11575;
        if (c2733 != null) {
            c2733.m9743(drawable);
        }
    }

    @Override // android.view.View
    public void setBackgroundResource(int i) {
        super.setBackgroundResource(i);
        p141.C2733 c2733 = this.f11575;
        if (c2733 != null) {
            c2733.m9745(i);
        }
    }

    @Override // android.widget.TextView
    public void setCompoundDrawables(android.graphics.drawable.Drawable drawable, android.graphics.drawable.Drawable drawable2, android.graphics.drawable.Drawable drawable3, android.graphics.drawable.Drawable drawable4) {
        super.setCompoundDrawables(drawable, drawable2, drawable3, drawable4);
        p141.C2724 c2724 = this.f11576;
        if (c2724 != null) {
            c2724.m9696();
        }
    }

    @Override // android.widget.TextView
    public void setCompoundDrawablesRelative(android.graphics.drawable.Drawable drawable, android.graphics.drawable.Drawable drawable2, android.graphics.drawable.Drawable drawable3, android.graphics.drawable.Drawable drawable4) {
        super.setCompoundDrawablesRelative(drawable, drawable2, drawable3, drawable4);
        p141.C2724 c2724 = this.f11576;
        if (c2724 != null) {
            c2724.m9696();
        }
    }

    @Override // android.widget.TextView
    public void setCompoundDrawablesRelativeWithIntrinsicBounds(android.graphics.drawable.Drawable drawable, android.graphics.drawable.Drawable drawable2, android.graphics.drawable.Drawable drawable3, android.graphics.drawable.Drawable drawable4) {
        super.setCompoundDrawablesRelativeWithIntrinsicBounds(drawable, drawable2, drawable3, drawable4);
        p141.C2724 c2724 = this.f11576;
        if (c2724 != null) {
            c2724.m9696();
        }
    }

    @Override // android.widget.TextView
    public void setCompoundDrawablesWithIntrinsicBounds(android.graphics.drawable.Drawable drawable, android.graphics.drawable.Drawable drawable2, android.graphics.drawable.Drawable drawable3, android.graphics.drawable.Drawable drawable4) {
        super.setCompoundDrawablesWithIntrinsicBounds(drawable, drawable2, drawable3, drawable4);
        p141.C2724 c2724 = this.f11576;
        if (c2724 != null) {
            c2724.m9696();
        }
    }

    @Override // android.widget.TextView
    public void setCustomSelectionActionModeCallback(android.view.ActionMode.Callback callback) {
        super.setCustomSelectionActionModeCallback(p110.C2243.m8046(this, callback));
    }

    public void setEmojiCompatEnabled(boolean z) {
        getEmojiTextViewHelper().m9737(z);
    }

    @Override // android.widget.TextView
    public void setFilters(android.text.InputFilter[] inputFilterArr) {
        super.setFilters(getEmojiTextViewHelper().m9736(inputFilterArr));
    }

    @Override // android.widget.TextView
    public void setFirstBaselineToTopHeight(int i) {
        if (android.os.Build.VERSION.SDK_INT >= 28) {
            super.setFirstBaselineToTopHeight(i);
        } else {
            p110.C2243.m8047(this, i);
        }
    }

    @Override // android.widget.TextView
    public void setLastBaselineToBottomHeight(int i) {
        if (android.os.Build.VERSION.SDK_INT >= 28) {
            super.setLastBaselineToBottomHeight(i);
        } else {
            p110.C2243.m8043(this, i);
        }
    }

    @Override // android.widget.TextView
    public void setLineHeight(int i) {
        p110.C2243.m8045(this, i);
    }

    public void setPrecomputedText(p093.C1997 c1997) {
        p110.C2243.m8048(this, c1997);
    }

    public void setSupportBackgroundTintList(android.content.res.ColorStateList colorStateList) {
        p141.C2733 c2733 = this.f11575;
        if (c2733 != null) {
            c2733.m9740(colorStateList);
        }
    }

    public void setSupportBackgroundTintMode(android.graphics.PorterDuff.Mode mode) {
        p141.C2733 c2733 = this.f11575;
        if (c2733 != null) {
            c2733.m9748(mode);
        }
    }

    public void setSupportCompoundDrawablesTintList(android.content.res.ColorStateList colorStateList) {
        this.f11576.m9707(colorStateList);
        this.f11576.m9703();
    }

    public void setSupportCompoundDrawablesTintMode(android.graphics.PorterDuff.Mode mode) {
        this.f11576.m9699(mode);
        this.f11576.m9703();
    }

    @Override // android.widget.TextView
    public void setTextAppearance(android.content.Context context, int i) {
        super.setTextAppearance(context, i);
        p141.C2724 c2724 = this.f11576;
        if (c2724 != null) {
            c2724.m9716(context, i);
        }
    }

    @Override // android.widget.TextView
    public void setTextClassifier(android.view.textclassifier.TextClassifier textClassifier) {
        p141.C2670 c2670;
        if (android.os.Build.VERSION.SDK_INT >= 28 || (c2670 = this.f11579) == null) {
            super.setTextClassifier(textClassifier);
        } else {
            c2670.m9503(textClassifier);
        }
    }

    public void setTextFuture(java.util.concurrent.Future<p093.C1997> future) {
        this.f11578 = future;
        if (future != null) {
            requestLayout();
        }
    }

    public void setTextMetricsParamsCompat(p093.C1997.C1998 c1998) {
        p110.C2243.m8035(this, c1998);
    }

    @Override // android.widget.TextView
    public void setTextSize(int i, float f) {
        if (p110.InterfaceC2230.f10447) {
            super.setTextSize(i, f);
            return;
        }
        p141.C2724 c2724 = this.f11576;
        if (c2724 != null) {
            c2724.m9719(i, f);
        }
    }

    @Override // android.widget.TextView
    public void setTypeface(android.graphics.Typeface typeface, int i) {
        if (this.f11577) {
            return;
        }
        android.graphics.Typeface typefaceM5241 = (typeface == null || i <= 0) ? null : p029.C1100.m5241(getContext(), typeface, i);
        this.f11577 = true;
        if (typefaceM5241 != null) {
            typeface = typefaceM5241;
        }
        try {
            super.setTypeface(typeface, i);
        } finally {
            this.f11577 = false;
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final void m9560() {
        java.util.concurrent.Future<p093.C1997> future = this.f11578;
        if (future != null) {
            try {
                this.f11578 = null;
                p110.C2243.m8048(this, future.get());
            } catch (java.lang.InterruptedException | java.util.concurrent.ExecutionException unused) {
            }
        }
    }

    public C2688(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, android.R.attr.textViewStyle);
    }

    public C2688(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(p141.C2722.m9690(context), attributeSet, i);
        this.f11577 = false;
        p141.C2748.m9801(this, getContext());
        p141.C2733 c2733 = new p141.C2733(this);
        this.f11575 = c2733;
        c2733.m9749(attributeSet, i);
        p141.C2724 c2724 = new p141.C2724(this);
        this.f11576 = c2724;
        c2724.m9718(attributeSet, i);
        c2724.m9703();
        this.f11579 = new p141.C2670(this);
        getEmojiTextViewHelper().m9734(attributeSet, i);
    }

    @Override // android.widget.TextView
    public void setCompoundDrawablesRelativeWithIntrinsicBounds(int i, int i2, int i3, int i4) {
        android.content.Context context = getContext();
        setCompoundDrawablesRelativeWithIntrinsicBounds(i != 0 ? p002.C0824.m4338(context, i) : null, i2 != 0 ? p002.C0824.m4338(context, i2) : null, i3 != 0 ? p002.C0824.m4338(context, i3) : null, i4 != 0 ? p002.C0824.m4338(context, i4) : null);
        p141.C2724 c2724 = this.f11576;
        if (c2724 != null) {
            c2724.m9696();
        }
    }

    @Override // android.widget.TextView
    public void setCompoundDrawablesWithIntrinsicBounds(int i, int i2, int i3, int i4) {
        android.content.Context context = getContext();
        setCompoundDrawablesWithIntrinsicBounds(i != 0 ? p002.C0824.m4338(context, i) : null, i2 != 0 ? p002.C0824.m4338(context, i2) : null, i3 != 0 ? p002.C0824.m4338(context, i3) : null, i4 != 0 ? p002.C0824.m4338(context, i4) : null);
        p141.C2724 c2724 = this.f11576;
        if (c2724 != null) {
            c2724.m9696();
        }
    }
}
