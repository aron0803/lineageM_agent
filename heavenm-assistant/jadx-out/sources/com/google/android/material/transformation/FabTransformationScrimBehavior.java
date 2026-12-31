package com.google.android.material.transformation;

/* JADX INFO: loaded from: classes.dex */
@java.lang.Deprecated
public class FabTransformationScrimBehavior extends com.google.android.material.transformation.ExpandableTransformationBehavior {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p018.C0987 f3140;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p018.C0987 f3141;

    /* JADX INFO: renamed from: com.google.android.material.transformation.FabTransformationScrimBehavior$Ⲩ, reason: contains not printable characters */
    public class C0724 extends android.animation.AnimatorListenerAdapter {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f3142;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ boolean f3144;

        public C0724(boolean z, android.view.View view) {
            this.f3144 = z;
            this.f3142 = view;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            if (this.f3144) {
                return;
            }
            this.f3142.setVisibility(4);
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(android.animation.Animator animator) {
            if (this.f3144) {
                this.f3142.setVisibility(0);
            }
        }
    }

    public FabTransformationScrimBehavior() {
        this.f3140 = new p018.C0987(75L, 150L);
        this.f3141 = new p018.C0987(0L, 150L);
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public final void m3582(android.view.View view, boolean z, boolean z2, java.util.List<android.animation.Animator> list, java.util.List<android.animation.Animator.AnimatorListener> list2) {
        android.animation.ObjectAnimator objectAnimatorOfFloat;
        p018.C0987 c0987 = z ? this.f3140 : this.f3141;
        if (z) {
            if (!z2) {
                view.setAlpha(0.0f);
            }
            objectAnimatorOfFloat = android.animation.ObjectAnimator.ofFloat(view, (android.util.Property<android.view.View, java.lang.Float>) android.view.View.ALPHA, 1.0f);
        } else {
            objectAnimatorOfFloat = android.animation.ObjectAnimator.ofFloat(view, (android.util.Property<android.view.View, java.lang.Float>) android.view.View.ALPHA, 0.0f);
        }
        c0987.m4903(objectAnimatorOfFloat);
        list.add(objectAnimatorOfFloat);
    }

    @Override // com.google.android.material.transformation.ExpandableTransformationBehavior
    /* JADX INFO: renamed from: ᯤ */
    public android.animation.AnimatorSet mo3559(android.view.View view, android.view.View view2, boolean z, boolean z2) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        m3582(view2, z, z2, arrayList, new java.util.ArrayList());
        android.animation.AnimatorSet animatorSet = new android.animation.AnimatorSet();
        p018.C0988.m4907(animatorSet, arrayList);
        animatorSet.addListener(new com.google.android.material.transformation.FabTransformationScrimBehavior.C0724(z, view2));
        return animatorSet;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 㔋 */
    public boolean mo726(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, android.view.View view, android.view.MotionEvent motionEvent) {
        return super.mo726(coordinatorLayout, view, motionEvent);
    }

    @Override // com.google.android.material.transformation.ExpandableBehavior, androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 䊌 */
    public boolean mo738(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, android.view.View view, android.view.View view2) {
        return view2 instanceof com.google.android.material.floatingactionbutton.FloatingActionButton;
    }

    public FabTransformationScrimBehavior(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f3140 = new p018.C0987(75L, 150L);
        this.f3141 = new p018.C0987(0L, 150L);
    }
}
