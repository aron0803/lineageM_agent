package p018;

/* JADX INFO: renamed from: ఓ.ᜩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0987 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public long f4540;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.animation.TimeInterpolator f4541;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public long f4542;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f4543;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f4544;

    public C0987(long j, long j2) {
        this.f4541 = null;
        this.f4543 = 0;
        this.f4544 = 1;
        this.f4542 = j;
        this.f4540 = j2;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p018.C0987 m4899(android.animation.ValueAnimator valueAnimator) {
        p018.C0987 c0987 = new p018.C0987(valueAnimator.getStartDelay(), valueAnimator.getDuration(), m4900(valueAnimator));
        c0987.f4543 = valueAnimator.getRepeatCount();
        c0987.f4544 = valueAnimator.getRepeatMode();
        return c0987;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static android.animation.TimeInterpolator m4900(android.animation.ValueAnimator valueAnimator) {
        android.animation.TimeInterpolator interpolator = valueAnimator.getInterpolator();
        if ((interpolator instanceof android.view.animation.AccelerateDecelerateInterpolator) || interpolator == null) {
            return p018.C0991.f4547;
        }
        if (interpolator instanceof android.view.animation.AccelerateInterpolator) {
            return p018.C0991.f4548;
        }
        return interpolator instanceof android.view.animation.DecelerateInterpolator ? p018.C0991.f4550 : interpolator;
    }

    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof p018.C0987)) {
            return false;
        }
        p018.C0987 c0987 = (p018.C0987) obj;
        if (m4902() == c0987.m4902() && m4905() == c0987.m4905() && m4904() == c0987.m4904() && m4901() == c0987.m4901()) {
            return m4906().getClass().equals(c0987.m4906().getClass());
        }
        return false;
    }

    public int hashCode() {
        return (((((((((int) (m4902() ^ (m4902() >>> 32))) * 31) + ((int) (m4905() ^ (m4905() >>> 32)))) * 31) + m4906().getClass().hashCode()) * 31) + m4904()) * 31) + m4901();
    }

    public java.lang.String toString() {
        return '\n' + getClass().getName() + '{' + java.lang.Integer.toHexString(java.lang.System.identityHashCode(this)) + " delay: " + m4902() + " duration: " + m4905() + " interpolator: " + m4906().getClass() + " repeatCount: " + m4904() + " repeatMode: " + m4901() + "}\n";
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int m4901() {
        return this.f4544;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public long m4902() {
        return this.f4542;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m4903(android.animation.Animator animator) {
        animator.setStartDelay(m4902());
        animator.setDuration(m4905());
        animator.setInterpolator(m4906());
        if (animator instanceof android.animation.ValueAnimator) {
            android.animation.ValueAnimator valueAnimator = (android.animation.ValueAnimator) animator;
            valueAnimator.setRepeatCount(m4904());
            valueAnimator.setRepeatMode(m4901());
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int m4904() {
        return this.f4543;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public long m4905() {
        return this.f4540;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.animation.TimeInterpolator m4906() {
        android.animation.TimeInterpolator timeInterpolator = this.f4541;
        return timeInterpolator != null ? timeInterpolator : p018.C0991.f4547;
    }

    public C0987(long j, long j2, android.animation.TimeInterpolator timeInterpolator) {
        this.f4543 = 0;
        this.f4544 = 1;
        this.f4542 = j;
        this.f4540 = j2;
        this.f4541 = timeInterpolator;
    }
}
