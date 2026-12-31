package androidx.recyclerview.widget;

/* JADX INFO: renamed from: androidx.recyclerview.widget.㧷, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0479 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p137.C2615<androidx.recyclerview.widget.RecyclerView.AbstractC0419, androidx.recyclerview.widget.C0479.C0481> f1911 = new p137.C2615<>();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p137.C2616<androidx.recyclerview.widget.RecyclerView.AbstractC0419> f1910 = new p137.C2616<>();

    /* JADX INFO: renamed from: androidx.recyclerview.widget.㧷$ᡋ, reason: contains not printable characters */
    public interface InterfaceC0480 {
        /* JADX INFO: renamed from: ᡋ */
        void mo2000(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 c0430, androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 c0431);

        /* JADX INFO: renamed from: ⰼ */
        void mo2001(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 c0430, androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 c0431);

        /* JADX INFO: renamed from: Ⲩ */
        void mo2002(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419);

        /* JADX INFO: renamed from: 㷘 */
        void mo2003(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 c0430, androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 c0431);
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.㧷$Ⲩ, reason: contains not printable characters */
    public static class C0481 {

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public static p132.InterfaceC2595<androidx.recyclerview.widget.C0479.C0481> f1912 = new p132.C2591(20);

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 f1913;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 f1914;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int f1915;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static androidx.recyclerview.widget.C0479.C0481 m2342() {
            androidx.recyclerview.widget.C0479.C0481 c0481Mo9315 = f1912.mo9315();
            return c0481Mo9315 == null ? new androidx.recyclerview.widget.C0479.C0481() : c0481Mo9315;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static void m2343(androidx.recyclerview.widget.C0479.C0481 c0481) {
            c0481.f1915 = 0;
            c0481.f1913 = null;
            c0481.f1914 = null;
            f1912.mo9317(c0481);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static void m2344() {
            while (f1912.mo9315() != null) {
            }
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean m2325(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        androidx.recyclerview.widget.C0479.C0481 c0481 = this.f1911.get(abstractC0419);
        return (c0481 == null || (c0481.f1915 & 1) == 0) ? false : true;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public void m2326(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        androidx.recyclerview.widget.C0479.C0481 c0481 = this.f1911.get(abstractC0419);
        if (c0481 == null) {
            return;
        }
        c0481.f1915 &= -2;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public void m2327(androidx.recyclerview.widget.C0479.InterfaceC0480 interfaceC0480) {
        for (int size = this.f1911.size() - 1; size >= 0; size--) {
            androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419M9390 = this.f1911.m9390(size);
            androidx.recyclerview.widget.C0479.C0481 c0481M9395 = this.f1911.m9395(size);
            int i = c0481M9395.f1915;
            if ((i & 3) == 3) {
                interfaceC0480.mo2002(abstractC0419M9390);
            } else if ((i & 1) != 0) {
                androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 c0430 = c0481M9395.f1913;
                if (c0430 == null) {
                    interfaceC0480.mo2002(abstractC0419M9390);
                } else {
                    interfaceC0480.mo2001(abstractC0419M9390, c0430, c0481M9395.f1914);
                }
            } else if ((i & 14) == 14) {
                interfaceC0480.mo2000(abstractC0419M9390, c0481M9395.f1913, c0481M9395.f1914);
            } else if ((i & 12) == 12) {
                interfaceC0480.mo2003(abstractC0419M9390, c0481M9395.f1913, c0481M9395.f1914);
            } else if ((i & 4) != 0) {
                interfaceC0480.mo2001(abstractC0419M9390, c0481M9395.f1913, null);
            } else if ((i & 8) != 0) {
                interfaceC0480.mo2000(abstractC0419M9390, c0481M9395.f1913, c0481M9395.f1914);
            }
            androidx.recyclerview.widget.C0479.C0481.m2343(c0481M9395);
        }
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean m2328(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        androidx.recyclerview.widget.C0479.C0481 c0481 = this.f1911.get(abstractC0419);
        return (c0481 == null || (c0481.f1915 & 4) == 0) ? false : true;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 m2329(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        return m2337(abstractC0419, 4);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m2330(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        androidx.recyclerview.widget.C0479.C0481 c0481M2342 = this.f1911.get(abstractC0419);
        if (c0481M2342 == null) {
            c0481M2342 = androidx.recyclerview.widget.C0479.C0481.m2342();
            this.f1911.put(abstractC0419, c0481M2342);
        }
        c0481M2342.f1915 |= 1;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m2331(long j, androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        this.f1910.m9400(j, abstractC0419);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m2332() {
        this.f1911.clear();
        this.f1910.m9404();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m2333(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 c0430) {
        androidx.recyclerview.widget.C0479.C0481 c0481M2342 = this.f1911.get(abstractC0419);
        if (c0481M2342 == null) {
            c0481M2342 = androidx.recyclerview.widget.C0479.C0481.m2342();
            this.f1911.put(abstractC0419, c0481M2342);
        }
        c0481M2342.f1915 |= 2;
        c0481M2342.f1913 = c0430;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public androidx.recyclerview.widget.RecyclerView.AbstractC0419 m2334(long j) {
        return this.f1910.m9407(j);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public void m2335(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        m2326(abstractC0419);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m2336(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 c0430) {
        androidx.recyclerview.widget.C0479.C0481 c0481M2342 = this.f1911.get(abstractC0419);
        if (c0481M2342 == null) {
            c0481M2342 = androidx.recyclerview.widget.C0479.C0481.m2342();
            this.f1911.put(abstractC0419, c0481M2342);
        }
        c0481M2342.f1914 = c0430;
        c0481M2342.f1915 |= 8;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 m2337(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, int i) {
        androidx.recyclerview.widget.C0479.C0481 c0481M9398;
        androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 c0430;
        int iM9392 = this.f1911.m9392(abstractC0419);
        if (iM9392 >= 0 && (c0481M9398 = this.f1911.m9398(iM9392)) != null) {
            int i2 = c0481M9398.f1915;
            if ((i2 & i) != 0) {
                int i3 = (~i) & i2;
                c0481M9398.f1915 = i3;
                if (i == 4) {
                    c0430 = c0481M9398.f1913;
                } else {
                    if (i != 8) {
                        throw new java.lang.IllegalArgumentException("Must provide flag PRE or POST");
                    }
                    c0430 = c0481M9398.f1914;
                }
                if ((i3 & 12) == 0) {
                    this.f1911.m9395(iM9392);
                    androidx.recyclerview.widget.C0479.C0481.m2343(c0481M9398);
                }
                return c0430;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public void m2338(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        for (int iM9408 = this.f1910.m9408() - 1; iM9408 >= 0; iM9408--) {
            if (abstractC0419 == this.f1910.m9410(iM9408)) {
                this.f1910.m9406(iM9408);
                break;
            }
        }
        androidx.recyclerview.widget.C0479.C0481 c0481Remove = this.f1911.remove(abstractC0419);
        if (c0481Remove != null) {
            androidx.recyclerview.widget.C0479.C0481.m2343(c0481Remove);
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m2339() {
        androidx.recyclerview.widget.C0479.C0481.m2344();
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 m2340(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419) {
        return m2337(abstractC0419, 8);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m2341(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, androidx.recyclerview.widget.RecyclerView.AbstractC0428.C0430 c0430) {
        androidx.recyclerview.widget.C0479.C0481 c0481M2342 = this.f1911.get(abstractC0419);
        if (c0481M2342 == null) {
            c0481M2342 = androidx.recyclerview.widget.C0479.C0481.m2342();
            this.f1911.put(abstractC0419, c0481M2342);
        }
        c0481M2342.f1913 = c0430;
        c0481M2342.f1915 |= 4;
    }
}
