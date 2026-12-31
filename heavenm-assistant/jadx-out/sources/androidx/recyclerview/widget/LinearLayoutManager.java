package androidx.recyclerview.widget;

/* JADX INFO: loaded from: classes.dex */
public class LinearLayoutManager extends androidx.recyclerview.widget.RecyclerView.AbstractC0395 implements androidx.recyclerview.widget.C0482.InterfaceC0484, androidx.recyclerview.widget.RecyclerView.AbstractC0421.InterfaceC0422 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean f1514;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public int f1515;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public final androidx.recyclerview.widget.LinearLayoutManager.C0387 f1516;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean f1517;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public final androidx.recyclerview.widget.LinearLayoutManager.C0389 f1518;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f1519;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public androidx.recyclerview.widget.LinearLayoutManager.C0388 f1520;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean f1521;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean f1522;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int f1523;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public androidx.recyclerview.widget.AbstractC0452 f1524;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean f1525;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public int[] f1526;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public int f1527;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public androidx.recyclerview.widget.LinearLayoutManager.C0390 f1528;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean f1529;

    /* JADX INFO: renamed from: androidx.recyclerview.widget.LinearLayoutManager$ᡋ, reason: contains not printable characters */
    public static class C0387 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public boolean f1530;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean f1531;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int f1532;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public boolean f1533;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m1683() {
            this.f1532 = 0;
            this.f1530 = false;
            this.f1531 = false;
            this.f1533 = false;
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.LinearLayoutManager$ⰼ, reason: contains not printable characters */
    public static class C0388 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f1536;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f1537;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public int f1538;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public int f1540;

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public int f1541;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f1542;

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public boolean f1545;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int f1546;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean f1539 = true;

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public int f1534 = 0;

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public int f1535 = 0;

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public boolean f1544 = false;

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public java.util.List<androidx.recyclerview.widget.RecyclerView.AbstractC0419> f1543 = null;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void m1684(android.view.View view) {
            android.view.View viewM1686 = m1686(view);
            if (viewM1686 == null) {
                this.f1542 = -1;
            } else {
                this.f1542 = ((androidx.recyclerview.widget.RecyclerView.C0426) viewM1686.getLayoutParams()).m2035();
            }
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean m1685(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
            int i = this.f1542;
            return i >= 0 && i < c0401.m1870();
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public android.view.View m1686(android.view.View view) {
            int iM2035;
            int size = this.f1543.size();
            android.view.View view2 = null;
            int i = Integer.MAX_VALUE;
            for (int i2 = 0; i2 < size; i2++) {
                android.view.View view3 = this.f1543.get(i2).f1701;
                androidx.recyclerview.widget.RecyclerView.C0426 c0426 = (androidx.recyclerview.widget.RecyclerView.C0426) view3.getLayoutParams();
                if (view3 != view && !c0426.m2036() && (iM2035 = (c0426.m2035() - this.f1542) * this.f1546) >= 0 && iM2035 < i) {
                    if (iM2035 == 0) {
                        return view3;
                    }
                    view2 = view3;
                    i = iM2035;
                }
            }
            return view2;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m1687() {
            m1684(null);
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public android.view.View m1688(androidx.recyclerview.widget.RecyclerView.C0411 c0411) {
            if (this.f1543 != null) {
                return m1689();
            }
            android.view.View viewM1922 = c0411.m1922(this.f1542);
            this.f1542 += this.f1546;
            return viewM1922;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final android.view.View m1689() {
            int size = this.f1543.size();
            for (int i = 0; i < size; i++) {
                android.view.View view = this.f1543.get(i).f1701;
                androidx.recyclerview.widget.RecyclerView.C0426 c0426 = (androidx.recyclerview.widget.RecyclerView.C0426) view.getLayoutParams();
                if (!c0426.m2036() && this.f1542 == c0426.m2035()) {
                    m1684(view);
                    return view;
                }
            }
            return null;
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.LinearLayoutManager$Ⲩ, reason: contains not printable characters */
    public static class C0389 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f1547;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f1548;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public androidx.recyclerview.widget.AbstractC0452 f1549;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public boolean f1550;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public boolean f1551;

        public C0389() {
            m1694();
        }

        public java.lang.String toString() {
            return "AnchorInfo{mPosition=" + this.f1547 + ", mCoordinate=" + this.f1548 + ", mLayoutFromEnd=" + this.f1550 + ", mValid=" + this.f1551 + '}';
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void m1690(android.view.View view, int i) {
            if (this.f1550) {
                this.f1548 = this.f1549.mo2227(view) + this.f1549.m2220();
            } else {
                this.f1548 = this.f1549.mo2225(view);
            }
            this.f1547 = i;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void m1691(android.view.View view, int i) {
            int iM2220 = this.f1549.m2220();
            if (iM2220 >= 0) {
                m1690(view, i);
                return;
            }
            this.f1547 = i;
            if (this.f1550) {
                int iMo2221 = (this.f1549.mo2221() - iM2220) - this.f1549.mo2227(view);
                this.f1548 = this.f1549.mo2221() - iMo2221;
                if (iMo2221 > 0) {
                    int iMo2232 = this.f1548 - this.f1549.mo2232(view);
                    int iMo2231 = this.f1549.mo2231();
                    int iMin = iMo2232 - (iMo2231 + java.lang.Math.min(this.f1549.mo2225(view) - iMo2231, 0));
                    if (iMin < 0) {
                        this.f1548 += java.lang.Math.min(iMo2221, -iMin);
                        return;
                    }
                    return;
                }
                return;
            }
            int iMo2225 = this.f1549.mo2225(view);
            int iMo2233 = iMo2225 - this.f1549.mo2231();
            this.f1548 = iMo2225;
            if (iMo2233 > 0) {
                int iMo2222 = (this.f1549.mo2221() - java.lang.Math.min(0, (this.f1549.mo2221() - iM2220) - this.f1549.mo2227(view))) - (iMo2225 + this.f1549.mo2232(view));
                if (iMo2222 < 0) {
                    this.f1548 -= java.lang.Math.min(iMo2233, -iMo2222);
                }
            }
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m1692() {
            this.f1548 = this.f1550 ? this.f1549.mo2221() : this.f1549.mo2231();
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public boolean m1693(android.view.View view, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
            androidx.recyclerview.widget.RecyclerView.C0426 c0426 = (androidx.recyclerview.widget.RecyclerView.C0426) view.getLayoutParams();
            return !c0426.m2036() && c0426.m2035() >= 0 && c0426.m2035() < c0401.m1870();
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public void m1694() {
            this.f1547 = -1;
            this.f1548 = Integer.MIN_VALUE;
            this.f1550 = false;
            this.f1551 = false;
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.LinearLayoutManager$㷘, reason: contains not printable characters */
    @android.annotation.SuppressLint({"BanParcelableUsage"})
    public static class C0390 implements android.os.Parcelable {
        public static final android.os.Parcelable.Creator<androidx.recyclerview.widget.LinearLayoutManager.C0390> CREATOR = new androidx.recyclerview.widget.LinearLayoutManager.C0390.C0391();

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f1552;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f1553;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public boolean f1554;

        /* JADX INFO: renamed from: androidx.recyclerview.widget.LinearLayoutManager$㷘$Ⲩ, reason: contains not printable characters */
        public class C0391 implements android.os.Parcelable.Creator<androidx.recyclerview.widget.LinearLayoutManager.C0390> {
            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public androidx.recyclerview.widget.LinearLayoutManager.C0390[] newArray(int i) {
                return new androidx.recyclerview.widget.LinearLayoutManager.C0390[i];
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public androidx.recyclerview.widget.LinearLayoutManager.C0390 createFromParcel(android.os.Parcel parcel) {
                return new androidx.recyclerview.widget.LinearLayoutManager.C0390(parcel);
            }
        }

        public C0390() {
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(android.os.Parcel parcel, int i) {
            parcel.writeInt(this.f1552);
            parcel.writeInt(this.f1553);
            parcel.writeInt(this.f1554 ? 1 : 0);
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void m1695() {
            this.f1552 = -1;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean m1696() {
            return this.f1552 >= 0;
        }

        public C0390(android.os.Parcel parcel) {
            this.f1552 = parcel.readInt();
            this.f1553 = parcel.readInt();
            this.f1554 = parcel.readInt() == 1;
        }

        public C0390(androidx.recyclerview.widget.LinearLayoutManager.C0390 c0390) {
            this.f1552 = c0390.f1552;
            this.f1553 = c0390.f1553;
            this.f1554 = c0390.f1554;
        }
    }

    public LinearLayoutManager(android.content.Context context) {
        this(context, 1, false);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void assertNotInLayoutOrScroll(java.lang.String str) {
        if (this.f1528 == null) {
            super.assertNotInLayoutOrScroll(str);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public boolean canScrollHorizontally() {
        return this.f1519 == 0;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public boolean canScrollVertically() {
        return this.f1519 == 1;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void collectAdjacentPrefetchPositions(int i, int i2, androidx.recyclerview.widget.RecyclerView.C0401 c0401, androidx.recyclerview.widget.RecyclerView.AbstractC0395.InterfaceC0397 interfaceC0397) {
        if (this.f1519 != 0) {
            i = i2;
        }
        if (getChildCount() == 0 || i == 0) {
            return;
        }
        ensureLayoutState();
        m1654(i > 0 ? 1 : -1, java.lang.Math.abs(i), true, c0401);
        mo1625(c0401, this.f1520, interfaceC0397);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void collectInitialPrefetchPositions(int i, androidx.recyclerview.widget.RecyclerView.AbstractC0395.InterfaceC0397 interfaceC0397) {
        boolean z;
        int i2;
        androidx.recyclerview.widget.LinearLayoutManager.C0390 c0390 = this.f1528;
        if (c0390 == null || !c0390.m1696()) {
            m1675();
            z = this.f1522;
            i2 = this.f1527;
            if (i2 == -1) {
                i2 = z ? i - 1 : 0;
            }
        } else {
            androidx.recyclerview.widget.LinearLayoutManager.C0390 c0391 = this.f1528;
            z = c0391.f1554;
            i2 = c0391.f1552;
        }
        int i3 = z ? -1 : 1;
        for (int i4 = 0; i4 < this.f1515 && i2 >= 0 && i2 < i; i4++) {
            interfaceC0397.mo1867(i2, 0);
            i2 += i3;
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

    public final int computeScrollExtent(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (getChildCount() == 0) {
            return 0;
        }
        ensureLayoutState();
        return androidx.recyclerview.widget.C0445.m2190(c0401, this.f1524, m1658(!this.f1517, true), m1648(!this.f1517, true), this, this.f1517);
    }

    public final int computeScrollOffset(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (getChildCount() == 0) {
            return 0;
        }
        ensureLayoutState();
        return androidx.recyclerview.widget.C0445.m2188(c0401, this.f1524, m1658(!this.f1517, true), m1648(!this.f1517, true), this, this.f1517, this.f1522);
    }

    public final int computeScrollRange(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (getChildCount() == 0) {
            return 0;
        }
        ensureLayoutState();
        return androidx.recyclerview.widget.C0445.m2189(c0401, this.f1524, m1658(!this.f1517, true), m1648(!this.f1517, true), this, this.f1517);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0421.InterfaceC0422
    public android.graphics.PointF computeScrollVectorForPosition(int i) {
        if (getChildCount() == 0) {
            return null;
        }
        int i2 = (i < getPosition(getChildAt(0))) != this.f1522 ? -1 : 1;
        return this.f1519 == 0 ? new android.graphics.PointF(i2, 0.0f) : new android.graphics.PointF(0.0f, i2);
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

    public void ensureLayoutState() {
        if (this.f1520 == null) {
            this.f1520 = m1682();
        }
    }

    public int findFirstVisibleItemPosition() {
        android.view.View viewM1676 = m1676(0, getChildCount(), false, true);
        if (viewM1676 == null) {
            return -1;
        }
        return getPosition(viewM1676);
    }

    public int findLastVisibleItemPosition() {
        android.view.View viewM1676 = m1676(getChildCount() - 1, -1, false, true);
        if (viewM1676 == null) {
            return -1;
        }
        return getPosition(viewM1676);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public android.view.View findViewByPosition(int i) {
        int childCount = getChildCount();
        if (childCount == 0) {
            return null;
        }
        int position = i - getPosition(getChildAt(0));
        if (position >= 0 && position < childCount) {
            android.view.View childAt = getChildAt(position);
            if (getPosition(childAt) == i) {
                return childAt;
            }
        }
        return super.findViewByPosition(i);
    }

    public final int fixLayoutEndGap(int i, androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401, boolean z) {
        int iMo2221;
        int iMo2222 = this.f1524.mo2221() - i;
        if (iMo2222 <= 0) {
            return 0;
        }
        int i2 = -m1653(-iMo2222, c0411, c0401);
        int i3 = i + i2;
        if (!z || (iMo2221 = this.f1524.mo2221() - i3) <= 0) {
            return i2;
        }
        this.f1524.mo2219(iMo2221);
        return iMo2221 + i2;
    }

    public final int fixLayoutStartGap(int i, androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401, boolean z) {
        int iMo2231;
        int iMo2232 = i - this.f1524.mo2231();
        if (iMo2232 <= 0) {
            return 0;
        }
        int i2 = -m1653(iMo2232, c0411, c0401);
        int i3 = i + i2;
        if (!z || (iMo2231 = i3 - this.f1524.mo2231()) <= 0) {
            return i2;
        }
        this.f1524.mo2219(-iMo2231);
        return i2 - iMo2231;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public androidx.recyclerview.widget.RecyclerView.C0426 generateDefaultLayoutParams() {
        return new androidx.recyclerview.widget.RecyclerView.C0426(-2, -2);
    }

    public final android.view.View getChildClosestToStart() {
        return getChildAt(this.f1522 ? getChildCount() - 1 : 0);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public boolean isAutoMeasureEnabled() {
        return true;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onDetachedFromWindow(androidx.recyclerview.widget.RecyclerView recyclerView, androidx.recyclerview.widget.RecyclerView.C0411 c0411) {
        super.onDetachedFromWindow(recyclerView, c0411);
        if (this.f1525) {
            removeAndRecycleAllViews(c0411);
            c0411.m1929();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public android.view.View onFocusSearchFailed(android.view.View view, int i, androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        int iM1674;
        m1675();
        if (getChildCount() == 0 || (iM1674 = m1674(i)) == Integer.MIN_VALUE) {
            return null;
        }
        ensureLayoutState();
        m1654(iM1674, (int) (this.f1524.mo2222() * 0.33333334f), false, c0401);
        androidx.recyclerview.widget.LinearLayoutManager.C0388 c0388 = this.f1520;
        c0388.f1540 = Integer.MIN_VALUE;
        c0388.f1539 = false;
        m1664(c0411, c0388, c0401, true);
        android.view.View viewM1659 = iM1674 == -1 ? m1659() : m1680();
        android.view.View childClosestToStart = iM1674 == -1 ? getChildClosestToStart() : m1650();
        if (!childClosestToStart.hasFocusable()) {
            return viewM1659;
        }
        if (viewM1659 == null) {
            return null;
        }
        return childClosestToStart;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onInitializeAccessibilityEvent(android.view.accessibility.AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(accessibilityEvent);
        if (getChildCount() > 0) {
            accessibilityEvent.setFromIndex(findFirstVisibleItemPosition());
            accessibilityEvent.setToIndex(findLastVisibleItemPosition());
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onLayoutChildren(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        int i;
        int i2;
        int i3;
        int i4;
        int iFixLayoutEndGap;
        int i5;
        android.view.View viewFindViewByPosition;
        int iMo2225;
        int iMo2221;
        int i6 = -1;
        if (!(this.f1528 == null && this.f1527 == -1) && c0401.m1870() == 0) {
            removeAndRecycleAllViews(c0411);
            return;
        }
        androidx.recyclerview.widget.LinearLayoutManager.C0390 c0390 = this.f1528;
        if (c0390 != null && c0390.m1696()) {
            this.f1527 = this.f1528.f1552;
        }
        ensureLayoutState();
        this.f1520.f1539 = false;
        m1675();
        android.view.View focusedChild = getFocusedChild();
        androidx.recyclerview.widget.LinearLayoutManager.C0389 c0389 = this.f1518;
        if (!c0389.f1551 || this.f1527 != -1 || this.f1528 != null) {
            c0389.m1694();
            androidx.recyclerview.widget.LinearLayoutManager.C0389 c03810 = this.f1518;
            c03810.f1550 = this.f1522 ^ this.f1514;
            m1661(c0411, c0401, c03810);
            this.f1518.f1551 = true;
        } else if (focusedChild != null && (this.f1524.mo2225(focusedChild) >= this.f1524.mo2221() || this.f1524.mo2227(focusedChild) <= this.f1524.mo2231())) {
            this.f1518.m1691(focusedChild, getPosition(focusedChild));
        }
        androidx.recyclerview.widget.LinearLayoutManager.C0388 c0388 = this.f1520;
        c0388.f1538 = c0388.f1541 >= 0 ? 1 : -1;
        int[] iArr = this.f1526;
        iArr[0] = 0;
        iArr[1] = 0;
        mo1660(c0401, iArr);
        int iMax = java.lang.Math.max(0, this.f1526[0]) + this.f1524.mo2231();
        int iMax2 = java.lang.Math.max(0, this.f1526[1]) + this.f1524.mo2230();
        if (c0401.m1876() && (i5 = this.f1527) != -1 && this.f1523 != Integer.MIN_VALUE && (viewFindViewByPosition = findViewByPosition(i5)) != null) {
            if (this.f1522) {
                iMo2221 = this.f1524.mo2221() - this.f1524.mo2227(viewFindViewByPosition);
                iMo2225 = this.f1523;
            } else {
                iMo2225 = this.f1524.mo2225(viewFindViewByPosition) - this.f1524.mo2231();
                iMo2221 = this.f1523;
            }
            int i7 = iMo2221 - iMo2225;
            if (i7 > 0) {
                iMax += i7;
            } else {
                iMax2 -= i7;
            }
        }
        androidx.recyclerview.widget.LinearLayoutManager.C0389 c03811 = this.f1518;
        if (!c03811.f1550 ? !this.f1522 : this.f1522) {
            i6 = 1;
        }
        mo1626(c0411, c0401, c03811, i6);
        detachAndScrapAttachedViews(c0411);
        this.f1520.f1545 = m1681();
        this.f1520.f1544 = c0401.m1876();
        this.f1520.f1535 = 0;
        androidx.recyclerview.widget.LinearLayoutManager.C0389 c03812 = this.f1518;
        if (c03812.f1550) {
            m1651(c03812);
            androidx.recyclerview.widget.LinearLayoutManager.C0388 c03813 = this.f1520;
            c03813.f1534 = iMax;
            m1664(c0411, c03813, c0401, false);
            androidx.recyclerview.widget.LinearLayoutManager.C0388 c03814 = this.f1520;
            i2 = c03814.f1536;
            int i8 = c03814.f1542;
            int i9 = c03814.f1537;
            if (i9 > 0) {
                iMax2 += i9;
            }
            m1668(this.f1518);
            androidx.recyclerview.widget.LinearLayoutManager.C0388 c03815 = this.f1520;
            c03815.f1534 = iMax2;
            c03815.f1542 += c03815.f1546;
            m1664(c0411, c03815, c0401, false);
            androidx.recyclerview.widget.LinearLayoutManager.C0388 c03816 = this.f1520;
            i = c03816.f1536;
            int i10 = c03816.f1537;
            if (i10 > 0) {
                m1663(i8, i2);
                androidx.recyclerview.widget.LinearLayoutManager.C0388 c03817 = this.f1520;
                c03817.f1534 = i10;
                m1664(c0411, c03817, c0401, false);
                i2 = this.f1520.f1536;
            }
        } else {
            m1668(c03812);
            androidx.recyclerview.widget.LinearLayoutManager.C0388 c03818 = this.f1520;
            c03818.f1534 = iMax2;
            m1664(c0411, c03818, c0401, false);
            androidx.recyclerview.widget.LinearLayoutManager.C0388 c03819 = this.f1520;
            i = c03819.f1536;
            int i11 = c03819.f1542;
            int i12 = c03819.f1537;
            if (i12 > 0) {
                iMax += i12;
            }
            m1651(this.f1518);
            androidx.recyclerview.widget.LinearLayoutManager.C0388 c03820 = this.f1520;
            c03820.f1534 = iMax;
            c03820.f1542 += c03820.f1546;
            m1664(c0411, c03820, c0401, false);
            androidx.recyclerview.widget.LinearLayoutManager.C0388 c03821 = this.f1520;
            i2 = c03821.f1536;
            int i13 = c03821.f1537;
            if (i13 > 0) {
                m1656(i11, i);
                androidx.recyclerview.widget.LinearLayoutManager.C0388 c03822 = this.f1520;
                c03822.f1534 = i13;
                m1664(c0411, c03822, c0401, false);
                i = this.f1520.f1536;
            }
        }
        if (getChildCount() > 0) {
            if (this.f1522 ^ this.f1514) {
                int iFixLayoutEndGap2 = fixLayoutEndGap(i, c0411, c0401, true);
                i3 = i2 + iFixLayoutEndGap2;
                i4 = i + iFixLayoutEndGap2;
                iFixLayoutEndGap = fixLayoutStartGap(i3, c0411, c0401, false);
            } else {
                int iFixLayoutStartGap = fixLayoutStartGap(i2, c0411, c0401, true);
                i3 = i2 + iFixLayoutStartGap;
                i4 = i + iFixLayoutStartGap;
                iFixLayoutEndGap = fixLayoutEndGap(i4, c0411, c0401, false);
            }
            i2 = i3 + iFixLayoutEndGap;
            i = i4 + iFixLayoutEndGap;
        }
        m1662(c0411, c0401, i2, i);
        if (c0401.m1876()) {
            this.f1518.m1694();
        } else {
            this.f1524.m2224();
        }
        this.f1529 = this.f1514;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onLayoutCompleted(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        super.onLayoutCompleted(c0401);
        this.f1528 = null;
        this.f1527 = -1;
        this.f1523 = Integer.MIN_VALUE;
        this.f1518.m1694();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onRestoreInstanceState(android.os.Parcelable parcelable) {
        if (parcelable instanceof androidx.recyclerview.widget.LinearLayoutManager.C0390) {
            androidx.recyclerview.widget.LinearLayoutManager.C0390 c0390 = (androidx.recyclerview.widget.LinearLayoutManager.C0390) parcelable;
            this.f1528 = c0390;
            if (this.f1527 != -1) {
                c0390.m1695();
            }
            requestLayout();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public android.os.Parcelable onSaveInstanceState() {
        if (this.f1528 != null) {
            return new androidx.recyclerview.widget.LinearLayoutManager.C0390(this.f1528);
        }
        androidx.recyclerview.widget.LinearLayoutManager.C0390 c0390 = new androidx.recyclerview.widget.LinearLayoutManager.C0390();
        if (getChildCount() <= 0) {
            c0390.m1695();
            return c0390;
        }
        ensureLayoutState();
        boolean z = this.f1529 ^ this.f1522;
        c0390.f1554 = z;
        if (z) {
            android.view.View viewM1650 = m1650();
            c0390.f1553 = this.f1524.mo2221() - this.f1524.mo2227(viewM1650);
            c0390.f1552 = getPosition(viewM1650);
            return c0390;
        }
        android.view.View childClosestToStart = getChildClosestToStart();
        c0390.f1552 = getPosition(childClosestToStart);
        c0390.f1553 = this.f1524.mo2225(childClosestToStart) - this.f1524.mo2231();
        return c0390;
    }

    public final void recycleChildren(androidx.recyclerview.widget.RecyclerView.C0411 c0411, int i, int i2) {
        if (i == i2) {
            return;
        }
        if (i2 <= i) {
            while (i > i2) {
                removeAndRecycleViewAt(i, c0411);
                i--;
            }
        } else {
            for (int i3 = i2 - 1; i3 >= i; i3--) {
                removeAndRecycleViewAt(i3, c0411);
            }
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public int scrollHorizontallyBy(int i, androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (this.f1519 == 1) {
            return 0;
        }
        return m1653(i, c0411, c0401);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void scrollToPosition(int i) {
        this.f1527 = i;
        this.f1523 = Integer.MIN_VALUE;
        androidx.recyclerview.widget.LinearLayoutManager.C0390 c0390 = this.f1528;
        if (c0390 != null) {
            c0390.m1695();
        }
        requestLayout();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public int scrollVerticallyBy(int i, androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (this.f1519 == 0) {
            return 0;
        }
        return m1653(i, c0411, c0401);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public boolean shouldMeasureTwice() {
        return (getHeightMode() == 1073741824 || getWidthMode() == 1073741824 || !hasFlexibleChildInBothOrientations()) ? false : true;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void smoothScrollToPosition(androidx.recyclerview.widget.RecyclerView recyclerView, androidx.recyclerview.widget.RecyclerView.C0401 c0401, int i) {
        androidx.recyclerview.widget.C0495 c0495 = new androidx.recyclerview.widget.C0495(recyclerView.getContext());
        c0495.m2005(i);
        startSmoothScroll(c0495);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public boolean supportsPredictiveItemAnimations() {
        return this.f1528 == null && this.f1529 == this.f1514;
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final void m1647(androidx.recyclerview.widget.RecyclerView.C0411 c0411, int i, int i2) {
        if (i < 0) {
            return;
        }
        int i3 = i - i2;
        int childCount = getChildCount();
        if (!this.f1522) {
            for (int i4 = 0; i4 < childCount; i4++) {
                android.view.View childAt = getChildAt(i4);
                if (this.f1524.mo2227(childAt) > i3 || this.f1524.mo2218(childAt) > i3) {
                    recycleChildren(c0411, 0, i4);
                    return;
                }
            }
            return;
        }
        int i5 = childCount - 1;
        for (int i6 = i5; i6 >= 0; i6--) {
            android.view.View childAt2 = getChildAt(i6);
            if (this.f1524.mo2227(childAt2) > i3 || this.f1524.mo2218(childAt2) > i3) {
                recycleChildren(c0411, i5, i6);
                return;
            }
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public android.view.View m1648(boolean z, boolean z2) {
        return this.f1522 ? m1676(0, getChildCount(), z, z2) : m1676(getChildCount() - 1, -1, z, z2);
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final void m1649(androidx.recyclerview.widget.RecyclerView.C0411 c0411, int i, int i2) {
        int childCount = getChildCount();
        if (i < 0) {
            return;
        }
        int iMo2217 = (this.f1524.mo2217() - i) + i2;
        if (this.f1522) {
            for (int i3 = 0; i3 < childCount; i3++) {
                android.view.View childAt = getChildAt(i3);
                if (this.f1524.mo2225(childAt) < iMo2217 || this.f1524.mo2229(childAt) < iMo2217) {
                    recycleChildren(c0411, 0, i3);
                    return;
                }
            }
            return;
        }
        int i4 = childCount - 1;
        for (int i5 = i4; i5 >= 0; i5--) {
            android.view.View childAt2 = getChildAt(i5);
            if (this.f1524.mo2225(childAt2) < iMo2217 || this.f1524.mo2229(childAt2) < iMo2217) {
                recycleChildren(c0411, i4, i5);
                return;
            }
        }
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final android.view.View m1650() {
        return getChildAt(this.f1522 ? 0 : getChildCount() - 1);
    }

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public final void m1651(androidx.recyclerview.widget.LinearLayoutManager.C0389 c0389) {
        m1663(c0389.f1547, c0389.f1548);
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public int m1652() {
        return this.f1519;
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public int m1653(int i, androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (getChildCount() == 0 || i == 0) {
            return 0;
        }
        ensureLayoutState();
        this.f1520.f1539 = true;
        int i2 = i > 0 ? 1 : -1;
        int iAbs = java.lang.Math.abs(i);
        m1654(i2, iAbs, true, c0401);
        androidx.recyclerview.widget.LinearLayoutManager.C0388 c0388 = this.f1520;
        int iM1664 = c0388.f1540 + m1664(c0411, c0388, c0401, false);
        if (iM1664 < 0) {
            return 0;
        }
        if (iAbs > iM1664) {
            i = i2 * iM1664;
        }
        this.f1524.mo2219(-i);
        this.f1520.f1541 = i;
        return i;
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public final void m1654(int i, int i2, boolean z, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        int iMo2231;
        this.f1520.f1545 = m1681();
        this.f1520.f1538 = i;
        int[] iArr = this.f1526;
        iArr[0] = 0;
        iArr[1] = 0;
        mo1660(c0401, iArr);
        int iMax = java.lang.Math.max(0, this.f1526[0]);
        int iMax2 = java.lang.Math.max(0, this.f1526[1]);
        boolean z2 = i == 1;
        androidx.recyclerview.widget.LinearLayoutManager.C0388 c0388 = this.f1520;
        int i3 = z2 ? iMax2 : iMax;
        c0388.f1534 = i3;
        if (!z2) {
            iMax = iMax2;
        }
        c0388.f1535 = iMax;
        if (z2) {
            c0388.f1534 = i3 + this.f1524.mo2230();
            android.view.View viewM1650 = m1650();
            androidx.recyclerview.widget.LinearLayoutManager.C0388 c0389 = this.f1520;
            c0389.f1546 = this.f1522 ? -1 : 1;
            int position = getPosition(viewM1650);
            androidx.recyclerview.widget.LinearLayoutManager.C0388 c03810 = this.f1520;
            c0389.f1542 = position + c03810.f1546;
            c03810.f1536 = this.f1524.mo2227(viewM1650);
            iMo2231 = this.f1524.mo2227(viewM1650) - this.f1524.mo2221();
        } else {
            android.view.View childClosestToStart = getChildClosestToStart();
            this.f1520.f1534 += this.f1524.mo2231();
            androidx.recyclerview.widget.LinearLayoutManager.C0388 c03811 = this.f1520;
            c03811.f1546 = this.f1522 ? 1 : -1;
            int position2 = getPosition(childClosestToStart);
            androidx.recyclerview.widget.LinearLayoutManager.C0388 c03812 = this.f1520;
            c03811.f1542 = position2 + c03812.f1546;
            c03812.f1536 = this.f1524.mo2225(childClosestToStart);
            iMo2231 = (-this.f1524.mo2225(childClosestToStart)) + this.f1524.mo2231();
        }
        androidx.recyclerview.widget.LinearLayoutManager.C0388 c03813 = this.f1520;
        c03813.f1537 = i2;
        if (z) {
            c03813.f1537 = i2 - iMo2231;
        }
        c03813.f1540 = iMo2231;
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public final void m1655(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.LinearLayoutManager.C0388 c0388) {
        if (!c0388.f1539 || c0388.f1545) {
            return;
        }
        int i = c0388.f1540;
        int i2 = c0388.f1535;
        if (c0388.f1538 == -1) {
            m1649(c0411, i, i2);
        } else {
            m1647(c0411, i, i2);
        }
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public final void m1656(int i, int i2) {
        this.f1520.f1537 = this.f1524.mo2221() - i2;
        androidx.recyclerview.widget.LinearLayoutManager.C0388 c0388 = this.f1520;
        c0388.f1546 = this.f1522 ? -1 : 1;
        c0388.f1542 = i;
        c0388.f1538 = 1;
        c0388.f1536 = i2;
        c0388.f1540 = Integer.MIN_VALUE;
    }

    /* JADX WARN: Code duplicated, block: B:33:0x0073  */
    /* JADX WARN: Code duplicated, block: B:35:0x0077  */
    /* JADX INFO: renamed from: ᔫ */
    public android.view.View mo1620(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401, boolean z, boolean z2) {
        int i;
        int childCount;
        int i2;
        ensureLayoutState();
        int childCount2 = getChildCount();
        if (z2) {
            childCount = getChildCount() - 1;
            i = -1;
            i2 = -1;
        } else {
            i = childCount2;
            childCount = 0;
            i2 = 1;
        }
        int iM1870 = c0401.m1870();
        int iMo2231 = this.f1524.mo2231();
        int iMo2221 = this.f1524.mo2221();
        android.view.View view = null;
        android.view.View view2 = null;
        android.view.View view3 = null;
        while (childCount != i) {
            android.view.View childAt = getChildAt(childCount);
            int position = getPosition(childAt);
            int iMo2225 = this.f1524.mo2225(childAt);
            int iMo2227 = this.f1524.mo2227(childAt);
            if (position >= 0 && position < iM1870) {
                if (!((androidx.recyclerview.widget.RecyclerView.C0426) childAt.getLayoutParams()).m2036()) {
                    boolean z3 = iMo2227 <= iMo2231 && iMo2225 < iMo2231;
                    boolean z4 = iMo2225 >= iMo2221 && iMo2227 > iMo2221;
                    if (!z3 && !z4) {
                        return childAt;
                    }
                    if (z) {
                        if (z4) {
                            view2 = childAt;
                        } else if (view == null) {
                            view = childAt;
                        }
                    } else if (z3) {
                        view2 = childAt;
                    } else if (view == null) {
                        view = childAt;
                    }
                } else if (view3 == null) {
                    view3 = childAt;
                }
            }
            childCount += i2;
        }
        if (view != null) {
            return view;
        }
        return view2 != null ? view2 : view3;
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public final boolean m1657(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401, androidx.recyclerview.widget.LinearLayoutManager.C0389 c0389) {
        android.view.View viewMo1620;
        boolean z = false;
        if (getChildCount() == 0) {
            return false;
        }
        android.view.View focusedChild = getFocusedChild();
        if (focusedChild != null && c0389.m1693(focusedChild, c0401)) {
            c0389.m1691(focusedChild, getPosition(focusedChild));
            return true;
        }
        boolean z2 = this.f1529;
        boolean z3 = this.f1514;
        if (z2 != z3 || (viewMo1620 = mo1620(c0411, c0401, c0389.f1550, z3)) == null) {
            return false;
        }
        c0389.m1690(viewMo1620, getPosition(viewMo1620));
        if (!c0401.m1876() && supportsPredictiveItemAnimations()) {
            int iMo2225 = this.f1524.mo2225(viewMo1620);
            int iMo2227 = this.f1524.mo2227(viewMo1620);
            int iMo2231 = this.f1524.mo2231();
            int iMo2221 = this.f1524.mo2221();
            boolean z4 = iMo2227 <= iMo2231 && iMo2225 < iMo2231;
            if (iMo2225 >= iMo2221 && iMo2227 > iMo2221) {
                z = true;
            }
            if (z4 || z) {
                if (c0389.f1550) {
                    iMo2231 = iMo2221;
                }
                c0389.f1548 = iMo2231;
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public android.view.View m1658(boolean z, boolean z2) {
        return this.f1522 ? m1676(getChildCount() - 1, -1, z, z2) : m1676(0, getChildCount(), z, z2);
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public final android.view.View m1659() {
        return this.f1522 ? m1679() : m1671();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void mo1660(androidx.recyclerview.widget.RecyclerView.C0401 c0401, int[] iArr) {
        int i;
        int iM1678 = m1678(c0401);
        if (this.f1520.f1538 == -1) {
            i = 0;
        } else {
            i = iM1678;
            iM1678 = 0;
        }
        iArr[0] = iM1678;
        iArr[1] = i;
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public final void m1661(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401, androidx.recyclerview.widget.LinearLayoutManager.C0389 c0389) {
        if (m1670(c0401, c0389) || m1657(c0411, c0401, c0389)) {
            return;
        }
        c0389.m1692();
        c0389.f1547 = this.f1514 ? c0401.m1870() - 1 : 0;
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public final void m1662(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401, int i, int i2) {
        if (!c0401.m1874() || getChildCount() == 0 || c0401.m1876() || !supportsPredictiveItemAnimations()) {
            return;
        }
        java.util.List<androidx.recyclerview.widget.RecyclerView.AbstractC0419> listM1941 = c0411.m1941();
        int size = listM1941.size();
        int position = getPosition(getChildAt(0));
        int iMo2232 = 0;
        int iMo2233 = 0;
        for (int i3 = 0; i3 < size; i3++) {
            androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419 = listM1941.get(i3);
            if (!abstractC0419.m1967()) {
                if ((abstractC0419.m1969() < position) != this.f1522) {
                    iMo2232 += this.f1524.mo2232(abstractC0419.f1701);
                } else {
                    iMo2233 += this.f1524.mo2232(abstractC0419.f1701);
                }
            }
        }
        this.f1520.f1543 = listM1941;
        if (iMo2232 > 0) {
            m1663(getPosition(getChildClosestToStart()), i);
            androidx.recyclerview.widget.LinearLayoutManager.C0388 c0388 = this.f1520;
            c0388.f1534 = iMo2232;
            c0388.f1537 = 0;
            c0388.m1687();
            m1664(c0411, this.f1520, c0401, false);
        }
        if (iMo2233 > 0) {
            m1656(getPosition(m1650()), i2);
            androidx.recyclerview.widget.LinearLayoutManager.C0388 c0389 = this.f1520;
            c0389.f1534 = iMo2233;
            c0389.f1537 = 0;
            c0389.m1687();
            m1664(c0411, this.f1520, c0401, false);
        }
        this.f1520.f1543 = null;
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public final void m1663(int i, int i2) {
        this.f1520.f1537 = i2 - this.f1524.mo2231();
        androidx.recyclerview.widget.LinearLayoutManager.C0388 c0388 = this.f1520;
        c0388.f1542 = i;
        c0388.f1546 = this.f1522 ? 1 : -1;
        c0388.f1538 = -1;
        c0388.f1536 = i2;
        c0388.f1540 = Integer.MIN_VALUE;
    }

    /* JADX INFO: renamed from: ⰼ */
    public void mo1625(androidx.recyclerview.widget.RecyclerView.C0401 c0401, androidx.recyclerview.widget.LinearLayoutManager.C0388 c0388, androidx.recyclerview.widget.RecyclerView.AbstractC0395.InterfaceC0397 interfaceC0397) {
        int i = c0388.f1542;
        if (i < 0 || i >= c0401.m1870()) {
            return;
        }
        interfaceC0397.mo1867(i, java.lang.Math.max(0, c0388.f1540));
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int m1664(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.LinearLayoutManager.C0388 c0388, androidx.recyclerview.widget.RecyclerView.C0401 c0401, boolean z) {
        int i = c0388.f1537;
        int i2 = c0388.f1540;
        if (i2 != Integer.MIN_VALUE) {
            if (i < 0) {
                c0388.f1540 = i2 + i;
            }
            m1655(c0411, c0388);
        }
        int i3 = c0388.f1537 + c0388.f1534;
        androidx.recyclerview.widget.LinearLayoutManager.C0387 c0387 = this.f1516;
        while (true) {
            if ((!c0388.f1545 && i3 <= 0) || !c0388.m1685(c0401)) {
                break;
            }
            c0387.m1683();
            mo1631(c0411, c0401, c0388, c0387);
            if (!c0387.f1530) {
                c0388.f1536 += c0387.f1532 * c0388.f1538;
                if (!c0387.f1531 || c0388.f1543 != null || !c0401.m1876()) {
                    int i4 = c0388.f1537;
                    int i5 = c0387.f1532;
                    c0388.f1537 = i4 - i5;
                    i3 -= i5;
                }
                int i6 = c0388.f1540;
                if (i6 != Integer.MIN_VALUE) {
                    int i7 = i6 + c0387.f1532;
                    c0388.f1540 = i7;
                    int i8 = c0388.f1537;
                    if (i8 < 0) {
                        c0388.f1540 = i7 + i8;
                    }
                    m1655(c0411, c0388);
                }
                if (z && c0387.f1533) {
                    break;
                }
            } else {
                break;
            }
        }
        return i - c0388.f1537;
    }

    /* JADX INFO: renamed from: ⲏ */
    public void mo1626(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401, androidx.recyclerview.widget.LinearLayoutManager.C0389 c0389, int i) {
    }

    @Override // androidx.recyclerview.widget.C0482.InterfaceC0484
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void mo1665(android.view.View view, android.view.View view2, int i, int i2) {
        assertNotInLayoutOrScroll("Cannot drop a view during a scroll or layout calculation");
        ensureLayoutState();
        m1675();
        int position = getPosition(view);
        int position2 = getPosition(view2);
        byte b = position < position2 ? (byte) 1 : (byte) -1;
        if (this.f1522) {
            if (b == 1) {
                m1667(position2, this.f1524.mo2221() - (this.f1524.mo2225(view2) + this.f1524.mo2232(view)));
                return;
            } else {
                m1667(position2, this.f1524.mo2221() - this.f1524.mo2227(view2));
                return;
            }
        }
        if (b == -1) {
            m1667(position2, this.f1524.mo2225(view2));
        } else {
            m1667(position2, this.f1524.mo2227(view2) - this.f1524.mo2232(view));
        }
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public boolean m1666() {
        return getLayoutDirection() == 1;
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public void m1667(int i, int i2) {
        this.f1527 = i;
        this.f1523 = i2;
        androidx.recyclerview.widget.LinearLayoutManager.C0390 c0390 = this.f1528;
        if (c0390 != null) {
            c0390.m1695();
        }
        requestLayout();
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public final void m1668(androidx.recyclerview.widget.LinearLayoutManager.C0389 c0389) {
        m1656(c0389.f1547, c0389.f1548);
    }

    /* JADX INFO: renamed from: 㙼 */
    public void mo1629(boolean z) {
        assertNotInLayoutOrScroll(null);
        if (this.f1514 == z) {
            return;
        }
        this.f1514 = z;
        requestLayout();
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public boolean m1669() {
        return this.f1517;
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public final boolean m1670(androidx.recyclerview.widget.RecyclerView.C0401 c0401, androidx.recyclerview.widget.LinearLayoutManager.C0389 c0389) {
        int i;
        if (!c0401.m1876() && (i = this.f1527) != -1) {
            if (i >= 0 && i < c0401.m1870()) {
                c0389.f1547 = this.f1527;
                androidx.recyclerview.widget.LinearLayoutManager.C0390 c0390 = this.f1528;
                if (c0390 != null && c0390.m1696()) {
                    boolean z = this.f1528.f1554;
                    c0389.f1550 = z;
                    if (z) {
                        c0389.f1548 = this.f1524.mo2221() - this.f1528.f1553;
                    } else {
                        c0389.f1548 = this.f1524.mo2231() + this.f1528.f1553;
                    }
                    return true;
                }
                if (this.f1523 != Integer.MIN_VALUE) {
                    boolean z2 = this.f1522;
                    c0389.f1550 = z2;
                    if (z2) {
                        c0389.f1548 = this.f1524.mo2221() - this.f1523;
                    } else {
                        c0389.f1548 = this.f1524.mo2231() + this.f1523;
                    }
                    return true;
                }
                android.view.View viewFindViewByPosition = findViewByPosition(this.f1527);
                if (viewFindViewByPosition == null) {
                    if (getChildCount() > 0) {
                        c0389.f1550 = (this.f1527 < getPosition(getChildAt(0))) == this.f1522;
                    }
                    c0389.m1692();
                } else {
                    if (this.f1524.mo2232(viewFindViewByPosition) > this.f1524.mo2222()) {
                        c0389.m1692();
                        return true;
                    }
                    if (this.f1524.mo2225(viewFindViewByPosition) - this.f1524.mo2231() < 0) {
                        c0389.f1548 = this.f1524.mo2231();
                        c0389.f1550 = false;
                        return true;
                    }
                    if (this.f1524.mo2221() - this.f1524.mo2227(viewFindViewByPosition) < 0) {
                        c0389.f1548 = this.f1524.mo2221();
                        c0389.f1550 = true;
                        return true;
                    }
                    c0389.f1548 = c0389.f1550 ? this.f1524.mo2227(viewFindViewByPosition) + this.f1524.m2220() : this.f1524.mo2225(viewFindViewByPosition);
                }
                return true;
            }
            this.f1527 = -1;
            this.f1523 = Integer.MIN_VALUE;
        }
        return false;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final android.view.View m1671() {
        return m1672(0, getChildCount());
    }

    /* JADX INFO: renamed from: 㬸 */
    public void mo1631(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401, androidx.recyclerview.widget.LinearLayoutManager.C0388 c0388, androidx.recyclerview.widget.LinearLayoutManager.C0387 c0387) {
        int iMo2223;
        int i;
        int i2;
        int i3;
        int paddingLeft;
        int iMo2224;
        int i4;
        int i5;
        android.view.View viewM1688 = c0388.m1688(c0411);
        if (viewM1688 == null) {
            c0387.f1530 = true;
            return;
        }
        androidx.recyclerview.widget.RecyclerView.C0426 c0426 = (androidx.recyclerview.widget.RecyclerView.C0426) viewM1688.getLayoutParams();
        if (c0388.f1543 == null) {
            if (this.f1522 == (c0388.f1538 == -1)) {
                addView(viewM1688);
            } else {
                addView(viewM1688, 0);
            }
        } else {
            if (this.f1522 == (c0388.f1538 == -1)) {
                addDisappearingView(viewM1688);
            } else {
                addDisappearingView(viewM1688, 0);
            }
        }
        measureChildWithMargins(viewM1688, 0, 0);
        c0387.f1532 = this.f1524.mo2232(viewM1688);
        if (this.f1519 == 1) {
            if (m1666()) {
                iMo2224 = getWidth() - getPaddingRight();
                paddingLeft = iMo2224 - this.f1524.mo2223(viewM1688);
            } else {
                paddingLeft = getPaddingLeft();
                iMo2224 = this.f1524.mo2223(viewM1688) + paddingLeft;
            }
            if (c0388.f1538 == -1) {
                i5 = c0388.f1536;
                i4 = i5 - c0387.f1532;
            } else {
                i4 = c0388.f1536;
                i5 = c0387.f1532 + i4;
            }
            int i6 = paddingLeft;
            i3 = i4;
            i2 = i6;
            iMo2223 = i5;
            i = iMo2224;
        } else {
            int paddingTop = getPaddingTop();
            iMo2223 = this.f1524.mo2223(viewM1688) + paddingTop;
            if (c0388.f1538 == -1) {
                int i7 = c0388.f1536;
                i2 = i7 - c0387.f1532;
                i = i7;
            } else {
                int i8 = c0388.f1536;
                i = c0387.f1532 + i8;
                i2 = i8;
            }
            i3 = paddingTop;
        }
        layoutDecoratedWithMargins(viewM1688, i2, i3, i, iMo2223);
        if (c0426.m2036() || c0426.m2034()) {
            c0387.f1531 = true;
        }
        c0387.f1533 = viewM1688.hasFocusable();
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public android.view.View m1672(int i, int i2) {
        int i3;
        int i4;
        ensureLayoutState();
        if (i2 <= i && i2 >= i) {
            return getChildAt(i);
        }
        if (this.f1524.mo2225(getChildAt(i)) < this.f1524.mo2231()) {
            i3 = 16644;
            i4 = 16388;
        } else {
            i3 = 4161;
            i4 = 4097;
        }
        return this.f1519 == 0 ? this.mHorizontalBoundCheck.m2319(i, i2, i3, i4) : this.mVerticalBoundCheck.m2319(i, i2, i3, i4);
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public void m1673(boolean z) {
        assertNotInLayoutOrScroll(null);
        if (z == this.f1521) {
            return;
        }
        this.f1521 = z;
        requestLayout();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int m1674(int i) {
        if (i == 1) {
            return (this.f1519 != 1 && m1666()) ? 1 : -1;
        }
        if (i == 2) {
            return (this.f1519 != 1 && m1666()) ? -1 : 1;
        }
        if (i == 17) {
            return this.f1519 == 0 ? -1 : Integer.MIN_VALUE;
        }
        if (i == 33) {
            return this.f1519 == 1 ? -1 : Integer.MIN_VALUE;
        }
        if (i != 66) {
            return (i == 130 && this.f1519 == 1) ? 1 : Integer.MIN_VALUE;
        }
        return this.f1519 == 0 ? 1 : Integer.MIN_VALUE;
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public final void m1675() {
        if (this.f1519 == 1 || !m1666()) {
            this.f1522 = this.f1521;
        } else {
            this.f1522 = !this.f1521;
        }
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public android.view.View m1676(int i, int i2, boolean z, boolean z2) {
        ensureLayoutState();
        int i3 = z ? 24579 : 320;
        int i4 = z2 ? 320 : 0;
        return this.f1519 == 0 ? this.mHorizontalBoundCheck.m2319(i, i2, i3, i4) : this.mVerticalBoundCheck.m2319(i, i2, i3, i4);
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public void m1677(int i) {
        if (i != 0 && i != 1) {
            throw new java.lang.IllegalArgumentException("invalid orientation:" + i);
        }
        assertNotInLayoutOrScroll(null);
        if (i != this.f1519 || this.f1524 == null) {
            androidx.recyclerview.widget.AbstractC0452 abstractC0452M2214 = androidx.recyclerview.widget.AbstractC0452.m2214(this, i);
            this.f1524 = abstractC0452M2214;
            this.f1518.f1549 = abstractC0452M2214;
            this.f1519 = i;
            requestLayout();
        }
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public int m1678(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (c0401.m1875()) {
            return this.f1524.mo2222();
        }
        return 0;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final android.view.View m1679() {
        return m1672(getChildCount() - 1, -1);
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final android.view.View m1680() {
        return this.f1522 ? m1671() : m1679();
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public boolean m1681() {
        return this.f1524.mo2226() == 0 && this.f1524.mo2217() == 0;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public androidx.recyclerview.widget.LinearLayoutManager.C0388 m1682() {
        return new androidx.recyclerview.widget.LinearLayoutManager.C0388();
    }

    public LinearLayoutManager(android.content.Context context, int i, boolean z) {
        this.f1519 = 1;
        this.f1521 = false;
        this.f1522 = false;
        this.f1514 = false;
        this.f1517 = true;
        this.f1527 = -1;
        this.f1523 = Integer.MIN_VALUE;
        this.f1528 = null;
        this.f1518 = new androidx.recyclerview.widget.LinearLayoutManager.C0389();
        this.f1516 = new androidx.recyclerview.widget.LinearLayoutManager.C0387();
        this.f1515 = 2;
        this.f1526 = new int[2];
        m1677(i);
        m1673(z);
    }

    public LinearLayoutManager(android.content.Context context, android.util.AttributeSet attributeSet, int i, int i2) {
        this.f1519 = 1;
        this.f1521 = false;
        this.f1522 = false;
        this.f1514 = false;
        this.f1517 = true;
        this.f1527 = -1;
        this.f1523 = Integer.MIN_VALUE;
        this.f1528 = null;
        this.f1518 = new androidx.recyclerview.widget.LinearLayoutManager.C0389();
        this.f1516 = new androidx.recyclerview.widget.LinearLayoutManager.C0387();
        this.f1515 = 2;
        this.f1526 = new int[2];
        androidx.recyclerview.widget.RecyclerView.AbstractC0395.C0399 properties = androidx.recyclerview.widget.RecyclerView.AbstractC0395.getProperties(context, attributeSet, i, i2);
        m1677(properties.f1653);
        m1673(properties.f1652);
        mo1629(properties.f1654);
    }
}
