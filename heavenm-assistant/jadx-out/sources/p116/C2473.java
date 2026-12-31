package p116;

/* JADX INFO: renamed from: 㳪.㜿, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2473 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.view.View> f11021;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.Runnable f11019 = null;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.lang.Runnable f11020 = null;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f11022 = -1;

    /* JADX INFO: renamed from: 㳪.㜿$ᡋ, reason: contains not printable characters */
    public class C2474 implements android.animation.ValueAnimator.AnimatorUpdateListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f11023;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ p116.InterfaceC2392 f11025;

        public C2474(p116.InterfaceC2392 interfaceC2392, android.view.View view) {
            this.f11025 = interfaceC2392;
            this.f11023 = view;
        }

        @Override // android.animation.ValueAnimator.AnimatorUpdateListener
        public void onAnimationUpdate(android.animation.ValueAnimator valueAnimator) {
            this.f11025.mo8452(this.f11023);
        }
    }

    /* JADX INFO: renamed from: 㳪.㜿$Ⲩ, reason: contains not printable characters */
    public class C2475 extends android.animation.AnimatorListenerAdapter {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f11026;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ p116.InterfaceC2462 f11028;

        public C2475(p116.InterfaceC2462 interfaceC2462, android.view.View view) {
            this.f11028 = interfaceC2462;
            this.f11026 = view;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationCancel(android.animation.Animator animator) {
            this.f11028.mo660(this.f11026);
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            this.f11028.mo658(this.f11026);
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(android.animation.Animator animator) {
            this.f11028.mo659(this.f11026);
        }
    }

    public C2473(android.view.View view) {
        this.f11021 = new java.lang.ref.WeakReference<>(view);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public p116.C2473 m8937(long j) {
        android.view.View view = this.f11021.get();
        if (view != null) {
            view.animate().setStartDelay(j);
        }
        return this;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public p116.C2473 m8938(p116.InterfaceC2392 interfaceC2392) {
        android.view.View view = this.f11021.get();
        if (view != null) {
            view.animate().setUpdateListener(interfaceC2392 != null ? new p116.C2473.C2474(interfaceC2392, view) : null);
        }
        return this;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m8939() {
        android.view.View view = this.f11021.get();
        if (view != null) {
            view.animate().cancel();
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public long m8940() {
        android.view.View view = this.f11021.get();
        if (view != null) {
            return view.animate().getDuration();
        }
        return 0L;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p116.C2473 m8941(p116.InterfaceC2462 interfaceC2462) {
        android.view.View view = this.f11021.get();
        if (view != null) {
            m8943(view, interfaceC2462);
        }
        return this;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p116.C2473 m8942(float f) {
        android.view.View view = this.f11021.get();
        if (view != null) {
            view.animate().alpha(f);
        }
        return this;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final void m8943(android.view.View view, p116.InterfaceC2462 interfaceC2462) {
        if (interfaceC2462 != null) {
            view.animate().setListener(new p116.C2473.C2475(interfaceC2462, view));
        } else {
            view.animate().setListener(null);
        }
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public p116.C2473 m8944(float f) {
        android.view.View view = this.f11021.get();
        if (view != null) {
            view.animate().translationY(f);
        }
        return this;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p116.C2473 m8945(long j) {
        android.view.View view = this.f11021.get();
        if (view != null) {
            view.animate().setDuration(j);
        }
        return this;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m8946() {
        android.view.View view = this.f11021.get();
        if (view != null) {
            view.animate().start();
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public p116.C2473 m8947(android.view.animation.Interpolator interpolator) {
        android.view.View view = this.f11021.get();
        if (view != null) {
            view.animate().setInterpolator(interpolator);
        }
        return this;
    }
}
