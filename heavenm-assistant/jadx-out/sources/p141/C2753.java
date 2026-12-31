package p141;

/* JADX INFO: renamed from: 䆛.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2753 extends android.widget.CheckedTextView {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p141.C2699 f11805;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p141.C2733 f11806;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p141.C2724 f11807;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public p141.C2730 f11808;

    public C2753(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, p078.C1688.f8531);
    }

    private p141.C2730 getEmojiTextViewHelper() {
        if (this.f11808 == null) {
            this.f11808 = new p141.C2730(this);
        }
        return this.f11808;
    }

    @Override // android.widget.CheckedTextView, android.widget.TextView, android.view.View
    public void drawableStateChanged() {
        super.drawableStateChanged();
        p141.C2724 c2724 = this.f11807;
        if (c2724 != null) {
            c2724.m9703();
        }
        p141.C2733 c2733 = this.f11806;
        if (c2733 != null) {
            c2733.m9741();
        }
        p141.C2699 c2699 = this.f11805;
        if (c2699 != null) {
            c2699.m9618();
        }
    }

    @Override // android.widget.TextView
    public android.view.ActionMode.Callback getCustomSelectionActionModeCallback() {
        return p110.C2243.m8034(super.getCustomSelectionActionModeCallback());
    }

    public android.content.res.ColorStateList getSupportBackgroundTintList() {
        p141.C2733 c2733 = this.f11806;
        if (c2733 != null) {
            return c2733.m9742();
        }
        return null;
    }

    public android.graphics.PorterDuff.Mode getSupportBackgroundTintMode() {
        p141.C2733 c2733 = this.f11806;
        if (c2733 != null) {
            return c2733.m9747();
        }
        return null;
    }

    public android.content.res.ColorStateList getSupportCheckMarkTintList() {
        p141.C2699 c2699 = this.f11805;
        if (c2699 != null) {
            return c2699.m9615();
        }
        return null;
    }

    public android.graphics.PorterDuff.Mode getSupportCheckMarkTintMode() {
        p141.C2699 c2699 = this.f11805;
        if (c2699 != null) {
            return c2699.m9616();
        }
        return null;
    }

    @Override // android.widget.TextView, android.view.View
    public android.view.inputmethod.InputConnection onCreateInputConnection(android.view.inputmethod.EditorInfo editorInfo) {
        return p141.C2740.m9776(super.onCreateInputConnection(editorInfo), editorInfo, this);
    }

    @Override // android.widget.TextView
    public void setAllCaps(boolean z) {
        super.setAllCaps(z);
        getEmojiTextViewHelper().m9735(z);
    }

    @Override // android.view.View
    public void setBackgroundDrawable(android.graphics.drawable.Drawable drawable) {
        super.setBackgroundDrawable(drawable);
        p141.C2733 c2733 = this.f11806;
        if (c2733 != null) {
            c2733.m9743(drawable);
        }
    }

    @Override // android.view.View
    public void setBackgroundResource(int i) {
        super.setBackgroundResource(i);
        p141.C2733 c2733 = this.f11806;
        if (c2733 != null) {
            c2733.m9745(i);
        }
    }

    @Override // android.widget.CheckedTextView
    public void setCheckMarkDrawable(android.graphics.drawable.Drawable drawable) {
        super.setCheckMarkDrawable(drawable);
        p141.C2699 c2699 = this.f11805;
        if (c2699 != null) {
            c2699.m9621();
        }
    }

    @Override // android.widget.TextView
    public void setCustomSelectionActionModeCallback(android.view.ActionMode.Callback callback) {
        super.setCustomSelectionActionModeCallback(p110.C2243.m8046(this, callback));
    }

    public void setEmojiCompatEnabled(boolean z) {
        getEmojiTextViewHelper().m9737(z);
    }

    public void setSupportBackgroundTintList(android.content.res.ColorStateList colorStateList) {
        p141.C2733 c2733 = this.f11806;
        if (c2733 != null) {
            c2733.m9740(colorStateList);
        }
    }

    public void setSupportBackgroundTintMode(android.graphics.PorterDuff.Mode mode) {
        p141.C2733 c2733 = this.f11806;
        if (c2733 != null) {
            c2733.m9748(mode);
        }
    }

    public void setSupportCheckMarkTintList(android.content.res.ColorStateList colorStateList) {
        p141.C2699 c2699 = this.f11805;
        if (c2699 != null) {
            c2699.m9617(colorStateList);
        }
    }

    public void setSupportCheckMarkTintMode(android.graphics.PorterDuff.Mode mode) {
        p141.C2699 c2699 = this.f11805;
        if (c2699 != null) {
            c2699.m9619(mode);
        }
    }

    @Override // android.widget.TextView
    public void setTextAppearance(android.content.Context context, int i) {
        super.setTextAppearance(context, i);
        p141.C2724 c2724 = this.f11807;
        if (c2724 != null) {
            c2724.m9716(context, i);
        }
    }

    public C2753(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(p141.C2722.m9690(context), attributeSet, i);
        p141.C2748.m9801(this, getContext());
        p141.C2724 c2724 = new p141.C2724(this);
        this.f11807 = c2724;
        c2724.m9718(attributeSet, i);
        c2724.m9703();
        p141.C2733 c2733 = new p141.C2733(this);
        this.f11806 = c2733;
        c2733.m9749(attributeSet, i);
        p141.C2699 c2699 = new p141.C2699(this);
        this.f11805 = c2699;
        c2699.m9620(attributeSet, i);
        getEmojiTextViewHelper().m9734(attributeSet, i);
    }

    @Override // android.widget.CheckedTextView
    public void setCheckMarkDrawable(int i) {
        setCheckMarkDrawable(p002.C0824.m4338(getContext(), i));
    }
}
