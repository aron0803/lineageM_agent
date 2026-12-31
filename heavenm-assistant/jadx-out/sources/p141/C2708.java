package p141;

/* JADX INFO: renamed from: 䆛.わ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2708 extends android.widget.RadioButton {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p141.C2727 f11647;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p141.C2733 f11648;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p141.C2724 f11649;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public p141.C2730 f11650;

    public C2708(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, p078.C1688.f8534);
    }

    private p141.C2730 getEmojiTextViewHelper() {
        if (this.f11650 == null) {
            this.f11650 = new p141.C2730(this);
        }
        return this.f11650;
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public void drawableStateChanged() {
        super.drawableStateChanged();
        p141.C2733 c2733 = this.f11648;
        if (c2733 != null) {
            c2733.m9741();
        }
        p141.C2724 c2724 = this.f11649;
        if (c2724 != null) {
            c2724.m9703();
        }
    }

    @Override // android.widget.CompoundButton, android.widget.TextView
    public int getCompoundPaddingLeft() {
        int compoundPaddingLeft = super.getCompoundPaddingLeft();
        p141.C2727 c2727 = this.f11647;
        return c2727 != null ? c2727.m9722(compoundPaddingLeft) : compoundPaddingLeft;
    }

    public android.content.res.ColorStateList getSupportBackgroundTintList() {
        p141.C2733 c2733 = this.f11648;
        if (c2733 != null) {
            return c2733.m9742();
        }
        return null;
    }

    public android.graphics.PorterDuff.Mode getSupportBackgroundTintMode() {
        p141.C2733 c2733 = this.f11648;
        if (c2733 != null) {
            return c2733.m9747();
        }
        return null;
    }

    public android.content.res.ColorStateList getSupportButtonTintList() {
        p141.C2727 c2727 = this.f11647;
        if (c2727 != null) {
            return c2727.m9723();
        }
        return null;
    }

    public android.graphics.PorterDuff.Mode getSupportButtonTintMode() {
        p141.C2727 c2727 = this.f11647;
        if (c2727 != null) {
            return c2727.m9727();
        }
        return null;
    }

    @Override // android.widget.TextView
    public void setAllCaps(boolean z) {
        super.setAllCaps(z);
        getEmojiTextViewHelper().m9735(z);
    }

    @Override // android.view.View
    public void setBackgroundDrawable(android.graphics.drawable.Drawable drawable) {
        super.setBackgroundDrawable(drawable);
        p141.C2733 c2733 = this.f11648;
        if (c2733 != null) {
            c2733.m9743(drawable);
        }
    }

    @Override // android.view.View
    public void setBackgroundResource(int i) {
        super.setBackgroundResource(i);
        p141.C2733 c2733 = this.f11648;
        if (c2733 != null) {
            c2733.m9745(i);
        }
    }

    @Override // android.widget.CompoundButton
    public void setButtonDrawable(android.graphics.drawable.Drawable drawable) {
        super.setButtonDrawable(drawable);
        p141.C2727 c2727 = this.f11647;
        if (c2727 != null) {
            c2727.m9724();
        }
    }

    public void setEmojiCompatEnabled(boolean z) {
        getEmojiTextViewHelper().m9737(z);
    }

    @Override // android.widget.TextView
    public void setFilters(android.text.InputFilter[] inputFilterArr) {
        super.setFilters(getEmojiTextViewHelper().m9736(inputFilterArr));
    }

    public void setSupportBackgroundTintList(android.content.res.ColorStateList colorStateList) {
        p141.C2733 c2733 = this.f11648;
        if (c2733 != null) {
            c2733.m9740(colorStateList);
        }
    }

    public void setSupportBackgroundTintMode(android.graphics.PorterDuff.Mode mode) {
        p141.C2733 c2733 = this.f11648;
        if (c2733 != null) {
            c2733.m9748(mode);
        }
    }

    public void setSupportButtonTintList(android.content.res.ColorStateList colorStateList) {
        p141.C2727 c2727 = this.f11647;
        if (c2727 != null) {
            c2727.m9726(colorStateList);
        }
    }

    public void setSupportButtonTintMode(android.graphics.PorterDuff.Mode mode) {
        p141.C2727 c2727 = this.f11647;
        if (c2727 != null) {
            c2727.m9721(mode);
        }
    }

    public C2708(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(p141.C2722.m9690(context), attributeSet, i);
        p141.C2748.m9801(this, getContext());
        p141.C2727 c2727 = new p141.C2727(this);
        this.f11647 = c2727;
        c2727.m9728(attributeSet, i);
        p141.C2733 c2733 = new p141.C2733(this);
        this.f11648 = c2733;
        c2733.m9749(attributeSet, i);
        p141.C2724 c2724 = new p141.C2724(this);
        this.f11649 = c2724;
        c2724.m9718(attributeSet, i);
        getEmojiTextViewHelper().m9734(attributeSet, i);
    }

    @Override // android.widget.CompoundButton
    public void setButtonDrawable(int i) {
        setButtonDrawable(p002.C0824.m4338(getContext(), i));
    }
}
