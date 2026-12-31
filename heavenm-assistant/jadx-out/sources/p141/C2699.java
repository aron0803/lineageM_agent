package p141;

/* JADX INFO: renamed from: 䆛.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2699 {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean f11605;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.widget.CheckedTextView f11606;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.content.res.ColorStateList f11603 = null;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.graphics.PorterDuff.Mode f11604 = null;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean f11607 = false;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean f11608 = false;

    public C2699(android.widget.CheckedTextView checkedTextView) {
        this.f11606 = checkedTextView;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.content.res.ColorStateList m9615() {
        return this.f11603;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.graphics.PorterDuff.Mode m9616() {
        return this.f11604;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m9617(android.content.res.ColorStateList colorStateList) {
        this.f11603 = colorStateList;
        this.f11607 = true;
        m9618();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m9618() {
        android.graphics.drawable.Drawable drawableM7983 = p110.C2231.m7983(this.f11606);
        if (drawableM7983 != null) {
            if (this.f11607 || this.f11608) {
                android.graphics.drawable.Drawable drawableMutate = p003.C0826.m4351(drawableM7983).mutate();
                if (this.f11607) {
                    p003.C0826.m4343(drawableMutate, this.f11603);
                }
                if (this.f11608) {
                    p003.C0826.m4352(drawableMutate, this.f11604);
                }
                if (drawableMutate.isStateful()) {
                    drawableMutate.setState(this.f11606.getDrawableState());
                }
                this.f11606.setCheckMarkDrawable(drawableMutate);
            }
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m9619(android.graphics.PorterDuff.Mode mode) {
        this.f11604 = mode;
        this.f11608 = true;
        m9618();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m9620(android.util.AttributeSet attributeSet, int i) {
        int i2;
        int iM9569;
        int iM95610;
        android.content.Context context = this.f11606.getContext();
        int[] iArr = p078.C1691.f8786;
        p141.C2689 c2689M9561 = p141.C2689.m9561(context, attributeSet, iArr, i, 0);
        android.widget.CheckedTextView checkedTextView = this.f11606;
        p116.C2415.m8664(checkedTextView, checkedTextView.getContext(), iArr, attributeSet, c2689M9561.m9566(), i, 0);
        try {
            int i3 = p078.C1691.f8771;
            if (!c2689M9561.m9575(i3) || (iM95610 = c2689M9561.m9569(i3, 0)) == 0) {
                i2 = p078.C1691.f8633;
                if (c2689M9561.m9575(i2) && (iM9569 = c2689M9561.m9569(i2, 0)) != 0) {
                    android.widget.CheckedTextView checkedTextView2 = this.f11606;
                    checkedTextView2.setCheckMarkDrawable(p002.C0824.m4338(checkedTextView2.getContext(), iM9569));
                }
            } else {
                try {
                    android.widget.CheckedTextView checkedTextView3 = this.f11606;
                    checkedTextView3.setCheckMarkDrawable(p002.C0824.m4338(checkedTextView3.getContext(), iM95610));
                } catch (android.content.res.Resources.NotFoundException unused) {
                    i2 = p078.C1691.f8633;
                    if (c2689M9561.m9575(i2)) {
                        android.widget.CheckedTextView checkedTextView4 = this.f11606;
                        checkedTextView4.setCheckMarkDrawable(p002.C0824.m4338(checkedTextView4.getContext(), iM9569));
                    }
                }
            }
            int i4 = p078.C1691.f8691;
            if (c2689M9561.m9575(i4)) {
                p110.C2231.m7981(this.f11606, c2689M9561.m9571(i4));
            }
            int i5 = p078.C1691.f8776;
            if (c2689M9561.m9575(i5)) {
                p110.C2231.m7982(this.f11606, p141.C2663.m9493(c2689M9561.m9577(i5, -1), null));
            }
        } finally {
            c2689M9561.m9573();
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m9621() {
        if (this.f11605) {
            this.f11605 = false;
        } else {
            this.f11605 = true;
            m9618();
        }
    }
}
