package androidx.recyclerview.widget;

/* JADX INFO: renamed from: androidx.recyclerview.widget.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0458 extends androidx.recyclerview.widget.AbstractC0498 {

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public static android.animation.TimeInterpolator f1825;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public java.util.ArrayList<androidx.recyclerview.widget.RecyclerView.AbstractC0419> f1826 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public java.util.ArrayList<androidx.recyclerview.widget.RecyclerView.AbstractC0419> f1830 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public java.util.ArrayList<androidx.recyclerview.widget.C0458.C0467> f1835 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public java.util.ArrayList<androidx.recyclerview.widget.C0458.C0460> f1832 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public java.util.ArrayList<java.util.ArrayList<androidx.recyclerview.widget.RecyclerView.AbstractC0419>> f1833 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public java.util.ArrayList<java.util.ArrayList<androidx.recyclerview.widget.C0458.C0467>> f1836 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public java.util.ArrayList<java.util.ArrayList<androidx.recyclerview.widget.C0458.C0460>> f1831 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public java.util.ArrayList<androidx.recyclerview.widget.RecyclerView.AbstractC0419> f1829 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public java.util.ArrayList<androidx.recyclerview.widget.RecyclerView.AbstractC0419> f1827 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public java.util.ArrayList<androidx.recyclerview.widget.RecyclerView.AbstractC0419> f1834 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public java.util.ArrayList<androidx.recyclerview.widget.RecyclerView.AbstractC0419> f1828 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: androidx.recyclerview.widget.ⰼ$Խ, reason: contains not printable characters */
    public class C0459 extends android.animation.AnimatorListenerAdapter {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.view.ViewPropertyAnimator f1837;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f1838;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ androidx.recyclerview.widget.C0458.C0460 f1839;

        public C0459(androidx.recyclerview.widget.C0458.C0460 c0460, android.view.ViewPropertyAnimator viewPropertyAnimator, android.view.View view) {
            this.f1839 = c0460;
            this.f1837 = viewPropertyAnimator;
            this.f1838 = view;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            this.f1837.setListener(null);
            this.f1838.setAlpha(1.0f);
            this.f1838.setTranslationX(0.0f);
            this.f1838.setTranslationY(0.0f);
            androidx.recyclerview.widget.C0458.this.m2434(this.f1839.f1841, false);
            androidx.recyclerview.widget.C0458.this.f1828.remove(this.f1839.f1841);
            androidx.recyclerview.widget.C0458.this.m2271();
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(android.animation.Animator animator) {
            androidx.recyclerview.widget.C0458.this.m2440(this.f1839.f1841, false);
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.ⰼ$ᡋ, reason: contains not printable characters */
    public class RunnableC0461 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f1847;

        public RunnableC0461(java.util.ArrayList arrayList) {
            this.f1847 = arrayList;
        }

        @Override // java.lang.Runnable
        public void run() {
            java.util.ArrayList arrayList = this.f1847;
            int size = arrayList.size();
            int i = 0;
            while (i < size) {
                java.lang.Object obj = arrayList.get(i);
                i++;
                androidx.recyclerview.widget.C0458.this.m2268((androidx.recyclerview.widget.C0458.C0460) obj);
            }
            this.f1847.clear();
            androidx.recyclerview.widget.C0458.this.f1831.remove(this.f1847);
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.ⰼ$ⰼ, reason: contains not printable characters */
    public class RunnableC0462 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f1849;

        public RunnableC0462(java.util.ArrayList arrayList) {
            this.f1849 = arrayList;
        }

        @Override // java.lang.Runnable
        public void run() {
            java.util.ArrayList arrayList = this.f1849;
            int size = arrayList.size();
            int i = 0;
            while (i < size) {
                java.lang.Object obj = arrayList.get(i);
                i++;
                androidx.recyclerview.widget.C0458.this.m2273((androidx.recyclerview.widget.RecyclerView.AbstractC0419) obj);
            }
            this.f1849.clear();
            androidx.recyclerview.widget.C0458.this.f1833.remove(this.f1849);
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.ⰼ$ⱍ, reason: contains not printable characters */
    public class C0463 extends android.animation.AnimatorListenerAdapter {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ int f1851;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f1852;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ androidx.recyclerview.widget.RecyclerView.AbstractC0419 f1854;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ int f1855;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final /* synthetic */ android.view.ViewPropertyAnimator f1856;

        public C0463(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, int i, android.view.View view, int i2, android.view.ViewPropertyAnimator viewPropertyAnimator) {
            this.f1854 = abstractC0419;
            this.f1851 = i;
            this.f1852 = view;
            this.f1855 = i2;
            this.f1856 = viewPropertyAnimator;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationCancel(android.animation.Animator animator) {
            if (this.f1851 != 0) {
                this.f1852.setTranslationX(0.0f);
            }
            if (this.f1855 != 0) {
                this.f1852.setTranslationY(0.0f);
            }
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            this.f1856.setListener(null);
            androidx.recyclerview.widget.C0458.this.m2438(this.f1854);
            androidx.recyclerview.widget.C0458.this.f1827.remove(this.f1854);
            androidx.recyclerview.widget.C0458.this.m2271();
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(android.animation.Animator animator) {
            androidx.recyclerview.widget.C0458.this.m2436(this.f1854);
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.ⰼ$Ⲩ, reason: contains not printable characters */
    public class RunnableC0464 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f1857;

        public RunnableC0464(java.util.ArrayList arrayList) {
            this.f1857 = arrayList;
        }

        @Override // java.lang.Runnable
        public void run() {
            java.util.ArrayList arrayList = this.f1857;
            int size = arrayList.size();
            int i = 0;
            while (i < size) {
                java.lang.Object obj = arrayList.get(i);
                i++;
                androidx.recyclerview.widget.C0458.C0467 c0467 = (androidx.recyclerview.widget.C0458.C0467) obj;
                androidx.recyclerview.widget.C0458.this.m2272(c0467.f1869, c0467.f1867, c0467.f1868, c0467.f1870, c0467.f1871);
            }
            this.f1857.clear();
            androidx.recyclerview.widget.C0458.this.f1836.remove(this.f1857);
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.ⰼ$㫗, reason: contains not printable characters */
    public class C0465 extends android.animation.AnimatorListenerAdapter {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.view.ViewPropertyAnimator f1859;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f1860;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ androidx.recyclerview.widget.C0458.C0460 f1861;

        public C0465(androidx.recyclerview.widget.C0458.C0460 c0460, android.view.ViewPropertyAnimator viewPropertyAnimator, android.view.View view) {
            this.f1861 = c0460;
            this.f1859 = viewPropertyAnimator;
            this.f1860 = view;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            this.f1859.setListener(null);
            this.f1860.setAlpha(1.0f);
            this.f1860.setTranslationX(0.0f);
            this.f1860.setTranslationY(0.0f);
            androidx.recyclerview.widget.C0458.this.m2434(this.f1861.f1844, true);
            androidx.recyclerview.widget.C0458.this.f1828.remove(this.f1861.f1844);
            androidx.recyclerview.widget.C0458.this.m2271();
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(android.animation.Animator animator) {
            androidx.recyclerview.widget.C0458.this.m2440(this.f1861.f1844, true);
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.ⰼ$㷘, reason: contains not printable characters */
    public class C0466 extends android.animation.AnimatorListenerAdapter {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.view.ViewPropertyAnimator f1863;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f1864;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ androidx.recyclerview.widget.RecyclerView.AbstractC0419 f1865;

        public C0466(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, android.view.ViewPropertyAnimator viewPropertyAnimator, android.view.View view) {
            this.f1865 = abstractC0419;
            this.f1863 = viewPropertyAnimator;
            this.f1864 = view;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            this.f1863.setListener(null);
            this.f1864.setAlpha(1.0f);
            androidx.recyclerview.widget.C0458.this.m2431(this.f1865);
            androidx.recyclerview.widget.C0458.this.f1834.remove(this.f1865);
            androidx.recyclerview.widget.C0458.this.m2271();
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(android.animation.Animator animator) {
            androidx.recyclerview.widget.C0458.this.m2437(this.f1865);
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.ⰼ$䅮, reason: contains not printable characters */
    public static class C0467 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f1867;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f1868;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public androidx.recyclerview.widget.RecyclerView.AbstractC0419 f1869;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f1870;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int f1871;

        public C0467(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, int i, int i2, int i3, int i4) {
            this.f1869 = abstractC0419;
            this.f1867 = i;
            this.f1868 = i2;
            this.f1870 = i3;
            this.f1871 = i4;
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.ⰼ$䊌, reason: contains not printable characters */
    public class C0468 extends android.animation.AnimatorListenerAdapter {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f1872;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ android.view.ViewPropertyAnimator f1873;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ androidx.recyclerview.widget.RecyclerView.AbstractC0419 f1874;

        public C0468(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, android.view.View view, android.view.ViewPropertyAnimator viewPropertyAnimator) {
            this.f1874 = abstractC0419;
            this.f1872 = view;
            this.f1873 = viewPropertyAnimator;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationCancel(android.animation.Animator animator) {
            this.f1872.setAlpha(1.0f);
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            this.f1873.setListener(null);
            androidx.recyclerview.widget.C0458.this.m2439(this.f1874);
            androidx.recyclerview.widget.C0458.this.f1829.remove(this.f1874);
            androidx.recyclerview.widget.C0458.this.m2271();
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(android.animation.Animator animator) {
            androidx.recyclerview.widget.C0458.this.m2428(this.f1874);
        }
    }

    @Override // androidx.recyclerview.widget.AbstractC0498
    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public boolean mo2261(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, int i, int i2, int i3, int i4) {
        android.view.View view = abstractC0419.f1701;
        int translationX = i + ((int) view.getTranslationX());
        int translationY = i2 + ((int) abstractC0419.f1701.getTranslationY());
        m2269(abstractC0419);
        int i5 = i3 - translationX;
        int i6 = i4 - translationY;
        if (i5 == 0 && i6 == 0) {
            m2438(abstractC0419);
            return false;
        }
        if (i5 != 0) {
            view.setTranslationX(-i5);
        }
        if (i6 != 0) {
            view.setTranslationY(-i6);
        }
        this.f1835.add(new androidx.recyclerview.widget.C0458.C0467(abstractC0419, translationX, translationY, i3, i4));
        return true;
    }

    @Override // androidx.recyclerview.widget.AbstractC0498
    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public boolean mo2262(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC04110, int i, int i2, int i3, int i4) {
        if (abstractC0419 == abstractC04110) {
            return mo2261(abstractC0419, i, i2, i3, i4);
        }
        float translationX = abstractC0419.f1701.getTranslationX();
        float translationY = abstractC0419.f1701.getTranslationY();
        float alpha = abstractC0419.f1701.getAlpha();
        m2269(abstractC0419);
        int i5 = (int) ((i3 - i) - translationX);
        int i6 = (int) ((i4 - i2) - translationY);
        abstractC0419.f1701.setTranslationX(translationX);
        abstractC0419.f1701.setTranslationY(translationY);
        abstractC0419.f1701.setAlpha(alpha);
        if (abstractC04110 != null) {
            m2269(abstractC04110);
            abstractC04110.f1701.setTranslationX(-i5);
            abstractC04110.f1701.setTranslationY(-i6);
            abstractC04110.f1701.setAlpha(0.0f);
        }
        this.f1832.add(new androidx.recyclerview.widget.C0458.C0460(abstractC0419, abstractC04110, i, i2, i3, i4));
        return true;
    }

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public final void m2263(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        android.view.View view = abstractC0419.f1701;
        android.view.ViewPropertyAnimator viewPropertyAnimatorAnimate = view.animate();
        this.f1834.add(abstractC0419);
        viewPropertyAnimatorAnimate.setDuration(m2043()).alpha(0.0f).setListener(new androidx.recyclerview.widget.C0458.C0466(abstractC0419, viewPropertyAnimatorAnimate, view)).start();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0428
    /* JADX INFO: renamed from: ܓ */
    public boolean mo2041() {
        return (this.f1830.isEmpty() && this.f1832.isEmpty() && this.f1835.isEmpty() && this.f1826.isEmpty() && this.f1827.isEmpty() && this.f1834.isEmpty() && this.f1829.isEmpty() && this.f1828.isEmpty() && this.f1836.isEmpty() && this.f1833.isEmpty() && this.f1831.isEmpty()) ? false : true;
    }

    @Override // androidx.recyclerview.widget.AbstractC0498
    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public boolean mo2264(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        m2269(abstractC0419);
        abstractC0419.f1701.setAlpha(0.0f);
        this.f1830.add(abstractC0419);
        return true;
    }

    /* JADX INFO: renamed from: ᓶ, reason: contains not printable characters */
    public final boolean m2265(androidx.recyclerview.widget.C0458.C0460 c0460, androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        boolean z = false;
        if (c0460.f1841 == abstractC0419) {
            c0460.f1841 = null;
        } else {
            if (c0460.f1844 != abstractC0419) {
                return false;
            }
            c0460.f1844 = null;
            z = true;
        }
        abstractC0419.f1701.setAlpha(1.0f);
        abstractC0419.f1701.setTranslationX(0.0f);
        abstractC0419.f1701.setTranslationY(0.0f);
        m2434(abstractC0419, z);
        return true;
    }

    /* JADX INFO: renamed from: ឡ, reason: contains not printable characters */
    public final void m2266(androidx.recyclerview.widget.C0458.C0460 c0460) {
        androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419 = c0460.f1844;
        if (abstractC0419 != null) {
            m2265(c0460, abstractC0419);
        }
        androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC04110 = c0460.f1841;
        if (abstractC04110 != null) {
            m2265(c0460, abstractC04110);
        }
    }

    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public void m2267(java.util.List<androidx.recyclerview.widget.RecyclerView.AbstractC0419> list) {
        for (int size = list.size() - 1; size >= 0; size--) {
            list.get(size).f1701.animate().cancel();
        }
    }

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public void m2268(androidx.recyclerview.widget.C0458.C0460 c0460) {
        androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419 = c0460.f1844;
        android.view.View view = abstractC0419 == null ? null : abstractC0419.f1701;
        androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC04110 = c0460.f1841;
        android.view.View view2 = abstractC04110 != null ? abstractC04110.f1701 : null;
        if (view != null) {
            android.view.ViewPropertyAnimator duration = view.animate().setDuration(m2061());
            this.f1828.add(c0460.f1844);
            duration.translationX(c0460.f1846 - c0460.f1842);
            duration.translationY(c0460.f1843 - c0460.f1845);
            duration.alpha(0.0f).setListener(new androidx.recyclerview.widget.C0458.C0465(c0460, duration, view)).start();
        }
        if (view2 != null) {
            android.view.ViewPropertyAnimator viewPropertyAnimatorAnimate = view2.animate();
            this.f1828.add(c0460.f1841);
            viewPropertyAnimatorAnimate.translationX(0.0f).translationY(0.0f).setDuration(m2061()).alpha(1.0f).setListener(new androidx.recyclerview.widget.C0458.C0459(c0460, viewPropertyAnimatorAnimate, view2)).start();
        }
    }

    /* JADX INFO: renamed from: Ḙ, reason: contains not printable characters */
    public final void m2269(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        if (f1825 == null) {
            f1825 = new android.animation.ValueAnimator().getInterpolator();
        }
        abstractC0419.f1701.animate().setInterpolator(f1825);
        mo2060(abstractC0419);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0428
    /* JADX INFO: renamed from: Ṝ */
    public void mo2047() {
        boolean zIsEmpty = this.f1826.isEmpty();
        boolean zIsEmpty2 = this.f1835.isEmpty();
        boolean zIsEmpty3 = this.f1832.isEmpty();
        boolean zIsEmpty4 = this.f1830.isEmpty();
        if (zIsEmpty && zIsEmpty2 && zIsEmpty4 && zIsEmpty3) {
            return;
        }
        java.util.ArrayList<androidx.recyclerview.widget.RecyclerView.AbstractC0419> arrayList = this.f1826;
        int size = arrayList.size();
        int i = 0;
        while (i < size) {
            androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419 = arrayList.get(i);
            i++;
            m2263(abstractC0419);
        }
        this.f1826.clear();
        if (!zIsEmpty2) {
            java.util.ArrayList<androidx.recyclerview.widget.C0458.C0467> arrayList2 = new java.util.ArrayList<>();
            arrayList2.addAll(this.f1835);
            this.f1836.add(arrayList2);
            this.f1835.clear();
            androidx.recyclerview.widget.C0458.RunnableC0464 runnableC0464 = new androidx.recyclerview.widget.C0458.RunnableC0464(arrayList2);
            if (zIsEmpty) {
                runnableC0464.run();
            } else {
                p116.C2415.m8692(arrayList2.get(0).f1869.f1701, runnableC0464, m2043());
            }
        }
        if (!zIsEmpty3) {
            java.util.ArrayList<androidx.recyclerview.widget.C0458.C0460> arrayList3 = new java.util.ArrayList<>();
            arrayList3.addAll(this.f1832);
            this.f1831.add(arrayList3);
            this.f1832.clear();
            androidx.recyclerview.widget.C0458.RunnableC0461 runnableC0461 = new androidx.recyclerview.widget.C0458.RunnableC0461(arrayList3);
            if (zIsEmpty) {
                runnableC0461.run();
            } else {
                p116.C2415.m8692(arrayList3.get(0).f1844.f1701, runnableC0461, m2043());
            }
        }
        if (zIsEmpty4) {
            return;
        }
        java.util.ArrayList<androidx.recyclerview.widget.RecyclerView.AbstractC0419> arrayList4 = new java.util.ArrayList<>();
        arrayList4.addAll(this.f1830);
        this.f1833.add(arrayList4);
        this.f1830.clear();
        androidx.recyclerview.widget.C0458.RunnableC0462 runnableC0462 = new androidx.recyclerview.widget.C0458.RunnableC0462(arrayList4);
        if (zIsEmpty && zIsEmpty2 && zIsEmpty3) {
            runnableC0462.run();
        } else {
            p116.C2415.m8692(arrayList4.get(0).f1701, runnableC0462, (!zIsEmpty ? m2043() : 0L) + java.lang.Math.max(!zIsEmpty2 ? m2045() : 0L, zIsEmpty3 ? 0L : m2061()));
        }
    }

    /* JADX INFO: renamed from: Ὗ, reason: contains not printable characters */
    public final void m2270(java.util.List<androidx.recyclerview.widget.C0458.C0460> list, androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        for (int size = list.size() - 1; size >= 0; size--) {
            androidx.recyclerview.widget.C0458.C0460 c0460 = list.get(size);
            if (m2265(c0460, abstractC0419) && c0460.f1844 == null && c0460.f1841 == null) {
                list.remove(c0460);
            }
        }
    }

    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public void m2271() {
        if (mo2041()) {
            return;
        }
        m2044();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0428
    /* JADX INFO: renamed from: 㫗 */
    public boolean mo2054(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, java.util.List<java.lang.Object> list) {
        return !list.isEmpty() || super.mo2054(abstractC0419, list);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0428
    /* JADX INFO: renamed from: 㭈 */
    public void mo2056() {
        int size = this.f1835.size();
        while (true) {
            size--;
            if (size < 0) {
                break;
            }
            androidx.recyclerview.widget.C0458.C0467 c0467 = this.f1835.get(size);
            android.view.View view = c0467.f1869.f1701;
            view.setTranslationY(0.0f);
            view.setTranslationX(0.0f);
            m2438(c0467.f1869);
            this.f1835.remove(size);
        }
        for (int size2 = this.f1826.size() - 1; size2 >= 0; size2--) {
            m2431(this.f1826.get(size2));
            this.f1826.remove(size2);
        }
        int size3 = this.f1830.size();
        while (true) {
            size3--;
            if (size3 < 0) {
                break;
            }
            androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419 = this.f1830.get(size3);
            abstractC0419.f1701.setAlpha(1.0f);
            m2439(abstractC0419);
            this.f1830.remove(size3);
        }
        for (int size4 = this.f1832.size() - 1; size4 >= 0; size4--) {
            m2266(this.f1832.get(size4));
        }
        this.f1832.clear();
        if (mo2041()) {
            for (int size5 = this.f1836.size() - 1; size5 >= 0; size5--) {
                java.util.ArrayList<androidx.recyclerview.widget.C0458.C0467> arrayList = this.f1836.get(size5);
                for (int size6 = arrayList.size() - 1; size6 >= 0; size6--) {
                    androidx.recyclerview.widget.C0458.C0467 c0468 = arrayList.get(size6);
                    android.view.View view2 = c0468.f1869.f1701;
                    view2.setTranslationY(0.0f);
                    view2.setTranslationX(0.0f);
                    m2438(c0468.f1869);
                    arrayList.remove(size6);
                    if (arrayList.isEmpty()) {
                        this.f1836.remove(arrayList);
                    }
                }
            }
            for (int size7 = this.f1833.size() - 1; size7 >= 0; size7--) {
                java.util.ArrayList<androidx.recyclerview.widget.RecyclerView.AbstractC0419> arrayList2 = this.f1833.get(size7);
                for (int size8 = arrayList2.size() - 1; size8 >= 0; size8--) {
                    androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC04110 = arrayList2.get(size8);
                    abstractC04110.f1701.setAlpha(1.0f);
                    m2439(abstractC04110);
                    arrayList2.remove(size8);
                    if (arrayList2.isEmpty()) {
                        this.f1833.remove(arrayList2);
                    }
                }
            }
            for (int size9 = this.f1831.size() - 1; size9 >= 0; size9--) {
                java.util.ArrayList<androidx.recyclerview.widget.C0458.C0460> arrayList3 = this.f1831.get(size9);
                for (int size10 = arrayList3.size() - 1; size10 >= 0; size10--) {
                    m2266(arrayList3.get(size10));
                    if (arrayList3.isEmpty()) {
                        this.f1831.remove(arrayList3);
                    }
                }
            }
            m2267(this.f1834);
            m2267(this.f1827);
            m2267(this.f1829);
            m2267(this.f1828);
            m2044();
        }
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public void m2272(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, int i, int i2, int i3, int i4) {
        android.view.View view = abstractC0419.f1701;
        int i5 = i3 - i;
        int i6 = i4 - i2;
        if (i5 != 0) {
            view.animate().translationX(0.0f);
        }
        if (i6 != 0) {
            view.animate().translationY(0.0f);
        }
        android.view.ViewPropertyAnimator viewPropertyAnimatorAnimate = view.animate();
        this.f1827.add(abstractC0419);
        viewPropertyAnimatorAnimate.setDuration(m2045()).setListener(new androidx.recyclerview.widget.C0458.C0463(abstractC0419, i5, view, i6, viewPropertyAnimatorAnimate)).start();
    }

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public void m2273(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        android.view.View view = abstractC0419.f1701;
        android.view.ViewPropertyAnimator viewPropertyAnimatorAnimate = view.animate();
        this.f1829.add(abstractC0419);
        viewPropertyAnimatorAnimate.alpha(1.0f).setDuration(m2058()).setListener(new androidx.recyclerview.widget.C0458.C0468(abstractC0419, view, viewPropertyAnimatorAnimate)).start();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0428
    /* JADX INFO: renamed from: 䅮 */
    public void mo2060(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        android.view.View view = abstractC0419.f1701;
        view.animate().cancel();
        int size = this.f1835.size();
        while (true) {
            size--;
            if (size < 0) {
                break;
            }
            if (this.f1835.get(size).f1869 == abstractC0419) {
                view.setTranslationY(0.0f);
                view.setTranslationX(0.0f);
                m2438(abstractC0419);
                this.f1835.remove(size);
            }
        }
        m2270(this.f1832, abstractC0419);
        if (this.f1826.remove(abstractC0419)) {
            view.setAlpha(1.0f);
            m2431(abstractC0419);
        }
        if (this.f1830.remove(abstractC0419)) {
            view.setAlpha(1.0f);
            m2439(abstractC0419);
        }
        for (int size2 = this.f1831.size() - 1; size2 >= 0; size2--) {
            java.util.ArrayList<androidx.recyclerview.widget.C0458.C0460> arrayList = this.f1831.get(size2);
            m2270(arrayList, abstractC0419);
            if (arrayList.isEmpty()) {
                this.f1831.remove(size2);
            }
        }
        for (int size3 = this.f1836.size() - 1; size3 >= 0; size3--) {
            java.util.ArrayList<androidx.recyclerview.widget.C0458.C0467> arrayList2 = this.f1836.get(size3);
            for (int size4 = arrayList2.size() - 1; size4 >= 0; size4--) {
                if (arrayList2.get(size4).f1869 == abstractC0419) {
                    view.setTranslationY(0.0f);
                    view.setTranslationX(0.0f);
                    m2438(abstractC0419);
                    arrayList2.remove(size4);
                    if (!arrayList2.isEmpty()) {
                        break;
                    }
                    this.f1836.remove(size3);
                    break;
                }
            }
        }
        for (int size5 = this.f1833.size() - 1; size5 >= 0; size5--) {
            java.util.ArrayList<androidx.recyclerview.widget.RecyclerView.AbstractC0419> arrayList3 = this.f1833.get(size5);
            if (arrayList3.remove(abstractC0419)) {
                view.setAlpha(1.0f);
                m2439(abstractC0419);
                if (arrayList3.isEmpty()) {
                    this.f1833.remove(size5);
                }
            }
        }
        this.f1834.remove(abstractC0419);
        this.f1829.remove(abstractC0419);
        this.f1828.remove(abstractC0419);
        this.f1827.remove(abstractC0419);
        m2271();
    }

    @Override // androidx.recyclerview.widget.AbstractC0498
    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public boolean mo2274(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        m2269(abstractC0419);
        this.f1826.add(abstractC0419);
        return true;
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.ⰼ$ᜩ, reason: contains not printable characters */
    public static class C0460 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public androidx.recyclerview.widget.RecyclerView.AbstractC0419 f1841;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f1842;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public int f1843;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public androidx.recyclerview.widget.RecyclerView.AbstractC0419 f1844;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f1845;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int f1846;

        public C0460(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC04110) {
            this.f1844 = abstractC0419;
            this.f1841 = abstractC04110;
        }

        public java.lang.String toString() {
            return "ChangeInfo{oldHolder=" + this.f1844 + ", newHolder=" + this.f1841 + ", fromX=" + this.f1842 + ", fromY=" + this.f1845 + ", toX=" + this.f1846 + ", toY=" + this.f1843 + '}';
        }

        public C0460(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC04110, int i, int i2, int i3, int i4) {
            this(abstractC0419, abstractC04110);
            this.f1842 = i;
            this.f1845 = i2;
            this.f1846 = i3;
            this.f1843 = i4;
        }
    }
}
