package p141;

/* JADX INFO: renamed from: 䆛.ᠰ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2684 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p141.C2661 f11569;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p141.C2661 f11570;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.widget.ImageView f11571;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p141.C2661 f11572;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f11573 = 0;

    public C2684(android.widget.ImageView imageView) {
        this.f11571 = imageView;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m9546(android.graphics.drawable.Drawable drawable) {
        this.f11573 = drawable.getLevel();
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public void m9547(int i) {
        if (i != 0) {
            android.graphics.drawable.Drawable drawableM4338 = p002.C0824.m4338(this.f11571.getContext(), i);
            if (drawableM4338 != null) {
                p141.C2663.m9490(drawableM4338);
            }
            this.f11571.setImageDrawable(drawableM4338);
        } else {
            this.f11571.setImageDrawable(null);
        }
        m9549();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m9548() {
        if (this.f11571.getDrawable() != null) {
            this.f11571.getDrawable().setLevel(this.f11573);
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m9549() {
        android.graphics.drawable.Drawable drawable = this.f11571.getDrawable();
        if (drawable != null) {
            p141.C2663.m9490(drawable);
        }
        if (drawable != null) {
            if (m9555() && m9551(drawable)) {
                return;
            }
            p141.C2661 c2661 = this.f11570;
            if (c2661 != null) {
                p141.C2657.m9464(drawable, c2661, this.f11571.getDrawableState());
                return;
            }
            p141.C2661 c2662 = this.f11569;
            if (c2662 != null) {
                p141.C2657.m9464(drawable, c2662, this.f11571.getDrawableState());
            }
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean m9550() {
        return !(this.f11571.getBackground() instanceof android.graphics.drawable.RippleDrawable);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final boolean m9551(android.graphics.drawable.Drawable drawable) {
        if (this.f11572 == null) {
            this.f11572 = new p141.C2661();
        }
        p141.C2661 c2661 = this.f11572;
        c2661.m9488();
        android.content.res.ColorStateList colorStateListM7989 = p110.C2234.m7989(this.f11571);
        if (colorStateListM7989 != null) {
            c2661.f11528 = true;
            c2661.f11527 = colorStateListM7989;
        }
        android.graphics.PorterDuff.Mode modeM7987 = p110.C2234.m7987(this.f11571);
        if (modeM7987 != null) {
            c2661.f11526 = true;
            c2661.f11525 = modeM7987;
        }
        if (!c2661.f11528 && !c2661.f11526) {
            return false;
        }
        p141.C2657.m9464(drawable, c2661, this.f11571.getDrawableState());
        return true;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m9552(android.util.AttributeSet attributeSet, int i) {
        int iM9569;
        android.content.Context context = this.f11571.getContext();
        int[] iArr = p078.C1691.f8814;
        p141.C2689 c2689M9561 = p141.C2689.m9561(context, attributeSet, iArr, i, 0);
        android.widget.ImageView imageView = this.f11571;
        p116.C2415.m8664(imageView, imageView.getContext(), iArr, attributeSet, c2689M9561.m9566(), i, 0);
        try {
            android.graphics.drawable.Drawable drawable = this.f11571.getDrawable();
            if (drawable == null && (iM9569 = c2689M9561.m9569(p078.C1691.f8601, -1)) != -1 && (drawable = p002.C0824.m4338(this.f11571.getContext(), iM9569)) != null) {
                this.f11571.setImageDrawable(drawable);
            }
            if (drawable != null) {
                p141.C2663.m9490(drawable);
            }
            int i2 = p078.C1691.f8805;
            if (c2689M9561.m9575(i2)) {
                p110.C2234.m7988(this.f11571, c2689M9561.m9571(i2));
            }
            int i3 = p078.C1691.f8667;
            if (c2689M9561.m9575(i3)) {
                p110.C2234.m7990(this.f11571, p141.C2663.m9493(c2689M9561.m9577(i3, -1), null));
            }
        } finally {
            c2689M9561.m9573();
        }
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public void m9553(android.graphics.PorterDuff.Mode mode) {
        if (this.f11570 == null) {
            this.f11570 = new p141.C2661();
        }
        p141.C2661 c2661 = this.f11570;
        c2661.f11525 = mode;
        c2661.f11526 = true;
        m9549();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.content.res.ColorStateList m9554() {
        p141.C2661 c2661 = this.f11570;
        if (c2661 != null) {
            return c2661.f11527;
        }
        return null;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final boolean m9555() {
        return this.f11569 != null;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m9556(android.content.res.ColorStateList colorStateList) {
        if (this.f11570 == null) {
            this.f11570 = new p141.C2661();
        }
        p141.C2661 c2661 = this.f11570;
        c2661.f11527 = colorStateList;
        c2661.f11528 = true;
        m9549();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.graphics.PorterDuff.Mode m9557() {
        p141.C2661 c2661 = this.f11570;
        if (c2661 != null) {
            return c2661.f11525;
        }
        return null;
    }
}
