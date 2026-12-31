package com.google.android.material.transformation;

/* JADX INFO: loaded from: classes.dex */
@java.lang.Deprecated
public abstract class ExpandableBehavior extends androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165<android.view.View> {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int f3114;

    /* JADX INFO: renamed from: com.google.android.material.transformation.ExpandableBehavior$Ⲩ, reason: contains not printable characters */
    public class ViewTreeObserverOnPreDrawListenerC0717 implements android.view.ViewTreeObserver.OnPreDrawListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f3115;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ int f3116;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ p126.InterfaceC2567 f3117;

        public ViewTreeObserverOnPreDrawListenerC0717(android.view.View view, int i, p126.InterfaceC2567 interfaceC2567) {
            this.f3115 = view;
            this.f3116 = i;
            this.f3117 = interfaceC2567;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // android.view.ViewTreeObserver.OnPreDrawListener
        public boolean onPreDraw() {
            this.f3115.getViewTreeObserver().removeOnPreDrawListener(this);
            if (com.google.android.material.transformation.ExpandableBehavior.this.f3114 == this.f3116) {
                com.google.android.material.transformation.ExpandableBehavior expandableBehavior = com.google.android.material.transformation.ExpandableBehavior.this;
                p126.InterfaceC2567 interfaceC2567 = this.f3117;
                expandableBehavior.mo3555((android.view.View) interfaceC2567, this.f3115, interfaceC2567.mo3317(), false);
            }
            return false;
        }
    }

    public ExpandableBehavior() {
        this.f3114 = 0;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: Խ */
    public boolean mo710(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, android.view.View view, android.view.View view2) {
        p126.InterfaceC2567 interfaceC2567 = (p126.InterfaceC2567) view2;
        if (!m3557(interfaceC2567.mo3317())) {
            return false;
        }
        this.f3114 = interfaceC2567.mo3317() ? 1 : 2;
        return mo3555((android.view.View) interfaceC2567, view, interfaceC2567.mo3317(), true);
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public abstract boolean mo3555(android.view.View view, android.view.View view2, boolean z, boolean z2);

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public p126.InterfaceC2567 m3556(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, android.view.View view) {
        java.util.List<android.view.View> listM673 = coordinatorLayout.m673(view);
        int size = listM673.size();
        for (int i = 0; i < size; i++) {
            android.view.View view2 = listM673.get(i);
            if (mo738(coordinatorLayout, view, view2)) {
                return (p126.InterfaceC2567) view2;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public final boolean m3557(boolean z) {
        if (!z) {
            return this.f3114 == 1;
        }
        int i = this.f3114;
        return i == 0 || i == 2;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 㿊 */
    public boolean mo733(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, android.view.View view, int i) {
        p126.InterfaceC2567 interfaceC2567M3556;
        if (p116.C2415.m8656(view) || (interfaceC2567M3556 = m3556(coordinatorLayout, view)) == null || !m3557(interfaceC2567M3556.mo3317())) {
            return false;
        }
        int i2 = interfaceC2567M3556.mo3317() ? 1 : 2;
        this.f3114 = i2;
        view.getViewTreeObserver().addOnPreDrawListener(new com.google.android.material.transformation.ExpandableBehavior.ViewTreeObserverOnPreDrawListenerC0717(view, i2, interfaceC2567M3556));
        return false;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 䊌 */
    public abstract boolean mo738(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, android.view.View view, android.view.View view2);

    public ExpandableBehavior(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f3114 = 0;
    }
}
