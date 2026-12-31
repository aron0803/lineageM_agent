package p010;

/* JADX INFO: renamed from: ܠ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0859 extends p008.C0855 implements android.widget.Checkable, p124.InterfaceC2539 {

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean f3750;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public boolean f3751;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean f3752;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static final int[] f3748 = {android.R.attr.state_checkable};

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public static final int[] f3749 = {android.R.attr.state_checked};

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static final int[] f3747 = {p012.C0869.f3805};

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public static final int f3746 = p012.C0876.f4214;

    /* JADX INFO: renamed from: ܠ.Ⲩ$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC0860 {
    }

    private android.graphics.RectF getBoundsAsRectF() {
        new android.graphics.RectF();
        throw null;
    }

    @Override // p008.C0855
    public android.content.res.ColorStateList getCardBackgroundColor() {
        throw null;
    }

    public android.content.res.ColorStateList getCardForegroundColor() {
        throw null;
    }

    public float getCardViewRadius() {
        return super.getRadius();
    }

    public android.graphics.drawable.Drawable getCheckedIcon() {
        throw null;
    }

    public android.content.res.ColorStateList getCheckedIconTint() {
        throw null;
    }

    @Override // p008.C0855
    public int getContentPaddingBottom() {
        throw null;
    }

    @Override // p008.C0855
    public int getContentPaddingLeft() {
        throw null;
    }

    @Override // p008.C0855
    public int getContentPaddingRight() {
        throw null;
    }

    @Override // p008.C0855
    public int getContentPaddingTop() {
        throw null;
    }

    public float getProgress() {
        throw null;
    }

    @Override // p008.C0855
    public float getRadius() {
        throw null;
    }

    public android.content.res.ColorStateList getRippleColor() {
        throw null;
    }

    public p124.C2548 getShapeAppearanceModel() {
        throw null;
    }

    @java.lang.Deprecated
    public int getStrokeColor() {
        throw null;
    }

    public android.content.res.ColorStateList getStrokeColorStateList() {
        throw null;
    }

    public int getStrokeWidth() {
        throw null;
    }

    @Override // android.widget.Checkable
    public boolean isChecked() {
        return this.f3752;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        throw null;
    }

    @Override // android.view.ViewGroup, android.view.View
    public int[] onCreateDrawableState(int i) {
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i + 3);
        if (m4439()) {
            android.view.View.mergeDrawableStates(iArrOnCreateDrawableState, f3748);
        }
        if (isChecked()) {
            android.view.View.mergeDrawableStates(iArrOnCreateDrawableState, f3749);
        }
        if (m4437()) {
            android.view.View.mergeDrawableStates(iArrOnCreateDrawableState, f3747);
        }
        return iArrOnCreateDrawableState;
    }

    @Override // android.view.View
    public void onInitializeAccessibilityEvent(android.view.accessibility.AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(accessibilityEvent);
        accessibilityEvent.setClassName("androidx.cardview.widget.CardView");
        accessibilityEvent.setChecked(isChecked());
    }

    @Override // android.view.View
    public void onInitializeAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setClassName("androidx.cardview.widget.CardView");
        accessibilityNodeInfo.setCheckable(m4439());
        accessibilityNodeInfo.setClickable(isClickable());
        accessibilityNodeInfo.setChecked(isChecked());
    }

    @Override // p008.C0855, android.widget.FrameLayout, android.view.View
    public void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        getMeasuredWidth();
        getMeasuredHeight();
        throw null;
    }

    @Override // android.view.View
    public void setBackground(android.graphics.drawable.Drawable drawable) {
        setBackgroundDrawable(drawable);
    }

    @Override // android.view.View
    public void setBackgroundDrawable(android.graphics.drawable.Drawable drawable) {
        if (this.f3750) {
            throw null;
        }
    }

    public void setBackgroundInternal(android.graphics.drawable.Drawable drawable) {
        super.setBackgroundDrawable(drawable);
    }

    @Override // p008.C0855
    public void setCardBackgroundColor(int i) {
        android.content.res.ColorStateList.valueOf(i);
        throw null;
    }

    @Override // p008.C0855
    public void setCardElevation(float f) {
        super.setCardElevation(f);
        throw null;
    }

    public void setCardForegroundColor(android.content.res.ColorStateList colorStateList) {
        throw null;
    }

    public void setCheckable(boolean z) {
        throw null;
    }

    @Override // android.widget.Checkable
    public void setChecked(boolean z) {
        if (this.f3752 != z) {
            toggle();
        }
    }

    public void setCheckedIcon(android.graphics.drawable.Drawable drawable) {
        throw null;
    }

    public void setCheckedIconResource(int i) {
        p002.C0824.m4338(getContext(), i);
        throw null;
    }

    public void setCheckedIconTint(android.content.res.ColorStateList colorStateList) {
        throw null;
    }

    @Override // android.view.View
    public void setClickable(boolean z) {
        super.setClickable(z);
    }

    public void setDragged(boolean z) {
        if (this.f3751 != z) {
            this.f3751 = z;
            refreshDrawableState();
            m4438();
            invalidate();
        }
    }

    @Override // p008.C0855
    public void setMaxCardElevation(float f) {
        super.setMaxCardElevation(f);
        throw null;
    }

    @Override // p008.C0855
    public void setPreventCornerOverlap(boolean z) {
        super.setPreventCornerOverlap(z);
        throw null;
    }

    public void setProgress(float f) {
        throw null;
    }

    @Override // p008.C0855
    public void setRadius(float f) {
        super.setRadius(f);
        throw null;
    }

    public void setRippleColor(android.content.res.ColorStateList colorStateList) {
        throw null;
    }

    public void setRippleColorResource(int i) {
        p002.C0824.m4339(getContext(), i);
        throw null;
    }

    @Override // p124.InterfaceC2539
    public void setShapeAppearanceModel(p124.C2548 c2548) {
        setClipToOutline(c2548.m9166(getBoundsAsRectF()));
        throw null;
    }

    public void setStrokeColor(int i) {
        android.content.res.ColorStateList.valueOf(i);
        throw null;
    }

    public void setStrokeWidth(int i) {
        throw null;
    }

    @Override // p008.C0855
    public void setUseCompatPadding(boolean z) {
        super.setUseCompatPadding(z);
        throw null;
    }

    @Override // android.widget.Checkable
    public void toggle() {
        if (m4439() && isEnabled()) {
            this.f3752 = !this.f3752;
            refreshDrawableState();
            m4438();
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean m4437() {
        return this.f3751;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final void m4438() {
        if (android.os.Build.VERSION.SDK_INT > 26) {
            throw null;
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean m4439() {
        return false;
    }

    @Override // p008.C0855
    public void setCardBackgroundColor(android.content.res.ColorStateList colorStateList) {
        throw null;
    }

    public void setStrokeColor(android.content.res.ColorStateList colorStateList) {
        throw null;
    }

    public void setOnCheckedChangeListener(p010.C0859.InterfaceC0860 interfaceC0860) {
    }
}
