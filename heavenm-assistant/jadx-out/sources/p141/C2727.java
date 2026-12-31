package p141;

/* JADX INFO: renamed from: 䆛.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2727 {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean f11728;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.widget.CompoundButton f11729;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.content.res.ColorStateList f11726 = null;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.graphics.PorterDuff.Mode f11727 = null;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean f11730 = false;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean f11731 = false;

    public C2727(android.widget.CompoundButton compoundButton) {
        this.f11729 = compoundButton;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m9721(android.graphics.PorterDuff.Mode mode) {
        this.f11727 = mode;
        this.f11731 = true;
        m9725();
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.content.res.ColorStateList m9723() {
        return this.f11726;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m9724() {
        if (this.f11728) {
            this.f11728 = false;
        } else {
            this.f11728 = true;
            m9725();
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m9725() {
        android.graphics.drawable.Drawable drawableM8029 = p110.C2240.m8029(this.f11729);
        if (drawableM8029 != null) {
            if (this.f11730 || this.f11731) {
                android.graphics.drawable.Drawable drawableMutate = p003.C0826.m4351(drawableM8029).mutate();
                if (this.f11730) {
                    p003.C0826.m4343(drawableMutate, this.f11726);
                }
                if (this.f11731) {
                    p003.C0826.m4352(drawableMutate, this.f11727);
                }
                if (drawableMutate.isStateful()) {
                    drawableMutate.setState(this.f11729.getDrawableState());
                }
                this.f11729.setButtonDrawable(drawableMutate);
            }
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m9726(android.content.res.ColorStateList colorStateList) {
        this.f11726 = colorStateList;
        this.f11730 = true;
        m9725();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.graphics.PorterDuff.Mode m9727() {
        return this.f11727;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m9728(android.util.AttributeSet attributeSet, int i) {
        int i2;
        int iM9569;
        int iM95610;
        android.content.Context context = this.f11729.getContext();
        int[] iArr = p078.C1691.f8623;
        p141.C2689 c2689M9561 = p141.C2689.m9561(context, attributeSet, iArr, i, 0);
        android.widget.CompoundButton compoundButton = this.f11729;
        p116.C2415.m8664(compoundButton, compoundButton.getContext(), iArr, attributeSet, c2689M9561.m9566(), i, 0);
        try {
            int i3 = p078.C1691.f8749;
            if (!c2689M9561.m9575(i3) || (iM95610 = c2689M9561.m9569(i3, 0)) == 0) {
                i2 = p078.C1691.f8747;
                if (c2689M9561.m9575(i2) && (iM9569 = c2689M9561.m9569(i2, 0)) != 0) {
                    android.widget.CompoundButton compoundButton2 = this.f11729;
                    compoundButton2.setButtonDrawable(p002.C0824.m4338(compoundButton2.getContext(), iM9569));
                }
            } else {
                try {
                    android.widget.CompoundButton compoundButton3 = this.f11729;
                    compoundButton3.setButtonDrawable(p002.C0824.m4338(compoundButton3.getContext(), iM95610));
                } catch (android.content.res.Resources.NotFoundException unused) {
                    i2 = p078.C1691.f8747;
                    if (c2689M9561.m9575(i2)) {
                        android.widget.CompoundButton compoundButton4 = this.f11729;
                        compoundButton4.setButtonDrawable(p002.C0824.m4338(compoundButton4.getContext(), iM9569));
                    }
                }
            }
            int i4 = p078.C1691.f8671;
            if (c2689M9561.m9575(i4)) {
                p110.C2240.m8028(this.f11729, c2689M9561.m9571(i4));
            }
            int i5 = p078.C1691.f8700;
            if (c2689M9561.m9575(i5)) {
                p110.C2240.m8030(this.f11729, p141.C2663.m9493(c2689M9561.m9577(i5, -1), null));
            }
        } finally {
            c2689M9561.m9573();
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int m9722(int i) {
        return i;
    }
}
