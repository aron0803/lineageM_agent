package com.google.android.material.transformation;

/* JADX INFO: loaded from: classes.dex */
@java.lang.Deprecated
public class FabTransformationSheetBehavior extends com.google.android.material.transformation.FabTransformationBehavior {

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public java.util.Map<android.view.View, java.lang.Integer> f3145;

    public FabTransformationSheetBehavior() {
    }

    @Override // com.google.android.material.transformation.FabTransformationBehavior
    /* JADX INFO: renamed from: ࠇ */
    public com.google.android.material.transformation.FabTransformationBehavior.C0723 mo3562(android.content.Context context, boolean z) {
        int i = z ? p012.C0872.f3860 : p012.C0872.f3858;
        com.google.android.material.transformation.FabTransformationBehavior.C0723 c0723 = new com.google.android.material.transformation.FabTransformationBehavior.C0723();
        c0723.f3139 = p018.C0986.m4891(context, i);
        c0723.f3138 = new p018.C0995(17, 0.0f, 0.0f);
        return c0723;
    }

    @Override // com.google.android.material.transformation.ExpandableTransformationBehavior, com.google.android.material.transformation.ExpandableBehavior
    /* JADX INFO: renamed from: ᚑ */
    public boolean mo3555(android.view.View view, android.view.View view2, boolean z, boolean z2) {
        m3583(view2, z);
        return super.mo3555(view, view2, z, z2);
    }

    /* JADX INFO: renamed from: 䆚, reason: contains not printable characters */
    public final void m3583(android.view.View view, boolean z) {
        android.view.ViewParent parent = view.getParent();
        if (parent instanceof androidx.coordinatorlayout.widget.CoordinatorLayout) {
            androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout = (androidx.coordinatorlayout.widget.CoordinatorLayout) parent;
            int childCount = coordinatorLayout.getChildCount();
            if (z) {
                this.f3145 = new java.util.HashMap(childCount);
            }
            for (int i = 0; i < childCount; i++) {
                android.view.View childAt = coordinatorLayout.getChildAt(i);
                boolean z2 = (childAt.getLayoutParams() instanceof androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) && (((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) childAt.getLayoutParams()).m747() instanceof com.google.android.material.transformation.FabTransformationScrimBehavior);
                if (childAt != view && !z2) {
                    if (z) {
                        this.f3145.put(childAt, java.lang.Integer.valueOf(childAt.getImportantForAccessibility()));
                        p116.C2415.m8654(childAt, 4);
                    } else {
                        java.util.Map<android.view.View, java.lang.Integer> map = this.f3145;
                        if (map != null && map.containsKey(childAt)) {
                            p116.C2415.m8654(childAt, this.f3145.get(childAt).intValue());
                        }
                    }
                }
            }
            if (z) {
                return;
            }
            this.f3145 = null;
        }
    }

    public FabTransformationSheetBehavior(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
    }
}
