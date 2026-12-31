package androidx.recyclerview.widget;

/* JADX INFO: renamed from: androidx.recyclerview.widget.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C0473 implements androidx.recyclerview.widget.C0500.InterfaceC0501 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int f1891;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.util.ArrayList<androidx.recyclerview.widget.C0473.C0474> f1892;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.util.ArrayList<androidx.recyclerview.widget.C0473.C0474> f1893;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final boolean f1894;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p132.InterfaceC2595<androidx.recyclerview.widget.C0473.C0474> f1895;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final androidx.recyclerview.widget.C0500 f1896;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final androidx.recyclerview.widget.C0473.InterfaceC0475 f1897;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.lang.Runnable f1898;

    /* JADX INFO: renamed from: androidx.recyclerview.widget.Ⲩ$ᡋ, reason: contains not printable characters */
    public static final class C0474 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f1899;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public java.lang.Object f1900;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int f1901;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f1902;

        public C0474(int i, int i2, int i3, java.lang.Object obj) {
            this.f1901 = i;
            this.f1899 = i2;
            this.f1902 = i3;
            this.f1900 = obj;
        }

        public boolean equals(java.lang.Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof androidx.recyclerview.widget.C0473.C0474)) {
                return false;
            }
            androidx.recyclerview.widget.C0473.C0474 c0474 = (androidx.recyclerview.widget.C0473.C0474) obj;
            int i = this.f1901;
            if (i != c0474.f1901) {
                return false;
            }
            if (i == 8 && java.lang.Math.abs(this.f1902 - this.f1899) == 1 && this.f1902 == c0474.f1899 && this.f1899 == c0474.f1902) {
                return true;
            }
            if (this.f1902 != c0474.f1902 || this.f1899 != c0474.f1899) {
                return false;
            }
            java.lang.Object obj2 = this.f1900;
            if (obj2 != null) {
                if (!obj2.equals(c0474.f1900)) {
                    return false;
                }
            } else if (c0474.f1900 != null) {
                return false;
            }
            return true;
        }

        public int hashCode() {
            return (((this.f1901 * 31) + this.f1899) * 31) + this.f1902;
        }

        public java.lang.String toString() {
            return java.lang.Integer.toHexString(java.lang.System.identityHashCode(this)) + "[" + m2317() + ",s:" + this.f1899 + "c:" + this.f1902 + ",p:" + this.f1900 + "]";
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public java.lang.String m2317() {
            int i = this.f1901;
            if (i == 1) {
                return "add";
            }
            if (i == 2) {
                return "rm";
            }
            if (i != 4) {
                return i != 8 ? "??" : "mv";
            }
            return "up";
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.Ⲩ$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC0475 {
        /* JADX INFO: renamed from: Խ */
        void mo1904(int i, int i2, java.lang.Object obj);

        /* JADX INFO: renamed from: ᡋ */
        void mo1906(androidx.recyclerview.widget.C0473.C0474 c0474);

        /* JADX INFO: renamed from: ⰼ */
        androidx.recyclerview.widget.RecyclerView.AbstractC0419 mo1907(int i);

        /* JADX INFO: renamed from: ⱍ */
        void mo1908(int i, int i2);

        /* JADX INFO: renamed from: Ⲩ */
        void mo1909(int i, int i2);

        /* JADX INFO: renamed from: 㫗 */
        void mo1910(androidx.recyclerview.widget.C0473.C0474 c0474);

        /* JADX INFO: renamed from: 㷘 */
        void mo1911(int i, int i2);

        /* JADX INFO: renamed from: 䊌 */
        void mo1912(int i, int i2);
    }

    public C0473(androidx.recyclerview.widget.C0473.InterfaceC0475 interfaceC0475) {
        this(interfaceC0475, false);
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final int m2291(int i, int i2) {
        int i3;
        int i4;
        for (int size = this.f1893.size() - 1; size >= 0; size--) {
            androidx.recyclerview.widget.C0473.C0474 c0474 = this.f1893.get(size);
            int i5 = c0474.f1901;
            if (i5 == 8) {
                int i6 = c0474.f1899;
                int i7 = c0474.f1902;
                if (i6 < i7) {
                    i4 = i6;
                    i3 = i7;
                } else {
                    i3 = i6;
                    i4 = i7;
                }
                if (i < i4 || i > i3) {
                    if (i < i6) {
                        if (i2 == 1) {
                            c0474.f1899 = i6 + 1;
                            c0474.f1902 = i7 + 1;
                        } else if (i2 == 2) {
                            c0474.f1899 = i6 - 1;
                            c0474.f1902 = i7 - 1;
                        }
                    }
                } else if (i4 == i6) {
                    if (i2 == 1) {
                        c0474.f1902 = i7 + 1;
                    } else if (i2 == 2) {
                        c0474.f1902 = i7 - 1;
                    }
                    i++;
                } else {
                    if (i2 == 1) {
                        c0474.f1899 = i6 + 1;
                    } else if (i2 == 2) {
                        c0474.f1899 = i6 - 1;
                    }
                    i--;
                }
            } else {
                int i8 = c0474.f1899;
                if (i8 <= i) {
                    if (i5 == 1) {
                        i -= c0474.f1902;
                    } else if (i5 == 2) {
                        i += c0474.f1902;
                    }
                } else if (i2 == 1) {
                    c0474.f1899 = i8 + 1;
                } else if (i2 == 2) {
                    c0474.f1899 = i8 - 1;
                }
            }
        }
        for (int size2 = this.f1893.size() - 1; size2 >= 0; size2--) {
            androidx.recyclerview.widget.C0473.C0474 c0475 = this.f1893.get(size2);
            if (c0475.f1901 == 8) {
                int i9 = c0475.f1902;
                if (i9 == c0475.f1899 || i9 < 0) {
                    this.f1893.remove(size2);
                    mo2305(c0475);
                }
            } else if (c0475.f1902 <= 0) {
                this.f1893.remove(size2);
                mo2305(c0475);
            }
        }
        return i;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final boolean m2292(int i) {
        int size = this.f1893.size();
        for (int i2 = 0; i2 < size; i2++) {
            androidx.recyclerview.widget.C0473.C0474 c0474 = this.f1893.get(i2);
            int i3 = c0474.f1901;
            if (i3 == 8) {
                if (m2299(c0474.f1902, i2 + 1) == i) {
                    return true;
                }
            } else if (i3 == 1) {
                int i4 = c0474.f1899;
                int i5 = c0474.f1902 + i4;
                while (i4 < i5) {
                    if (m2299(i4, i2 + 1) == i) {
                        return true;
                    }
                    i4++;
                }
            } else {
                continue;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public void m2293() {
        m2296(this.f1892);
        m2296(this.f1893);
        this.f1891 = 0;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public boolean m2294() {
        return this.f1892.size() > 0;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public boolean m2295(int i, int i2, java.lang.Object obj) {
        if (i2 < 1) {
            return false;
        }
        this.f1892.add(mo2300(4, i, i2, obj));
        this.f1891 |= 4;
        return this.f1892.size() == 1;
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public void m2296(java.util.List<androidx.recyclerview.widget.C0473.C0474> list) {
        int size = list.size();
        for (int i = 0; i < size; i++) {
            mo2305(list.get(i));
        }
        list.clear();
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean m2297(int i) {
        return (i & this.f1891) != 0;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public void m2298() {
        int size = this.f1893.size();
        for (int i = 0; i < size; i++) {
            this.f1897.mo1906(this.f1893.get(i));
        }
        m2296(this.f1893);
        this.f1891 = 0;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public int m2299(int i, int i2) {
        int size = this.f1893.size();
        while (i2 < size) {
            androidx.recyclerview.widget.C0473.C0474 c0474 = this.f1893.get(i2);
            int i3 = c0474.f1901;
            if (i3 == 8) {
                int i4 = c0474.f1899;
                if (i4 == i) {
                    i = c0474.f1902;
                } else {
                    if (i4 < i) {
                        i--;
                    }
                    if (c0474.f1902 <= i) {
                        i++;
                    }
                }
            } else {
                int i5 = c0474.f1899;
                if (i5 > i) {
                    continue;
                } else if (i3 == 2) {
                    int i6 = c0474.f1902;
                    if (i < i5 + i6) {
                        return -1;
                    }
                    i -= i6;
                } else if (i3 == 1) {
                    i += c0474.f1902;
                }
            }
            i2++;
        }
        return i;
    }

    @Override // androidx.recyclerview.widget.C0500.InterfaceC0501
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public androidx.recyclerview.widget.C0473.C0474 mo2300(int i, int i2, int i3, java.lang.Object obj) {
        androidx.recyclerview.widget.C0473.C0474 c0474Mo9315 = this.f1895.mo9315();
        if (c0474Mo9315 == null) {
            return new androidx.recyclerview.widget.C0473.C0474(i, i2, i3, obj);
        }
        c0474Mo9315.f1901 = i;
        c0474Mo9315.f1899 = i2;
        c0474Mo9315.f1902 = i3;
        c0474Mo9315.f1900 = obj;
        return c0474Mo9315;
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public final void m2301(androidx.recyclerview.widget.C0473.C0474 c0474) {
        this.f1893.add(c0474);
        int i = c0474.f1901;
        if (i == 1) {
            this.f1897.mo1912(c0474.f1899, c0474.f1902);
            return;
        }
        if (i == 2) {
            this.f1897.mo1911(c0474.f1899, c0474.f1902);
            return;
        }
        if (i == 4) {
            this.f1897.mo1904(c0474.f1899, c0474.f1902, c0474.f1900);
        } else {
            if (i == 8) {
                this.f1897.mo1909(c0474.f1899, c0474.f1902);
                return;
            }
            throw new java.lang.IllegalArgumentException("Unknown update op type for " + c0474);
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final void m2302(androidx.recyclerview.widget.C0473.C0474 c0474) {
        m2301(c0474);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final void m2303(androidx.recyclerview.widget.C0473.C0474 c0474) {
        boolean z;
        byte b;
        int i = c0474.f1899;
        int i2 = c0474.f1902 + i;
        byte b2 = -1;
        int i3 = i;
        int i4 = 0;
        while (i3 < i2) {
            if (this.f1897.mo1907(i3) != null || m2292(i3)) {
                if (b2 == 0) {
                    m2310(mo2300(2, i, i4, null));
                    z = true;
                } else {
                    z = false;
                }
                b = 1;
            } else {
                if (b2 == 1) {
                    m2301(mo2300(2, i, i4, null));
                    z = true;
                } else {
                    z = false;
                }
                b = 0;
            }
            if (z) {
                i3 -= i4;
                i2 -= i4;
                i4 = 1;
            } else {
                i4++;
            }
            i3++;
            b2 = b;
        }
        if (i4 != c0474.f1902) {
            mo2305(c0474);
            c0474 = mo2300(2, i, i4, null);
        }
        if (b2 == 0) {
            m2310(c0474);
        } else {
            m2301(c0474);
        }
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public void m2304() {
        this.f1896.m2444(this.f1892);
        int size = this.f1892.size();
        for (int i = 0; i < size; i++) {
            androidx.recyclerview.widget.C0473.C0474 c0474 = this.f1892.get(i);
            int i2 = c0474.f1901;
            if (i2 == 1) {
                m2302(c0474);
            } else if (i2 == 2) {
                m2303(c0474);
            } else if (i2 == 4) {
                m2308(c0474);
            } else if (i2 == 8) {
                m2311(c0474);
            }
            java.lang.Runnable runnable = this.f1898;
            if (runnable != null) {
                runnable.run();
            }
        }
        this.f1892.clear();
    }

    @Override // androidx.recyclerview.widget.C0500.InterfaceC0501
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void mo2305(androidx.recyclerview.widget.C0473.C0474 c0474) {
        if (this.f1894) {
            return;
        }
        c0474.f1900 = null;
        this.f1895.mo9317(c0474);
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public boolean m2306(int i, int i2) {
        if (i2 < 1) {
            return false;
        }
        this.f1892.add(mo2300(1, i, i2, null));
        this.f1891 |= 1;
        return this.f1892.size() == 1;
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public boolean m2307(int i, int i2, int i3) {
        if (i == i2) {
            return false;
        }
        if (i3 != 1) {
            throw new java.lang.IllegalArgumentException("Moving more than 1 item is not supported yet");
        }
        this.f1892.add(mo2300(8, i, i2, null));
        this.f1891 |= 8;
        return this.f1892.size() == 1;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final void m2308(androidx.recyclerview.widget.C0473.C0474 c0474) {
        int i = c0474.f1899;
        int i2 = c0474.f1902 + i;
        int i3 = 0;
        byte b = -1;
        int i4 = i;
        while (i < i2) {
            if (this.f1897.mo1907(i) != null || m2292(i)) {
                if (b == 0) {
                    m2310(mo2300(4, i4, i3, c0474.f1900));
                    i4 = i;
                    i3 = 0;
                }
                b = 1;
            } else {
                if (b == 1) {
                    m2301(mo2300(4, i4, i3, c0474.f1900));
                    i4 = i;
                    i3 = 0;
                }
                b = 0;
            }
            i3++;
            i++;
        }
        if (i3 != c0474.f1902) {
            java.lang.Object obj = c0474.f1900;
            mo2305(c0474);
            c0474 = mo2300(4, i4, i3, obj);
        }
        if (b == 0) {
            m2310(c0474);
        } else {
            m2301(c0474);
        }
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public boolean m2309(int i, int i2) {
        if (i2 < 1) {
            return false;
        }
        this.f1892.add(mo2300(2, i, i2, null));
        this.f1891 |= 2;
        return this.f1892.size() == 1;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final void m2310(androidx.recyclerview.widget.C0473.C0474 c0474) {
        int i;
        int i2 = c0474.f1901;
        if (i2 == 1 || i2 == 8) {
            throw new java.lang.IllegalArgumentException("should not dispatch add or move for pre layout");
        }
        int iM2291 = m2291(c0474.f1899, i2);
        int i3 = c0474.f1899;
        int i4 = c0474.f1901;
        if (i4 == 2) {
            i = 0;
        } else {
            if (i4 != 4) {
                throw new java.lang.IllegalArgumentException("op should be remove or update." + c0474);
            }
            i = 1;
        }
        int i5 = 1;
        for (int i6 = 1; i6 < c0474.f1902; i6++) {
            int iM2292 = m2291(c0474.f1899 + (i * i6), c0474.f1901);
            int i7 = c0474.f1901;
            if (i7 == 2 ? iM2292 != iM2291 : !(i7 == 4 && iM2292 == iM2291 + 1)) {
                androidx.recyclerview.widget.C0473.C0474 c0474Mo2300 = mo2300(i7, iM2291, i5, c0474.f1900);
                m2312(c0474Mo2300, i3);
                mo2305(c0474Mo2300);
                if (c0474.f1901 == 4) {
                    i3 += i5;
                }
                i5 = 1;
                iM2291 = iM2292;
            } else {
                i5++;
            }
        }
        java.lang.Object obj = c0474.f1900;
        mo2305(c0474);
        if (i5 > 0) {
            androidx.recyclerview.widget.C0473.C0474 c0474Mo2301 = mo2300(c0474.f1901, iM2291, i5, obj);
            m2312(c0474Mo2301, i3);
            mo2305(c0474Mo2301);
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final void m2311(androidx.recyclerview.widget.C0473.C0474 c0474) {
        m2301(c0474);
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public void m2312(androidx.recyclerview.widget.C0473.C0474 c0474, int i) {
        this.f1897.mo1910(c0474);
        int i2 = c0474.f1901;
        if (i2 == 2) {
            this.f1897.mo1908(i, c0474.f1902);
        } else {
            if (i2 != 4) {
                throw new java.lang.IllegalArgumentException("only remove and update ops can be dispatched in first pass");
            }
            this.f1897.mo1904(i, c0474.f1902, c0474.f1900);
        }
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public boolean m2313() {
        return (this.f1893.isEmpty() || this.f1892.isEmpty()) ? false : true;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m2314() {
        m2298();
        int size = this.f1892.size();
        for (int i = 0; i < size; i++) {
            androidx.recyclerview.widget.C0473.C0474 c0474 = this.f1892.get(i);
            int i2 = c0474.f1901;
            if (i2 == 1) {
                this.f1897.mo1906(c0474);
                this.f1897.mo1912(c0474.f1899, c0474.f1902);
            } else if (i2 == 2) {
                this.f1897.mo1906(c0474);
                this.f1897.mo1908(c0474.f1899, c0474.f1902);
            } else if (i2 == 4) {
                this.f1897.mo1906(c0474);
                this.f1897.mo1904(c0474.f1899, c0474.f1902, c0474.f1900);
            } else if (i2 == 8) {
                this.f1897.mo1906(c0474);
                this.f1897.mo1909(c0474.f1899, c0474.f1902);
            }
            java.lang.Runnable runnable = this.f1898;
            if (runnable != null) {
                runnable.run();
            }
        }
        m2296(this.f1892);
        this.f1891 = 0;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public int m2315(int i) {
        return m2299(i, 0);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int m2316(int i) {
        int size = this.f1892.size();
        for (int i2 = 0; i2 < size; i2++) {
            androidx.recyclerview.widget.C0473.C0474 c0474 = this.f1892.get(i2);
            int i3 = c0474.f1901;
            if (i3 != 1) {
                if (i3 == 2) {
                    int i4 = c0474.f1899;
                    if (i4 <= i) {
                        int i5 = c0474.f1902;
                        if (i4 + i5 > i) {
                            return -1;
                        }
                        i -= i5;
                    } else {
                        continue;
                    }
                } else if (i3 == 8) {
                    int i6 = c0474.f1899;
                    if (i6 == i) {
                        i = c0474.f1902;
                    } else {
                        if (i6 < i) {
                            i--;
                        }
                        if (c0474.f1902 <= i) {
                            i++;
                        }
                    }
                }
            } else if (c0474.f1899 <= i) {
                i += c0474.f1902;
            }
        }
        return i;
    }

    public C0473(androidx.recyclerview.widget.C0473.InterfaceC0475 interfaceC0475, boolean z) {
        this.f1895 = new p132.C2591(30);
        this.f1892 = new java.util.ArrayList<>();
        this.f1893 = new java.util.ArrayList<>();
        this.f1891 = 0;
        this.f1897 = interfaceC0475;
        this.f1894 = z;
        this.f1896 = new androidx.recyclerview.widget.C0500(this);
    }
}
