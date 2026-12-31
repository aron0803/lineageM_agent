package com.google.android.material.transformation;

/* JADX INFO: loaded from: classes.dex */
@java.lang.Deprecated
public abstract class ExpandableTransformationBehavior extends com.google.android.material.transformation.ExpandableBehavior {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.animation.AnimatorSet f3119;

    /* JADX INFO: renamed from: com.google.android.material.transformation.ExpandableTransformationBehavior$Ⲩ, reason: contains not printable characters */
    public class C0718 extends android.animation.AnimatorListenerAdapter {
        public C0718() {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            com.google.android.material.transformation.ExpandableTransformationBehavior.this.f3119 = null;
        }
    }

    public ExpandableTransformationBehavior() {
    }

    @Override // com.google.android.material.transformation.ExpandableBehavior
    /* JADX INFO: renamed from: ᚑ */
    public boolean mo3555(android.view.View view, android.view.View view2, boolean z, boolean z2) {
        android.animation.AnimatorSet animatorSet = this.f3119;
        boolean z3 = animatorSet != null;
        if (z3) {
            animatorSet.cancel();
        }
        android.animation.AnimatorSet animatorSetMo3559 = mo3559(view, view2, z, z3);
        this.f3119 = animatorSetMo3559;
        animatorSetMo3559.addListener(new com.google.android.material.transformation.ExpandableTransformationBehavior.C0718());
        this.f3119.start();
        if (!z2) {
            this.f3119.end();
        }
        return true;
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public abstract android.animation.AnimatorSet mo3559(android.view.View view, android.view.View view2, boolean z, boolean z2);

    public ExpandableTransformationBehavior(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
    }
}
