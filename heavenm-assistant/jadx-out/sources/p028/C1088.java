package p028;

/* JADX INFO: renamed from: ጿ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1088 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p028.C1091.InterfaceC1092 f4794;

    public C1088(com.google.android.material.behavior.SwipeDismissBehavior<?> swipeDismissBehavior) {
        swipeDismissBehavior.m2839(0.1f);
        swipeDismissBehavior.m2842(0.6f);
        swipeDismissBehavior.m2840(0);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m5207(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, android.view.View view, android.view.MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            if (coordinatorLayout.m698(view, (int) motionEvent.getX(), (int) motionEvent.getY())) {
                p028.C1091.m5210().m5216(this.f4794);
            }
        } else if (actionMasked == 1 || actionMasked == 3) {
            p028.C1091.m5210().m5212(this.f4794);
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public boolean m5208(android.view.View view) {
        return view instanceof p028.C1089;
    }
}
