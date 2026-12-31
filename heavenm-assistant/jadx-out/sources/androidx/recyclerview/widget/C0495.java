package androidx.recyclerview.widget;

/* JADX INFO: renamed from: androidx.recyclerview.widget.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0495 extends androidx.recyclerview.widget.RecyclerView.AbstractC0421 {

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public float f1979;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public android.graphics.PointF f1980;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final android.util.DisplayMetrics f1981;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final android.view.animation.LinearInterpolator f1978 = new android.view.animation.LinearInterpolator();

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final android.view.animation.DecelerateInterpolator f1982 = new android.view.animation.DecelerateInterpolator();

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public boolean f1983 = false;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public int f1977 = 0;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public int f1976 = 0;

    public C0495(android.content.Context context) {
        this.f1981 = context.getResources().getDisplayMetrics();
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public int m2407() {
        android.graphics.PointF pointF = this.f1980;
        if (pointF == null) {
            return 0;
        }
        float f = pointF.x;
        if (f == 0.0f) {
            return 0;
        }
        return f > 0.0f ? 1 : -1;
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final int m2408(int i, int i2) {
        int i3 = i - i2;
        if (i * i3 <= 0) {
            return 0;
        }
        return i3;
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public void m2409(androidx.recyclerview.widget.RecyclerView.AbstractC0421.C0423 c0423) {
        android.graphics.PointF pointFM2013 = m2013(m2012());
        if (pointFM2013 == null || (pointFM2013.x == 0.0f && pointFM2013.y == 0.0f)) {
            c0423.m2022(m2012());
            m2006();
            return;
        }
        m2008(pointFM2013);
        this.f1980 = pointFM2013;
        this.f1977 = (int) (pointFM2013.x * 10000.0f);
        this.f1976 = (int) (pointFM2013.y * 10000.0f);
        c0423.m2025((int) (this.f1977 * 1.2f), (int) (this.f1976 * 1.2f), (int) (m2410(10000) * 1.2f), this.f1978);
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public int m2410(int i) {
        return (int) java.lang.Math.ceil(java.lang.Math.abs(i) * m2416());
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0421
    /* JADX INFO: renamed from: ᔫ */
    public void mo2007(android.view.View view, androidx.recyclerview.widget.RecyclerView.C0401 c0401, androidx.recyclerview.widget.RecyclerView.AbstractC0421.C0423 c0423) {
        int iM2413 = m2413(view, m2407());
        int iM2414 = m2414(view, m2415());
        int iM2411 = m2411((int) java.lang.Math.sqrt((iM2413 * iM2413) + (iM2414 * iM2414)));
        if (iM2411 > 0) {
            c0423.m2025(-iM2413, -iM2414, iM2411, this.f1982);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0421
    /* JADX INFO: renamed from: ᠰ */
    public void mo2009() {
        this.f1976 = 0;
        this.f1977 = 0;
        this.f1980 = null;
    }

    /* JADX INFO: renamed from: Ṝ */
    public float mo2202(android.util.DisplayMetrics displayMetrics) {
        return 25.0f / displayMetrics.densityDpi;
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public int m2411(int i) {
        return (int) java.lang.Math.ceil(((double) m2410(i)) / 0.3356d);
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public int m2412(int i, int i2, int i3, int i4, int i5) {
        if (i5 == -1) {
            return i3 - i;
        }
        if (i5 != 0) {
            if (i5 == 1) {
                return i4 - i2;
            }
            throw new java.lang.IllegalArgumentException("snap preference should be one of the constants defined in SmoothScroller, starting with SNAP_");
        }
        int i6 = i3 - i;
        if (i6 > 0) {
            return i6;
        }
        int i7 = i4 - i2;
        if (i7 < 0) {
            return i7;
        }
        return 0;
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public int m2413(android.view.View view, int i) {
        androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395M2021 = m2021();
        if (abstractC0395M2021 == null || !abstractC0395M2021.canScrollHorizontally()) {
            return 0;
        }
        androidx.recyclerview.widget.RecyclerView.C0426 c0426 = (androidx.recyclerview.widget.RecyclerView.C0426) view.getLayoutParams();
        return m2412(abstractC0395M2021.getDecoratedLeft(view) - ((android.view.ViewGroup.MarginLayoutParams) c0426).leftMargin, abstractC0395M2021.getDecoratedRight(view) + ((android.view.ViewGroup.MarginLayoutParams) c0426).rightMargin, abstractC0395M2021.getPaddingLeft(), abstractC0395M2021.getWidth() - abstractC0395M2021.getPaddingRight(), i);
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public int m2414(android.view.View view, int i) {
        androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395M2021 = m2021();
        if (abstractC0395M2021 == null || !abstractC0395M2021.canScrollVertically()) {
            return 0;
        }
        androidx.recyclerview.widget.RecyclerView.C0426 c0426 = (androidx.recyclerview.widget.RecyclerView.C0426) view.getLayoutParams();
        return m2412(abstractC0395M2021.getDecoratedTop(view) - ((android.view.ViewGroup.MarginLayoutParams) c0426).topMargin, abstractC0395M2021.getDecoratedBottom(view) + ((android.view.ViewGroup.MarginLayoutParams) c0426).bottomMargin, abstractC0395M2021.getPaddingTop(), abstractC0395M2021.getHeight() - abstractC0395M2021.getPaddingBottom(), i);
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public int m2415() {
        android.graphics.PointF pointF = this.f1980;
        if (pointF == null) {
            return 0;
        }
        float f = pointF.y;
        if (f == 0.0f) {
            return 0;
        }
        return f > 0.0f ? 1 : -1;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0421
    /* JADX INFO: renamed from: 㿊 */
    public void mo2017(int i, int i2, androidx.recyclerview.widget.RecyclerView.C0401 c0401, androidx.recyclerview.widget.RecyclerView.AbstractC0421.C0423 c0423) {
        if (m2011() == 0) {
            m2006();
            return;
        }
        this.f1977 = m2408(this.f1977, i);
        int iM2408 = m2408(this.f1976, i2);
        this.f1976 = iM2408;
        if (this.f1977 == 0 && iM2408 == 0) {
            m2409(c0423);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0421
    /* JADX INFO: renamed from: 䆛 */
    public void mo2020() {
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public final float m2416() {
        if (!this.f1983) {
            this.f1979 = mo2202(this.f1981);
            this.f1983 = true;
        }
        return this.f1979;
    }
}
