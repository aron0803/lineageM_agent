package p063;

/* JADX INFO: renamed from: Ჯ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1475 extends com.google.android.material.floatingactionbutton.C0664 {
    public C1475(com.google.android.material.floatingactionbutton.FloatingActionButton floatingActionButton, p089.InterfaceC1773 interfaceC1773) {
        super(floatingActionButton, interfaceC1773);
    }

    /* JADX INFO: renamed from: ࠇ, reason: contains not printable characters */
    public final android.animation.Animator m6483(float f, float f2) {
        android.animation.AnimatorSet animatorSet = new android.animation.AnimatorSet();
        animatorSet.play(android.animation.ObjectAnimator.ofFloat(this.f2905, "elevation", f).setDuration(0L)).with(android.animation.ObjectAnimator.ofFloat(this.f2905, (android.util.Property<com.google.android.material.floatingactionbutton.FloatingActionButton, java.lang.Float>) android.view.View.TRANSLATION_Z, f2).setDuration(100L));
        animatorSet.setInterpolator(com.google.android.material.floatingactionbutton.C0664.f2898);
        return animatorSet;
    }

    @Override // com.google.android.material.floatingactionbutton.C0664
    /* JADX INFO: renamed from: ฝ */
    public void mo3358(android.graphics.Rect rect) {
        if (this.f2901.mo3337()) {
            super.mo3358(rect);
        } else if (m3375()) {
            rect.set(0, 0, 0, 0);
        } else {
            int sizeDimension = (this.f2925 - this.f2905.getSizeDimension()) / 2;
            rect.set(sizeDimension, sizeDimension, sizeDimension, sizeDimension);
        }
    }

    @Override // com.google.android.material.floatingactionbutton.C0664
    /* JADX INFO: renamed from: ᤖ */
    public boolean mo3370() {
        return this.f2901.mo3337() || !m3375();
    }

    @Override // com.google.android.material.floatingactionbutton.C0664
    /* JADX INFO: renamed from: 㔋 */
    public void mo3381(float f, float f2, float f3) {
        int i = android.os.Build.VERSION.SDK_INT;
        android.animation.StateListAnimator stateListAnimator = new android.animation.StateListAnimator();
        stateListAnimator.addState(com.google.android.material.floatingactionbutton.C0664.f2897, m6483(f, f3));
        stateListAnimator.addState(com.google.android.material.floatingactionbutton.C0664.f2895, m6483(f, f2));
        stateListAnimator.addState(com.google.android.material.floatingactionbutton.C0664.f2893, m6483(f, f2));
        stateListAnimator.addState(com.google.android.material.floatingactionbutton.C0664.f2896, m6483(f, f2));
        android.animation.AnimatorSet animatorSet = new android.animation.AnimatorSet();
        java.util.ArrayList arrayList = new java.util.ArrayList();
        arrayList.add(android.animation.ObjectAnimator.ofFloat(this.f2905, "elevation", f).setDuration(0L));
        if (i <= 24) {
            com.google.android.material.floatingactionbutton.FloatingActionButton floatingActionButton = this.f2905;
            arrayList.add(android.animation.ObjectAnimator.ofFloat(floatingActionButton, (android.util.Property<com.google.android.material.floatingactionbutton.FloatingActionButton, java.lang.Float>) android.view.View.TRANSLATION_Z, floatingActionButton.getTranslationZ()).setDuration(100L));
        }
        arrayList.add(android.animation.ObjectAnimator.ofFloat(this.f2905, (android.util.Property<com.google.android.material.floatingactionbutton.FloatingActionButton, java.lang.Float>) android.view.View.TRANSLATION_Z, 0.0f).setDuration(100L));
        animatorSet.playSequentially((android.animation.Animator[]) arrayList.toArray(new android.animation.Animator[0]));
        animatorSet.setInterpolator(com.google.android.material.floatingactionbutton.C0664.f2898);
        stateListAnimator.addState(com.google.android.material.floatingactionbutton.C0664.f2894, animatorSet);
        stateListAnimator.addState(com.google.android.material.floatingactionbutton.C0664.f2892, m6483(0.0f, 0.0f));
        this.f2905.setStateListAnimator(stateListAnimator);
        if (mo3370()) {
            m3385();
        }
    }

    @Override // com.google.android.material.floatingactionbutton.C0664
    /* JADX INFO: renamed from: 㨒 */
    public boolean mo3387() {
        return false;
    }

    @Override // com.google.android.material.floatingactionbutton.C0664
    /* JADX INFO: renamed from: 䂼 */
    public void mo3397(android.content.res.ColorStateList colorStateList) {
        android.graphics.drawable.Drawable drawable = this.f2911;
        if (drawable instanceof android.graphics.drawable.RippleDrawable) {
            ((android.graphics.drawable.RippleDrawable) drawable).setColor(p073.C1601.m6781(colorStateList));
        } else {
            super.mo3397(colorStateList);
        }
    }

    @Override // com.google.android.material.floatingactionbutton.C0664
    /* JADX INFO: renamed from: 䆛 */
    public float mo3400() {
        return this.f2905.getElevation();
    }

    @Override // com.google.android.material.floatingactionbutton.C0664
    /* JADX INFO: renamed from: 䇄 */
    public void mo3402() {
        m3385();
    }

    @Override // com.google.android.material.floatingactionbutton.C0664
    /* JADX INFO: renamed from: խ */
    public void mo3353() {
    }

    @Override // com.google.android.material.floatingactionbutton.C0664
    /* JADX INFO: renamed from: ᓶ */
    public void mo3364() {
    }

    @Override // com.google.android.material.floatingactionbutton.C0664
    /* JADX INFO: renamed from: ཝ */
    public void mo3360(int[] iArr) {
    }
}
