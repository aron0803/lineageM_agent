package androidx.recyclerview.widget;

/* JADX INFO: renamed from: androidx.recyclerview.widget.ܓ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0445 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static int m2188(androidx.recyclerview.widget.RecyclerView.C0401 c0401, androidx.recyclerview.widget.AbstractC0452 abstractC0452, android.view.View view, android.view.View view2, androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395, boolean z, boolean z2) {
        if (abstractC0395.getChildCount() == 0 || c0401.m1870() == 0 || view == null || view2 == null) {
            return 0;
        }
        int iMax = z2 ? java.lang.Math.max(0, (c0401.m1870() - java.lang.Math.max(abstractC0395.getPosition(view), abstractC0395.getPosition(view2))) - 1) : java.lang.Math.max(0, java.lang.Math.min(abstractC0395.getPosition(view), abstractC0395.getPosition(view2)));
        if (z) {
            return java.lang.Math.round((iMax * (java.lang.Math.abs(abstractC0452.mo2227(view2) - abstractC0452.mo2225(view)) / (java.lang.Math.abs(abstractC0395.getPosition(view) - abstractC0395.getPosition(view2)) + 1))) + (abstractC0452.mo2231() - abstractC0452.mo2225(view)));
        }
        return iMax;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static int m2189(androidx.recyclerview.widget.RecyclerView.C0401 c0401, androidx.recyclerview.widget.AbstractC0452 abstractC0452, android.view.View view, android.view.View view2, androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395, boolean z) {
        if (abstractC0395.getChildCount() == 0 || c0401.m1870() == 0 || view == null || view2 == null) {
            return 0;
        }
        if (!z) {
            return c0401.m1870();
        }
        return (int) (((abstractC0452.mo2227(view2) - abstractC0452.mo2225(view)) / (java.lang.Math.abs(abstractC0395.getPosition(view) - abstractC0395.getPosition(view2)) + 1)) * c0401.m1870());
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static int m2190(androidx.recyclerview.widget.RecyclerView.C0401 c0401, androidx.recyclerview.widget.AbstractC0452 abstractC0452, android.view.View view, android.view.View view2, androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395, boolean z) {
        if (abstractC0395.getChildCount() == 0 || c0401.m1870() == 0 || view == null || view2 == null) {
            return 0;
        }
        if (!z) {
            return java.lang.Math.abs(abstractC0395.getPosition(view) - abstractC0395.getPosition(view2)) + 1;
        }
        return java.lang.Math.min(abstractC0452.mo2222(), abstractC0452.mo2227(view2) - abstractC0452.mo2225(view));
    }
}
