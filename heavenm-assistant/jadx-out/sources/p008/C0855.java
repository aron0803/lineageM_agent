package p008;

/* JADX INFO: renamed from: ܓ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0855 extends android.widget.FrameLayout {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static final p008.InterfaceC0856 f3727;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static final int[] f3728 = {android.R.attr.colorBackground};

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean f3729;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean f3730;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final android.graphics.Rect f3731;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f3732;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f3733;

    static {
        p008.C0852 c0852 = new p008.C0852();
        f3727 = c0852;
        c0852.mo4411();
    }

    public android.content.res.ColorStateList getCardBackgroundColor() {
        return f3727.mo4409(null);
    }

    public float getCardElevation() {
        return f3727.mo4410(null);
    }

    public int getContentPaddingBottom() {
        return this.f3731.bottom;
    }

    public int getContentPaddingLeft() {
        return this.f3731.left;
    }

    public int getContentPaddingRight() {
        return this.f3731.right;
    }

    public int getContentPaddingTop() {
        return this.f3731.top;
    }

    public float getMaxCardElevation() {
        return f3727.mo4412(null);
    }

    public boolean getPreventCornerOverlap() {
        return this.f3730;
    }

    public float getRadius() {
        return f3727.mo4405(null);
    }

    public boolean getUseCompatPadding() {
        return this.f3729;
    }

    @Override // android.widget.FrameLayout, android.view.View
    public void onMeasure(int i, int i2) {
        p008.InterfaceC0856 interfaceC0856 = f3727;
        if (interfaceC0856 instanceof p008.C0852) {
            super.onMeasure(i, i2);
            return;
        }
        int mode = android.view.View.MeasureSpec.getMode(i);
        if (mode == Integer.MIN_VALUE || mode == 1073741824) {
            i = android.view.View.MeasureSpec.makeMeasureSpec(java.lang.Math.max((int) java.lang.Math.ceil(interfaceC0856.mo4414(null)), android.view.View.MeasureSpec.getSize(i)), mode);
        }
        int mode2 = android.view.View.MeasureSpec.getMode(i2);
        if (mode2 == Integer.MIN_VALUE || mode2 == 1073741824) {
            i2 = android.view.View.MeasureSpec.makeMeasureSpec(java.lang.Math.max((int) java.lang.Math.ceil(interfaceC0856.mo4407(null)), android.view.View.MeasureSpec.getSize(i2)), mode2);
        }
        super.onMeasure(i, i2);
    }

    public void setCardBackgroundColor(int i) {
        f3727.mo4413(null, android.content.res.ColorStateList.valueOf(i));
    }

    public void setCardElevation(float f) {
        f3727.mo4418(null, f);
    }

    public void setMaxCardElevation(float f) {
        f3727.mo4415(null, f);
    }

    @Override // android.view.View
    public void setMinimumHeight(int i) {
        this.f3733 = i;
        super.setMinimumHeight(i);
    }

    @Override // android.view.View
    public void setMinimumWidth(int i) {
        this.f3732 = i;
        super.setMinimumWidth(i);
    }

    public void setPreventCornerOverlap(boolean z) {
        if (z != this.f3730) {
            this.f3730 = z;
            f3727.mo4419(null);
        }
    }

    public void setRadius(float f) {
        f3727.mo4417(null, f);
    }

    public void setUseCompatPadding(boolean z) {
        if (this.f3729 != z) {
            this.f3729 = z;
            f3727.mo4416(null);
        }
    }

    public void setCardBackgroundColor(android.content.res.ColorStateList colorStateList) {
        f3727.mo4413(null, colorStateList);
    }

    @Override // android.view.View
    public void setPadding(int i, int i2, int i3, int i4) {
    }

    @Override // android.view.View
    public void setPaddingRelative(int i, int i2, int i3, int i4) {
    }
}
