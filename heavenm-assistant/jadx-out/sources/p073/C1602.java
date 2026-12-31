package p073;

/* JADX INFO: renamed from: ℬ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1602 extends android.graphics.drawable.Drawable implements p124.InterfaceC2539 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p073.C1602.C1603 f8285;

    @Override // android.graphics.drawable.Drawable
    public void draw(android.graphics.Canvas canvas) {
        p073.C1602.C1603 c1603 = this.f8285;
        if (c1603.f8286) {
            c1603.f8287.draw(canvas);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public android.graphics.drawable.Drawable.ConstantState getConstantState() {
        return this.f8285;
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return this.f8285.f8287.getOpacity();
    }

    @Override // android.graphics.drawable.Drawable
    public boolean isStateful() {
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    public void onBoundsChange(android.graphics.Rect rect) {
        super.onBoundsChange(rect);
        this.f8285.f8287.setBounds(rect);
    }

    @Override // android.graphics.drawable.Drawable
    public boolean onStateChange(int[] iArr) {
        boolean zOnStateChange = super.onStateChange(iArr);
        if (this.f8285.f8287.setState(iArr)) {
            zOnStateChange = true;
        }
        boolean zM6780 = p073.C1601.m6780(iArr);
        p073.C1602.C1603 c1603 = this.f8285;
        if (c1603.f8286 == zM6780) {
            return zOnStateChange;
        }
        c1603.f8286 = zM6780;
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i) {
        this.f8285.f8287.setAlpha(i);
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(android.graphics.ColorFilter colorFilter) {
        this.f8285.f8287.setColorFilter(colorFilter);
    }

    @Override // p124.InterfaceC2539
    public void setShapeAppearanceModel(p124.C2548 c2548) {
        this.f8285.f8287.setShapeAppearanceModel(c2548);
    }

    @Override // android.graphics.drawable.Drawable
    public void setTint(int i) {
        this.f8285.f8287.setTint(i);
    }

    @Override // android.graphics.drawable.Drawable
    public void setTintList(android.content.res.ColorStateList colorStateList) {
        this.f8285.f8287.setTintList(colorStateList);
    }

    @Override // android.graphics.drawable.Drawable
    public void setTintMode(android.graphics.PorterDuff.Mode mode) {
        this.f8285.f8287.setTintMode(mode);
    }

    @Override // android.graphics.drawable.Drawable
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p073.C1602 mutate() {
        this.f8285 = new p073.C1602.C1603(this.f8285);
        return this;
    }

    public C1602(p124.C2548 c2548) {
        this(new p073.C1602.C1603(new p124.C2544(c2548)));
    }

    /* JADX INFO: renamed from: ℬ.Ⲩ$ᡋ, reason: contains not printable characters */
    public static final class C1603 extends android.graphics.drawable.Drawable.ConstantState {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public boolean f8286;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public p124.C2544 f8287;

        public C1603(p124.C2544 c2544) {
            this.f8287 = c2544;
            this.f8286 = false;
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public int getChangingConfigurations() {
            return 0;
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public p073.C1602 newDrawable() {
            return new p073.C1602(new p073.C1602.C1603(this));
        }

        public C1603(p073.C1602.C1603 c1603) {
            this.f8287 = (p124.C2544) c1603.f8287.getConstantState().newDrawable();
            this.f8286 = c1603.f8286;
        }
    }

    public C1602(p073.C1602.C1603 c1603) {
        this.f8285 = c1603;
    }
}
