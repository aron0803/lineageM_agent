package androidx.recyclerview.widget;

/* JADX INFO: renamed from: androidx.recyclerview.widget.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class RunnableC0469 implements java.lang.Runnable {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final java.lang.ThreadLocal<androidx.recyclerview.widget.RunnableC0469> f1876 = new java.lang.ThreadLocal<>();

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static java.util.Comparator<androidx.recyclerview.widget.RunnableC0469.C0471> f1877 = new androidx.recyclerview.widget.RunnableC0469.C0472();

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public long f1879;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public long f1880;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.util.ArrayList<androidx.recyclerview.widget.RecyclerView> f1878 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.util.ArrayList<androidx.recyclerview.widget.RunnableC0469.C0471> f1881 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: androidx.recyclerview.widget.ⱍ$ᡋ, reason: contains not printable characters */
    @android.annotation.SuppressLint({"VisibleForTests"})
    public static class C0470 implements androidx.recyclerview.widget.RecyclerView.AbstractC0395.InterfaceC0397 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f1882;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int[] f1883;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int f1884;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f1885;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void m2285() {
            int[] iArr = this.f1883;
            if (iArr != null) {
                java.util.Arrays.fill(iArr, -1);
            }
            this.f1885 = 0;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void m2286(androidx.recyclerview.widget.RecyclerView recyclerView, boolean z) {
            this.f1885 = 0;
            int[] iArr = this.f1883;
            if (iArr != null) {
                java.util.Arrays.fill(iArr, -1);
            }
            androidx.recyclerview.widget.RecyclerView.AbstractC0395 abstractC0395 = recyclerView.f1590;
            if (recyclerView.f1636 == null || abstractC0395 == null || !abstractC0395.isItemPrefetchEnabled()) {
                return;
            }
            if (z) {
                if (!recyclerView.f1640.m2294()) {
                    abstractC0395.collectInitialPrefetchPositions(recyclerView.f1636.mo1848(), this);
                }
            } else if (!recyclerView.m1795()) {
                abstractC0395.collectAdjacentPrefetchPositions(this.f1884, this.f1882, recyclerView.f1635, this);
            }
            int i = this.f1885;
            if (i > abstractC0395.mPrefetchMaxCountObserved) {
                abstractC0395.mPrefetchMaxCountObserved = i;
                abstractC0395.mPrefetchMaxObservedInInitialPrefetch = z;
                recyclerView.f1603.m1919();
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395.InterfaceC0397
        /* JADX INFO: renamed from: Ⲩ */
        public void mo1867(int i, int i2) {
            if (i < 0) {
                throw new java.lang.IllegalArgumentException("Layout positions must be non-negative");
            }
            if (i2 < 0) {
                throw new java.lang.IllegalArgumentException("Pixel distance must be non-negative");
            }
            int i3 = this.f1885;
            int i4 = i3 * 2;
            int[] iArr = this.f1883;
            if (iArr == null) {
                int[] iArr2 = new int[4];
                this.f1883 = iArr2;
                java.util.Arrays.fill(iArr2, -1);
            } else if (i4 >= iArr.length) {
                int[] iArr3 = new int[i3 * 4];
                this.f1883 = iArr3;
                java.lang.System.arraycopy(iArr, 0, iArr3, 0, iArr.length);
            }
            int[] iArr4 = this.f1883;
            iArr4[i4] = i;
            iArr4[i4 + 1] = i2;
            this.f1885++;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public boolean m2287(int i) {
            if (this.f1883 != null) {
                int i2 = this.f1885 * 2;
                for (int i3 = 0; i3 < i2; i3 += 2) {
                    if (this.f1883[i3] == i) {
                        return true;
                    }
                }
            }
            return false;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public void m2288(int i, int i2) {
            this.f1884 = i;
            this.f1882 = i2;
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.ⱍ$ⰼ, reason: contains not printable characters */
    public static class C0471 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f1886;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f1887;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean f1888;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public androidx.recyclerview.widget.RecyclerView f1889;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int f1890;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m2289() {
            this.f1888 = false;
            this.f1886 = 0;
            this.f1887 = 0;
            this.f1889 = null;
            this.f1890 = 0;
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.ⱍ$Ⲩ, reason: contains not printable characters */
    public class C0472 implements java.util.Comparator<androidx.recyclerview.widget.RunnableC0469.C0471> {
        @Override // java.util.Comparator
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public int compare(androidx.recyclerview.widget.RunnableC0469.C0471 c0471, androidx.recyclerview.widget.RunnableC0469.C0471 c0472) {
            androidx.recyclerview.widget.RecyclerView recyclerView = c0471.f1889;
            if ((recyclerView == null) != (c0472.f1889 == null)) {
                return recyclerView == null ? 1 : -1;
            }
            boolean z = c0471.f1888;
            if (z != c0472.f1888) {
                return z ? -1 : 1;
            }
            int i = c0472.f1886 - c0471.f1886;
            if (i != 0) {
                return i;
            }
            int i2 = c0471.f1887 - c0472.f1887;
            if (i2 != 0) {
                return i2;
            }
            return 0;
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static boolean m2275(androidx.recyclerview.widget.RecyclerView recyclerView, int i) {
        int iM2250 = recyclerView.f1604.m2250();
        for (int i2 = 0; i2 < iM2250; i2++) {
            androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419M1699 = androidx.recyclerview.widget.RecyclerView.m1699(recyclerView.f1604.m2237(i2));
            if (abstractC0419M1699.f1699 == i && !abstractC0419M1699.m1975()) {
                return true;
            }
        }
        return false;
    }

    @Override // java.lang.Runnable
    public void run() {
        try {
            p129.C2573.m9283("RV Prefetch");
            if (!this.f1878.isEmpty()) {
                int size = this.f1878.size();
                long jMax = 0;
                for (int i = 0; i < size; i++) {
                    androidx.recyclerview.widget.RecyclerView recyclerView = this.f1878.get(i);
                    if (recyclerView.getWindowVisibility() == 0) {
                        jMax = java.lang.Math.max(recyclerView.getDrawingTime(), jMax);
                    }
                }
                if (jMax != 0) {
                    m2282(java.util.concurrent.TimeUnit.MILLISECONDS.toNanos(jMax) + this.f1880);
                }
            }
        } finally {
            this.f1879 = 0L;
            p129.C2573.m9282();
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final void m2276(androidx.recyclerview.widget.RecyclerView recyclerView, long j) {
        if (recyclerView == null) {
            return;
        }
        if (recyclerView.f1623 && recyclerView.f1604.m2250() != 0) {
            recyclerView.m1766();
        }
        androidx.recyclerview.widget.RunnableC0469.C0470 c0470 = recyclerView.f1627;
        c0470.m2286(recyclerView, true);
        if (c0470.f1885 != 0) {
            try {
                p129.C2573.m9283("RV Nested Prefetch");
                recyclerView.f1635.m1872(recyclerView.f1636);
                for (int i = 0; i < c0470.f1885 * 2; i += 2) {
                    m2277(recyclerView, c0470.f1883[i], j);
                }
                p129.C2573.m9282();
            } catch (java.lang.Throwable th) {
                p129.C2573.m9282();
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final androidx.recyclerview.widget.RecyclerView.AbstractC0419 m2277(androidx.recyclerview.widget.RecyclerView recyclerView, int i, long j) {
        if (m2275(recyclerView, i)) {
            return null;
        }
        androidx.recyclerview.widget.RecyclerView.C0411 c0411 = recyclerView.f1603;
        try {
            recyclerView.m1828();
            androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419M1938 = c0411.m1938(i, false, j);
            if (abstractC0419M1938 != null) {
                if (!abstractC0419M1938.m1988() || abstractC0419M1938.m1975()) {
                    c0411.m1932(abstractC0419M1938, false);
                } else {
                    c0411.m1944(abstractC0419M1938.f1701);
                }
            }
            return abstractC0419M1938;
        } finally {
            recyclerView.m1767(false);
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final void m2278() {
        androidx.recyclerview.widget.RunnableC0469.C0471 c0471;
        int size = this.f1878.size();
        int i = 0;
        for (int i2 = 0; i2 < size; i2++) {
            androidx.recyclerview.widget.RecyclerView recyclerView = this.f1878.get(i2);
            if (recyclerView.getWindowVisibility() == 0) {
                recyclerView.f1627.m2286(recyclerView, false);
                i += recyclerView.f1627.f1885;
            }
        }
        this.f1881.ensureCapacity(i);
        int i3 = 0;
        for (int i4 = 0; i4 < size; i4++) {
            androidx.recyclerview.widget.RecyclerView recyclerView2 = this.f1878.get(i4);
            if (recyclerView2.getWindowVisibility() == 0) {
                androidx.recyclerview.widget.RunnableC0469.C0470 c0470 = recyclerView2.f1627;
                int iAbs = java.lang.Math.abs(c0470.f1884) + java.lang.Math.abs(c0470.f1882);
                for (int i5 = 0; i5 < c0470.f1885 * 2; i5 += 2) {
                    if (i3 >= this.f1881.size()) {
                        c0471 = new androidx.recyclerview.widget.RunnableC0469.C0471();
                        this.f1881.add(c0471);
                    } else {
                        c0471 = this.f1881.get(i3);
                    }
                    int[] iArr = c0470.f1883;
                    int i6 = iArr[i5 + 1];
                    c0471.f1888 = i6 <= iAbs;
                    c0471.f1886 = iAbs;
                    c0471.f1887 = i6;
                    c0471.f1889 = recyclerView2;
                    c0471.f1890 = iArr[i5];
                    i3++;
                }
            }
        }
        java.util.Collections.sort(this.f1881, f1877);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final void m2279(androidx.recyclerview.widget.RunnableC0469.C0471 c0471, long j) {
        androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419M2277 = m2277(c0471.f1889, c0471.f1890, c0471.f1888 ? Long.MAX_VALUE : j);
        if (abstractC0419M2277 == null || abstractC0419M2277.f1698 == null || !abstractC0419M2277.m1988() || abstractC0419M2277.m1975()) {
            return;
        }
        m2276(abstractC0419M2277.f1698.get(), j);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m2280(androidx.recyclerview.widget.RecyclerView recyclerView, int i, int i2) {
        if (recyclerView.isAttachedToWindow() && this.f1879 == 0) {
            this.f1879 = recyclerView.getNanoTime();
            recyclerView.post(this);
        }
        recyclerView.f1627.m2288(i, i2);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m2281(androidx.recyclerview.widget.RecyclerView recyclerView) {
        this.f1878.add(recyclerView);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m2282(long j) {
        m2278();
        m2283(j);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final void m2283(long j) {
        for (int i = 0; i < this.f1881.size(); i++) {
            androidx.recyclerview.widget.RunnableC0469.C0471 c0471 = this.f1881.get(i);
            if (c0471.f1889 == null) {
                return;
            }
            m2279(c0471, j);
            c0471.m2289();
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m2284(androidx.recyclerview.widget.RecyclerView recyclerView) {
        this.f1878.remove(recyclerView);
    }
}
