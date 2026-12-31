package androidx.appcompat.widget;

/* JADX INFO: loaded from: classes.dex */
public class AppCompatButton extends android.widget.Button implements p110.InterfaceC2230 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p141.C2733 f511;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p141.C2724 f512;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p141.C2730 f513;

    public AppCompatButton(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, p078.C1688.f8545);
    }

    private p141.C2730 getEmojiTextViewHelper() {
        if (this.f513 == null) {
            this.f513 = new p141.C2730(this);
        }
        return this.f513;
    }

    @Override // android.widget.TextView, android.view.View
    public void drawableStateChanged() {
        super.drawableStateChanged();
        p141.C2733 c2733 = this.f511;
        if (c2733 != null) {
            c2733.m9741();
        }
        p141.C2724 c2724 = this.f512;
        if (c2724 != null) {
            c2724.m9703();
        }
    }

    @Override // android.widget.TextView
    public int getAutoSizeMaxTextSize() {
        if (p110.InterfaceC2230.f10447) {
            return super.getAutoSizeMaxTextSize();
        }
        p141.C2724 c2724 = this.f512;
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
        p141.C2724 c2724 = this.f512;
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
        p141.C2724 c2724 = this.f512;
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
        p141.C2724 c2724 = this.f512;
        return c2724 != null ? c2724.m9694() : new int[0];
    }

    @Override // android.widget.TextView
    @android.annotation.SuppressLint({"WrongConstant"})
    public int getAutoSizeTextType() {
        if (p110.InterfaceC2230.f10447) {
            return super.getAutoSizeTextType() == 1 ? 1 : 0;
        }
        p141.C2724 c2724 = this.f512;
        if (c2724 != null) {
            return c2724.m9701();
        }
        return 0;
    }

    @Override // android.widget.TextView
    public android.view.ActionMode.Callback getCustomSelectionActionModeCallback() {
        return p110.C2243.m8034(super.getCustomSelectionActionModeCallback());
    }

    public android.content.res.ColorStateList getSupportBackgroundTintList() {
        p141.C2733 c2733 = this.f511;
        if (c2733 != null) {
            return c2733.m9742();
        }
        return null;
    }

    public android.graphics.PorterDuff.Mode getSupportBackgroundTintMode() {
        p141.C2733 c2733 = this.f511;
        if (c2733 != null) {
            return c2733.m9747();
        }
        return null;
    }

    public android.content.res.ColorStateList getSupportCompoundDrawablesTintList() {
        return this.f512.m9717();
    }

    public android.graphics.PorterDuff.Mode getSupportCompoundDrawablesTintMode() {
        return this.f512.m9713();
    }

    @Override // android.view.View
    public void onInitializeAccessibilityEvent(android.view.accessibility.AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(accessibilityEvent);
        accessibilityEvent.setClassName(android.widget.Button.class.getName());
    }

    @Override // android.view.View
    public void onInitializeAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setClassName(android.widget.Button.class.getName());
    }

    @Override // android.widget.TextView, android.view.View
    public void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        p141.C2724 c2724 = this.f512;
        if (c2724 != null) {
            c2724.m9700(z, i, i2, i3, i4);
        }
    }

    @Override // android.widget.TextView
    public void onTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
        super.onTextChanged(charSequence, i, i2, i3);
        p141.C2724 c2724 = this.f512;
        if (c2724 == null || p110.InterfaceC2230.f10447 || !c2724.m9715()) {
            return;
        }
        this.f512.m9705();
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
        p141.C2724 c2724 = this.f512;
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
        p141.C2724 c2724 = this.f512;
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
        p141.C2724 c2724 = this.f512;
        if (c2724 != null) {
            c2724.m9704(i);
        }
    }

    @Override // android.view.View
    public void setBackgroundDrawable(android.graphics.drawable.Drawable drawable) {
        super.setBackgroundDrawable(drawable);
        p141.C2733 c2733 = this.f511;
        if (c2733 != null) {
            c2733.m9743(drawable);
        }
    }

    @Override // android.view.View
    public void setBackgroundResource(int i) {
        super.setBackgroundResource(i);
        p141.C2733 c2733 = this.f511;
        if (c2733 != null) {
            c2733.m9745(i);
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

    public void setSupportAllCaps(boolean z) {
        p141.C2724 c2724 = this.f512;
        if (c2724 != null) {
            c2724.m9709(z);
        }
    }

    public void setSupportBackgroundTintList(android.content.res.ColorStateList colorStateList) {
        p141.C2733 c2733 = this.f511;
        if (c2733 != null) {
            c2733.m9740(colorStateList);
        }
    }

    public void setSupportBackgroundTintMode(android.graphics.PorterDuff.Mode mode) {
        p141.C2733 c2733 = this.f511;
        if (c2733 != null) {
            c2733.m9748(mode);
        }
    }

    public void setSupportCompoundDrawablesTintList(android.content.res.ColorStateList colorStateList) {
        this.f512.m9707(colorStateList);
        this.f512.m9703();
    }

    public void setSupportCompoundDrawablesTintMode(android.graphics.PorterDuff.Mode mode) {
        this.f512.m9699(mode);
        this.f512.m9703();
    }

    @Override // android.widget.TextView
    public void setTextAppearance(android.content.Context context, int i) {
        super.setTextAppearance(context, i);
        p141.C2724 c2724 = this.f512;
        if (c2724 != null) {
            c2724.m9716(context, i);
        }
    }

    @Override // android.widget.TextView
    public void setTextSize(int i, float f) {
        if (p110.InterfaceC2230.f10447) {
            super.setTextSize(i, f);
            return;
        }
        p141.C2724 c2724 = this.f512;
        if (c2724 != null) {
            c2724.m9719(i, f);
        }
    }

    public AppCompatButton(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(p141.C2722.m9690(context), attributeSet, i);
        p141.C2748.m9801(this, getContext());
        p141.C2733 c2733 = new p141.C2733(this);
        this.f511 = c2733;
        c2733.m9749(attributeSet, i);
        p141.C2724 c2724 = new p141.C2724(this);
        this.f512 = c2724;
        c2724.m9718(attributeSet, i);
        c2724.m9703();
        getEmojiTextViewHelper().m9734(attributeSet, i);
    }
}
