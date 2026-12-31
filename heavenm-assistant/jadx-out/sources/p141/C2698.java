package p141;

/* JADX INFO: renamed from: 䆛.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2698 extends android.widget.AutoCompleteTextView {

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final int[] f11599 = {android.R.attr.popupBackground};

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p141.C2733 f11600;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p141.C2724 f11601;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p141.C2747 f11602;

    public C2698(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, p078.C1688.f8513);
    }

    @Override // android.widget.TextView, android.view.View
    public void drawableStateChanged() {
        super.drawableStateChanged();
        p141.C2733 c2733 = this.f11600;
        if (c2733 != null) {
            c2733.m9741();
        }
        p141.C2724 c2724 = this.f11601;
        if (c2724 != null) {
            c2724.m9703();
        }
    }

    @Override // android.widget.TextView
    public android.view.ActionMode.Callback getCustomSelectionActionModeCallback() {
        return p110.C2243.m8034(super.getCustomSelectionActionModeCallback());
    }

    public android.content.res.ColorStateList getSupportBackgroundTintList() {
        p141.C2733 c2733 = this.f11600;
        if (c2733 != null) {
            return c2733.m9742();
        }
        return null;
    }

    public android.graphics.PorterDuff.Mode getSupportBackgroundTintMode() {
        p141.C2733 c2733 = this.f11600;
        if (c2733 != null) {
            return c2733.m9747();
        }
        return null;
    }

    @Override // android.widget.TextView, android.view.View
    public android.view.inputmethod.InputConnection onCreateInputConnection(android.view.inputmethod.EditorInfo editorInfo) {
        return this.f11602.m9796(p141.C2740.m9776(super.onCreateInputConnection(editorInfo), editorInfo, this), editorInfo);
    }

    @Override // android.view.View
    public void setBackgroundDrawable(android.graphics.drawable.Drawable drawable) {
        super.setBackgroundDrawable(drawable);
        p141.C2733 c2733 = this.f11600;
        if (c2733 != null) {
            c2733.m9743(drawable);
        }
    }

    @Override // android.view.View
    public void setBackgroundResource(int i) {
        super.setBackgroundResource(i);
        p141.C2733 c2733 = this.f11600;
        if (c2733 != null) {
            c2733.m9745(i);
        }
    }

    @Override // android.widget.TextView
    public void setCustomSelectionActionModeCallback(android.view.ActionMode.Callback callback) {
        super.setCustomSelectionActionModeCallback(p110.C2243.m8046(this, callback));
    }

    @Override // android.widget.AutoCompleteTextView
    public void setDropDownBackgroundResource(int i) {
        setDropDownBackgroundDrawable(p002.C0824.m4338(getContext(), i));
    }

    public void setEmojiCompatEnabled(boolean z) {
        this.f11602.m9797(z);
    }

    @Override // android.widget.TextView
    public void setKeyListener(android.text.method.KeyListener keyListener) {
        super.setKeyListener(this.f11602.m9795(keyListener));
    }

    public void setSupportBackgroundTintList(android.content.res.ColorStateList colorStateList) {
        p141.C2733 c2733 = this.f11600;
        if (c2733 != null) {
            c2733.m9740(colorStateList);
        }
    }

    public void setSupportBackgroundTintMode(android.graphics.PorterDuff.Mode mode) {
        p141.C2733 c2733 = this.f11600;
        if (c2733 != null) {
            c2733.m9748(mode);
        }
    }

    @Override // android.widget.TextView
    public void setTextAppearance(android.content.Context context, int i) {
        super.setTextAppearance(context, i);
        p141.C2724 c2724 = this.f11601;
        if (c2724 != null) {
            c2724.m9716(context, i);
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m9614(p141.C2747 c2747) {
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

    public C2698(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(p141.C2722.m9690(context), attributeSet, i);
        p141.C2748.m9801(this, getContext());
        p141.C2689 c2689M9561 = p141.C2689.m9561(getContext(), attributeSet, f11599, i, 0);
        if (c2689M9561.m9575(0)) {
            setDropDownBackgroundDrawable(c2689M9561.m9576(0));
        }
        c2689M9561.m9573();
        p141.C2733 c2733 = new p141.C2733(this);
        this.f11600 = c2733;
        c2733.m9749(attributeSet, i);
        p141.C2724 c2724 = new p141.C2724(this);
        this.f11601 = c2724;
        c2724.m9718(attributeSet, i);
        c2724.m9703();
        p141.C2747 c2747 = new p141.C2747(this);
        this.f11602 = c2747;
        c2747.m9794(attributeSet, i);
        m9614(c2747);
    }
}
