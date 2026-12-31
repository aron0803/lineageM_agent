package p116;

/* JADX INFO: renamed from: 㳪.ܟ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class ViewTreeObserverOnPreDrawListenerC2389 implements android.view.ViewTreeObserver.OnPreDrawListener, android.view.View.OnAttachStateChangeListener {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.view.View f10961;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.view.ViewTreeObserver f10962;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final java.lang.Runnable f10963;

    public ViewTreeObserverOnPreDrawListenerC2389(android.view.View view, java.lang.Runnable runnable) {
        this.f10961 = view;
        this.f10962 = view.getViewTreeObserver();
        this.f10963 = runnable;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static p116.ViewTreeObserverOnPreDrawListenerC2389 m8607(android.view.View view, java.lang.Runnable runnable) {
        if (view == null) {
            throw new java.lang.NullPointerException("view == null");
        }
        if (runnable == null) {
            throw new java.lang.NullPointerException("runnable == null");
        }
        p116.ViewTreeObserverOnPreDrawListenerC2389 viewTreeObserverOnPreDrawListenerC2389 = new p116.ViewTreeObserverOnPreDrawListenerC2389(view, runnable);
        view.getViewTreeObserver().addOnPreDrawListener(viewTreeObserverOnPreDrawListenerC2389);
        view.addOnAttachStateChangeListener(viewTreeObserverOnPreDrawListenerC2389);
        return viewTreeObserverOnPreDrawListenerC2389;
    }

    @Override // android.view.ViewTreeObserver.OnPreDrawListener
    public boolean onPreDraw() {
        m8608();
        this.f10963.run();
        return true;
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public void onViewAttachedToWindow(android.view.View view) {
        this.f10962 = view.getViewTreeObserver();
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public void onViewDetachedFromWindow(android.view.View view) {
        m8608();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m8608() {
        if (this.f10962.isAlive()) {
            this.f10962.removeOnPreDrawListener(this);
        } else {
            this.f10961.getViewTreeObserver().removeOnPreDrawListener(this);
        }
        this.f10961.removeOnAttachStateChangeListener(this);
    }
}
