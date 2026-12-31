package com.google.android.material.behavior;

/* JADX INFO: loaded from: classes.dex */
public class HideBottomViewOnScrollBehavior<V extends android.view.View> extends androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165<V> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f2506;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f2507;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int f2508;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.view.ViewPropertyAnimator f2509;

    /* JADX INFO: renamed from: com.google.android.material.behavior.HideBottomViewOnScrollBehavior$Ⲩ, reason: contains not printable characters */
    public class C0570 extends android.animation.AnimatorListenerAdapter {
        public C0570() {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            com.google.android.material.behavior.HideBottomViewOnScrollBehavior.this.f2509 = null;
        }
    }

    public HideBottomViewOnScrollBehavior() {
        this.f2508 = 0;
        this.f2506 = 2;
        this.f2507 = 0;
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public void m2832(V v) {
        if (this.f2506 == 1) {
            return;
        }
        android.view.ViewPropertyAnimator viewPropertyAnimator = this.f2509;
        if (viewPropertyAnimator != null) {
            viewPropertyAnimator.cancel();
            v.clearAnimation();
        }
        this.f2506 = 1;
        m2835(v, this.f2508 + this.f2507, 175L, p018.C0991.f4548);
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public void m2833(V v, int i) {
        this.f2507 = i;
        if (this.f2506 == 1) {
            v.setTranslationY(this.f2508 + i);
        }
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 㧷 */
    public void mo727(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.View view, int i, int i2, int i3, int i4, int i5, int[] iArr) {
        if (i2 > 0) {
            m2832(v);
        } else if (i2 < 0) {
            m2834(v);
        }
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public void m2834(V v) {
        if (this.f2506 == 2) {
            return;
        }
        android.view.ViewPropertyAnimator viewPropertyAnimator = this.f2509;
        if (viewPropertyAnimator != null) {
            viewPropertyAnimator.cancel();
            v.clearAnimation();
        }
        this.f2506 = 2;
        m2835(v, 0, 225L, p018.C0991.f4550);
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public final void m2835(V v, int i, long j, android.animation.TimeInterpolator timeInterpolator) {
        this.f2509 = v.animate().translationY(i).setInterpolator(timeInterpolator).setDuration(j).setListener(new com.google.android.material.behavior.HideBottomViewOnScrollBehavior.C0570());
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 㿊 */
    public boolean mo733(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, int i) {
        this.f2508 = v.getMeasuredHeight() + ((android.view.ViewGroup.MarginLayoutParams) v.getLayoutParams()).bottomMargin;
        return super.mo733(coordinatorLayout, v, i);
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 䇄 */
    public boolean mo737(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.View view, android.view.View view2, int i, int i2) {
        return i == 2;
    }

    public HideBottomViewOnScrollBehavior(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f2508 = 0;
        this.f2506 = 2;
        this.f2507 = 0;
    }
}
