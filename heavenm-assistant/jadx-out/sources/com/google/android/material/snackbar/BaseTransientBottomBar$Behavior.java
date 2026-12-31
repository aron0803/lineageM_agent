package com.google.android.material.snackbar;

/* JADX INFO: loaded from: classes.dex */
public class BaseTransientBottomBar$Behavior extends com.google.android.material.behavior.SwipeDismissBehavior<android.view.View> {

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final p028.C1088 f2967 = new p028.C1088(this);

    @Override // com.google.android.material.behavior.SwipeDismissBehavior, androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 㭈 */
    public boolean mo730(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, android.view.View view, android.view.MotionEvent motionEvent) {
        this.f2967.m5207(coordinatorLayout, view, motionEvent);
        return super.mo730(coordinatorLayout, view, motionEvent);
    }

    @Override // com.google.android.material.behavior.SwipeDismissBehavior
    /* JADX INFO: renamed from: 䀻 */
    public boolean mo2844(android.view.View view) {
        return this.f2967.m5208(view);
    }
}
