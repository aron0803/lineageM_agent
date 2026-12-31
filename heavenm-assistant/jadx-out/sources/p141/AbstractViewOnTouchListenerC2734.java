package p141;

/* JADX INFO: renamed from: 䆛.㻷, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractViewOnTouchListenerC2734 implements android.view.View.OnTouchListener, android.view.View.OnAttachStateChangeListener {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean f11741;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int f11742;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final float f11743;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final int f11744;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public java.lang.Runnable f11745;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public java.lang.Runnable f11746;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final int f11747;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final int[] f11748 = new int[2];

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final android.view.View f11749;

    /* JADX INFO: renamed from: 䆛.㻷$ᡋ, reason: contains not printable characters */
    public class RunnableC2735 implements java.lang.Runnable {
        public RunnableC2735() {
        }

        @Override // java.lang.Runnable
        public void run() {
            p141.AbstractViewOnTouchListenerC2734.this.m9756();
        }
    }

    /* JADX INFO: renamed from: 䆛.㻷$Ⲩ, reason: contains not printable characters */
    public class RunnableC2736 implements java.lang.Runnable {
        public RunnableC2736() {
        }

        @Override // java.lang.Runnable
        public void run() {
            android.view.ViewParent parent = p141.AbstractViewOnTouchListenerC2734.this.f11749.getParent();
            if (parent != null) {
                parent.requestDisallowInterceptTouchEvent(true);
            }
        }
    }

    public AbstractViewOnTouchListenerC2734(android.view.View view) {
        this.f11749 = view;
        view.setLongClickable(true);
        view.addOnAttachStateChangeListener(this);
        this.f11743 = android.view.ViewConfiguration.get(view.getContext()).getScaledTouchSlop();
        int tapTimeout = android.view.ViewConfiguration.getTapTimeout();
        this.f11744 = tapTimeout;
        this.f11747 = (tapTimeout + android.view.ViewConfiguration.getLongPressTimeout()) / 2;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static boolean m9750(android.view.View view, float f, float f2, float f3) {
        float f4 = -f3;
        return f >= f4 && f2 >= f4 && f < ((float) (view.getRight() - view.getLeft())) + f3 && f2 < ((float) (view.getBottom() - view.getTop())) + f3;
    }

    @Override // android.view.View.OnTouchListener
    public boolean onTouch(android.view.View view, android.view.MotionEvent motionEvent) {
        boolean z;
        boolean z2 = this.f11741;
        if (z2) {
            z = m9752(motionEvent) || !mo624();
        } else {
            z = m9754(motionEvent) && mo231();
            if (z) {
                long jUptimeMillis = android.os.SystemClock.uptimeMillis();
                android.view.MotionEvent motionEventObtain = android.view.MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 3, 0.0f, 0.0f, 0);
                this.f11749.onTouchEvent(motionEventObtain);
                motionEventObtain.recycle();
            }
        }
        this.f11741 = z;
        return z || z2;
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public void onViewDetachedFromWindow(android.view.View view) {
        this.f11741 = false;
        this.f11742 = -1;
        java.lang.Runnable runnable = this.f11745;
        if (runnable != null) {
            this.f11749.removeCallbacks(runnable);
        }
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final boolean m9751(android.view.View view, android.view.MotionEvent motionEvent) {
        int[] iArr = this.f11748;
        view.getLocationOnScreen(iArr);
        motionEvent.offsetLocation(iArr[0], iArr[1]);
        return true;
    }

    /* JADX INFO: renamed from: ᡋ */
    public abstract p131.InterfaceC2583 mo230();

    /* JADX INFO: renamed from: ⰼ */
    public abstract boolean mo231();

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final boolean m9752(android.view.MotionEvent motionEvent) {
        p141.C2742 c2742;
        android.view.View view = this.f11749;
        p131.InterfaceC2583 interfaceC2583Mo230 = mo230();
        if (interfaceC2583Mo230 != null && interfaceC2583Mo230.mo270() && (c2742 = (p141.C2742) interfaceC2583Mo230.mo265()) != null && c2742.isShown()) {
            android.view.MotionEvent motionEventObtainNoHistory = android.view.MotionEvent.obtainNoHistory(motionEvent);
            m9751(view, motionEventObtainNoHistory);
            m9755(c2742, motionEventObtainNoHistory);
            boolean zMo9542 = c2742.mo9542(motionEventObtainNoHistory, this.f11742);
            motionEventObtainNoHistory.recycle();
            int actionMasked = motionEvent.getActionMasked();
            boolean z = (actionMasked == 1 || actionMasked == 3) ? false : true;
            if (zMo9542 && z) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m9753() {
        java.lang.Runnable runnable = this.f11746;
        if (runnable != null) {
            this.f11749.removeCallbacks(runnable);
        }
        java.lang.Runnable runnable2 = this.f11745;
        if (runnable2 != null) {
            this.f11749.removeCallbacks(runnable2);
        }
    }

    /* JADX WARN: Code duplicated, block: B:20:0x003d  */
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final boolean m9754(android.view.MotionEvent motionEvent) {
        android.view.View view = this.f11749;
        if (!view.isEnabled()) {
            return false;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.f11742 = motionEvent.getPointerId(0);
            if (this.f11745 == null) {
                this.f11745 = new p141.AbstractViewOnTouchListenerC2734.RunnableC2736();
            }
            view.postDelayed(this.f11745, this.f11744);
            if (this.f11746 == null) {
                this.f11746 = new p141.AbstractViewOnTouchListenerC2734.RunnableC2735();
            }
            view.postDelayed(this.f11746, this.f11747);
        } else if (actionMasked == 1) {
            m9753();
        } else if (actionMasked == 2) {
            int iFindPointerIndex = motionEvent.findPointerIndex(this.f11742);
            if (iFindPointerIndex >= 0 && !m9750(view, motionEvent.getX(iFindPointerIndex), motionEvent.getY(iFindPointerIndex), this.f11743)) {
                m9753();
                view.getParent().requestDisallowInterceptTouchEvent(true);
                return true;
            }
        } else if (actionMasked == 3) {
            m9753();
        }
        return false;
    }

    /* JADX INFO: renamed from: 㷘 */
    public boolean mo624() {
        p131.InterfaceC2583 interfaceC2583Mo230 = mo230();
        if (interfaceC2583Mo230 == null || !interfaceC2583Mo230.mo270()) {
            return true;
        }
        interfaceC2583Mo230.dismiss();
        return true;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final boolean m9755(android.view.View view, android.view.MotionEvent motionEvent) {
        int[] iArr = this.f11748;
        view.getLocationOnScreen(iArr);
        motionEvent.offsetLocation(-iArr[0], -iArr[1]);
        return true;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m9756() {
        m9753();
        android.view.View view = this.f11749;
        if (view.isEnabled() && !view.isLongClickable() && mo231()) {
            view.getParent().requestDisallowInterceptTouchEvent(true);
            long jUptimeMillis = android.os.SystemClock.uptimeMillis();
            android.view.MotionEvent motionEventObtain = android.view.MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 3, 0.0f, 0.0f, 0);
            view.onTouchEvent(motionEventObtain);
            motionEventObtain.recycle();
            this.f11741 = true;
        }
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public void onViewAttachedToWindow(android.view.View view) {
    }
}
