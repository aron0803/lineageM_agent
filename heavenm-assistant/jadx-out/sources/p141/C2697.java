package p141;

/* JADX INFO: renamed from: 䆛.₪, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2697 extends android.widget.ToggleButton {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p141.C2733 f11596;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p141.C2724 f11597;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p141.C2730 f11598;

    public C2697(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, android.R.attr.buttonStyleToggle);
    }

    private p141.C2730 getEmojiTextViewHelper() {
        if (this.f11598 == null) {
            this.f11598 = new p141.C2730(this);
        }
        return this.f11598;
    }

    @Override // android.widget.ToggleButton, android.widget.CompoundButton, android.widget.TextView, android.view.View
    public void drawableStateChanged() {
        super.drawableStateChanged();
        p141.C2733 c2733 = this.f11596;
        if (c2733 != null) {
            c2733.m9741();
        }
        p141.C2724 c2724 = this.f11597;
        if (c2724 != null) {
            c2724.m9703();
        }
    }

    public android.content.res.ColorStateList getSupportBackgroundTintList() {
        p141.C2733 c2733 = this.f11596;
        if (c2733 != null) {
            return c2733.m9742();
        }
        return null;
    }

    public android.graphics.PorterDuff.Mode getSupportBackgroundTintMode() {
        p141.C2733 c2733 = this.f11596;
        if (c2733 != null) {
            return c2733.m9747();
        }
        return null;
    }

    @Override // android.widget.TextView
    public void setAllCaps(boolean z) {
        super.setAllCaps(z);
        getEmojiTextViewHelper().m9735(z);
    }

    @Override // android.widget.ToggleButton, android.view.View
    public void setBackgroundDrawable(android.graphics.drawable.Drawable drawable) {
        super.setBackgroundDrawable(drawable);
        p141.C2733 c2733 = this.f11596;
        if (c2733 != null) {
            c2733.m9743(drawable);
        }
    }

    @Override // android.view.View
    public void setBackgroundResource(int i) {
        super.setBackgroundResource(i);
        p141.C2733 c2733 = this.f11596;
        if (c2733 != null) {
            c2733.m9745(i);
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
        p141.C2733 c2733 = this.f11596;
        if (c2733 != null) {
            c2733.m9740(colorStateList);
        }
    }

    public void setSupportBackgroundTintMode(android.graphics.PorterDuff.Mode mode) {
        p141.C2733 c2733 = this.f11596;
        if (c2733 != null) {
            c2733.m9748(mode);
        }
    }

    public C2697(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        p141.C2748.m9801(this, getContext());
        p141.C2733 c2733 = new p141.C2733(this);
        this.f11596 = c2733;
        c2733.m9749(attributeSet, i);
        p141.C2724 c2724 = new p141.C2724(this);
        this.f11597 = c2724;
        c2724.m9718(attributeSet, i);
        getEmojiTextViewHelper().m9734(attributeSet, i);
    }
}
