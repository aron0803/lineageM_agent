package p064;

/* JADX INFO: renamed from: ᶳ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1478 {

    /* JADX INFO: renamed from: ᶳ.Ⲩ$Ⲩ, reason: contains not printable characters */
    public static class C1479 extends android.animation.AnimatorListenerAdapter {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ p064.InterfaceC1480 f7902;

        public C1479(p064.InterfaceC1480 interfaceC1480) {
            this.f7902 = interfaceC1480;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            this.f7902.mo5663();
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(android.animation.Animator animator) {
            this.f7902.mo5662();
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static android.animation.Animator.AnimatorListener m6484(p064.InterfaceC1480 interfaceC1480) {
        return new p064.C1478.C1479(interfaceC1480);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static android.animation.Animator m6485(p064.InterfaceC1480 interfaceC1480, float f, float f2, float f3) {
        android.animation.ObjectAnimator objectAnimatorOfObject = android.animation.ObjectAnimator.ofObject(interfaceC1480, (android.util.Property<p064.InterfaceC1480, V>) p064.InterfaceC1480.C1482.f7905, (android.animation.TypeEvaluator) p064.InterfaceC1480.C1481.f7903, (java.lang.Object[]) new p064.InterfaceC1480.C1485[]{new p064.InterfaceC1480.C1485(f, f2, f3)});
        p064.InterfaceC1480.C1485 revealInfo = interfaceC1480.getRevealInfo();
        if (revealInfo == null) {
            throw new java.lang.IllegalStateException("Caller must set a non-null RevealInfo before calling this.");
        }
        android.animation.Animator animatorCreateCircularReveal = android.view.ViewAnimationUtils.createCircularReveal((android.view.View) interfaceC1480, (int) f, (int) f2, revealInfo.f7908, f3);
        android.animation.AnimatorSet animatorSet = new android.animation.AnimatorSet();
        animatorSet.playTogether(objectAnimatorOfObject, animatorCreateCircularReveal);
        return animatorSet;
    }
}
