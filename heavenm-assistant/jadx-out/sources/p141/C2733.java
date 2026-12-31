package p141;

/* JADX INFO: renamed from: 䆛.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2733 {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p141.C2661 f11737;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.view.View f11738;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p141.C2661 f11739;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public p141.C2661 f11740;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f11736 = -1;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p141.C2657 f11735 = p141.C2657.m9465();

    public C2733(android.view.View view) {
        this.f11738 = view;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m9739(android.content.res.ColorStateList colorStateList) {
        if (colorStateList != null) {
            if (this.f11739 == null) {
                this.f11739 = new p141.C2661();
            }
            p141.C2661 c2661 = this.f11739;
            c2661.f11527 = colorStateList;
            c2661.f11528 = true;
        } else {
            this.f11739 = null;
        }
        m9741();
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public void m9740(android.content.res.ColorStateList colorStateList) {
        if (this.f11740 == null) {
            this.f11740 = new p141.C2661();
        }
        p141.C2661 c2661 = this.f11740;
        c2661.f11527 = colorStateList;
        c2661.f11528 = true;
        m9741();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m9741() {
        android.graphics.drawable.Drawable background = this.f11738.getBackground();
        if (background != null) {
            if (m9746() && m9744(background)) {
                return;
            }
            p141.C2661 c2661 = this.f11740;
            if (c2661 != null) {
                p141.C2657.m9464(background, c2661, this.f11738.getDrawableState());
                return;
            }
            p141.C2661 c2662 = this.f11739;
            if (c2662 != null) {
                p141.C2657.m9464(background, c2662, this.f11738.getDrawableState());
            }
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.content.res.ColorStateList m9742() {
        p141.C2661 c2661 = this.f11740;
        if (c2661 != null) {
            return c2661.f11527;
        }
        return null;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m9743(android.graphics.drawable.Drawable drawable) {
        this.f11736 = -1;
        m9739(null);
        m9741();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final boolean m9744(android.graphics.drawable.Drawable drawable) {
        if (this.f11737 == null) {
            this.f11737 = new p141.C2661();
        }
        p141.C2661 c2661 = this.f11737;
        c2661.m9488();
        android.content.res.ColorStateList colorStateListM8651 = p116.C2415.m8651(this.f11738);
        if (colorStateListM8651 != null) {
            c2661.f11528 = true;
            c2661.f11527 = colorStateListM8651;
        }
        android.graphics.PorterDuff.Mode modeM8718 = p116.C2415.m8718(this.f11738);
        if (modeM8718 != null) {
            c2661.f11526 = true;
            c2661.f11525 = modeM8718;
        }
        if (!c2661.f11528 && !c2661.f11526) {
            return false;
        }
        p141.C2657.m9464(drawable, c2661, this.f11738.getDrawableState());
        return true;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m9745(int i) {
        this.f11736 = i;
        p141.C2657 c2657 = this.f11735;
        m9739(c2657 != null ? c2657.m9469(this.f11738.getContext(), i) : null);
        m9741();
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final boolean m9746() {
        return this.f11739 != null;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.graphics.PorterDuff.Mode m9747() {
        p141.C2661 c2661 = this.f11740;
        if (c2661 != null) {
            return c2661.f11525;
        }
        return null;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m9748(android.graphics.PorterDuff.Mode mode) {
        if (this.f11740 == null) {
            this.f11740 = new p141.C2661();
        }
        p141.C2661 c2661 = this.f11740;
        c2661.f11525 = mode;
        c2661.f11526 = true;
        m9741();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m9749(android.util.AttributeSet attributeSet, int i) {
        android.content.Context context = this.f11738.getContext();
        int[] iArr = p078.C1691.f8789;
        p141.C2689 c2689M9561 = p141.C2689.m9561(context, attributeSet, iArr, i, 0);
        android.view.View view = this.f11738;
        p116.C2415.m8664(view, view.getContext(), iArr, attributeSet, c2689M9561.m9566(), i, 0);
        try {
            int i2 = p078.C1691.f8586;
            if (c2689M9561.m9575(i2)) {
                this.f11736 = c2689M9561.m9569(i2, -1);
                android.content.res.ColorStateList colorStateListM9469 = this.f11735.m9469(this.f11738.getContext(), this.f11736);
                if (colorStateListM9469 != null) {
                    m9739(colorStateListM9469);
                }
            }
            int i3 = p078.C1691.f8723;
            if (c2689M9561.m9575(i3)) {
                p116.C2415.m8691(this.f11738, c2689M9561.m9571(i3));
            }
            int i4 = p078.C1691.f8808;
            if (c2689M9561.m9575(i4)) {
                p116.C2415.m8693(this.f11738, p141.C2663.m9493(c2689M9561.m9577(i4, -1), null));
            }
        } finally {
            c2689M9561.m9573();
        }
    }
}
