package com.google.android.material.appbar;

/* JADX INFO: loaded from: classes.dex */
public class MaterialToolbar extends androidx.appcompat.widget.Toolbar {

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public static final int f2505 = p012.C0876.f4213;

    public MaterialToolbar(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, p012.C0869.f3816);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        p124.C2537.m9084(this);
    }

    @Override // android.view.View
    public void setElevation(float f) {
        super.setElevation(f);
        p124.C2537.m9083(this, f);
    }

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public final void m2830(android.content.Context context) {
        android.graphics.drawable.Drawable background = getBackground();
        if (background == null || (background instanceof android.graphics.drawable.ColorDrawable)) {
            p124.C2544 c2544 = new p124.C2544();
            c2544.m9113(android.content.res.ColorStateList.valueOf(background != null ? ((android.graphics.drawable.ColorDrawable) background).getColor() : 0));
            c2544.m9126(context);
            c2544.m9096(p116.C2415.m8703(this));
            p116.C2415.m8717(this, c2544);
        }
    }

    public MaterialToolbar(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(p118.C2517.m9047(context, attributeSet, i, f2505), attributeSet, i);
        m2830(getContext());
    }
}
