package p028;

/* JADX INFO: renamed from: ጿ.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1089 extends android.widget.FrameLayout {

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static final android.view.View.OnTouchListener f4795 = new p028.C1089.ViewOnTouchListenerC1090();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f4796;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final float f4797;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public android.graphics.PorterDuff.Mode f4798;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final float f4799;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.content.res.ColorStateList f4800;

    /* JADX INFO: renamed from: ጿ.㷘$Ⲩ, reason: contains not printable characters */
    public static class ViewOnTouchListenerC1090 implements android.view.View.OnTouchListener {
        @Override // android.view.View.OnTouchListener
        @android.annotation.SuppressLint({"ClickableViewAccessibility"})
        public boolean onTouch(android.view.View view, android.view.MotionEvent motionEvent) {
            return true;
        }
    }

    public C1089(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(p118.C2517.m9047(context, attributeSet, 0, 0), attributeSet);
        android.content.Context context2 = getContext();
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context2.obtainStyledAttributes(attributeSet, p012.C0874.f3945);
        int i = p012.C0874.f3867;
        if (typedArrayObtainStyledAttributes.hasValue(i)) {
            p116.C2415.m8648(this, typedArrayObtainStyledAttributes.getDimensionPixelSize(i, 0));
        }
        this.f4796 = typedArrayObtainStyledAttributes.getInt(p012.C0874.f4066, 0);
        this.f4797 = typedArrayObtainStyledAttributes.getFloat(p012.C0874.f3982, 1.0f);
        setBackgroundTintList(p058.C1345.m6177(context2, typedArrayObtainStyledAttributes, p012.C0874.f4046));
        setBackgroundTintMode(p101.C2093.m7571(typedArrayObtainStyledAttributes.getInt(p012.C0874.f4141, -1), android.graphics.PorterDuff.Mode.SRC_IN));
        this.f4799 = typedArrayObtainStyledAttributes.getFloat(p012.C0874.f4012, 1.0f);
        typedArrayObtainStyledAttributes.recycle();
        setOnTouchListener(f4795);
        setFocusable(true);
        if (getBackground() == null) {
            p116.C2415.m8717(this, m5209());
        }
    }

    public float getActionTextColorAlpha() {
        return this.f4799;
    }

    public int getAnimationMode() {
        return this.f4796;
    }

    public float getBackgroundOverlayColorAlpha() {
        return this.f4797;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        p116.C2415.m8720(this);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    public void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
    }

    public void setAnimationMode(int i) {
        this.f4796 = i;
    }

    @Override // android.view.View
    public void setBackground(android.graphics.drawable.Drawable drawable) {
        setBackgroundDrawable(drawable);
    }

    @Override // android.view.View
    public void setBackgroundDrawable(android.graphics.drawable.Drawable drawable) {
        if (drawable != null && this.f4800 != null) {
            drawable = p003.C0826.m4351(drawable.mutate());
            p003.C0826.m4343(drawable, this.f4800);
            p003.C0826.m4352(drawable, this.f4798);
        }
        super.setBackgroundDrawable(drawable);
    }

    @Override // android.view.View
    public void setBackgroundTintList(android.content.res.ColorStateList colorStateList) {
        this.f4800 = colorStateList;
        if (getBackground() != null) {
            android.graphics.drawable.Drawable drawableM4351 = p003.C0826.m4351(getBackground().mutate());
            p003.C0826.m4343(drawableM4351, colorStateList);
            p003.C0826.m4352(drawableM4351, this.f4798);
            if (drawableM4351 != getBackground()) {
                super.setBackgroundDrawable(drawableM4351);
            }
        }
    }

    @Override // android.view.View
    public void setBackgroundTintMode(android.graphics.PorterDuff.Mode mode) {
        this.f4798 = mode;
        if (getBackground() != null) {
            android.graphics.drawable.Drawable drawableM4351 = p003.C0826.m4351(getBackground().mutate());
            p003.C0826.m4352(drawableM4351, mode);
            if (drawableM4351 != getBackground()) {
                super.setBackgroundDrawable(drawableM4351);
            }
        }
    }

    @Override // android.view.View
    public void setOnClickListener(android.view.View.OnClickListener onClickListener) {
        setOnTouchListener(onClickListener != null ? null : f4795);
        super.setOnClickListener(onClickListener);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.graphics.drawable.Drawable m5209() {
        float dimension = getResources().getDimension(p012.C0875.f4170);
        android.graphics.drawable.GradientDrawable gradientDrawable = new android.graphics.drawable.GradientDrawable();
        gradientDrawable.setShape(0);
        gradientDrawable.setCornerRadius(dimension);
        gradientDrawable.setColor(p100.C2077.m7474(this, p012.C0869.f3814, p012.C0869.f3796, getBackgroundOverlayColorAlpha()));
        if (this.f4800 == null) {
            return p003.C0826.m4351(gradientDrawable);
        }
        android.graphics.drawable.Drawable drawableM4351 = p003.C0826.m4351(gradientDrawable);
        p003.C0826.m4343(drawableM4351, this.f4800);
        return drawableM4351;
    }

    public void setOnAttachStateChangeListener(p028.InterfaceC1086 interfaceC1086) {
    }

    public void setOnLayoutChangeListener(p028.InterfaceC1087 interfaceC1087) {
    }
}
