package androidx.recyclerview.widget;

/* JADX INFO: renamed from: androidx.recyclerview.widget.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0455 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final androidx.recyclerview.widget.C0455.C0457 f1820 = new androidx.recyclerview.widget.C0455.C0457();

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.util.List<android.view.View> f1821 = new java.util.ArrayList();

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final androidx.recyclerview.widget.C0455.InterfaceC0456 f1822;

    /* JADX INFO: renamed from: androidx.recyclerview.widget.ᡋ$ᡋ, reason: contains not printable characters */
    public interface InterfaceC0456 {
        /* JADX INFO: renamed from: Խ */
        void mo2069(int i);

        /* JADX INFO: renamed from: ᜩ */
        void mo2070();

        /* JADX INFO: renamed from: ᡋ */
        void mo2071(android.view.View view);

        /* JADX INFO: renamed from: ⰼ */
        androidx.recyclerview.widget.RecyclerView.AbstractC0419 mo2072(android.view.View view);

        /* JADX INFO: renamed from: ⱍ */
        void mo2073(android.view.View view, int i);

        /* JADX INFO: renamed from: Ⲩ */
        android.view.View mo2074(int i);

        /* JADX INFO: renamed from: 㫗 */
        int mo2075();

        /* JADX INFO: renamed from: 㭈 */
        int mo2076(android.view.View view);

        /* JADX INFO: renamed from: 㷘 */
        void mo2077(int i);

        /* JADX INFO: renamed from: 䅮 */
        void mo2078(android.view.View view, int i, android.view.ViewGroup.LayoutParams layoutParams);

        /* JADX INFO: renamed from: 䊌 */
        void mo2079(android.view.View view);
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.ᡋ$Ⲩ, reason: contains not printable characters */
    public static class C0457 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public androidx.recyclerview.widget.C0455.C0457 f1823;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public long f1824 = 0;

        public java.lang.String toString() {
            if (this.f1823 == null) {
                return java.lang.Long.toBinaryString(this.f1824);
            }
            return this.f1823.toString() + "xx" + java.lang.Long.toBinaryString(this.f1824);
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public void m2253(int i) {
            if (i < 64) {
                this.f1824 |= 1 << i;
            } else {
                m2255();
                this.f1823.m2253(i - 64);
            }
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int m2254(int i) {
            androidx.recyclerview.widget.C0455.C0457 c0457 = this.f1823;
            if (c0457 == null) {
                return i >= 64 ? java.lang.Long.bitCount(this.f1824) : java.lang.Long.bitCount(this.f1824 & ((1 << i) - 1));
            }
            return i < 64 ? java.lang.Long.bitCount(this.f1824 & ((1 << i) - 1)) : c0457.m2254(i - 64) + java.lang.Long.bitCount(this.f1824);
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final void m2255() {
            if (this.f1823 == null) {
                this.f1823 = new androidx.recyclerview.widget.C0455.C0457();
            }
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public boolean m2256(int i) {
            if (i >= 64) {
                m2255();
                return this.f1823.m2256(i - 64);
            }
            long j = 1 << i;
            long j2 = this.f1824;
            boolean z = (j2 & j) != 0;
            long j3 = j2 & (~j);
            this.f1824 = j3;
            long j4 = j - 1;
            this.f1824 = (j3 & j4) | java.lang.Long.rotateRight((~j4) & j3, 1);
            androidx.recyclerview.widget.C0455.C0457 c0457 = this.f1823;
            if (c0457 != null) {
                if (c0457.m2259(0)) {
                    m2253(63);
                }
                this.f1823.m2256(0);
            }
            return z;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m2257(int i) {
            if (i < 64) {
                this.f1824 &= ~(1 << i);
                return;
            }
            androidx.recyclerview.widget.C0455.C0457 c0457 = this.f1823;
            if (c0457 != null) {
                c0457.m2257(i - 64);
            }
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public void m2258() {
            this.f1824 = 0L;
            androidx.recyclerview.widget.C0455.C0457 c0457 = this.f1823;
            if (c0457 != null) {
                c0457.m2258();
            }
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public boolean m2259(int i) {
            if (i < 64) {
                return (this.f1824 & (1 << i)) != 0;
            }
            m2255();
            return this.f1823.m2259(i - 64);
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public void m2260(int i, boolean z) {
            if (i >= 64) {
                m2255();
                this.f1823.m2260(i - 64, z);
                return;
            }
            long j = this.f1824;
            boolean z2 = (Long.MIN_VALUE & j) != 0;
            long j2 = (1 << i) - 1;
            this.f1824 = ((j & (~j2)) << 1) | (j & j2);
            if (z) {
                m2253(i);
            } else {
                m2257(i);
            }
            if (z2 || this.f1823 != null) {
                m2255();
                this.f1823.m2260(0, z2);
            }
        }
    }

    public C0455(androidx.recyclerview.widget.C0455.InterfaceC0456 interfaceC0456) {
        this.f1822 = interfaceC0456;
    }

    public java.lang.String toString() {
        return this.f1820.toString() + ", hidden list:" + this.f1821.size();
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final int m2233(int i) {
        if (i < 0) {
            return -1;
        }
        int iMo2075 = this.f1822.mo2075();
        int i2 = i;
        while (i2 < iMo2075) {
            int iM2254 = i - (i2 - this.f1820.m2254(i2));
            if (iM2254 == 0) {
                while (this.f1820.m2259(i2)) {
                    i2++;
                }
                return i2;
            }
            i2 += iM2254;
        }
        return -1;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public void m2234(android.view.View view) {
        int iMo2076 = this.f1822.mo2076(view);
        if (iMo2076 < 0) {
            return;
        }
        if (this.f1820.m2256(iMo2076)) {
            m2244(view);
        }
        this.f1822.mo2069(iMo2076);
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public boolean m2235(android.view.View view) {
        int iMo2076 = this.f1822.mo2076(view);
        if (iMo2076 == -1) {
            m2244(view);
            return true;
        }
        if (!this.f1820.m2259(iMo2076)) {
            return false;
        }
        this.f1820.m2256(iMo2076);
        m2244(view);
        this.f1822.mo2069(iMo2076);
        return true;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public void m2236() {
        this.f1820.m2258();
        for (int size = this.f1821.size() - 1; size >= 0; size--) {
            this.f1822.mo2079(this.f1821.get(size));
            this.f1821.remove(size);
        }
        this.f1822.mo2070();
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public android.view.View m2237(int i) {
        return this.f1822.mo2074(i);
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean m2238(android.view.View view) {
        return this.f1821.contains(view);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m2239(android.view.View view, boolean z) {
        m2242(view, -1, z);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m2240(android.view.View view, int i, android.view.ViewGroup.LayoutParams layoutParams, boolean z) {
        int iMo2075 = i < 0 ? this.f1822.mo2075() : m2233(i);
        this.f1820.m2260(iMo2075, z);
        if (z) {
            m2248(view);
        }
        this.f1822.mo2078(view, iMo2075, layoutParams);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public android.view.View m2241(int i) {
        return this.f1822.mo2074(m2233(i));
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m2242(android.view.View view, int i, boolean z) {
        int iMo2075 = i < 0 ? this.f1822.mo2075() : m2233(i);
        this.f1820.m2260(iMo2075, z);
        if (z) {
            m2248(view);
        }
        this.f1822.mo2073(view, iMo2075);
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void m2243(android.view.View view) {
        int iMo2076 = this.f1822.mo2076(view);
        if (iMo2076 < 0) {
            throw new java.lang.IllegalArgumentException("view is not a child, cannot hide " + view);
        }
        if (this.f1820.m2259(iMo2076)) {
            this.f1820.m2257(iMo2076);
            m2244(view);
        } else {
            throw new java.lang.RuntimeException("trying to unhide a view that was not hidden" + view);
        }
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public final boolean m2244(android.view.View view) {
        if (!this.f1821.remove(view)) {
            return false;
        }
        this.f1822.mo2079(view);
        return true;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int m2245() {
        return this.f1822.mo2075() - this.f1821.size();
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public void m2246(android.view.View view) {
        int iMo2076 = this.f1822.mo2076(view);
        if (iMo2076 >= 0) {
            this.f1820.m2253(iMo2076);
            m2248(view);
        } else {
            throw new java.lang.IllegalArgumentException("view is not a child, cannot hide " + view);
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m2247(int i) {
        int iM2233 = m2233(i);
        this.f1820.m2256(iM2233);
        this.f1822.mo2077(iM2233);
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final void m2248(android.view.View view) {
        this.f1821.add(view);
        this.f1822.mo2071(view);
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public void m2249(int i) {
        int iM2233 = m2233(i);
        android.view.View viewMo2074 = this.f1822.mo2074(iM2233);
        if (viewMo2074 == null) {
            return;
        }
        if (this.f1820.m2256(iM2233)) {
            m2244(viewMo2074);
        }
        this.f1822.mo2069(iM2233);
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public int m2250() {
        return this.f1822.mo2075();
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public int m2251(android.view.View view) {
        int iMo2076 = this.f1822.mo2076(view);
        if (iMo2076 == -1 || this.f1820.m2259(iMo2076)) {
            return -1;
        }
        return iMo2076 - this.f1820.m2254(iMo2076);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.view.View m2252(int i) {
        int size = this.f1821.size();
        for (int i2 = 0; i2 < size; i2++) {
            android.view.View view = this.f1821.get(i2);
            androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419Mo2072 = this.f1822.mo2072(view);
            if (abstractC0419Mo2072.m1969() == i && !abstractC0419Mo2072.m1975() && !abstractC0419Mo2072.m1967()) {
                return view;
            }
        }
        return null;
    }
}
