package androidx.recyclerview.widget;

/* JADX INFO: loaded from: classes.dex */
public class StaggeredGridLayoutManager extends androidx.recyclerview.widget.RecyclerView.AbstractC0395 implements androidx.recyclerview.widget.RecyclerView.AbstractC0421.InterfaceC0422 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final androidx.recyclerview.widget.C0499 f1750;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public boolean f1752;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442 f1753;

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public int[] f1754;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public androidx.recyclerview.widget.StaggeredGridLayoutManager.C0437[] f1760;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f1761;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public int f1763;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f1765;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public java.util.BitSet f1767;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public androidx.recyclerview.widget.AbstractC0452 f1768;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public boolean f1770;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public androidx.recyclerview.widget.AbstractC0452 f1773;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f1758 = -1;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean f1756 = false;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean f1771 = false;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public int f1769 = -1;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public int f1772 = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439 f1757 = new androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439();

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public int f1755 = 2;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public final android.graphics.Rect f1764 = new android.graphics.Rect();

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public final androidx.recyclerview.widget.StaggeredGridLayoutManager.C0435 f1766 = new androidx.recyclerview.widget.StaggeredGridLayoutManager.C0435();

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public boolean f1759 = false;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public boolean f1762 = true;

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final java.lang.Runnable f1751 = new androidx.recyclerview.widget.StaggeredGridLayoutManager.RunnableC0438();

    /* JADX INFO: renamed from: androidx.recyclerview.widget.StaggeredGridLayoutManager$ᡋ, reason: contains not printable characters */
    public class C0435 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f1774;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean f1775;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public int[] f1776;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int f1777;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public boolean f1779;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public boolean f1780;

        public C0435() {
            m2136();
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void m2135(int i) {
            if (this.f1775) {
                this.f1774 = androidx.recyclerview.widget.StaggeredGridLayoutManager.this.f1768.mo2221() - i;
            } else {
                this.f1774 = androidx.recyclerview.widget.StaggeredGridLayoutManager.this.f1768.mo2231() + i;
            }
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void m2136() {
            this.f1777 = -1;
            this.f1774 = Integer.MIN_VALUE;
            this.f1775 = false;
            this.f1779 = false;
            this.f1780 = false;
            int[] iArr = this.f1776;
            if (iArr != null) {
                java.util.Arrays.fill(iArr, -1);
            }
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m2137() {
            this.f1774 = this.f1775 ? androidx.recyclerview.widget.StaggeredGridLayoutManager.this.f1768.mo2221() : androidx.recyclerview.widget.StaggeredGridLayoutManager.this.f1768.mo2231();
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public void m2138(androidx.recyclerview.widget.StaggeredGridLayoutManager.C0437[] c0437Arr) {
            int length = c0437Arr.length;
            int[] iArr = this.f1776;
            if (iArr == null || iArr.length < length) {
                this.f1776 = new int[androidx.recyclerview.widget.StaggeredGridLayoutManager.this.f1760.length];
            }
            for (int i = 0; i < length; i++) {
                this.f1776[i] = c0437Arr[i].m2141(Integer.MIN_VALUE);
            }
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.StaggeredGridLayoutManager$ⰼ, reason: contains not printable characters */
    public static class C0436 extends androidx.recyclerview.widget.RecyclerView.C0426 {

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public androidx.recyclerview.widget.StaggeredGridLayoutManager.C0437 f1781;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public boolean f1782;

        public C0436(android.content.Context context, android.util.AttributeSet attributeSet) {
            super(context, attributeSet);
        }

        /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
        public boolean m2139() {
            return this.f1782;
        }

        public C0436(int i, int i2) {
            super(i, i2);
        }

        public C0436(android.view.ViewGroup.MarginLayoutParams marginLayoutParams) {
            super(marginLayoutParams);
        }

        public C0436(android.view.ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.StaggeredGridLayoutManager$ⱍ, reason: contains not printable characters */
    public class C0437 {

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final int f1788;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public java.util.ArrayList<android.view.View> f1786 = new java.util.ArrayList<>();

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f1783 = Integer.MIN_VALUE;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f1784 = Integer.MIN_VALUE;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f1787 = 0;

        public C0437(int i) {
            this.f1788 = i;
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public int m2140(int i, int i2, boolean z, boolean z2, boolean z3) {
            int iMo2231 = androidx.recyclerview.widget.StaggeredGridLayoutManager.this.f1768.mo2231();
            int iMo2221 = androidx.recyclerview.widget.StaggeredGridLayoutManager.this.f1768.mo2221();
            int i3 = i2 > i ? 1 : -1;
            while (i != i2) {
                android.view.View view = this.f1786.get(i);
                int iMo2225 = androidx.recyclerview.widget.StaggeredGridLayoutManager.this.f1768.mo2225(view);
                int iMo2227 = androidx.recyclerview.widget.StaggeredGridLayoutManager.this.f1768.mo2227(view);
                boolean z4 = false;
                boolean z5 = !z3 ? iMo2225 >= iMo2221 : iMo2225 > iMo2221;
                if (!z3 ? iMo2227 > iMo2231 : iMo2227 >= iMo2231) {
                    z4 = true;
                }
                if (z5 && z4) {
                    if (z && z2) {
                        if (iMo2225 >= iMo2231 && iMo2227 <= iMo2221) {
                            return androidx.recyclerview.widget.StaggeredGridLayoutManager.this.getPosition(view);
                        }
                    } else {
                        if (z2) {
                            return androidx.recyclerview.widget.StaggeredGridLayoutManager.this.getPosition(view);
                        }
                        if (iMo2225 < iMo2231 || iMo2227 > iMo2221) {
                            return androidx.recyclerview.widget.StaggeredGridLayoutManager.this.getPosition(view);
                        }
                    }
                }
                i += i3;
            }
            return -1;
        }

        /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
        public int m2141(int i) {
            int i2 = this.f1783;
            if (i2 != Integer.MIN_VALUE) {
                return i2;
            }
            if (this.f1786.size() == 0) {
                return i;
            }
            m2156();
            return this.f1783;
        }

        /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
        public void m2142(int i) {
            int i2 = this.f1783;
            if (i2 != Integer.MIN_VALUE) {
                this.f1783 = i2 + i;
            }
            int i3 = this.f1784;
            if (i3 != Integer.MIN_VALUE) {
                this.f1784 = i3 + i;
            }
        }

        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public int m2143() {
            int i = this.f1783;
            if (i != Integer.MIN_VALUE) {
                return i;
            }
            m2156();
            return this.f1783;
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public int m2144(int i, int i2, boolean z) {
            return m2140(i, i2, false, false, z);
        }

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436 m2145(android.view.View view) {
            return (androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436) view.getLayoutParams();
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void m2146(boolean z, int i) {
            int iM2157 = z ? m2157(Integer.MIN_VALUE) : m2141(Integer.MIN_VALUE);
            m2161();
            if (iM2157 == Integer.MIN_VALUE) {
                return;
            }
            if (!z || iM2157 >= androidx.recyclerview.widget.StaggeredGridLayoutManager.this.f1768.mo2221()) {
                if (z || iM2157 <= androidx.recyclerview.widget.StaggeredGridLayoutManager.this.f1768.mo2231()) {
                    if (i != Integer.MIN_VALUE) {
                        iM2157 += i;
                    }
                    this.f1784 = iM2157;
                    this.f1783 = iM2157;
                }
            }
        }

        /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
        public void m2147(int i) {
            this.f1783 = i;
            this.f1784 = i;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void m2148() {
            androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440 c0440M2168;
            java.util.ArrayList<android.view.View> arrayList = this.f1786;
            android.view.View view = arrayList.get(arrayList.size() - 1);
            androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436 c0436M2145 = m2145(view);
            this.f1784 = androidx.recyclerview.widget.StaggeredGridLayoutManager.this.f1768.mo2227(view);
            if (c0436M2145.f1782 && (c0440M2168 = androidx.recyclerview.widget.StaggeredGridLayoutManager.this.f1757.m2168(c0436M2145.m2035())) != null && c0440M2168.f1793 == 1) {
                this.f1784 += c0440M2168.m2177(this.f1788);
            }
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public int m2149() {
            return androidx.recyclerview.widget.StaggeredGridLayoutManager.this.f1756 ? m2144(this.f1786.size() - 1, -1, true) : m2144(0, this.f1786.size(), true);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m2150(android.view.View view) {
            androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436 c0436M2145 = m2145(view);
            c0436M2145.f1781 = this;
            this.f1786.add(view);
            this.f1784 = Integer.MIN_VALUE;
            if (this.f1786.size() == 1) {
                this.f1783 = Integer.MIN_VALUE;
            }
            if (c0436M2145.m2036() || c0436M2145.m2034()) {
                this.f1787 += androidx.recyclerview.widget.StaggeredGridLayoutManager.this.f1768.mo2232(view);
            }
        }

        /* JADX INFO: renamed from: わ, reason: contains not printable characters */
        public void m2151() {
            int size = this.f1786.size();
            android.view.View viewRemove = this.f1786.remove(size - 1);
            androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436 c0436M2145 = m2145(viewRemove);
            c0436M2145.f1781 = null;
            if (c0436M2145.m2036() || c0436M2145.m2034()) {
                this.f1787 -= androidx.recyclerview.widget.StaggeredGridLayoutManager.this.f1768.mo2232(viewRemove);
            }
            if (size == 1) {
                this.f1783 = Integer.MIN_VALUE;
            }
            this.f1784 = Integer.MIN_VALUE;
        }

        /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
        public void m2152() {
            android.view.View viewRemove = this.f1786.remove(0);
            androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436 c0436M2145 = m2145(viewRemove);
            c0436M2145.f1781 = null;
            if (this.f1786.size() == 0) {
                this.f1784 = Integer.MIN_VALUE;
            }
            if (c0436M2145.m2036() || c0436M2145.m2034()) {
                this.f1787 -= androidx.recyclerview.widget.StaggeredGridLayoutManager.this.f1768.mo2232(viewRemove);
            }
            this.f1783 = Integer.MIN_VALUE;
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public int m2153() {
            return androidx.recyclerview.widget.StaggeredGridLayoutManager.this.f1756 ? m2144(0, this.f1786.size(), true) : m2144(this.f1786.size() - 1, -1, true);
        }

        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public void m2154(android.view.View view) {
            androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436 c0436M2145 = m2145(view);
            c0436M2145.f1781 = this;
            this.f1786.add(0, view);
            this.f1783 = Integer.MIN_VALUE;
            if (this.f1786.size() == 1) {
                this.f1784 = Integer.MIN_VALUE;
            }
            if (c0436M2145.m2036() || c0436M2145.m2034()) {
                this.f1787 += androidx.recyclerview.widget.StaggeredGridLayoutManager.this.f1768.mo2232(view);
            }
        }

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public int m2155() {
            int i = this.f1784;
            if (i != Integer.MIN_VALUE) {
                return i;
            }
            m2148();
            return this.f1784;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public void m2156() {
            androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440 c0440M2168;
            android.view.View view = this.f1786.get(0);
            androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436 c0436M2145 = m2145(view);
            this.f1783 = androidx.recyclerview.widget.StaggeredGridLayoutManager.this.f1768.mo2225(view);
            if (c0436M2145.f1782 && (c0440M2168 = androidx.recyclerview.widget.StaggeredGridLayoutManager.this.f1757.m2168(c0436M2145.m2035())) != null && c0440M2168.f1793 == -1) {
                this.f1783 -= c0440M2168.m2177(this.f1788);
            }
        }

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public int m2157(int i) {
            int i2 = this.f1784;
            if (i2 != Integer.MIN_VALUE) {
                return i2;
            }
            if (this.f1786.size() == 0) {
                return i;
            }
            m2148();
            return this.f1784;
        }

        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public void m2158() {
            this.f1783 = Integer.MIN_VALUE;
            this.f1784 = Integer.MIN_VALUE;
        }

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public int m2159() {
            return this.f1787;
        }

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public android.view.View m2160(int i, int i2) {
            android.view.View view = null;
            if (i2 != -1) {
                int size = this.f1786.size() - 1;
                while (size >= 0) {
                    android.view.View view2 = this.f1786.get(size);
                    androidx.recyclerview.widget.StaggeredGridLayoutManager staggeredGridLayoutManager = androidx.recyclerview.widget.StaggeredGridLayoutManager.this;
                    if (staggeredGridLayoutManager.f1756 && staggeredGridLayoutManager.getPosition(view2) >= i) {
                        break;
                    }
                    androidx.recyclerview.widget.StaggeredGridLayoutManager staggeredGridLayoutManager2 = androidx.recyclerview.widget.StaggeredGridLayoutManager.this;
                    if ((!staggeredGridLayoutManager2.f1756 && staggeredGridLayoutManager2.getPosition(view2) <= i) || !view2.hasFocusable()) {
                        break;
                    }
                    size--;
                    view = view2;
                }
                return view;
            }
            int size2 = this.f1786.size();
            int i3 = 0;
            while (i3 < size2) {
                android.view.View view3 = this.f1786.get(i3);
                androidx.recyclerview.widget.StaggeredGridLayoutManager staggeredGridLayoutManager3 = androidx.recyclerview.widget.StaggeredGridLayoutManager.this;
                if (staggeredGridLayoutManager3.f1756 && staggeredGridLayoutManager3.getPosition(view3) <= i) {
                    break;
                }
                androidx.recyclerview.widget.StaggeredGridLayoutManager staggeredGridLayoutManager4 = androidx.recyclerview.widget.StaggeredGridLayoutManager.this;
                if ((!staggeredGridLayoutManager4.f1756 && staggeredGridLayoutManager4.getPosition(view3) >= i) || !view3.hasFocusable()) {
                    break;
                }
                i3++;
                view = view3;
            }
            return view;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public void m2161() {
            this.f1786.clear();
            m2158();
            this.f1787 = 0;
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.StaggeredGridLayoutManager$Ⲩ, reason: contains not printable characters */
    public class RunnableC0438 implements java.lang.Runnable {
        public RunnableC0438() {
        }

        @Override // java.lang.Runnable
        public void run() {
            androidx.recyclerview.widget.StaggeredGridLayoutManager.this.m2084();
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.StaggeredGridLayoutManager$䊌, reason: contains not printable characters */
    @android.annotation.SuppressLint({"BanParcelableUsage"})
    public static class C0442 implements android.os.Parcelable {
        public static final android.os.Parcelable.Creator<androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442> CREATOR = new androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442.C0443();

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public java.util.List<androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440> f1796;

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public boolean f1797;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f1798;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f1799;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public int f1800;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public int[] f1801;

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public boolean f1802;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f1803;

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public boolean f1804;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int[] f1805;

        /* JADX INFO: renamed from: androidx.recyclerview.widget.StaggeredGridLayoutManager$䊌$Ⲩ, reason: contains not printable characters */
        public class C0443 implements android.os.Parcelable.Creator<androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442> {
            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442[] newArray(int i) {
                return new androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442[i];
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442 createFromParcel(android.os.Parcel parcel) {
                return new androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442(parcel);
            }
        }

        public C0442() {
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(android.os.Parcel parcel, int i) {
            parcel.writeInt(this.f1798);
            parcel.writeInt(this.f1799);
            parcel.writeInt(this.f1803);
            if (this.f1803 > 0) {
                parcel.writeIntArray(this.f1805);
            }
            parcel.writeInt(this.f1800);
            if (this.f1800 > 0) {
                parcel.writeIntArray(this.f1801);
            }
            parcel.writeInt(this.f1797 ? 1 : 0);
            parcel.writeInt(this.f1804 ? 1 : 0);
            parcel.writeInt(this.f1802 ? 1 : 0);
            parcel.writeList(this.f1796);
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void m2180() {
            this.f1805 = null;
            this.f1803 = 0;
            this.f1800 = 0;
            this.f1801 = null;
            this.f1796 = null;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m2181() {
            this.f1805 = null;
            this.f1803 = 0;
            this.f1798 = -1;
            this.f1799 = -1;
        }

        public C0442(android.os.Parcel parcel) {
            this.f1798 = parcel.readInt();
            this.f1799 = parcel.readInt();
            int i = parcel.readInt();
            this.f1803 = i;
            if (i > 0) {
                int[] iArr = new int[i];
                this.f1805 = iArr;
                parcel.readIntArray(iArr);
            }
            int i2 = parcel.readInt();
            this.f1800 = i2;
            if (i2 > 0) {
                int[] iArr2 = new int[i2];
                this.f1801 = iArr2;
                parcel.readIntArray(iArr2);
            }
            this.f1797 = parcel.readInt() == 1;
            this.f1804 = parcel.readInt() == 1;
            this.f1802 = parcel.readInt() == 1;
            this.f1796 = parcel.readArrayList(androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440.class.getClassLoader());
        }

        public C0442(androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442 c0442) {
            this.f1803 = c0442.f1803;
            this.f1798 = c0442.f1798;
            this.f1799 = c0442.f1799;
            this.f1805 = c0442.f1805;
            this.f1800 = c0442.f1800;
            this.f1801 = c0442.f1801;
            this.f1797 = c0442.f1797;
            this.f1804 = c0442.f1804;
            this.f1802 = c0442.f1802;
            this.f1796 = c0442.f1796;
        }
    }

    public StaggeredGridLayoutManager(android.content.Context context, android.util.AttributeSet attributeSet, int i, int i2) {
        androidx.recyclerview.widget.RecyclerView.AbstractC0395.C0399 properties = androidx.recyclerview.widget.RecyclerView.AbstractC0395.getProperties(context, attributeSet, i, i2);
        m2125(properties.f1653);
        m2102(properties.f1651);
        m2086(properties.f1652);
        this.f1750 = new androidx.recyclerview.widget.C0499();
        m2131();
    }

    private int computeScrollExtent(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (getChildCount() == 0) {
            return 0;
        }
        return androidx.recyclerview.widget.C0445.m2190(c0401, this.f1768, m2130(!this.f1762), m2087(!this.f1762), this, this.f1762);
    }

    private int computeScrollOffset(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (getChildCount() == 0) {
            return 0;
        }
        return androidx.recyclerview.widget.C0445.m2188(c0401, this.f1768, m2130(!this.f1762), m2087(!this.f1762), this, this.f1762, this.f1771);
    }

    private int computeScrollRange(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (getChildCount() == 0) {
            return 0;
        }
        return androidx.recyclerview.widget.C0445.m2189(c0401, this.f1768, m2130(!this.f1762), m2087(!this.f1762), this, this.f1762);
    }

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    private void m2080() {
        if (this.f1761 == 1 || !m2123()) {
            this.f1771 = this.f1756;
        } else {
            this.f1771 = !this.f1756;
        }
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    private void m2081(android.view.View view, int i, int i2, boolean z) {
        calculateItemDecorationsForChild(view, this.f1764);
        androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436 c0436 = (androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436) view.getLayoutParams();
        int i3 = ((android.view.ViewGroup.MarginLayoutParams) c0436).leftMargin;
        android.graphics.Rect rect = this.f1764;
        int iM2090 = m2090(i, i3 + rect.left, ((android.view.ViewGroup.MarginLayoutParams) c0436).rightMargin + rect.right);
        int i4 = ((android.view.ViewGroup.MarginLayoutParams) c0436).topMargin;
        android.graphics.Rect rect2 = this.f1764;
        int iM2091 = m2090(i2, i4 + rect2.top, ((android.view.ViewGroup.MarginLayoutParams) c0436).bottomMargin + rect2.bottom);
        if (z ? shouldReMeasureChild(view, iM2090, iM2091, c0436) : shouldMeasureChild(view, iM2090, iM2091, c0436)) {
            view.measure(iM2090, iM2091);
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    private int m2082(int i) {
        if (i == 1) {
            return (this.f1761 != 1 && m2123()) ? 1 : -1;
        }
        if (i == 2) {
            return (this.f1761 != 1 && m2123()) ? -1 : 1;
        }
        if (i == 17) {
            return this.f1761 == 0 ? -1 : Integer.MIN_VALUE;
        }
        if (i == 33) {
            return this.f1761 == 1 ? -1 : Integer.MIN_VALUE;
        }
        if (i != 66) {
            return (i == 130 && this.f1761 == 1) ? 1 : Integer.MIN_VALUE;
        }
        return this.f1761 == 0 ? 1 : Integer.MIN_VALUE;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void assertNotInLayoutOrScroll(java.lang.String str) {
        if (this.f1753 == null) {
            super.assertNotInLayoutOrScroll(str);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public boolean canScrollHorizontally() {
        return this.f1761 == 0;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public boolean canScrollVertically() {
        return this.f1761 == 1;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public boolean checkLayoutParams(androidx.recyclerview.widget.RecyclerView.C0426 c0426) {
        return c0426 instanceof androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void collectAdjacentPrefetchPositions(int i, int i2, androidx.recyclerview.widget.RecyclerView.C0401 c0401, androidx.recyclerview.widget.RecyclerView.AbstractC0395.InterfaceC0397 interfaceC0397) {
        int iM2157;
        int iM2141;
        if (this.f1761 != 0) {
            i = i2;
        }
        if (getChildCount() == 0 || i == 0) {
            return;
        }
        m2092(i, c0401);
        int[] iArr = this.f1754;
        if (iArr == null || iArr.length < this.f1758) {
            this.f1754 = new int[this.f1758];
        }
        int i3 = 0;
        for (int i4 = 0; i4 < this.f1758; i4++) {
            androidx.recyclerview.widget.C0499 c0499 = this.f1750;
            if (c0499.f1998 == -1) {
                iM2157 = c0499.f1995;
                iM2141 = this.f1760[i4].m2141(iM2157);
            } else {
                iM2157 = this.f1760[i4].m2157(c0499.f1997);
                iM2141 = this.f1750.f1997;
            }
            int i5 = iM2157 - iM2141;
            if (i5 >= 0) {
                this.f1754[i3] = i5;
                i3++;
            }
        }
        java.util.Arrays.sort(this.f1754, 0, i3);
        for (int i6 = 0; i6 < i3 && this.f1750.m2443(c0401); i6++) {
            interfaceC0397.mo1867(this.f1750.f1994, this.f1754[i6]);
            androidx.recyclerview.widget.C0499 c04910 = this.f1750;
            c04910.f1994 += c04910.f1998;
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public int computeHorizontalScrollExtent(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        return computeScrollExtent(c0401);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public int computeHorizontalScrollOffset(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        return computeScrollOffset(c0401);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public int computeHorizontalScrollRange(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        return computeScrollRange(c0401);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0421.InterfaceC0422
    public android.graphics.PointF computeScrollVectorForPosition(int i) {
        int iM2120 = m2120(i);
        android.graphics.PointF pointF = new android.graphics.PointF();
        if (iM2120 == 0) {
            return null;
        }
        if (this.f1761 == 0) {
            pointF.x = iM2120;
            pointF.y = 0.0f;
            return pointF;
        }
        pointF.x = 0.0f;
        pointF.y = iM2120;
        return pointF;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public int computeVerticalScrollExtent(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        return computeScrollExtent(c0401);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public int computeVerticalScrollOffset(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        return computeScrollOffset(c0401);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public int computeVerticalScrollRange(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        return computeScrollRange(c0401);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public androidx.recyclerview.widget.RecyclerView.C0426 generateDefaultLayoutParams() {
        return this.f1761 == 0 ? new androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436(-2, -1) : new androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436(-1, -2);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public androidx.recyclerview.widget.RecyclerView.C0426 generateLayoutParams(android.content.Context context, android.util.AttributeSet attributeSet) {
        return new androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436(context, attributeSet);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public boolean isAutoMeasureEnabled() {
        return this.f1755 != 0;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void offsetChildrenHorizontal(int i) {
        super.offsetChildrenHorizontal(i);
        for (int i2 = 0; i2 < this.f1758; i2++) {
            this.f1760[i2].m2142(i);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void offsetChildrenVertical(int i) {
        super.offsetChildrenVertical(i);
        for (int i2 = 0; i2 < this.f1758; i2++) {
            this.f1760[i2].m2142(i);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onAdapterChanged(androidx.recyclerview.widget.RecyclerView.AbstractC0393 abstractC0393, androidx.recyclerview.widget.RecyclerView.AbstractC0393 abstractC0394) {
        this.f1757.m2166();
        for (int i = 0; i < this.f1758; i++) {
            this.f1760[i].m2161();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onDetachedFromWindow(androidx.recyclerview.widget.RecyclerView recyclerView, androidx.recyclerview.widget.RecyclerView.C0411 c0411) {
        super.onDetachedFromWindow(recyclerView, c0411);
        removeCallbacks(this.f1751);
        for (int i = 0; i < this.f1758; i++) {
            this.f1760[i].m2161();
        }
        recyclerView.requestLayout();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public android.view.View onFocusSearchFailed(android.view.View view, int i, androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        android.view.View viewFindContainingItemView;
        android.view.View viewM2160;
        if (getChildCount() == 0 || (viewFindContainingItemView = findContainingItemView(view)) == null) {
            return null;
        }
        m2080();
        int iM2082 = m2082(i);
        if (iM2082 == Integer.MIN_VALUE) {
            return null;
        }
        androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436 c0436 = (androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436) viewFindContainingItemView.getLayoutParams();
        boolean z = c0436.f1782;
        androidx.recyclerview.widget.StaggeredGridLayoutManager.C0437 c0437 = c0436.f1781;
        int iM2111 = iM2082 == 1 ? m2111() : m2106();
        m2105(iM2111, c0401);
        m2103(iM2082);
        androidx.recyclerview.widget.C0499 c0499 = this.f1750;
        c0499.f1994 = c0499.f1998 + iM2111;
        c0499.f1993 = (int) (this.f1768.mo2222() * 0.33333334f);
        androidx.recyclerview.widget.C0499 c04910 = this.f1750;
        c04910.f1991 = true;
        c04910.f1996 = false;
        m2100(c0411, c04910, c0401);
        this.f1752 = this.f1771;
        if (!z && (viewM2160 = c0437.m2160(iM2111, iM2082)) != null && viewM2160 != viewFindContainingItemView) {
            return viewM2160;
        }
        if (m2104(iM2082)) {
            for (int i2 = this.f1758 - 1; i2 >= 0; i2--) {
                android.view.View viewM2161 = this.f1760[i2].m2160(iM2111, iM2082);
                if (viewM2161 != null && viewM2161 != viewFindContainingItemView) {
                    return viewM2161;
                }
            }
        } else {
            for (int i3 = 0; i3 < this.f1758; i3++) {
                android.view.View viewM2162 = this.f1760[i3].m2160(iM2111, iM2082);
                if (viewM2162 != null && viewM2162 != viewFindContainingItemView) {
                    return viewM2162;
                }
            }
        }
        boolean z2 = (this.f1756 ^ true) == (iM2082 == -1);
        if (!z) {
            android.view.View viewFindViewByPosition = findViewByPosition(z2 ? c0437.m2149() : c0437.m2153());
            if (viewFindViewByPosition != null && viewFindViewByPosition != viewFindContainingItemView) {
                return viewFindViewByPosition;
            }
        }
        if (m2104(iM2082)) {
            for (int i4 = this.f1758 - 1; i4 >= 0; i4--) {
                if (i4 != c0437.f1788) {
                    android.view.View viewFindViewByPosition2 = findViewByPosition(z2 ? this.f1760[i4].m2149() : this.f1760[i4].m2153());
                    if (viewFindViewByPosition2 != null && viewFindViewByPosition2 != viewFindContainingItemView) {
                        return viewFindViewByPosition2;
                    }
                }
            }
        } else {
            for (int i5 = 0; i5 < this.f1758; i5++) {
                android.view.View viewFindViewByPosition3 = findViewByPosition(z2 ? this.f1760[i5].m2149() : this.f1760[i5].m2153());
                if (viewFindViewByPosition3 != null && viewFindViewByPosition3 != viewFindContainingItemView) {
                    return viewFindViewByPosition3;
                }
            }
        }
        return null;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onInitializeAccessibilityEvent(android.view.accessibility.AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(accessibilityEvent);
        if (getChildCount() > 0) {
            android.view.View viewM2130 = m2130(false);
            android.view.View viewM2087 = m2087(false);
            if (viewM2130 == null || viewM2087 == null) {
                return;
            }
            int position = getPosition(viewM2130);
            int position2 = getPosition(viewM2087);
            if (position < position2) {
                accessibilityEvent.setFromIndex(position);
                accessibilityEvent.setToIndex(position2);
            } else {
                accessibilityEvent.setFromIndex(position2);
                accessibilityEvent.setToIndex(position);
            }
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onItemsAdded(androidx.recyclerview.widget.RecyclerView recyclerView, int i, int i2) {
        m2091(i, i2, 1);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onItemsChanged(androidx.recyclerview.widget.RecyclerView recyclerView) {
        this.f1757.m2166();
        requestLayout();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onItemsMoved(androidx.recyclerview.widget.RecyclerView recyclerView, int i, int i2, int i3) {
        m2091(i, i2, 8);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onItemsRemoved(androidx.recyclerview.widget.RecyclerView recyclerView, int i, int i2) {
        m2091(i, i2, 2);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onItemsUpdated(androidx.recyclerview.widget.RecyclerView recyclerView, int i, int i2, java.lang.Object obj) {
        m2091(i, i2, 4);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onLayoutChildren(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        m2119(c0411, c0401, true);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onLayoutCompleted(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        super.onLayoutCompleted(c0401);
        this.f1769 = -1;
        this.f1772 = Integer.MIN_VALUE;
        this.f1753 = null;
        this.f1766.m2136();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onRestoreInstanceState(android.os.Parcelable parcelable) {
        if (parcelable instanceof androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442) {
            androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442 c0442 = (androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442) parcelable;
            this.f1753 = c0442;
            if (this.f1769 != -1) {
                c0442.m2181();
                this.f1753.m2180();
            }
            requestLayout();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public android.os.Parcelable onSaveInstanceState() {
        int iM2141;
        int iMo2231;
        int[] iArr;
        if (this.f1753 != null) {
            return new androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442(this.f1753);
        }
        androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442 c0442 = new androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442();
        c0442.f1797 = this.f1756;
        c0442.f1804 = this.f1752;
        c0442.f1802 = this.f1770;
        androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439 c0439 = this.f1757;
        if (c0439 == null || (iArr = c0439.f1791) == null) {
            c0442.f1800 = 0;
        } else {
            c0442.f1801 = iArr;
            c0442.f1800 = iArr.length;
            c0442.f1796 = c0439.f1790;
        }
        if (getChildCount() <= 0) {
            c0442.f1798 = -1;
            c0442.f1799 = -1;
            c0442.f1803 = 0;
            return c0442;
        }
        c0442.f1798 = this.f1752 ? m2111() : m2106();
        c0442.f1799 = m2089();
        int i = this.f1758;
        c0442.f1803 = i;
        c0442.f1805 = new int[i];
        for (int i2 = 0; i2 < this.f1758; i2++) {
            if (this.f1752) {
                iM2141 = this.f1760[i2].m2157(Integer.MIN_VALUE);
                if (iM2141 != Integer.MIN_VALUE) {
                    iMo2231 = this.f1768.mo2221();
                    iM2141 -= iMo2231;
                }
            } else {
                iM2141 = this.f1760[i2].m2141(Integer.MIN_VALUE);
                if (iM2141 != Integer.MIN_VALUE) {
                    iMo2231 = this.f1768.mo2231();
                    iM2141 -= iMo2231;
                }
            }
            c0442.f1805[i2] = iM2141;
        }
        return c0442;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onScrollStateChanged(int i) {
        if (i == 0) {
            m2084();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public int scrollHorizontallyBy(int i, androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        return m2129(i, c0411, c0401);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void scrollToPosition(int i) {
        androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442 c0442 = this.f1753;
        if (c0442 != null && c0442.f1798 != i) {
            c0442.m2181();
        }
        this.f1769 = i;
        this.f1772 = Integer.MIN_VALUE;
        requestLayout();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public int scrollVerticallyBy(int i, androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        return m2129(i, c0411, c0401);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void setMeasuredDimension(android.graphics.Rect rect, int i, int i2) {
        int iChooseSize;
        int iChooseSize2;
        int paddingLeft = getPaddingLeft() + getPaddingRight();
        int paddingTop = getPaddingTop() + getPaddingBottom();
        if (this.f1761 == 1) {
            iChooseSize2 = androidx.recyclerview.widget.RecyclerView.AbstractC0395.chooseSize(i2, rect.height() + paddingTop, getMinimumHeight());
            iChooseSize = androidx.recyclerview.widget.RecyclerView.AbstractC0395.chooseSize(i, (this.f1765 * this.f1758) + paddingLeft, getMinimumWidth());
        } else {
            iChooseSize = androidx.recyclerview.widget.RecyclerView.AbstractC0395.chooseSize(i, rect.width() + paddingLeft, getMinimumWidth());
            iChooseSize2 = androidx.recyclerview.widget.RecyclerView.AbstractC0395.chooseSize(i2, (this.f1765 * this.f1758) + paddingTop, getMinimumHeight());
        }
        setMeasuredDimension(iChooseSize, iChooseSize2);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void smoothScrollToPosition(androidx.recyclerview.widget.RecyclerView recyclerView, androidx.recyclerview.widget.RecyclerView.C0401 c0401, int i) {
        androidx.recyclerview.widget.C0495 c0495 = new androidx.recyclerview.widget.C0495(recyclerView.getContext());
        c0495.m2005(i);
        startSmoothScroll(c0495);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public boolean supportsPredictiveItemAnimations() {
        return this.f1753 == null;
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final int m2083(int i) {
        int iM2157 = this.f1760[0].m2157(i);
        for (int i2 = 1; i2 < this.f1758; i2++) {
            int iM2158 = this.f1760[i2].m2157(i);
            if (iM2158 < iM2157) {
                iM2157 = iM2158;
            }
        }
        return iM2157;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean m2084() {
        int iM2106;
        int iM2111;
        if (getChildCount() == 0 || this.f1755 == 0 || !isAttachedToWindow()) {
            return false;
        }
        if (this.f1771) {
            iM2106 = m2111();
            iM2111 = m2106();
        } else {
            iM2106 = m2106();
            iM2111 = m2111();
        }
        if (iM2106 == 0 && m2114() != null) {
            this.f1757.m2166();
            requestSimpleAnimationsInNextLayout();
            requestLayout();
            return true;
        }
        if (!this.f1759) {
            return false;
        }
        int i = this.f1771 ? -1 : 1;
        int i2 = iM2111 + 1;
        androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440 c0440M2176 = this.f1757.m2176(iM2106, i2, i, true);
        if (c0440M2176 == null) {
            this.f1759 = false;
            this.f1757.m2172(i2);
            return false;
        }
        androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440 c0440M2177 = this.f1757.m2176(iM2106, c0440M2176.f1792, i * (-1), true);
        if (c0440M2177 == null) {
            this.f1757.m2172(c0440M2176.f1792);
        } else {
            this.f1757.m2172(c0440M2177.f1792 + 1);
        }
        requestSimpleAnimationsInNextLayout();
        requestLayout();
        return true;
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final int m2085(int i) {
        int iM2141 = this.f1760[0].m2141(i);
        for (int i2 = 1; i2 < this.f1758; i2++) {
            int iM2142 = this.f1760[i2].m2141(i);
            if (iM2142 > iM2141) {
                iM2141 = iM2142;
            }
        }
        return iM2141;
    }

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public void m2086(boolean z) {
        assertNotInLayoutOrScroll(null);
        androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442 c0442 = this.f1753;
        if (c0442 != null && c0442.f1797 != z) {
            c0442.f1797 = z;
        }
        this.f1756 = z;
        requestLayout();
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public android.view.View m2087(boolean z) {
        int iMo2231 = this.f1768.mo2231();
        int iMo2221 = this.f1768.mo2221();
        android.view.View view = null;
        for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
            android.view.View childAt = getChildAt(childCount);
            int iMo2225 = this.f1768.mo2225(childAt);
            int iMo2227 = this.f1768.mo2227(childAt);
            if (iMo2227 > iMo2231 && iMo2225 < iMo2221) {
                if (iMo2227 <= iMo2221 || !z) {
                    return childAt;
                }
                if (view == null) {
                    view = childAt;
                }
            }
        }
        return view;
    }

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public final void m2088(androidx.recyclerview.widget.RecyclerView.C0411 c0411, int i) {
        while (getChildCount() > 0) {
            android.view.View childAt = getChildAt(0);
            if (this.f1768.mo2227(childAt) > i || this.f1768.mo2218(childAt) > i) {
                return;
            }
            androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436 c0436 = (androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436) childAt.getLayoutParams();
            if (c0436.f1782) {
                for (int i2 = 0; i2 < this.f1758; i2++) {
                    if (this.f1760[i2].f1786.size() == 1) {
                        return;
                    }
                }
                for (int i3 = 0; i3 < this.f1758; i3++) {
                    this.f1760[i3].m2152();
                }
            } else if (c0436.f1781.f1786.size() == 1) {
                return;
            } else {
                c0436.f1781.m2152();
            }
            removeAndRecycleView(childAt, c0411);
        }
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public int m2089() {
        android.view.View viewM2087 = this.f1771 ? m2087(true) : m2130(true);
        if (viewM2087 == null) {
            return -1;
        }
        return getPosition(viewM2087);
    }

    /* JADX INFO: renamed from: མ, reason: contains not printable characters */
    public final int m2090(int i, int i2, int i3) {
        int mode;
        return (!(i2 == 0 && i3 == 0) && ((mode = android.view.View.MeasureSpec.getMode(i)) == Integer.MIN_VALUE || mode == 1073741824)) ? android.view.View.MeasureSpec.makeMeasureSpec(java.lang.Math.max(0, (android.view.View.MeasureSpec.getSize(i) - i2) - i3), mode) : i;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0026  */
    /* JADX WARN: Code duplicated, block: B:17:0x0029 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:19:0x002c  */
    /* JADX WARN: Code duplicated, block: B:20:0x0037  */
    /* JADX WARN: Code duplicated, block: B:21:0x003d  */
    /* JADX WARN: Code duplicated, block: B:24:0x0045  */
    /* JADX WARN: Code duplicated, block: B:26:0x0049  */
    /* JADX WARN: Code duplicated, block: B:27:0x004e  */
    /* JADX WARN: Code duplicated, block: B:29:0x0054  */
    /* JADX WARN: Code duplicated, block: B:31:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:32:? A[RETURN, SYNTHETIC] */
    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public final void m2091(int i, int i2, int i3) {
        int i4;
        int i5;
        int iM2111;
        int iM2112 = this.f1771 ? m2111() : m2106();
        if (i3 == 8) {
            if (i < i2) {
                i4 = i2 + 1;
            } else {
                i4 = i + 1;
                i5 = i2;
            }
            this.f1757.m2162(i5);
            if (i3 != 1) {
                this.f1757.m2174(i, i2);
            } else if (i3 != 2) {
                this.f1757.m2171(i, i2);
            } else if (i3 == 8) {
                this.f1757.m2171(i, 1);
                this.f1757.m2174(i2, 1);
            }
            if (i4 <= iM2112) {
                return;
            }
            if (this.f1771) {
                iM2111 = m2106();
            } else {
                iM2111 = m2111();
            }
            if (i5 <= iM2111) {
                requestLayout();
            }
        }
        i4 = i + i2;
        i5 = i;
        this.f1757.m2162(i5);
        if (i3 != 1) {
            this.f1757.m2174(i, i2);
        } else if (i3 != 2) {
            this.f1757.m2171(i, i2);
        } else if (i3 == 8) {
            this.f1757.m2171(i, 1);
            this.f1757.m2174(i2, 1);
        }
        if (i4 <= iM2112) {
            return;
        }
        if (this.f1771) {
            iM2111 = m2106();
        } else {
            iM2111 = m2111();
        }
        if (i5 <= iM2111) {
            requestLayout();
        }
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public void m2092(int i, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        int iM2106;
        int i2;
        if (i > 0) {
            iM2106 = m2111();
            i2 = 1;
        } else {
            iM2106 = m2106();
            i2 = -1;
        }
        this.f1750.f1996 = true;
        m2105(iM2106, c0401);
        m2103(i2);
        androidx.recyclerview.widget.C0499 c0499 = this.f1750;
        c0499.f1994 = iM2106 + c0499.f1998;
        c0499.f1993 = java.lang.Math.abs(i);
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public final int m2093(int i) {
        int iM2157 = this.f1760[0].m2157(i);
        for (int i2 = 1; i2 < this.f1758; i2++) {
            int iM2158 = this.f1760[i2].m2157(i);
            if (iM2158 > iM2157) {
                iM2157 = iM2158;
            }
        }
        return iM2157;
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public final void m2094(android.view.View view) {
        for (int i = this.f1758 - 1; i >= 0; i--) {
            this.f1760[i].m2154(view);
        }
    }

    /* JADX INFO: renamed from: ᓶ, reason: contains not printable characters */
    public void m2095(androidx.recyclerview.widget.RecyclerView.C0401 c0401, androidx.recyclerview.widget.StaggeredGridLayoutManager.C0435 c0435) {
        if (m2099(c0401, c0435) || m2107(c0401, c0435)) {
            return;
        }
        c0435.m2137();
        c0435.f1777 = 0;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public final int m2096(int i) {
        int childCount = getChildCount();
        for (int i2 = 0; i2 < childCount; i2++) {
            int position = getPosition(getChildAt(i2));
            if (position >= 0 && position < i) {
                return position;
            }
        }
        return 0;
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public final void m2097(android.view.View view, androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436 c0436, boolean z) {
        if (c0436.f1782) {
            if (this.f1761 == 1) {
                m2081(view, this.f1763, androidx.recyclerview.widget.RecyclerView.AbstractC0395.getChildMeasureSpec(getHeight(), getHeightMode(), getPaddingTop() + getPaddingBottom(), ((android.view.ViewGroup.MarginLayoutParams) c0436).height, true), z);
                return;
            } else {
                m2081(view, androidx.recyclerview.widget.RecyclerView.AbstractC0395.getChildMeasureSpec(getWidth(), getWidthMode(), getPaddingLeft() + getPaddingRight(), ((android.view.ViewGroup.MarginLayoutParams) c0436).width, true), this.f1763, z);
                return;
            }
        }
        if (this.f1761 == 1) {
            m2081(view, androidx.recyclerview.widget.RecyclerView.AbstractC0395.getChildMeasureSpec(this.f1765, getWidthMode(), 0, ((android.view.ViewGroup.MarginLayoutParams) c0436).width, false), androidx.recyclerview.widget.RecyclerView.AbstractC0395.getChildMeasureSpec(getHeight(), getHeightMode(), getPaddingTop() + getPaddingBottom(), ((android.view.ViewGroup.MarginLayoutParams) c0436).height, true), z);
        } else {
            m2081(view, androidx.recyclerview.widget.RecyclerView.AbstractC0395.getChildMeasureSpec(getWidth(), getWidthMode(), getPaddingLeft() + getPaddingRight(), ((android.view.ViewGroup.MarginLayoutParams) c0436).width, true), androidx.recyclerview.widget.RecyclerView.AbstractC0395.getChildMeasureSpec(this.f1765, getHeightMode(), 0, ((android.view.ViewGroup.MarginLayoutParams) c0436).height, false), z);
        }
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final boolean m2098(androidx.recyclerview.widget.StaggeredGridLayoutManager.C0437 c0437) {
        boolean z;
        if (!this.f1771) {
            if (c0437.m2143() > this.f1768.mo2231()) {
                z = c0437.m2145(c0437.f1786.get(0)).f1782;
                return !z;
            }
            return false;
        }
        if (c0437.m2155() < this.f1768.mo2221()) {
            java.util.ArrayList<android.view.View> arrayList = c0437.f1786;
            z = c0437.m2145(arrayList.get(arrayList.size() - 1)).f1782;
            return !z;
        }
        return false;
    }

    /* JADX INFO: renamed from: ឡ, reason: contains not printable characters */
    public boolean m2099(androidx.recyclerview.widget.RecyclerView.C0401 c0401, androidx.recyclerview.widget.StaggeredGridLayoutManager.C0435 c0435) {
        int i;
        if (!c0401.m1876() && (i = this.f1769) != -1) {
            if (i >= 0 && i < c0401.m1870()) {
                androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442 c0442 = this.f1753;
                if (c0442 == null || c0442.f1798 == -1 || c0442.f1803 < 1) {
                    android.view.View viewFindViewByPosition = findViewByPosition(this.f1769);
                    if (viewFindViewByPosition != null) {
                        c0435.f1777 = this.f1771 ? m2111() : m2106();
                        if (this.f1772 != Integer.MIN_VALUE) {
                            if (c0435.f1775) {
                                c0435.f1774 = (this.f1768.mo2221() - this.f1772) - this.f1768.mo2227(viewFindViewByPosition);
                            } else {
                                c0435.f1774 = (this.f1768.mo2231() + this.f1772) - this.f1768.mo2225(viewFindViewByPosition);
                            }
                            return true;
                        }
                        if (this.f1768.mo2232(viewFindViewByPosition) > this.f1768.mo2222()) {
                            c0435.f1774 = c0435.f1775 ? this.f1768.mo2221() : this.f1768.mo2231();
                            return true;
                        }
                        int iMo2225 = this.f1768.mo2225(viewFindViewByPosition) - this.f1768.mo2231();
                        if (iMo2225 < 0) {
                            c0435.f1774 = -iMo2225;
                            return true;
                        }
                        int iMo2221 = this.f1768.mo2221() - this.f1768.mo2227(viewFindViewByPosition);
                        if (iMo2221 < 0) {
                            c0435.f1774 = iMo2221;
                            return true;
                        }
                        c0435.f1774 = Integer.MIN_VALUE;
                    } else {
                        int i2 = this.f1769;
                        c0435.f1777 = i2;
                        int i3 = this.f1772;
                        if (i3 == Integer.MIN_VALUE) {
                            c0435.f1775 = m2120(i2) == 1;
                            c0435.m2137();
                        } else {
                            c0435.m2135(i3);
                        }
                        c0435.f1779 = true;
                    }
                } else {
                    c0435.f1774 = Integer.MIN_VALUE;
                    c0435.f1777 = this.f1769;
                }
                return true;
            }
            this.f1769 = -1;
            this.f1772 = Integer.MIN_VALUE;
        }
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v1, types: [androidx.recyclerview.widget.RecyclerView$ܓ, androidx.recyclerview.widget.StaggeredGridLayoutManager] */
    /* JADX WARN: Type inference failed for: r0v2, types: [androidx.recyclerview.widget.StaggeredGridLayoutManager] */
    /* JADX WARN: Type inference failed for: r0v3 */
    /* JADX WARN: Type inference failed for: r0v4 */
    /* JADX WARN: Type inference failed for: r0v5 */
    /* JADX WARN: Type inference failed for: r0v6 */
    /* JADX WARN: Type inference failed for: r5v0 */
    /* JADX WARN: Type inference failed for: r5v1 */
    /* JADX WARN: Type inference failed for: r5v6 */
    /* JADX WARN: Type inference failed for: r8v0 */
    /* JADX WARN: Type inference failed for: r8v1, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r8v5 */
    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public final int m2100(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.C0499 c0499, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        int i;
        int iM2093;
        androidx.recyclerview.widget.StaggeredGridLayoutManager.C0437 c0437M2126;
        int iM2133;
        int iMo2232;
        int iMo2231;
        int iMo2233;
        ?? r0;
        androidx.recyclerview.widget.StaggeredGridLayoutManager staggeredGridLayoutManager = this;
        ?? r8 = 0;
        staggeredGridLayoutManager.f1767.set(0, staggeredGridLayoutManager.f1758, true);
        if (staggeredGridLayoutManager.f1750.f1992) {
            i = c0499.f1999 == 1 ? Integer.MAX_VALUE : Integer.MIN_VALUE;
        } else {
            i = c0499.f1999 == 1 ? c0499.f1997 + c0499.f1993 : c0499.f1995 - c0499.f1993;
        }
        int i2 = i;
        staggeredGridLayoutManager.m2115(c0499.f1999, i2);
        int iMo2221 = staggeredGridLayoutManager.f1771 ? staggeredGridLayoutManager.f1768.mo2221() : staggeredGridLayoutManager.f1768.mo2231();
        boolean z = false;
        ?? r1 = staggeredGridLayoutManager;
        while (c0499.m2443(c0401) && (r1.f1750.f1992 || !r1.f1767.isEmpty())) {
            android.view.View viewM2442 = c0499.m2442(c0411);
            androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436 c0436 = (androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436) viewM2442.getLayoutParams();
            int iM2035 = c0436.m2035();
            int iM2170 = r1.f1757.m2170(iM2035);
            ?? r5 = iM2170 == -1 ? 1 : r8;
            if (r5 != 0) {
                c0437M2126 = c0436.f1782 ? r1.f1760[r8] : r1.m2126(c0499);
                r1.f1757.m2165(iM2035, c0437M2126);
            } else {
                c0437M2126 = r1.f1760[iM2170];
            }
            androidx.recyclerview.widget.StaggeredGridLayoutManager.C0437 c0437 = c0437M2126;
            c0436.f1781 = c0437;
            if (c0499.f1999 == 1) {
                r1.addView(viewM2442);
            } else {
                r1.addView(viewM2442, r8);
            }
            r1.m2097(viewM2442, c0436, r8);
            if (c0499.f1999 == 1) {
                iMo2232 = c0436.f1782 ? r1.m2093(iMo2221) : c0437.m2157(iMo2221);
                iM2133 = r1.f1768.mo2232(viewM2442) + iMo2232;
                if (r5 != 0 && c0436.f1782) {
                    androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440 c0440M2122 = r1.m2122(iMo2232);
                    c0440M2122.f1793 = -1;
                    c0440M2122.f1792 = iM2035;
                    r1.f1757.m2169(c0440M2122);
                }
            } else {
                iM2133 = c0436.f1782 ? r1.m2133(iMo2221) : c0437.m2141(iMo2221);
                iMo2232 = iM2133 - r1.f1768.mo2232(viewM2442);
                if (r5 != 0 && c0436.f1782) {
                    androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440 c0440M2127 = r1.m2127(iM2133);
                    c0440M2127.f1793 = 1;
                    c0440M2127.f1792 = iM2035;
                    r1.f1757.m2169(c0440M2127);
                }
            }
            if (c0436.f1782 && c0499.f1998 == -1) {
                if (r5 != 0) {
                    r1.f1759 = true;
                } else {
                    if (!(c0499.f1999 == 1 ? r1.m2124() : r1.m2134())) {
                        androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440 c0440M2168 = r1.f1757.m2168(iM2035);
                        if (c0440M2168 != null) {
                            c0440M2168.f1795 = true;
                        }
                        r1.f1759 = true;
                    }
                }
            }
            r1.m2110(viewM2442, c0436, c0499);
            if (r1.m2123() && r1.f1761 == 1) {
                iMo2233 = c0436.f1782 ? r1.f1773.mo2221() : r1.f1773.mo2221() - (((r1.f1758 - 1) - c0437.f1788) * r1.f1765);
                iMo2231 = iMo2233 - r1.f1773.mo2232(viewM2442);
            } else {
                iMo2231 = c0436.f1782 ? r1.f1773.mo2231() : (c0437.f1788 * r1.f1765) + r1.f1773.mo2231();
                iMo2233 = r1.f1773.mo2232(viewM2442) + iMo2231;
            }
            int i3 = iMo2233;
            int i4 = iMo2231;
            if (r1.f1761 == 1) {
                r1.layoutDecoratedWithMargins(viewM2442, i4, iMo2232, i3, iM2133);
                r0 = this;
            } else {
                r1.layoutDecoratedWithMargins(viewM2442, iMo2232, i4, iM2133, i3);
                r0 = r1;
            }
            if (c0436.f1782) {
                r0.m2115(r0.f1750.f1999, i2);
            } else {
                r0.m2112(c0437, r0.f1750.f1999, i2);
            }
            r0.m2116(c0411, r0.f1750);
            if (r0.f1750.f1991 && viewM2442.hasFocusable()) {
                if (c0436.f1782) {
                    r0.f1767.clear();
                } else {
                    r0.f1767.set(c0437.f1788, false);
                }
            }
            z = true;
            r8 = 0;
            r1 = r0;
        }
        if (!z) {
            r1.m2116(c0411, r1.f1750);
        }
        if (r1.f1750.f1999 == -1) {
            iM2093 = r1.f1768.mo2231() - r1.m2133(r1.f1768.mo2231());
        } else {
            iM2093 = r1.m2093(r1.f1768.mo2221()) - r1.f1768.mo2221();
        }
        if (iM2093 > 0) {
            return java.lang.Math.min(c0499.f1993, iM2093);
        }
        return 0;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final void m2101(android.view.View view) {
        for (int i = this.f1758 - 1; i >= 0; i--) {
            this.f1760[i].m2150(view);
        }
    }

    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public void m2102(int i) {
        assertNotInLayoutOrScroll(null);
        if (i != this.f1758) {
            m2128();
            this.f1758 = i;
            this.f1767 = new java.util.BitSet(this.f1758);
            this.f1760 = new androidx.recyclerview.widget.StaggeredGridLayoutManager.C0437[this.f1758];
            for (int i2 = 0; i2 < this.f1758; i2++) {
                this.f1760[i2] = new androidx.recyclerview.widget.StaggeredGridLayoutManager.C0437(i2);
            }
            requestLayout();
        }
    }

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public final void m2103(int i) {
        androidx.recyclerview.widget.C0499 c0499 = this.f1750;
        c0499.f1999 = i;
        c0499.f1998 = this.f1771 != (i == -1) ? -1 : 1;
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public final boolean m2104(int i) {
        if (this.f1761 == 0) {
            return (i == -1) != this.f1771;
        }
        return ((i == -1) == this.f1771) == m2123();
    }

    /* JADX INFO: renamed from: Ḙ, reason: contains not printable characters */
    public final void m2105(int i, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        int iMo2222;
        int iMo2223;
        int iM1871;
        androidx.recyclerview.widget.C0499 c0499 = this.f1750;
        boolean z = false;
        c0499.f1993 = 0;
        c0499.f1994 = i;
        if (!isSmoothScrolling() || (iM1871 = c0401.m1871()) == -1) {
            iMo2222 = 0;
            iMo2223 = 0;
        } else {
            if (this.f1771 == (iM1871 < i)) {
                iMo2222 = this.f1768.mo2222();
                iMo2223 = 0;
            } else {
                iMo2223 = this.f1768.mo2222();
                iMo2222 = 0;
            }
        }
        if (getClipToPadding()) {
            this.f1750.f1995 = this.f1768.mo2231() - iMo2223;
            this.f1750.f1997 = this.f1768.mo2221() + iMo2222;
        } else {
            this.f1750.f1997 = this.f1768.mo2217() + iMo2222;
            this.f1750.f1995 = -iMo2223;
        }
        androidx.recyclerview.widget.C0499 c04910 = this.f1750;
        c04910.f1991 = false;
        c04910.f1996 = true;
        if (this.f1768.mo2226() == 0 && this.f1768.mo2217() == 0) {
            z = true;
        }
        c04910.f1992 = z;
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public int m2106() {
        if (getChildCount() == 0) {
            return 0;
        }
        return getPosition(getChildAt(0));
    }

    /* JADX INFO: renamed from: Ὗ, reason: contains not printable characters */
    public final boolean m2107(androidx.recyclerview.widget.RecyclerView.C0401 c0401, androidx.recyclerview.widget.StaggeredGridLayoutManager.C0435 c0435) {
        c0435.f1777 = this.f1752 ? m2113(c0401.m1870()) : m2096(c0401.m1870());
        c0435.f1774 = Integer.MIN_VALUE;
        return true;
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public final void m2108(androidx.recyclerview.widget.RecyclerView.C0411 c0411, int i) {
        for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
            android.view.View childAt = getChildAt(childCount);
            if (this.f1768.mo2225(childAt) < i || this.f1768.mo2229(childAt) < i) {
                return;
            }
            androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436 c0436 = (androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436) childAt.getLayoutParams();
            if (c0436.f1782) {
                for (int i2 = 0; i2 < this.f1758; i2++) {
                    if (this.f1760[i2].f1786.size() == 1) {
                        return;
                    }
                }
                for (int i3 = 0; i3 < this.f1758; i3++) {
                    this.f1760[i3].m2151();
                }
            } else if (c0436.f1781.f1786.size() == 1) {
                return;
            } else {
                c0436.f1781.m2151();
            }
            removeAndRecycleView(childAt, c0411);
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final void m2109(androidx.recyclerview.widget.StaggeredGridLayoutManager.C0435 c0435) {
        androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442 c0442 = this.f1753;
        int i = c0442.f1803;
        if (i > 0) {
            if (i == this.f1758) {
                for (int i2 = 0; i2 < this.f1758; i2++) {
                    this.f1760[i2].m2161();
                    androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442 c0443 = this.f1753;
                    int iMo2221 = c0443.f1805[i2];
                    if (iMo2221 != Integer.MIN_VALUE) {
                        iMo2221 += c0443.f1804 ? this.f1768.mo2221() : this.f1768.mo2231();
                    }
                    this.f1760[i2].m2147(iMo2221);
                }
            } else {
                c0442.m2180();
                androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442 c0444 = this.f1753;
                c0444.f1798 = c0444.f1799;
            }
        }
        androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442 c0445 = this.f1753;
        this.f1770 = c0445.f1802;
        m2086(c0445.f1797);
        m2080();
        androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442 c0446 = this.f1753;
        int i3 = c0446.f1798;
        if (i3 != -1) {
            this.f1769 = i3;
            c0435.f1775 = c0446.f1804;
        } else {
            c0435.f1775 = this.f1771;
        }
        if (c0446.f1800 > 1) {
            androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439 c0439 = this.f1757;
            c0439.f1791 = c0446.f1801;
            c0439.f1790 = c0446.f1796;
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final void m2110(android.view.View view, androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436 c0436, androidx.recyclerview.widget.C0499 c0499) {
        if (c0499.f1999 == 1) {
            if (c0436.f1782) {
                m2101(view);
                return;
            } else {
                c0436.f1781.m2150(view);
                return;
            }
        }
        if (c0436.f1782) {
            m2094(view);
        } else {
            c0436.f1781.m2154(view);
        }
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public int m2111() {
        int childCount = getChildCount();
        if (childCount == 0) {
            return 0;
        }
        return getPosition(getChildAt(childCount - 1));
    }

    /* JADX INFO: renamed from: ⲻ, reason: contains not printable characters */
    public final void m2112(androidx.recyclerview.widget.StaggeredGridLayoutManager.C0437 c0437, int i, int i2) {
        int iM2159 = c0437.m2159();
        if (i == -1) {
            if (c0437.m2143() + iM2159 <= i2) {
                this.f1767.set(c0437.f1788, false);
            }
        } else if (c0437.m2155() - iM2159 >= i2) {
            this.f1767.set(c0437.f1788, false);
        }
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public final int m2113(int i) {
        for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
            int position = getPosition(getChildAt(childCount));
            if (position >= 0 && position < i) {
                return position;
            }
        }
        return 0;
    }

    /* JADX WARN: Code duplicated, block: B:28:0x0063  */
    /* JADX WARN: Code duplicated, block: B:31:0x0072 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:33:0x0075  */
    /* JADX WARN: Code duplicated, block: B:36:0x0084 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:37:0x0086  */
    /* JADX WARN: Code duplicated, block: B:39:0x0097  */
    /* JADX WARN: Code duplicated, block: B:40:0x0099  */
    /* JADX WARN: Code duplicated, block: B:42:0x009c  */
    /* JADX WARN: Code duplicated, block: B:43:0x009e  */
    /* JADX WARN: Code duplicated, block: B:51:0x00a1 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:52:0x00a1 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:53:0x00a1 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:55:0x00a2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:56:0x00a2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:57:0x00a2 A[SYNTHETIC] */
    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public android.view.View m2114() {
        int i;
        android.view.View childAt;
        int iMo2225;
        int iMo2226;
        boolean z;
        boolean z2;
        int iMo2227;
        int iMo2228;
        int childCount = getChildCount();
        int i2 = childCount - 1;
        java.util.BitSet bitSet = new java.util.BitSet(this.f1758);
        bitSet.set(0, this.f1758, true);
        byte b = (this.f1761 == 1 && m2123()) ? (byte) 1 : (byte) -1;
        if (this.f1771) {
            childCount = -1;
        } else {
            i2 = 0;
        }
        int i3 = i2 < childCount ? 1 : -1;
        while (i2 != childCount) {
            android.view.View childAt2 = getChildAt(i2);
            androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436 c0436 = (androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436) childAt2.getLayoutParams();
            if (!bitSet.get(c0436.f1781.f1788)) {
                if (!c0436.f1782 && (i = i2 + i3) != childCount) {
                    childAt = getChildAt(i);
                    if (this.f1771) {
                        iMo2227 = this.f1768.mo2227(childAt2);
                        iMo2228 = this.f1768.mo2227(childAt);
                        if (iMo2227 >= iMo2228) {
                            if (iMo2227 == iMo2228) {
                                if (c0436.f1781.f1788 - ((androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436) childAt.getLayoutParams()).f1781.f1788 < 0) {
                                    z = true;
                                } else {
                                    z = false;
                                }
                                if (b < 0) {
                                    z2 = true;
                                } else {
                                    z2 = false;
                                }
                                if (z != z2) {
                                }
                            } else {
                                continue;
                            }
                        }
                    } else {
                        iMo2225 = this.f1768.mo2225(childAt2);
                        iMo2226 = this.f1768.mo2225(childAt);
                        if (iMo2225 <= iMo2226) {
                            if (iMo2225 == iMo2226) {
                                if (c0436.f1781.f1788 - ((androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436) childAt.getLayoutParams()).f1781.f1788 < 0) {
                                    z = true;
                                } else {
                                    z = false;
                                }
                                if (b < 0) {
                                    z2 = true;
                                } else {
                                    z2 = false;
                                }
                                if (z != z2) {
                                }
                            } else {
                                continue;
                            }
                        }
                    }
                }
                i2 += i3;
            } else if (!m2098(c0436.f1781)) {
                bitSet.clear(c0436.f1781.f1788);
                if (!c0436.f1782) {
                    childAt = getChildAt(i);
                    if (this.f1771) {
                        iMo2227 = this.f1768.mo2227(childAt2);
                        iMo2228 = this.f1768.mo2227(childAt);
                        if (iMo2227 >= iMo2228) {
                            if (iMo2227 == iMo2228) {
                                if (c0436.f1781.f1788 - ((androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436) childAt.getLayoutParams()).f1781.f1788 < 0) {
                                    z = true;
                                } else {
                                    z = false;
                                }
                                if (b < 0) {
                                    z2 = true;
                                } else {
                                    z2 = false;
                                }
                                if (z != z2) {
                                }
                            } else {
                                continue;
                            }
                        }
                    } else {
                        iMo2225 = this.f1768.mo2225(childAt2);
                        iMo2226 = this.f1768.mo2225(childAt);
                        if (iMo2225 <= iMo2226) {
                            if (iMo2225 == iMo2226) {
                                if (c0436.f1781.f1788 - ((androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436) childAt.getLayoutParams()).f1781.f1788 < 0) {
                                    z = true;
                                } else {
                                    z = false;
                                }
                                if (b < 0) {
                                    z2 = true;
                                } else {
                                    z2 = false;
                                }
                                if (z != z2) {
                                }
                            } else {
                                continue;
                            }
                        }
                    }
                }
                i2 += i3;
            }
            return childAt2;
        }
        return null;
    }

    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public final void m2115(int i, int i2) {
        for (int i3 = 0; i3 < this.f1758; i3++) {
            if (!this.f1760[i3].f1786.isEmpty()) {
                m2112(this.f1760[i3], i, i2);
            }
        }
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public final void m2116(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.C0499 c0499) {
        int iMin;
        if (!c0499.f1996 || c0499.f1992) {
            return;
        }
        if (c0499.f1993 == 0) {
            if (c0499.f1999 == -1) {
                m2108(c0411, c0499.f1997);
                return;
            } else {
                m2088(c0411, c0499.f1995);
                return;
            }
        }
        if (c0499.f1999 == -1) {
            int i = c0499.f1995;
            int iM2085 = i - m2085(i);
            m2108(c0411, iM2085 < 0 ? c0499.f1997 : c0499.f1997 - java.lang.Math.min(iM2085, c0499.f1993));
        } else {
            int iM2083 = m2083(c0499.f1997) - c0499.f1997;
            if (iM2083 < 0) {
                iMin = c0499.f1995;
            } else {
                iMin = java.lang.Math.min(iM2083, c0499.f1993) + c0499.f1995;
            }
            m2088(c0411, iMin);
        }
    }

    /* JADX INFO: renamed from: 㜿, reason: contains not printable characters */
    public void m2117(int i) {
        this.f1765 = i / this.f1758;
        this.f1763 = android.view.View.MeasureSpec.makeMeasureSpec(i, this.f1773.mo2226());
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public final void m2118(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401, boolean z) {
        int iMo2221;
        int iM2093 = m2093(Integer.MIN_VALUE);
        if (iM2093 != Integer.MIN_VALUE && (iMo2221 = this.f1768.mo2221() - iM2093) > 0) {
            int i = iMo2221 - (-m2129(-iMo2221, c0411, c0401));
            if (!z || i <= 0) {
                return;
            }
            this.f1768.mo2219(i);
        }
    }

    /* JADX WARN: Code duplicated, block: B:86:0x0155  */
    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public final void m2119(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401, boolean z) {
        boolean z2;
        androidx.recyclerview.widget.StaggeredGridLayoutManager.C0442 c0442;
        androidx.recyclerview.widget.StaggeredGridLayoutManager.C0435 c0435 = this.f1766;
        if (!(this.f1753 == null && this.f1769 == -1) && c0401.m1870() == 0) {
            removeAndRecycleAllViews(c0411);
            c0435.m2136();
            return;
        }
        boolean z3 = (c0435.f1780 && this.f1769 == -1 && this.f1753 == null) ? false : true;
        if (z3) {
            c0435.m2136();
            if (this.f1753 != null) {
                m2109(c0435);
            } else {
                m2080();
                c0435.f1775 = this.f1771;
            }
            m2095(c0401, c0435);
            c0435.f1780 = true;
        }
        if (this.f1753 == null && this.f1769 == -1 && (c0435.f1775 != this.f1752 || m2123() != this.f1770)) {
            this.f1757.m2166();
            c0435.f1779 = true;
        }
        if (getChildCount() > 0 && ((c0442 = this.f1753) == null || c0442.f1803 < 1)) {
            if (c0435.f1779) {
                for (int i = 0; i < this.f1758; i++) {
                    this.f1760[i].m2161();
                    int i2 = c0435.f1774;
                    if (i2 != Integer.MIN_VALUE) {
                        this.f1760[i].m2147(i2);
                    }
                }
            } else if (z3 || this.f1766.f1776 == null) {
                for (int i3 = 0; i3 < this.f1758; i3++) {
                    this.f1760[i3].m2146(this.f1771, c0435.f1774);
                }
                this.f1766.m2138(this.f1760);
            } else {
                for (int i4 = 0; i4 < this.f1758; i4++) {
                    androidx.recyclerview.widget.StaggeredGridLayoutManager.C0437 c0437 = this.f1760[i4];
                    c0437.m2161();
                    c0437.m2147(this.f1766.f1776[i4]);
                }
            }
        }
        detachAndScrapAttachedViews(c0411);
        this.f1750.f1996 = false;
        this.f1759 = false;
        m2117(this.f1773.mo2222());
        m2105(c0435.f1777, c0401);
        if (c0435.f1775) {
            m2103(-1);
            m2100(c0411, this.f1750, c0401);
            m2103(1);
            androidx.recyclerview.widget.C0499 c0499 = this.f1750;
            c0499.f1994 = c0435.f1777 + c0499.f1998;
            m2100(c0411, c0499, c0401);
        } else {
            m2103(1);
            m2100(c0411, this.f1750, c0401);
            m2103(-1);
            androidx.recyclerview.widget.C0499 c04910 = this.f1750;
            c04910.f1994 = c0435.f1777 + c04910.f1998;
            m2100(c0411, c04910, c0401);
        }
        m2132();
        if (getChildCount() > 0) {
            if (this.f1771) {
                m2118(c0411, c0401, true);
                m2121(c0411, c0401, false);
            } else {
                m2121(c0411, c0401, true);
                m2118(c0411, c0401, false);
            }
        }
        if (z && !c0401.m1876() && this.f1755 != 0 && getChildCount() > 0 && (this.f1759 || m2114() != null)) {
            removeCallbacks(this.f1751);
            z2 = m2084();
        }
        if (c0401.m1876()) {
            this.f1766.m2136();
        }
        this.f1752 = c0435.f1775;
        this.f1770 = m2123();
        if (z2) {
            this.f1766.m2136();
            m2119(c0411, c0401, false);
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final int m2120(int i) {
        if (getChildCount() == 0) {
            return this.f1771 ? 1 : -1;
        }
        return (i < m2106()) != this.f1771 ? -1 : 1;
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public final void m2121(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401, boolean z) {
        int iMo2231;
        int iM2133 = m2133(Integer.MAX_VALUE);
        if (iM2133 != Integer.MAX_VALUE && (iMo2231 = iM2133 - this.f1768.mo2231()) > 0) {
            int iM2129 = iMo2231 - m2129(iMo2231, c0411, c0401);
            if (!z || iM2129 <= 0) {
                return;
            }
            this.f1768.mo2219(-iM2129);
        }
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440 m2122(int i) {
        androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440 c0440 = new androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440();
        c0440.f1794 = new int[this.f1758];
        for (int i2 = 0; i2 < this.f1758; i2++) {
            c0440.f1794[i2] = i - this.f1760[i2].m2157(i);
        }
        return c0440;
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public boolean m2123() {
        return getLayoutDirection() == 1;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean m2124() {
        int iM2157 = this.f1760[0].m2157(Integer.MIN_VALUE);
        for (int i = 1; i < this.f1758; i++) {
            if (this.f1760[i].m2157(Integer.MIN_VALUE) != iM2157) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public void m2125(int i) {
        if (i != 0 && i != 1) {
            throw new java.lang.IllegalArgumentException("invalid orientation.");
        }
        assertNotInLayoutOrScroll(null);
        if (i == this.f1761) {
            return;
        }
        this.f1761 = i;
        androidx.recyclerview.widget.AbstractC0452 abstractC0452 = this.f1768;
        this.f1768 = this.f1773;
        this.f1773 = abstractC0452;
        requestLayout();
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public final androidx.recyclerview.widget.StaggeredGridLayoutManager.C0437 m2126(androidx.recyclerview.widget.C0499 c0499) {
        int i;
        int i2;
        int i3;
        if (m2104(c0499.f1999)) {
            i2 = this.f1758 - 1;
            i = -1;
            i3 = -1;
        } else {
            i = this.f1758;
            i2 = 0;
            i3 = 1;
        }
        androidx.recyclerview.widget.StaggeredGridLayoutManager.C0437 c0437 = null;
        if (c0499.f1999 == 1) {
            int iMo2231 = this.f1768.mo2231();
            int i4 = Integer.MAX_VALUE;
            while (i2 != i) {
                androidx.recyclerview.widget.StaggeredGridLayoutManager.C0437 c0438 = this.f1760[i2];
                int iM2157 = c0438.m2157(iMo2231);
                if (iM2157 < i4) {
                    c0437 = c0438;
                    i4 = iM2157;
                }
                i2 += i3;
            }
            return c0437;
        }
        int iMo2221 = this.f1768.mo2221();
        int i5 = Integer.MIN_VALUE;
        while (i2 != i) {
            androidx.recyclerview.widget.StaggeredGridLayoutManager.C0437 c0439 = this.f1760[i2];
            int iM2141 = c0439.m2141(iMo2221);
            if (iM2141 > i5) {
                c0437 = c0439;
                i5 = iM2141;
            }
            i2 += i3;
        }
        return c0437;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440 m2127(int i) {
        androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440 c0440 = new androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440();
        c0440.f1794 = new int[this.f1758];
        for (int i2 = 0; i2 < this.f1758; i2++) {
            c0440.f1794[i2] = this.f1760[i2].m2141(i) - i;
        }
        return c0440;
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public void m2128() {
        this.f1757.m2166();
        requestLayout();
    }

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public int m2129(int i, androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (getChildCount() == 0 || i == 0) {
            return 0;
        }
        m2092(i, c0401);
        int iM2100 = m2100(c0411, this.f1750, c0401);
        if (this.f1750.f1993 >= iM2100) {
            i = i < 0 ? -iM2100 : iM2100;
        }
        this.f1768.mo2219(-i);
        this.f1752 = this.f1771;
        androidx.recyclerview.widget.C0499 c0499 = this.f1750;
        c0499.f1993 = 0;
        m2116(c0411, c0499);
        return i;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public android.view.View m2130(boolean z) {
        int iMo2231 = this.f1768.mo2231();
        int iMo2221 = this.f1768.mo2221();
        int childCount = getChildCount();
        android.view.View view = null;
        for (int i = 0; i < childCount; i++) {
            android.view.View childAt = getChildAt(i);
            int iMo2225 = this.f1768.mo2225(childAt);
            if (this.f1768.mo2227(childAt) > iMo2231 && iMo2225 < iMo2221) {
                if (iMo2225 >= iMo2231 || !z) {
                    return childAt;
                }
                if (view == null) {
                    view = childAt;
                }
            }
        }
        return view;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final void m2131() {
        this.f1768 = androidx.recyclerview.widget.AbstractC0452.m2214(this, this.f1761);
        this.f1773 = androidx.recyclerview.widget.AbstractC0452.m2214(this, 1 - this.f1761);
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public final void m2132() {
        if (this.f1773.mo2226() == 1073741824) {
            return;
        }
        int childCount = getChildCount();
        float fMax = 0.0f;
        for (int i = 0; i < childCount; i++) {
            android.view.View childAt = getChildAt(i);
            float fMo2232 = this.f1773.mo2232(childAt);
            if (fMo2232 >= fMax) {
                if (((androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436) childAt.getLayoutParams()).m2139()) {
                    fMo2232 = (fMo2232 * 1.0f) / this.f1758;
                }
                fMax = java.lang.Math.max(fMax, fMo2232);
            }
        }
        int i2 = this.f1765;
        int iRound = java.lang.Math.round(fMax * this.f1758);
        if (this.f1773.mo2226() == Integer.MIN_VALUE) {
            iRound = java.lang.Math.min(iRound, this.f1773.mo2222());
        }
        m2117(iRound);
        if (this.f1765 == i2) {
            return;
        }
        for (int i3 = 0; i3 < childCount; i3++) {
            android.view.View childAt2 = getChildAt(i3);
            androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436 c0436 = (androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436) childAt2.getLayoutParams();
            if (!c0436.f1782) {
                if (m2123() && this.f1761 == 1) {
                    int i4 = this.f1758;
                    int i5 = c0436.f1781.f1788;
                    childAt2.offsetLeftAndRight(((-((i4 - 1) - i5)) * this.f1765) - ((-((i4 - 1) - i5)) * i2));
                } else {
                    int i6 = c0436.f1781.f1788;
                    int i7 = this.f1765 * i6;
                    int i8 = i6 * i2;
                    if (this.f1761 == 1) {
                        childAt2.offsetLeftAndRight(i7 - i8);
                    } else {
                        childAt2.offsetTopAndBottom(i7 - i8);
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public final int m2133(int i) {
        int iM2141 = this.f1760[0].m2141(i);
        for (int i2 = 1; i2 < this.f1758; i2++) {
            int iM2142 = this.f1760[i2].m2141(i);
            if (iM2142 < iM2141) {
                iM2141 = iM2142;
            }
        }
        return iM2141;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean m2134() {
        int iM2141 = this.f1760[0].m2141(Integer.MIN_VALUE);
        for (int i = 1; i < this.f1758; i++) {
            if (this.f1760[i].m2141(Integer.MIN_VALUE) != iM2141) {
                return false;
            }
        }
        return true;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public androidx.recyclerview.widget.RecyclerView.C0426 generateLayoutParams(android.view.ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof android.view.ViewGroup.MarginLayoutParams ? new androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436((android.view.ViewGroup.MarginLayoutParams) layoutParams) : new androidx.recyclerview.widget.StaggeredGridLayoutManager.C0436(layoutParams);
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.StaggeredGridLayoutManager$㷘, reason: contains not printable characters */
    public static class C0439 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public java.util.List<androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440> f1790;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int[] f1791;

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public int m2162(int i) {
            int[] iArr = this.f1791;
            if (iArr == null || i >= iArr.length) {
                return -1;
            }
            int iM2164 = m2164(i);
            if (iM2164 == -1) {
                int[] iArr2 = this.f1791;
                java.util.Arrays.fill(iArr2, i, iArr2.length, -1);
                return this.f1791.length;
            }
            int iMin = java.lang.Math.min(iM2164 + 1, this.f1791.length);
            java.util.Arrays.fill(this.f1791, i, iMin, -1);
            return iMin;
        }

        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public int m2163(int i) {
            int length = this.f1791.length;
            while (length <= i) {
                length *= 2;
            }
            return length;
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public final int m2164(int i) {
            if (this.f1790 == null) {
                return -1;
            }
            androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440 c0440M2168 = m2168(i);
            if (c0440M2168 != null) {
                this.f1790.remove(c0440M2168);
            }
            int size = this.f1790.size();
            int i2 = 0;
            while (true) {
                if (i2 >= size) {
                    i2 = -1;
                    break;
                }
                if (this.f1790.get(i2).f1792 >= i) {
                    break;
                }
                i2++;
            }
            if (i2 == -1) {
                return -1;
            }
            androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440 c0440 = this.f1790.get(i2);
            this.f1790.remove(i2);
            return c0440.f1792;
        }

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public void m2165(int i, androidx.recyclerview.widget.StaggeredGridLayoutManager.C0437 c0437) {
            m2167(i);
            this.f1791[i] = c0437.f1788;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void m2166() {
            int[] iArr = this.f1791;
            if (iArr != null) {
                java.util.Arrays.fill(iArr, -1);
            }
            this.f1790 = null;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void m2167(int i) {
            int[] iArr = this.f1791;
            if (iArr == null) {
                int[] iArr2 = new int[java.lang.Math.max(i, 10) + 1];
                this.f1791 = iArr2;
                java.util.Arrays.fill(iArr2, -1);
            } else if (i >= iArr.length) {
                int[] iArr3 = new int[m2163(i)];
                this.f1791 = iArr3;
                java.lang.System.arraycopy(iArr, 0, iArr3, 0, iArr.length);
                int[] iArr4 = this.f1791;
                java.util.Arrays.fill(iArr4, iArr.length, iArr4.length, -1);
            }
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440 m2168(int i) {
            java.util.List<androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440> list = this.f1790;
            if (list == null) {
                return null;
            }
            for (int size = list.size() - 1; size >= 0; size--) {
                androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440 c0440 = this.f1790.get(size);
                if (c0440.f1792 == i) {
                    return c0440;
                }
            }
            return null;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m2169(androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440 c0440) {
            if (this.f1790 == null) {
                this.f1790 = new java.util.ArrayList();
            }
            int size = this.f1790.size();
            for (int i = 0; i < size; i++) {
                androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440 c0441 = this.f1790.get(i);
                if (c0441.f1792 == c0440.f1792) {
                    this.f1790.remove(i);
                }
                if (c0441.f1792 >= c0440.f1792) {
                    this.f1790.add(i, c0440);
                    return;
                }
            }
            this.f1790.add(c0440);
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public int m2170(int i) {
            int[] iArr = this.f1791;
            if (iArr == null || i >= iArr.length) {
                return -1;
            }
            return iArr[i];
        }

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public void m2171(int i, int i2) {
            int[] iArr = this.f1791;
            if (iArr == null || i >= iArr.length) {
                return;
            }
            int i3 = i + i2;
            m2167(i3);
            int[] iArr2 = this.f1791;
            java.lang.System.arraycopy(iArr2, i3, iArr2, i, (iArr2.length - i) - i2);
            int[] iArr3 = this.f1791;
            java.util.Arrays.fill(iArr3, iArr3.length - i2, iArr3.length, -1);
            m2175(i, i2);
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int m2172(int i) {
            java.util.List<androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440> list = this.f1790;
            if (list != null) {
                for (int size = list.size() - 1; size >= 0; size--) {
                    if (this.f1790.get(size).f1792 >= i) {
                        this.f1790.remove(size);
                    }
                }
            }
            return m2162(i);
        }

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public final void m2173(int i, int i2) {
            java.util.List<androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440> list = this.f1790;
            if (list == null) {
                return;
            }
            for (int size = list.size() - 1; size >= 0; size--) {
                androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440 c0440 = this.f1790.get(size);
                int i3 = c0440.f1792;
                if (i3 >= i) {
                    c0440.f1792 = i3 + i2;
                }
            }
        }

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public void m2174(int i, int i2) {
            int[] iArr = this.f1791;
            if (iArr == null || i >= iArr.length) {
                return;
            }
            int i3 = i + i2;
            m2167(i3);
            int[] iArr2 = this.f1791;
            java.lang.System.arraycopy(iArr2, i, iArr2, i3, (iArr2.length - i) - i2);
            java.util.Arrays.fill(this.f1791, i, i3, -1);
            m2173(i, i2);
        }

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public final void m2175(int i, int i2) {
            java.util.List<androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440> list = this.f1790;
            if (list == null) {
                return;
            }
            int i3 = i + i2;
            for (int size = list.size() - 1; size >= 0; size--) {
                androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440 c0440 = this.f1790.get(size);
                int i4 = c0440.f1792;
                if (i4 >= i) {
                    if (i4 < i3) {
                        this.f1790.remove(size);
                    } else {
                        c0440.f1792 = i4 - i2;
                    }
                }
            }
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440 m2176(int i, int i2, int i3, boolean z) {
            java.util.List<androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440> list = this.f1790;
            if (list == null) {
                return null;
            }
            int size = list.size();
            for (int i4 = 0; i4 < size; i4++) {
                androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440 c0440 = this.f1790.get(i4);
                int i5 = c0440.f1792;
                if (i5 >= i2) {
                    return null;
                }
                if (i5 >= i && (i3 == 0 || c0440.f1793 == i3 || (z && c0440.f1795))) {
                    return c0440;
                }
            }
            return null;
        }

        /* JADX INFO: renamed from: androidx.recyclerview.widget.StaggeredGridLayoutManager$㷘$Ⲩ, reason: contains not printable characters */
        @android.annotation.SuppressLint({"BanParcelableUsage"})
        public static class C0440 implements android.os.Parcelable {
            public static final android.os.Parcelable.Creator<androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440> CREATOR = new androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440.C0441();

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public int f1792;

            /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
            public int f1793;

            /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
            public int[] f1794;

            /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
            public boolean f1795;

            /* JADX INFO: renamed from: androidx.recyclerview.widget.StaggeredGridLayoutManager$㷘$Ⲩ$Ⲩ, reason: contains not printable characters */
            public class C0441 implements android.os.Parcelable.Creator<androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440> {
                @Override // android.os.Parcelable.Creator
                /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
                public androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440[] newArray(int i) {
                    return new androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440[i];
                }

                @Override // android.os.Parcelable.Creator
                /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
                public androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440 createFromParcel(android.os.Parcel parcel) {
                    return new androidx.recyclerview.widget.StaggeredGridLayoutManager.C0439.C0440(parcel);
                }
            }

            public C0440(android.os.Parcel parcel) {
                this.f1792 = parcel.readInt();
                this.f1793 = parcel.readInt();
                this.f1795 = parcel.readInt() == 1;
                int i = parcel.readInt();
                if (i > 0) {
                    int[] iArr = new int[i];
                    this.f1794 = iArr;
                    parcel.readIntArray(iArr);
                }
            }

            @Override // android.os.Parcelable
            public int describeContents() {
                return 0;
            }

            public java.lang.String toString() {
                return "FullSpanItem{mPosition=" + this.f1792 + ", mGapDir=" + this.f1793 + ", mHasUnwantedGapAfter=" + this.f1795 + ", mGapPerSpan=" + java.util.Arrays.toString(this.f1794) + '}';
            }

            @Override // android.os.Parcelable
            public void writeToParcel(android.os.Parcel parcel, int i) {
                parcel.writeInt(this.f1792);
                parcel.writeInt(this.f1793);
                parcel.writeInt(this.f1795 ? 1 : 0);
                int[] iArr = this.f1794;
                if (iArr == null || iArr.length <= 0) {
                    parcel.writeInt(0);
                } else {
                    parcel.writeInt(iArr.length);
                    parcel.writeIntArray(this.f1794);
                }
            }

            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
            public int m2177(int i) {
                int[] iArr = this.f1794;
                if (iArr == null) {
                    return 0;
                }
                return iArr[i];
            }

            public C0440() {
            }
        }
    }
}
