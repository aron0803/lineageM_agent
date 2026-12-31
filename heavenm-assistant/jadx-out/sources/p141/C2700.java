package p141;

/* JADX INFO: renamed from: 䆛.ⲏ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2700 extends p141.C2667 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean f11609;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean f11610;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public android.content.res.ColorStateList f11611;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public android.graphics.PorterDuff.Mode f11612;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final android.widget.SeekBar f11613;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f11614;

    public C2700(android.widget.SeekBar seekBar) {
        super(seekBar);
        this.f11611 = null;
        this.f11612 = null;
        this.f11609 = false;
        this.f11610 = false;
        this.f11613 = seekBar;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m9622() {
        android.graphics.drawable.Drawable drawable = this.f11614;
        if (drawable != null && drawable.isStateful() && drawable.setState(this.f11613.getDrawableState())) {
            this.f11613.invalidateDrawable(drawable);
        }
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public void m9623() {
        android.graphics.drawable.Drawable drawable = this.f11614;
        if (drawable != null) {
            drawable.jumpToCurrentState();
        }
    }

    @Override // p141.C2667
    /* JADX INFO: renamed from: ⰼ */
    public void mo9497(android.util.AttributeSet attributeSet, int i) {
        super.mo9497(attributeSet, i);
        android.content.Context context = this.f11613.getContext();
        int[] iArr = p078.C1691.f8788;
        p141.C2689 c2689M9561 = p141.C2689.m9561(context, attributeSet, iArr, i, 0);
        android.widget.SeekBar seekBar = this.f11613;
        p116.C2415.m8664(seekBar, seekBar.getContext(), iArr, attributeSet, c2689M9561.m9566(), i, 0);
        android.graphics.drawable.Drawable drawableM9564 = c2689M9561.m9564(p078.C1691.f8598);
        if (drawableM9564 != null) {
            this.f11613.setThumb(drawableM9564);
        }
        m9626(c2689M9561.m9576(p078.C1691.f8665));
        int i2 = p078.C1691.f8692;
        if (c2689M9561.m9575(i2)) {
            this.f11612 = p141.C2663.m9493(c2689M9561.m9577(i2, -1), this.f11612);
            this.f11610 = true;
        }
        int i3 = p078.C1691.f8732;
        if (c2689M9561.m9575(i3)) {
            this.f11611 = c2689M9561.m9571(i3);
            this.f11609 = true;
        }
        c2689M9561.m9573();
        m9624();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final void m9624() {
        android.graphics.drawable.Drawable drawable = this.f11614;
        if (drawable != null) {
            if (this.f11609 || this.f11610) {
                android.graphics.drawable.Drawable drawableM4351 = p003.C0826.m4351(drawable.mutate());
                this.f11614 = drawableM4351;
                if (this.f11609) {
                    p003.C0826.m4343(drawableM4351, this.f11611);
                }
                if (this.f11610) {
                    p003.C0826.m4352(this.f11614, this.f11612);
                }
                if (this.f11614.isStateful()) {
                    this.f11614.setState(this.f11613.getDrawableState());
                }
            }
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m9625(android.graphics.Canvas canvas) {
        if (this.f11614 != null) {
            int max = this.f11613.getMax();
            if (max > 1) {
                int intrinsicWidth = this.f11614.getIntrinsicWidth();
                int intrinsicHeight = this.f11614.getIntrinsicHeight();
                int i = intrinsicWidth >= 0 ? intrinsicWidth / 2 : 1;
                int i2 = intrinsicHeight >= 0 ? intrinsicHeight / 2 : 1;
                this.f11614.setBounds(-i, -i2, i, i2);
                float width = ((this.f11613.getWidth() - this.f11613.getPaddingLeft()) - this.f11613.getPaddingRight()) / max;
                int iSave = canvas.save();
                canvas.translate(this.f11613.getPaddingLeft(), this.f11613.getHeight() / 2);
                for (int i3 = 0; i3 <= max; i3++) {
                    this.f11614.draw(canvas);
                    canvas.translate(width, 0.0f);
                }
                canvas.restoreToCount(iSave);
            }
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m9626(android.graphics.drawable.Drawable drawable) {
        android.graphics.drawable.Drawable drawable2 = this.f11614;
        if (drawable2 != null) {
            drawable2.setCallback(null);
        }
        this.f11614 = drawable;
        if (drawable != null) {
            drawable.setCallback(this.f11613);
            p003.C0826.m4348(drawable, p116.C2415.m8647(this.f11613));
            if (drawable.isStateful()) {
                drawable.setState(this.f11613.getDrawableState());
            }
            m9624();
        }
        this.f11613.invalidate();
    }
}
