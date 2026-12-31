package p141;

/* JADX INFO: renamed from: 䆛.ᜩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2682 extends android.widget.EditText implements p116.InterfaceC2512 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p141.C2733 f11564;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p141.C2724 f11565;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final p141.C2747 f11566;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p141.C2670 f11567;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p110.C2228 f11568;

    public C2682(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, p078.C1688.f8542);
    }

    @Override // android.widget.TextView, android.view.View
    public void drawableStateChanged() {
        super.drawableStateChanged();
        p141.C2733 c2733 = this.f11564;
        if (c2733 != null) {
            c2733.m9741();
        }
        p141.C2724 c2724 = this.f11565;
        if (c2724 != null) {
            c2724.m9703();
        }
    }

    @Override // android.widget.TextView
    public android.view.ActionMode.Callback getCustomSelectionActionModeCallback() {
        return p110.C2243.m8034(super.getCustomSelectionActionModeCallback());
    }

    public android.content.res.ColorStateList getSupportBackgroundTintList() {
        p141.C2733 c2733 = this.f11564;
        if (c2733 != null) {
            return c2733.m9742();
        }
        return null;
    }

    public android.graphics.PorterDuff.Mode getSupportBackgroundTintMode() {
        p141.C2733 c2733 = this.f11564;
        if (c2733 != null) {
            return c2733.m9747();
        }
        return null;
    }

    @Override // android.widget.TextView
    public android.view.textclassifier.TextClassifier getTextClassifier() {
        p141.C2670 c2670;
        return (android.os.Build.VERSION.SDK_INT >= 28 || (c2670 = this.f11567) == null) ? super.getTextClassifier() : c2670.m9504();
    }

    @Override // android.widget.TextView, android.view.View
    public android.view.inputmethod.InputConnection onCreateInputConnection(android.view.inputmethod.EditorInfo editorInfo) {
        java.lang.String[] strArrM8713;
        android.view.inputmethod.InputConnection inputConnectionOnCreateInputConnection = super.onCreateInputConnection(editorInfo);
        this.f11565.m9697(this, inputConnectionOnCreateInputConnection, editorInfo);
        android.view.inputmethod.InputConnection inputConnectionM9776 = p141.C2740.m9776(inputConnectionOnCreateInputConnection, editorInfo, this);
        if (inputConnectionM9776 != null && android.os.Build.VERSION.SDK_INT <= 30 && (strArrM8713 = p116.C2415.m8713(this)) != null) {
            p045.C1248.m5823(editorInfo, strArrM8713);
            inputConnectionM9776 = p045.C1255.m5838(this, inputConnectionM9776, editorInfo);
        }
        return this.f11566.m9796(inputConnectionM9776, editorInfo);
    }

    @Override // android.widget.TextView, android.view.View
    public boolean onDragEvent(android.view.DragEvent dragEvent) {
        if (p141.C2728.m9731(this, dragEvent)) {
            return true;
        }
        return super.onDragEvent(dragEvent);
    }

    @Override // android.widget.EditText, android.widget.TextView
    public boolean onTextContextMenuItem(int i) {
        if (p141.C2728.m9729(this, i)) {
            return true;
        }
        return super.onTextContextMenuItem(i);
    }

    @Override // android.view.View
    public void setBackgroundDrawable(android.graphics.drawable.Drawable drawable) {
        super.setBackgroundDrawable(drawable);
        p141.C2733 c2733 = this.f11564;
        if (c2733 != null) {
            c2733.m9743(drawable);
        }
    }

    @Override // android.view.View
    public void setBackgroundResource(int i) {
        super.setBackgroundResource(i);
        p141.C2733 c2733 = this.f11564;
        if (c2733 != null) {
            c2733.m9745(i);
        }
    }

    @Override // android.widget.TextView
    public void setCustomSelectionActionModeCallback(android.view.ActionMode.Callback callback) {
        super.setCustomSelectionActionModeCallback(p110.C2243.m8046(this, callback));
    }

    public void setEmojiCompatEnabled(boolean z) {
        this.f11566.m9797(z);
    }

    @Override // android.widget.TextView
    public void setKeyListener(android.text.method.KeyListener keyListener) {
        super.setKeyListener(this.f11566.m9795(keyListener));
    }

    public void setSupportBackgroundTintList(android.content.res.ColorStateList colorStateList) {
        p141.C2733 c2733 = this.f11564;
        if (c2733 != null) {
            c2733.m9740(colorStateList);
        }
    }

    public void setSupportBackgroundTintMode(android.graphics.PorterDuff.Mode mode) {
        p141.C2733 c2733 = this.f11564;
        if (c2733 != null) {
            c2733.m9748(mode);
        }
    }

    @Override // android.widget.TextView
    public void setTextAppearance(android.content.Context context, int i) {
        super.setTextAppearance(context, i);
        p141.C2724 c2724 = this.f11565;
        if (c2724 != null) {
            c2724.m9716(context, i);
        }
    }

    @Override // android.widget.TextView
    public void setTextClassifier(android.view.textclassifier.TextClassifier textClassifier) {
        p141.C2670 c2670;
        if (android.os.Build.VERSION.SDK_INT >= 28 || (c2670 = this.f11567) == null) {
            super.setTextClassifier(textClassifier);
        } else {
            c2670.m9503(textClassifier);
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m9544(p141.C2747 c2747) {
        android.text.method.KeyListener keyListener = getKeyListener();
        if (c2747.m9793(keyListener)) {
            boolean zIsFocusable = super.isFocusable();
            int inputType = super.getInputType();
            android.text.method.KeyListener keyListenerM9795 = c2747.m9795(keyListener);
            if (keyListenerM9795 == keyListener) {
                return;
            }
            super.setKeyListener(keyListenerM9795);
            super.setRawInputType(inputType);
            super.setFocusable(zIsFocusable);
        }
    }

    @Override // p116.InterfaceC2512
    /* JADX INFO: renamed from: Ⲩ */
    public p116.C2449 mo9033(p116.C2449 c2449) {
        return this.f11568.mo7979(this, c2449);
    }

    public C2682(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(p141.C2722.m9690(context), attributeSet, i);
        p141.C2748.m9801(this, getContext());
        p141.C2733 c2733 = new p141.C2733(this);
        this.f11564 = c2733;
        c2733.m9749(attributeSet, i);
        p141.C2724 c2724 = new p141.C2724(this);
        this.f11565 = c2724;
        c2724.m9718(attributeSet, i);
        c2724.m9703();
        this.f11567 = new p141.C2670(this);
        this.f11568 = new p110.C2228();
        p141.C2747 c2747 = new p141.C2747(this);
        this.f11566 = c2747;
        c2747.m9794(attributeSet, i);
        m9544(c2747);
    }

    @Override // android.widget.EditText, android.widget.TextView
    public android.text.Editable getText() {
        return android.os.Build.VERSION.SDK_INT >= 28 ? super.getText() : super.getEditableText();
    }
}
