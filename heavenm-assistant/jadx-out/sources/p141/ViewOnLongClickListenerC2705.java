package p141;

/* JADX INFO: renamed from: 䆛.ⷞ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class ViewOnLongClickListenerC2705 implements android.view.View.OnLongClickListener, android.view.View.OnHoverListener, android.view.View.OnAttachStateChangeListener {

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static p141.ViewOnLongClickListenerC2705 f11634;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static p141.ViewOnLongClickListenerC2705 f11635;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int f11636;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public p141.C2721 f11637;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.view.View f11638;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.lang.CharSequence f11639;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f11641;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final int f11642;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean f11643;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final java.lang.Runnable f11644 = new p141.ViewOnLongClickListenerC2705.RunnableC2707();

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final java.lang.Runnable f11640 = new p141.ViewOnLongClickListenerC2705.RunnableC2706();

    /* JADX INFO: renamed from: 䆛.ⷞ$ᡋ, reason: contains not printable characters */
    public class RunnableC2706 implements java.lang.Runnable {
        public RunnableC2706() {
        }

        @Override // java.lang.Runnable
        public void run() {
            p141.ViewOnLongClickListenerC2705.this.m9645();
        }
    }

    /* JADX INFO: renamed from: 䆛.ⷞ$Ⲩ, reason: contains not printable characters */
    public class RunnableC2707 implements java.lang.Runnable {
        public RunnableC2707() {
        }

        @Override // java.lang.Runnable
        public void run() {
            p141.ViewOnLongClickListenerC2705.this.m9647(false);
        }
    }

    public ViewOnLongClickListenerC2705(android.view.View view, java.lang.CharSequence charSequence) {
        this.f11638 = view;
        this.f11639 = charSequence;
        this.f11642 = p116.C2408.m8628(android.view.ViewConfiguration.get(view.getContext()));
        m9644();
        view.setOnLongClickListener(this);
        view.setOnHoverListener(this);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static void m9641(android.view.View view, java.lang.CharSequence charSequence) {
        p141.ViewOnLongClickListenerC2705 viewOnLongClickListenerC2705 = f11634;
        if (viewOnLongClickListenerC2705 != null && viewOnLongClickListenerC2705.f11638 == view) {
            m9642(null);
        }
        if (!android.text.TextUtils.isEmpty(charSequence)) {
            new p141.ViewOnLongClickListenerC2705(view, charSequence);
            return;
        }
        p141.ViewOnLongClickListenerC2705 viewOnLongClickListenerC2706 = f11635;
        if (viewOnLongClickListenerC2706 != null && viewOnLongClickListenerC2706.f11638 == view) {
            viewOnLongClickListenerC2706.m9645();
        }
        view.setOnLongClickListener(null);
        view.setLongClickable(false);
        view.setOnHoverListener(null);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static void m9642(p141.ViewOnLongClickListenerC2705 viewOnLongClickListenerC2705) {
        p141.ViewOnLongClickListenerC2705 viewOnLongClickListenerC2706 = f11634;
        if (viewOnLongClickListenerC2706 != null) {
            viewOnLongClickListenerC2706.m9646();
        }
        f11634 = viewOnLongClickListenerC2705;
        if (viewOnLongClickListenerC2705 != null) {
            viewOnLongClickListenerC2705.m9648();
        }
    }

    @Override // android.view.View.OnHoverListener
    public boolean onHover(android.view.View view, android.view.MotionEvent motionEvent) {
        if (this.f11637 != null && this.f11643) {
            return false;
        }
        android.view.accessibility.AccessibilityManager accessibilityManager = (android.view.accessibility.AccessibilityManager) this.f11638.getContext().getSystemService("accessibility");
        if (accessibilityManager.isEnabled() && accessibilityManager.isTouchExplorationEnabled()) {
            return false;
        }
        int action = motionEvent.getAction();
        if (action != 7) {
            if (action == 10) {
                m9644();
                m9645();
            }
        } else if (this.f11638.isEnabled() && this.f11637 == null && m9643(motionEvent)) {
            m9642(this);
        }
        return false;
    }

    @Override // android.view.View.OnLongClickListener
    public boolean onLongClick(android.view.View view) {
        this.f11641 = view.getWidth() / 2;
        this.f11636 = view.getHeight() / 2;
        m9647(true);
        return true;
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public void onViewDetachedFromWindow(android.view.View view) {
        m9645();
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final boolean m9643(android.view.MotionEvent motionEvent) {
        int x = (int) motionEvent.getX();
        int y = (int) motionEvent.getY();
        if (java.lang.Math.abs(x - this.f11641) <= this.f11642 && java.lang.Math.abs(y - this.f11636) <= this.f11642) {
            return false;
        }
        this.f11641 = x;
        this.f11636 = y;
        return true;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final void m9644() {
        this.f11641 = Integer.MAX_VALUE;
        this.f11636 = Integer.MAX_VALUE;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m9645() {
        if (f11635 == this) {
            f11635 = null;
            p141.C2721 c2721 = this.f11637;
            if (c2721 != null) {
                c2721.m9686();
                this.f11637 = null;
                m9644();
                this.f11638.removeOnAttachStateChangeListener(this);
            }
        }
        if (f11634 == this) {
            m9642(null);
        }
        this.f11638.removeCallbacks(this.f11640);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m9646() {
        this.f11638.removeCallbacks(this.f11644);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m9647(boolean z) {
        long longPressTimeout;
        long j;
        long j2;
        if (p116.C2415.m8685(this.f11638)) {
            m9642(null);
            p141.ViewOnLongClickListenerC2705 viewOnLongClickListenerC2705 = f11635;
            if (viewOnLongClickListenerC2705 != null) {
                viewOnLongClickListenerC2705.m9645();
            }
            f11635 = this;
            this.f11643 = z;
            p141.C2721 c2721 = new p141.C2721(this.f11638.getContext());
            this.f11637 = c2721;
            c2721.m9689(this.f11638, this.f11641, this.f11636, this.f11643, this.f11639);
            this.f11638.addOnAttachStateChangeListener(this);
            if (this.f11643) {
                j2 = 2500;
            } else {
                if ((p116.C2415.m8669(this.f11638) & 1) == 1) {
                    longPressTimeout = android.view.ViewConfiguration.getLongPressTimeout();
                    j = 3000;
                } else {
                    longPressTimeout = android.view.ViewConfiguration.getLongPressTimeout();
                    j = 15000;
                }
                j2 = j - longPressTimeout;
            }
            this.f11638.removeCallbacks(this.f11640);
            this.f11638.postDelayed(this.f11640, j2);
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final void m9648() {
        this.f11638.postDelayed(this.f11644, android.view.ViewConfiguration.getLongPressTimeout());
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public void onViewAttachedToWindow(android.view.View view) {
    }
}
