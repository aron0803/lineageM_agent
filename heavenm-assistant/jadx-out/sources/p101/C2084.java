package p101;

/* JADX INFO: renamed from: 㛩.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2084 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.util.ArrayList<p101.C2084.C2085> f9832 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p101.C2084.C2085 f9830 = null;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.animation.ValueAnimator f9831 = null;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final android.animation.Animator.AnimatorListener f9833 = new p101.C2084.C2086();

    /* JADX INFO: renamed from: 㛩.ⱍ$ᡋ, reason: contains not printable characters */
    public static class C2085 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final android.animation.ValueAnimator f9834;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final int[] f9835;

        public C2085(int[] iArr, android.animation.ValueAnimator valueAnimator) {
            this.f9835 = iArr;
            this.f9834 = valueAnimator;
        }
    }

    /* JADX INFO: renamed from: 㛩.ⱍ$Ⲩ, reason: contains not printable characters */
    public class C2086 extends android.animation.AnimatorListenerAdapter {
        public C2086() {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            p101.C2084 c2084 = p101.C2084.this;
            if (c2084.f9831 == animator) {
                c2084.f9831 = null;
            }
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m7502(int[] iArr, android.animation.ValueAnimator valueAnimator) {
        p101.C2084.C2085 c2085 = new p101.C2084.C2085(iArr, valueAnimator);
        valueAnimator.addListener(this.f9833);
        this.f9832.add(c2085);
    }
}
