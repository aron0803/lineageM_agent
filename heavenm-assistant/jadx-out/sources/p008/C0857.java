package p008;

/* JADX INFO: renamed from: ܓ.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0857 extends android.graphics.drawable.Drawable {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public android.content.res.ColorStateList f3734;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public android.graphics.PorterDuffColorFilter f3735;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.graphics.Paint f3736;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.graphics.RectF f3737;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean f3738;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public float f3739;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean f3740;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public android.graphics.PorterDuff.Mode f3741;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final android.graphics.Rect f3742;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public android.content.res.ColorStateList f3743;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public float f3744;

    @Override // android.graphics.drawable.Drawable
    public void draw(android.graphics.Canvas canvas) {
        boolean z;
        android.graphics.Paint paint = this.f3736;
        if (this.f3735 == null || paint.getColorFilter() != null) {
            z = false;
        } else {
            paint.setColorFilter(this.f3735);
            z = true;
        }
        android.graphics.RectF rectF = this.f3737;
        float f = this.f3739;
        canvas.drawRoundRect(rectF, f, f, paint);
        if (z) {
            paint.setColorFilter(null);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    public void getOutline(android.graphics.Outline outline) {
        outline.setRoundRect(this.f3742, this.f3739);
    }

    @Override // android.graphics.drawable.Drawable
    public boolean isStateful() {
        android.content.res.ColorStateList colorStateList = this.f3743;
        if (colorStateList != null && colorStateList.isStateful()) {
            return true;
        }
        android.content.res.ColorStateList colorStateList2 = this.f3734;
        return (colorStateList2 != null && colorStateList2.isStateful()) || super.isStateful();
    }

    @Override // android.graphics.drawable.Drawable
    public void onBoundsChange(android.graphics.Rect rect) {
        super.onBoundsChange(rect);
        m4428(rect);
    }

    @Override // android.graphics.drawable.Drawable
    public boolean onStateChange(int[] iArr) {
        android.graphics.PorterDuff.Mode mode;
        android.content.res.ColorStateList colorStateList = this.f3734;
        int colorForState = colorStateList.getColorForState(iArr, colorStateList.getDefaultColor());
        boolean z = colorForState != this.f3736.getColor();
        if (z) {
            this.f3736.setColor(colorForState);
        }
        android.content.res.ColorStateList colorStateList2 = this.f3743;
        if (colorStateList2 == null || (mode = this.f3741) == null) {
            return z;
        }
        this.f3735 = m4432(colorStateList2, mode);
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i) {
        this.f3736.setAlpha(i);
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(android.graphics.ColorFilter colorFilter) {
        this.f3736.setColorFilter(colorFilter);
    }

    @Override // android.graphics.drawable.Drawable
    public void setTintList(android.content.res.ColorStateList colorStateList) {
        this.f3743 = colorStateList;
        this.f3735 = m4432(colorStateList, this.f3741);
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public void setTintMode(android.graphics.PorterDuff.Mode mode) {
        this.f3741 = mode;
        this.f3735 = m4432(this.f3743, mode);
        invalidateSelf();
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m4427(float f) {
        if (f == this.f3739) {
            return;
        }
        this.f3739 = f;
        m4428(null);
        invalidateSelf();
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final void m4428(android.graphics.Rect rect) {
        if (rect == null) {
            rect = getBounds();
        }
        this.f3737.set(rect.left, rect.top, rect.right, rect.bottom);
        this.f3742.set(rect);
        if (this.f3738) {
            this.f3742.inset((int) java.lang.Math.ceil(p008.C0854.m4426(this.f3744, this.f3739, this.f3740)), (int) java.lang.Math.ceil(p008.C0854.m4425(this.f3744, this.f3739, this.f3740)));
            this.f3737.set(this.f3742);
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.content.res.ColorStateList m4429() {
        return this.f3734;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public float m4430() {
        return this.f3744;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m4431(android.content.res.ColorStateList colorStateList) {
        m4435(colorStateList);
        invalidateSelf();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.graphics.PorterDuffColorFilter m4432(android.content.res.ColorStateList colorStateList, android.graphics.PorterDuff.Mode mode) {
        if (colorStateList == null || mode == null) {
            return null;
        }
        return new android.graphics.PorterDuffColorFilter(colorStateList.getColorForState(getState(), 0), mode);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m4433(float f, boolean z, boolean z2) {
        if (f == this.f3744 && this.f3738 == z && this.f3740 == z2) {
            return;
        }
        this.f3744 = f;
        this.f3738 = z;
        this.f3740 = z2;
        m4428(null);
        invalidateSelf();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public float m4434() {
        return this.f3739;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final void m4435(android.content.res.ColorStateList colorStateList) {
        if (colorStateList == null) {
            colorStateList = android.content.res.ColorStateList.valueOf(0);
        }
        this.f3734 = colorStateList;
        this.f3736.setColor(colorStateList.getColorForState(getState(), this.f3734.getDefaultColor()));
    }
}
