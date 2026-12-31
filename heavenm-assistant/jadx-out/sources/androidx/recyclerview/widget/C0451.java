package androidx.recyclerview.widget;

/* JADX INFO: renamed from: androidx.recyclerview.widget.ᜩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0451 implements androidx.recyclerview.widget.InterfaceC0444 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final androidx.recyclerview.widget.InterfaceC0444 f1816 = new androidx.recyclerview.widget.C0451();

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static float m2213(androidx.recyclerview.widget.RecyclerView recyclerView, android.view.View view) {
        int childCount = recyclerView.getChildCount();
        float f = 0.0f;
        for (int i = 0; i < childCount; i++) {
            android.view.View childAt = recyclerView.getChildAt(i);
            if (childAt != view) {
                float fM8703 = p116.C2415.m8703(childAt);
                if (fM8703 > f) {
                    f = fM8703;
                }
            }
        }
        return f;
    }

    @Override // androidx.recyclerview.widget.InterfaceC0444
    /* JADX INFO: renamed from: ᡋ */
    public void mo2184(android.view.View view) {
    }

    @Override // androidx.recyclerview.widget.InterfaceC0444
    /* JADX INFO: renamed from: ⰼ */
    public void mo2185(android.graphics.Canvas canvas, androidx.recyclerview.widget.RecyclerView recyclerView, android.view.View view, float f, float f2, int i, boolean z) {
    }

    @Override // androidx.recyclerview.widget.InterfaceC0444
    /* JADX INFO: renamed from: Ⲩ */
    public void mo2186(android.view.View view) {
        int i = p006.C0846.f3696;
        java.lang.Object tag = view.getTag(i);
        if (tag instanceof java.lang.Float) {
            p116.C2415.m8648(view, ((java.lang.Float) tag).floatValue());
        }
        view.setTag(i, null);
        view.setTranslationX(0.0f);
        view.setTranslationY(0.0f);
    }

    @Override // androidx.recyclerview.widget.InterfaceC0444
    /* JADX INFO: renamed from: 㷘 */
    public void mo2187(android.graphics.Canvas canvas, androidx.recyclerview.widget.RecyclerView recyclerView, android.view.View view, float f, float f2, int i, boolean z) {
        if (z) {
            int i2 = p006.C0846.f3696;
            if (view.getTag(i2) == null) {
                java.lang.Float fValueOf = java.lang.Float.valueOf(p116.C2415.m8703(view));
                p116.C2415.m8648(view, m2213(recyclerView, view) + 1.0f);
                view.setTag(i2, fValueOf);
            }
        }
        view.setTranslationX(f);
        view.setTranslationY(f2);
    }
}
