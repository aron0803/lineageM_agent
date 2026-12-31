package p070;

/* JADX INFO: renamed from: Ὗ.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1559 extends p070.AbstractC1515 {

    /* JADX INFO: renamed from: Ὗ.㷘$ᡋ, reason: contains not printable characters */
    public static class C1560 extends android.animation.AnimatorListenerAdapter {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public boolean f8176 = false;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.view.View f8177;

        public C1560(android.view.View view) {
            this.f8177 = view;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            p070.C1562.m6699(this.f8177, 1.0f);
            if (this.f8176) {
                this.f8177.setLayerType(0, null);
            }
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(android.animation.Animator animator) {
            if (p116.C2415.m8661(this.f8177) && this.f8177.getLayerType() == 0) {
                this.f8176 = true;
                this.f8177.setLayerType(2, null);
            }
        }
    }

    /* JADX INFO: renamed from: Ὗ.㷘$Ⲩ, reason: contains not printable characters */
    public class C1561 extends p070.C1575 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f8179;

        public C1561(android.view.View view) {
            this.f8179 = view;
        }

        @Override // p070.AbstractC1565.InterfaceC1568
        /* JADX INFO: renamed from: 䊌 */
        public void mo6621(p070.AbstractC1565 abstractC1565) {
            p070.C1562.m6699(this.f8179, 1.0f);
            p070.C1562.m6698(this.f8179);
            abstractC1565.mo6591(this);
        }
    }

    public C1559(int i) {
        m6623(i);
    }

    /* JADX INFO: renamed from: ᱼ, reason: contains not printable characters */
    public static float m6691(p070.C1549 c1549, float f) {
        java.lang.Float f2;
        return (c1549 == null || (f2 = (java.lang.Float) c1549.f8168.get("android:fade:transitionAlpha")) == null) ? f : f2.floatValue();
    }

    @Override // p070.AbstractC1515
    /* JADX INFO: renamed from: ᑯ */
    public android.animation.Animator mo6625(android.view.ViewGroup viewGroup, android.view.View view, p070.C1549 c1549, p070.C1549 c15410) {
        p070.C1562.m6702(view);
        return m6692(view, m6691(c1549, 1.0f), 0.0f);
    }

    @Override // p070.AbstractC1515, p070.AbstractC1565
    /* JADX INFO: renamed from: 㭈 */
    public void mo6612(p070.C1549 c1549) {
        super.mo6612(c1549);
        c1549.f8168.put("android:fade:transitionAlpha", java.lang.Float.valueOf(p070.C1562.m6696(c1549.f8166)));
    }

    /* JADX INFO: renamed from: 㵑, reason: contains not printable characters */
    public final android.animation.Animator m6692(android.view.View view, float f, float f2) {
        if (f == f2) {
            return null;
        }
        p070.C1562.m6699(view, f);
        android.animation.ObjectAnimator objectAnimatorOfFloat = android.animation.ObjectAnimator.ofFloat(view, p070.C1562.f8180, f2);
        objectAnimatorOfFloat.addListener(new p070.C1559.C1560(view));
        mo6605(new p070.C1559.C1561(view));
        return objectAnimatorOfFloat;
    }

    @Override // p070.AbstractC1515
    /* JADX INFO: renamed from: 㾪 */
    public android.animation.Animator mo6629(android.view.ViewGroup viewGroup, android.view.View view, p070.C1549 c1549, p070.C1549 c15410) {
        float fM6691 = m6691(c1549, 0.0f);
        return m6692(view, fM6691 != 1.0f ? fM6691 : 0.0f, 1.0f);
    }
}
