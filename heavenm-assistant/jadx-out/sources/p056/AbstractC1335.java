package p056;

/* JADX INFO: renamed from: ᨈ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC1335<V extends android.view.View> extends p056.C1334<V> {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int f6334;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int f6335;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean f6336;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f6337;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.lang.Runnable f6338;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public android.view.VelocityTracker f6339;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.widget.OverScroller f6340;

    /* JADX INFO: renamed from: ᨈ.Ⲩ$Ⲩ, reason: contains not printable characters */
    public class RunnableC1336 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final androidx.coordinatorlayout.widget.CoordinatorLayout f6341;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final V f6342;

        public RunnableC1336(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v) {
            this.f6341 = coordinatorLayout;
            this.f6342 = v;
        }

        @Override // java.lang.Runnable
        public void run() {
            android.widget.OverScroller overScroller;
            if (this.f6342 == null || (overScroller = p056.AbstractC1335.this.f6340) == null) {
                return;
            }
            if (!overScroller.computeScrollOffset()) {
                p056.AbstractC1335.this.mo2798(this.f6341, this.f6342);
                return;
            }
            p056.AbstractC1335 abstractC1335 = p056.AbstractC1335.this;
            abstractC1335.m6143(this.f6341, this.f6342, abstractC1335.f6340.getCurrY());
            p116.C2415.m8700(this.f6342, this);
        }
    }

    public AbstractC1335() {
        this.f6337 = -1;
        this.f6335 = -1;
    }

    /* JADX INFO: renamed from: ܟ */
    public int mo2785(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, int i, int i2, int i3) {
        int iM9805;
        int iMo2818 = mo2818();
        if (i2 == 0 || iMo2818 < i2 || iMo2818 > i3 || iMo2818 == (iM9805 = p143.C2758.m9805(i, i2, i3))) {
            return 0;
        }
        mo2817(iM9805);
        return iMo2818 - iM9805;
    }

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public final int m6140(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, int i, int i2, int i3) {
        return mo2785(coordinatorLayout, v, mo2803() - i, i2, i3);
    }

    /* JADX INFO: renamed from: ሧ */
    public int mo2788(V v) {
        return -v.getHeight();
    }

    /* JADX INFO: renamed from: ᓕ */
    public int mo2790(V v) {
        return v.getHeight();
    }

    /* JADX INFO: renamed from: ᚑ */
    public boolean mo2792(V v) {
        return false;
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public final boolean m6141(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, int i, int i2, float f) {
        java.lang.Runnable runnable = this.f6338;
        if (runnable != null) {
            v.removeCallbacks(runnable);
            this.f6338 = null;
        }
        if (this.f6340 == null) {
            this.f6340 = new android.widget.OverScroller(v.getContext());
        }
        this.f6340.fling(0, mo2818(), 0, java.lang.Math.round(f), 0, 0, i, i2);
        if (!this.f6340.computeScrollOffset()) {
            mo2798(coordinatorLayout, v);
            return false;
        }
        p056.AbstractC1335.RunnableC1336 runnableC1336 = new p056.AbstractC1335.RunnableC1336(coordinatorLayout, v);
        this.f6338 = runnableC1336;
        p116.C2415.m8700(v, runnableC1336);
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:27:0x007a  */
    /* JADX WARN: Code duplicated, block: B:30:0x0084  */
    /* JADX WARN: Code duplicated, block: B:33:0x008b A[ADDED_TO_REGION] */
    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 㔋 */
    public boolean mo726(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.MotionEvent motionEvent) {
        boolean z;
        android.view.VelocityTracker velocityTracker;
        android.view.VelocityTracker velocityTracker2;
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 1) {
            android.view.VelocityTracker velocityTracker3 = this.f6339;
            if (velocityTracker3 != null) {
                velocityTracker3.addMovement(motionEvent);
                this.f6339.computeCurrentVelocity(1000);
                m6141(coordinatorLayout, v, -mo2790(v), 0, this.f6339.getYVelocity(this.f6337));
                z = true;
            }
            this.f6336 = false;
            this.f6337 = -1;
            velocityTracker = this.f6339;
            if (velocityTracker != null) {
                velocityTracker.recycle();
                this.f6339 = null;
            }
            velocityTracker2 = this.f6339;
            if (velocityTracker2 != null) {
                velocityTracker2.addMovement(motionEvent);
            }
            if (this.f6336) {
            }
        }
        if (actionMasked == 2) {
            int iFindPointerIndex = motionEvent.findPointerIndex(this.f6337);
            if (iFindPointerIndex == -1) {
                return false;
            }
            int y = (int) motionEvent.getY(iFindPointerIndex);
            int i = this.f6334 - y;
            this.f6334 = y;
            m6140(coordinatorLayout, v, i, mo2788(v), 0);
        } else if (actionMasked != 3) {
            if (actionMasked == 6) {
                int i2 = motionEvent.getActionIndex() == 0 ? 1 : 0;
                this.f6337 = motionEvent.getPointerId(i2);
                this.f6334 = (int) (motionEvent.getY(i2) + 0.5f);
            }
        }
        z = false;
        velocityTracker2 = this.f6339;
        if (velocityTracker2 != null) {
            velocityTracker2.addMovement(motionEvent);
        }
        return !this.f6336 || z;
        z = false;
        this.f6336 = false;
        this.f6337 = -1;
        velocityTracker = this.f6339;
        if (velocityTracker != null) {
            velocityTracker.recycle();
            this.f6339 = null;
        }
        velocityTracker2 = this.f6339;
        if (velocityTracker2 != null) {
            velocityTracker2.addMovement(motionEvent);
        }
        if (this.f6336) {
        }
    }

    /* JADX INFO: renamed from: 㘣 */
    public int mo2803() {
        return mo2818();
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public final void m6142() {
        if (this.f6339 == null) {
            this.f6339 = android.view.VelocityTracker.obtain();
        }
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 㭈 */
    public boolean mo730(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.MotionEvent motionEvent) {
        int iFindPointerIndex;
        if (this.f6335 < 0) {
            this.f6335 = android.view.ViewConfiguration.get(coordinatorLayout.getContext()).getScaledTouchSlop();
        }
        if (motionEvent.getActionMasked() == 2 && this.f6336) {
            int i = this.f6337;
            if (i == -1 || (iFindPointerIndex = motionEvent.findPointerIndex(i)) == -1) {
                return false;
            }
            int y = (int) motionEvent.getY(iFindPointerIndex);
            if (java.lang.Math.abs(y - this.f6334) > this.f6335) {
                this.f6334 = y;
                return true;
            }
        }
        if (motionEvent.getActionMasked() == 0) {
            this.f6337 = -1;
            int x = (int) motionEvent.getX();
            int y2 = (int) motionEvent.getY();
            boolean z = mo2792(v) && coordinatorLayout.m698(v, x, y2);
            this.f6336 = z;
            if (z) {
                this.f6334 = y2;
                this.f6337 = motionEvent.getPointerId(0);
                m6142();
                android.widget.OverScroller overScroller = this.f6340;
                if (overScroller != null && !overScroller.isFinished()) {
                    this.f6340.abortAnimation();
                    return true;
                }
            }
        }
        android.view.VelocityTracker velocityTracker = this.f6339;
        if (velocityTracker != null) {
            velocityTracker.addMovement(motionEvent);
        }
        return false;
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public int m6143(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, int i) {
        return mo2785(coordinatorLayout, v, i, Integer.MIN_VALUE, Integer.MAX_VALUE);
    }

    public AbstractC1335(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f6337 = -1;
        this.f6335 = -1;
    }

    /* JADX INFO: renamed from: ₪ */
    public void mo2798(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v) {
    }
}
