package androidx.recyclerview.widget;

/* JADX INFO: renamed from: androidx.recyclerview.widget.㿊, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0497 extends androidx.recyclerview.widget.AbstractC0446 {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public androidx.recyclerview.widget.AbstractC0452 f1988;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public androidx.recyclerview.widget.AbstractC0452 f1989;

    @Override // androidx.recyclerview.widget.AbstractC0446
    /* JADX INFO: renamed from: Խ */
    public android.view.View mo2191(androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395) {
        if (abstractC0395.canScrollVertically()) {
            return m2420(abstractC0395, m2421(abstractC0395));
        }
        if (abstractC0395.canScrollHorizontally()) {
            return m2420(abstractC0395, m2424(abstractC0395));
        }
        return null;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final android.view.View m2420(androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395, androidx.recyclerview.widget.AbstractC0452 abstractC0452) {
        int childCount = abstractC0395.getChildCount();
        android.view.View view = null;
        if (childCount == 0) {
            return null;
        }
        int iMo2231 = abstractC0452.mo2231() + (abstractC0452.mo2222() / 2);
        int i = Integer.MAX_VALUE;
        for (int i2 = 0; i2 < childCount; i2++) {
            android.view.View childAt = abstractC0395.getChildAt(i2);
            int iAbs = java.lang.Math.abs((abstractC0452.mo2225(childAt) + (abstractC0452.mo2232(childAt) / 2)) - iMo2231);
            if (iAbs < i) {
                view = childAt;
                i = iAbs;
            }
        }
        return view;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public final androidx.recyclerview.widget.AbstractC0452 m2421(androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395) {
        androidx.recyclerview.widget.AbstractC0452 abstractC0452 = this.f1988;
        if (abstractC0452 == null || abstractC0452.f1819 != abstractC0395) {
            this.f1988 = androidx.recyclerview.widget.AbstractC0452.m2215(abstractC0395);
        }
        return this.f1988;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public final int m2422(androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395, androidx.recyclerview.widget.AbstractC0452 abstractC0452, int i, int i2) {
        int[] iArrM2198 = m2198(i, i2);
        float fM2425 = m2425(abstractC0395, abstractC0452);
        if (fM2425 <= 0.0f) {
            return 0;
        }
        return java.lang.Math.round((java.lang.Math.abs(iArrM2198[0]) > java.lang.Math.abs(iArrM2198[1]) ? iArrM2198[0] : iArrM2198[1]) / fM2425);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.recyclerview.widget.AbstractC0446
    /* JADX INFO: renamed from: ᜩ */
    public int mo2192(androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395, int i, int i2) {
        int itemCount;
        android.view.View viewMo2191;
        int position;
        int i3;
        android.graphics.PointF pointFComputeScrollVectorForPosition;
        int iM2422;
        int iM2423;
        if (!(abstractC0395 instanceof androidx.recyclerview.widget.RecyclerView.AbstractC0421.InterfaceC0422) || (itemCount = abstractC0395.getItemCount()) == 0 || (viewMo2191 = mo2191(abstractC0395)) == null || (position = abstractC0395.getPosition(viewMo2191)) == -1 || (pointFComputeScrollVectorForPosition = ((androidx.recyclerview.widget.RecyclerView.AbstractC0421.InterfaceC0422) abstractC0395).computeScrollVectorForPosition((i3 = itemCount - 1))) == null) {
            return -1;
        }
        if (abstractC0395.canScrollHorizontally()) {
            iM2422 = m2422(abstractC0395, m2424(abstractC0395), i, 0);
            if (pointFComputeScrollVectorForPosition.x < 0.0f) {
                iM2422 = -iM2422;
            }
        } else {
            iM2422 = 0;
        }
        if (abstractC0395.canScrollVertically()) {
            iM2423 = m2422(abstractC0395, m2421(abstractC0395), 0, i2);
            if (pointFComputeScrollVectorForPosition.y < 0.0f) {
                iM2423 = -iM2423;
            }
        } else {
            iM2423 = 0;
        }
        if (abstractC0395.canScrollVertically()) {
            iM2422 = iM2423;
        }
        if (iM2422 == 0) {
            return -1;
        }
        int i4 = position + iM2422;
        int i5 = i4 >= 0 ? i4 : 0;
        return i5 >= itemCount ? i3 : i5;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public final int m2423(android.view.View view, androidx.recyclerview.widget.AbstractC0452 abstractC0452) {
        return (abstractC0452.mo2225(view) + (abstractC0452.mo2232(view) / 2)) - (abstractC0452.mo2231() + (abstractC0452.mo2222() / 2));
    }

    @Override // androidx.recyclerview.widget.AbstractC0446
    /* JADX INFO: renamed from: ⰼ */
    public int[] mo2194(androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395, android.view.View view) {
        int[] iArr = new int[2];
        if (abstractC0395.canScrollHorizontally()) {
            iArr[0] = m2423(view, m2424(abstractC0395));
        } else {
            iArr[0] = 0;
        }
        if (abstractC0395.canScrollVertically()) {
            iArr[1] = m2423(view, m2421(abstractC0395));
            return iArr;
        }
        iArr[1] = 0;
        return iArr;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public final androidx.recyclerview.widget.AbstractC0452 m2424(androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395) {
        androidx.recyclerview.widget.AbstractC0452 abstractC0452 = this.f1989;
        if (abstractC0452 == null || abstractC0452.f1819 != abstractC0395) {
            this.f1989 = androidx.recyclerview.widget.AbstractC0452.m2216(abstractC0395);
        }
        return this.f1989;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final float m2425(androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395, androidx.recyclerview.widget.AbstractC0452 abstractC0452) {
        int childCount = abstractC0395.getChildCount();
        if (childCount == 0) {
            return 1.0f;
        }
        android.view.View view = null;
        int i = Integer.MIN_VALUE;
        int i2 = Integer.MAX_VALUE;
        android.view.View view2 = null;
        for (int i3 = 0; i3 < childCount; i3++) {
            android.view.View childAt = abstractC0395.getChildAt(i3);
            int position = abstractC0395.getPosition(childAt);
            if (position != -1) {
                if (position < i2) {
                    view = childAt;
                    i2 = position;
                }
                if (position > i) {
                    view2 = childAt;
                    i = position;
                }
            }
        }
        if (view == null || view2 == null) {
            return 1.0f;
        }
        int iMax = java.lang.Math.max(abstractC0452.mo2227(view), abstractC0452.mo2227(view2)) - java.lang.Math.min(abstractC0452.mo2225(view), abstractC0452.mo2225(view2));
        if (iMax == 0) {
            return 1.0f;
        }
        return (iMax * 1.0f) / ((i - i2) + 1);
    }
}
