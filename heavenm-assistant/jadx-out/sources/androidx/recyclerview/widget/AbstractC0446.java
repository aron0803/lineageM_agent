package androidx.recyclerview.widget;

/* JADX INFO: renamed from: androidx.recyclerview.widget.ฝ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0446 extends androidx.recyclerview.widget.RecyclerView.AbstractC0413 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.widget.Scroller f1806;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final androidx.recyclerview.widget.RecyclerView.AbstractC0417 f1807 = new androidx.recyclerview.widget.AbstractC0446.C0448();

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public androidx.recyclerview.widget.RecyclerView f1808;

    /* JADX INFO: renamed from: androidx.recyclerview.widget.ฝ$ᡋ, reason: contains not printable characters */
    public class C0447 extends androidx.recyclerview.widget.C0495 {
        public C0447(android.content.Context context) {
            super(context);
        }

        @Override // androidx.recyclerview.widget.C0495, androidx.recyclerview.widget.RecyclerView.AbstractC0421
        /* JADX INFO: renamed from: ᔫ */
        public void mo2007(android.view.View view, androidx.recyclerview.widget.RecyclerView.C0401 c0401, androidx.recyclerview.widget.RecyclerView.AbstractC0421.C0423 c0423) {
            androidx.recyclerview.widget.AbstractC0446 abstractC0446 = androidx.recyclerview.widget.AbstractC0446.this;
            androidx.recyclerview.widget.RecyclerView recyclerView = abstractC0446.f1808;
            if (recyclerView == null) {
                return;
            }
            int[] iArrMo2194 = abstractC0446.mo2194(recyclerView.getLayoutManager(), view);
            int i = iArrMo2194[0];
            int i2 = iArrMo2194[1];
            int iM2411 = m2411(java.lang.Math.max(java.lang.Math.abs(i), java.lang.Math.abs(i2)));
            if (iM2411 > 0) {
                c0423.m2025(i, i2, iM2411, this.f1982);
            }
        }

        @Override // androidx.recyclerview.widget.C0495
        /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
        public float mo2202(android.util.DisplayMetrics displayMetrics) {
            return 100.0f / displayMetrics.densityDpi;
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.ฝ$Ⲩ, reason: contains not printable characters */
    public class C0448 extends androidx.recyclerview.widget.RecyclerView.AbstractC0417 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean f1811 = false;

        public C0448() {
        }

        @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0417
        /* JADX INFO: renamed from: ᡋ */
        public void mo1956(androidx.recyclerview.widget.RecyclerView recyclerView, int i, int i2) {
            if (i == 0 && i2 == 0) {
                return;
            }
            this.f1811 = true;
        }

        @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0417
        /* JADX INFO: renamed from: Ⲩ */
        public void mo1957(androidx.recyclerview.widget.RecyclerView recyclerView, int i) {
            super.mo1957(recyclerView, i);
            if (i == 0 && this.f1811) {
                this.f1811 = false;
                androidx.recyclerview.widget.AbstractC0446.this.m2199();
            }
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public abstract android.view.View mo2191(androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395);

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public abstract int mo2192(androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395, int i, int i2);

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m2193(androidx.recyclerview.widget.RecyclerView recyclerView) {
        androidx.recyclerview.widget.RecyclerView recyclerView2 = this.f1808;
        if (recyclerView2 == recyclerView) {
            return;
        }
        if (recyclerView2 != null) {
            m2196();
        }
        this.f1808 = recyclerView;
        if (recyclerView != null) {
            m2200();
            this.f1806 = new android.widget.Scroller(this.f1808.getContext(), new android.view.animation.DecelerateInterpolator());
            m2199();
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public abstract int[] mo2194(androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395, android.view.View view);

    @java.lang.Deprecated
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public androidx.recyclerview.widget.C0495 m2195(androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395) {
        if (abstractC0395 instanceof androidx.recyclerview.widget.RecyclerView.AbstractC0421.InterfaceC0422) {
            return new androidx.recyclerview.widget.AbstractC0446.C0447(this.f1808.getContext());
        }
        return null;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0413
    /* JADX INFO: renamed from: Ⲩ */
    public boolean mo1952(int i, int i2) {
        androidx.recyclerview.widget.RecyclerView.AbstractC0395 layoutManager = this.f1808.getLayoutManager();
        if (layoutManager == null || this.f1808.getAdapter() == null) {
            return false;
        }
        int minFlingVelocity = this.f1808.getMinFlingVelocity();
        return (java.lang.Math.abs(i2) > minFlingVelocity || java.lang.Math.abs(i) > minFlingVelocity) && m2197(layoutManager, i, i2);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final void m2196() {
        this.f1808.m1761(this.f1807);
        this.f1808.setOnFlingListener(null);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final boolean m2197(androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395, int i, int i2) {
        androidx.recyclerview.widget.RecyclerView.AbstractC0421 abstractC0421M2201;
        int iMo2192;
        if (!(abstractC0395 instanceof androidx.recyclerview.widget.RecyclerView.AbstractC0421.InterfaceC0422) || (abstractC0421M2201 = m2201(abstractC0395)) == null || (iMo2192 = mo2192(abstractC0395, i, i2)) == -1) {
            return false;
        }
        abstractC0421M2201.m2005(iMo2192);
        abstractC0395.startSmoothScroll(abstractC0421M2201);
        return true;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int[] m2198(int i, int i2) {
        this.f1806.fling(0, 0, i, i2, Integer.MIN_VALUE, Integer.MAX_VALUE, Integer.MIN_VALUE, Integer.MAX_VALUE);
        return new int[]{this.f1806.getFinalX(), this.f1806.getFinalY()};
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public void m2199() {
        androidx.recyclerview.widget.RecyclerView.AbstractC0395 layoutManager;
        android.view.View viewMo2191;
        androidx.recyclerview.widget.RecyclerView recyclerView = this.f1808;
        if (recyclerView == null || (layoutManager = recyclerView.getLayoutManager()) == null || (viewMo2191 = mo2191(layoutManager)) == null) {
            return;
        }
        int[] iArrMo2194 = mo2194(layoutManager, viewMo2191);
        int i = iArrMo2194[0];
        if (i == 0 && iArrMo2194[1] == 0) {
            return;
        }
        this.f1808.m1821(i, iArrMo2194[1]);
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final void m2200() {
        if (this.f1808.getOnFlingListener() != null) {
            throw new java.lang.IllegalStateException("An instance of OnFlingListener already set.");
        }
        this.f1808.m1824(this.f1807);
        this.f1808.setOnFlingListener(this);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public androidx.recyclerview.widget.RecyclerView.AbstractC0421 m2201(androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395) {
        return m2195(abstractC0395);
    }
}
