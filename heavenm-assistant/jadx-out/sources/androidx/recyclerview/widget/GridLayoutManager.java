package androidx.recyclerview.widget;

/* JADX INFO: loaded from: classes.dex */
public class GridLayoutManager extends androidx.recyclerview.widget.LinearLayoutManager {

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public boolean f1499;

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final android.graphics.Rect f1500;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public boolean f1501;

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public androidx.recyclerview.widget.GridLayoutManager.AbstractC0385 f1502;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public final android.util.SparseIntArray f1503;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public final android.util.SparseIntArray f1504;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public int f1505;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public int[] f1506;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public android.view.View[] f1507;

    /* JADX INFO: renamed from: androidx.recyclerview.widget.GridLayoutManager$ⰼ, reason: contains not printable characters */
    public static abstract class AbstractC0385 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.util.SparseIntArray f1512 = new android.util.SparseIntArray();

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final android.util.SparseIntArray f1510 = new android.util.SparseIntArray();

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean f1511 = false;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public boolean f1513 = false;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static int m1639(android.util.SparseIntArray sparseIntArray, int i) {
            int size = sparseIntArray.size() - 1;
            int i2 = 0;
            while (i2 <= size) {
                int i3 = (i2 + size) >>> 1;
                if (sparseIntArray.keyAt(i3) < i) {
                    i2 = i3 + 1;
                } else {
                    size = i3 - 1;
                }
            }
            int i4 = i2 - 1;
            if (i4 < 0 || i4 >= sparseIntArray.size()) {
                return -1;
            }
            return sparseIntArray.keyAt(i4);
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public void m1640() {
            this.f1512.clear();
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int m1641(int i, int i2) {
            if (!this.f1513) {
                return m1645(i, i2);
            }
            int i3 = this.f1510.get(i, -1);
            if (i3 != -1) {
                return i3;
            }
            int iM1645 = m1645(i, i2);
            this.f1510.put(i, iM1645);
            return iM1645;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int m1642(int i, int i2) {
            if (!this.f1511) {
                return mo1646(i, i2);
            }
            int i3 = this.f1512.get(i, -1);
            if (i3 != -1) {
                return i3;
            }
            int iMo1646 = mo1646(i, i2);
            this.f1512.put(i, iMo1646);
            return iMo1646;
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public abstract int mo1643(int i);

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public void m1644() {
            this.f1510.clear();
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int m1645(int i, int i2) {
            int i3;
            int i4;
            int iM1642;
            int iM1639;
            if (!this.f1513 || (iM1639 = m1639(this.f1510, i)) == -1) {
                i3 = 0;
                i4 = 0;
                iM1642 = 0;
            } else {
                i3 = this.f1510.get(iM1639);
                i4 = iM1639 + 1;
                iM1642 = m1642(iM1639, i2) + mo1643(iM1639);
                if (iM1642 == i2) {
                    i3++;
                    iM1642 = 0;
                }
            }
            int iMo1643 = mo1643(i);
            while (i4 < i) {
                int iMo1644 = mo1643(i4);
                iM1642 += iMo1644;
                if (iM1642 == i2) {
                    i3++;
                    iM1642 = 0;
                } else if (iM1642 > i2) {
                    i3++;
                    iM1642 = iMo1644;
                }
                i4++;
            }
            return iM1642 + iMo1643 > i2 ? i3 + 1 : i3;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public abstract int mo1646(int i, int i2);
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.GridLayoutManager$Ⲩ, reason: contains not printable characters */
    public static final class C0386 extends androidx.recyclerview.widget.GridLayoutManager.AbstractC0385 {
        @Override // androidx.recyclerview.widget.GridLayoutManager.AbstractC0385
        /* JADX INFO: renamed from: ⱍ */
        public int mo1643(int i) {
            return 1;
        }

        @Override // androidx.recyclerview.widget.GridLayoutManager.AbstractC0385
        /* JADX INFO: renamed from: 䊌 */
        public int mo1646(int i, int i2) {
            return i % i2;
        }
    }

    public GridLayoutManager(android.content.Context context, android.util.AttributeSet attributeSet, int i, int i2) {
        super(context, attributeSet, i, i2);
        this.f1501 = false;
        this.f1505 = -1;
        this.f1503 = new android.util.SparseIntArray();
        this.f1504 = new android.util.SparseIntArray();
        this.f1502 = new androidx.recyclerview.widget.GridLayoutManager.C0386();
        this.f1500 = new android.graphics.Rect();
        m1635(androidx.recyclerview.widget.RecyclerView.AbstractC0395.getProperties(context, attributeSet, i, i2).f1651);
    }

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public static int[] m1613(int[] iArr, int i, int i2) {
        int i3;
        if (iArr == null || iArr.length != i + 1 || iArr[iArr.length - 1] != i2) {
            iArr = new int[i + 1];
        }
        int i4 = 0;
        iArr[0] = 0;
        int i5 = i2 / i;
        int i6 = i2 % i;
        int i7 = 0;
        for (int i8 = 1; i8 <= i; i8++) {
            i4 += i6;
            if (i4 <= 0 || i - i4 >= i6) {
                i3 = i5;
            } else {
                i3 = i5 + 1;
                i4 -= i;
            }
            i7 += i3;
            iArr[i8] = i7;
        }
        return iArr;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public boolean checkLayoutParams(androidx.recyclerview.widget.RecyclerView.C0426 c0426) {
        return c0426 instanceof androidx.recyclerview.widget.GridLayoutManager.C0384;
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public int computeHorizontalScrollOffset(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        return this.f1499 ? m1614(c0401) : super.computeHorizontalScrollOffset(c0401);
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public int computeHorizontalScrollRange(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        return this.f1499 ? m1622(c0401) : super.computeHorizontalScrollRange(c0401);
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public int computeVerticalScrollOffset(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        return this.f1499 ? m1614(c0401) : super.computeVerticalScrollOffset(c0401);
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public int computeVerticalScrollRange(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        return this.f1499 ? m1622(c0401) : super.computeVerticalScrollRange(c0401);
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public androidx.recyclerview.widget.RecyclerView.C0426 generateDefaultLayoutParams() {
        return this.f1519 == 0 ? new androidx.recyclerview.widget.GridLayoutManager.C0384(-2, -1) : new androidx.recyclerview.widget.GridLayoutManager.C0384(-1, -2);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public androidx.recyclerview.widget.RecyclerView.C0426 generateLayoutParams(android.content.Context context, android.util.AttributeSet attributeSet) {
        return new androidx.recyclerview.widget.GridLayoutManager.C0384(context, attributeSet);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public int getColumnCountForAccessibility(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (this.f1519 == 1) {
            return this.f1505;
        }
        if (c0401.m1870() < 1) {
            return 0;
        }
        return m1623(c0411, c0401, c0401.m1870() - 1) + 1;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public int getRowCountForAccessibility(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (this.f1519 == 0) {
            return this.f1505;
        }
        if (c0401.m1870() < 1) {
            return 0;
        }
        return m1623(c0411, c0401, c0401.m1870() - 1) + 1;
    }

    /* JADX WARN: Code duplicated, block: B:72:0x00fb  */
    /* JADX WARN: Code duplicated, block: B:73:0x0111  */
    /* JADX WARN: Code restructure failed: missing block: B:56:0x00d3, code lost:
    
        if (r13 == (r2 > r15)) goto L47;
     */
    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.AbstractC0395
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public android.view.View onFocusSearchFailed(android.view.View r24, int r25, androidx.recyclerview.widget.RecyclerView.C0411 r26, androidx.recyclerview.widget.RecyclerView.C0401 r27) {
        /*
            Method dump skipped, instruction units count: 316
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: androidx.recyclerview.widget.GridLayoutManager.onFocusSearchFailed(android.view.View, int, androidx.recyclerview.widget.RecyclerView$ⲏ, androidx.recyclerview.widget.RecyclerView$ཝ):android.view.View");
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onInitializeAccessibilityNodeInfoForItem(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401, android.view.View view, p098.C2044 c2044) {
        android.view.ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (!(layoutParams instanceof androidx.recyclerview.widget.GridLayoutManager.C0384)) {
            super.onInitializeAccessibilityNodeInfoForItem(view, c2044);
            return;
        }
        androidx.recyclerview.widget.GridLayoutManager.C0384 c0384 = (androidx.recyclerview.widget.GridLayoutManager.C0384) layoutParams;
        int iM1623 = m1623(c0411, c0401, c0384.m2035());
        if (this.f1519 == 0) {
            c2044.m7367(p098.C2044.C2046.m7420(c0384.m1637(), c0384.m1638(), iM1623, 1, false, false));
        } else {
            c2044.m7367(p098.C2044.C2046.m7420(iM1623, 1, c0384.m1637(), c0384.m1638(), false, false));
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onItemsAdded(androidx.recyclerview.widget.RecyclerView recyclerView, int i, int i2) {
        this.f1502.m1640();
        this.f1502.m1644();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onItemsChanged(androidx.recyclerview.widget.RecyclerView recyclerView) {
        this.f1502.m1640();
        this.f1502.m1644();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onItemsMoved(androidx.recyclerview.widget.RecyclerView recyclerView, int i, int i2, int i3) {
        this.f1502.m1640();
        this.f1502.m1644();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onItemsRemoved(androidx.recyclerview.widget.RecyclerView recyclerView, int i, int i2) {
        this.f1502.m1640();
        this.f1502.m1644();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onItemsUpdated(androidx.recyclerview.widget.RecyclerView recyclerView, int i, int i2, java.lang.Object obj) {
        this.f1502.m1640();
        this.f1502.m1644();
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onLayoutChildren(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (c0401.m1876()) {
            m1615();
        }
        super.onLayoutChildren(c0411, c0401);
        m1632();
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onLayoutCompleted(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        super.onLayoutCompleted(c0401);
        this.f1501 = false;
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public int scrollHorizontallyBy(int i, androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        m1618();
        m1624();
        return super.scrollHorizontallyBy(i, c0411, c0401);
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public int scrollVerticallyBy(int i, androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        m1618();
        m1624();
        return super.scrollVerticallyBy(i, c0411, c0401);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void setMeasuredDimension(android.graphics.Rect rect, int i, int i2) {
        int iChooseSize;
        int iChooseSize2;
        if (this.f1506 == null) {
            super.setMeasuredDimension(rect, i, i2);
        }
        int paddingLeft = getPaddingLeft() + getPaddingRight();
        int paddingTop = getPaddingTop() + getPaddingBottom();
        if (this.f1519 == 1) {
            iChooseSize2 = androidx.recyclerview.widget.RecyclerView.AbstractC0395.chooseSize(i2, rect.height() + paddingTop, getMinimumHeight());
            int[] iArr = this.f1506;
            iChooseSize = androidx.recyclerview.widget.RecyclerView.AbstractC0395.chooseSize(i, iArr[iArr.length - 1] + paddingLeft, getMinimumWidth());
        } else {
            iChooseSize = androidx.recyclerview.widget.RecyclerView.AbstractC0395.chooseSize(i, rect.width() + paddingLeft, getMinimumWidth());
            int[] iArr2 = this.f1506;
            iChooseSize2 = androidx.recyclerview.widget.RecyclerView.AbstractC0395.chooseSize(i2, iArr2[iArr2.length - 1] + paddingTop, getMinimumHeight());
        }
        setMeasuredDimension(iChooseSize, iChooseSize2);
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public boolean supportsPredictiveItemAnimations() {
        return this.f1528 == null && !this.f1501;
    }

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public final int m1614(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (getChildCount() != 0 && c0401.m1870() != 0) {
            ensureLayoutState();
            boolean zM1669 = m1669();
            android.view.View viewM1658 = m1658(!zM1669, true);
            android.view.View viewM1648 = m1648(!zM1669, true);
            if (viewM1658 != null && viewM1648 != null) {
                int iM1641 = this.f1502.m1641(getPosition(viewM1658), this.f1505);
                int iM1642 = this.f1502.m1641(getPosition(viewM1648), this.f1505);
                int iMax = this.f1522 ? java.lang.Math.max(0, ((this.f1502.m1641(c0401.m1870() - 1, this.f1505) + 1) - java.lang.Math.max(iM1641, iM1642)) - 1) : java.lang.Math.max(0, java.lang.Math.min(iM1641, iM1642));
                if (zM1669) {
                    return java.lang.Math.round((iMax * (java.lang.Math.abs(this.f1524.mo2227(viewM1648) - this.f1524.mo2225(viewM1658)) / ((this.f1502.m1641(getPosition(viewM1648), this.f1505) - this.f1502.m1641(getPosition(viewM1658), this.f1505)) + 1))) + (this.f1524.mo2231() - this.f1524.mo2225(viewM1658)));
                }
                return iMax;
            }
        }
        return 0;
    }

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public final void m1615() {
        int childCount = getChildCount();
        for (int i = 0; i < childCount; i++) {
            androidx.recyclerview.widget.GridLayoutManager.C0384 c0384 = (androidx.recyclerview.widget.GridLayoutManager.C0384) getChildAt(i).getLayoutParams();
            int iM2035 = c0384.m2035();
            this.f1503.put(iM2035, c0384.m1638());
            this.f1504.put(iM2035, c0384.m1637());
        }
    }

    /* JADX INFO: renamed from: ࠇ, reason: contains not printable characters */
    public final void m1616(android.view.View view, int i, boolean z) {
        int childMeasureSpec;
        int childMeasureSpec2;
        androidx.recyclerview.widget.GridLayoutManager.C0384 c0384 = (androidx.recyclerview.widget.GridLayoutManager.C0384) view.getLayoutParams();
        android.graphics.Rect rect = c0384.f1735;
        int i2 = rect.top + rect.bottom + ((android.view.ViewGroup.MarginLayoutParams) c0384).topMargin + ((android.view.ViewGroup.MarginLayoutParams) c0384).bottomMargin;
        int i3 = rect.left + rect.right + ((android.view.ViewGroup.MarginLayoutParams) c0384).leftMargin + ((android.view.ViewGroup.MarginLayoutParams) c0384).rightMargin;
        int iM1621 = m1621(c0384.f1508, c0384.f1509);
        if (this.f1519 == 1) {
            childMeasureSpec2 = androidx.recyclerview.widget.RecyclerView.AbstractC0395.getChildMeasureSpec(iM1621, i, i3, ((android.view.ViewGroup.MarginLayoutParams) c0384).width, false);
            childMeasureSpec = androidx.recyclerview.widget.RecyclerView.AbstractC0395.getChildMeasureSpec(this.f1524.mo2222(), getHeightMode(), i2, ((android.view.ViewGroup.MarginLayoutParams) c0384).height, true);
        } else {
            int childMeasureSpec3 = androidx.recyclerview.widget.RecyclerView.AbstractC0395.getChildMeasureSpec(iM1621, i, i2, ((android.view.ViewGroup.MarginLayoutParams) c0384).height, false);
            int childMeasureSpec4 = androidx.recyclerview.widget.RecyclerView.AbstractC0395.getChildMeasureSpec(this.f1524.mo2222(), getWidthMode(), i3, ((android.view.ViewGroup.MarginLayoutParams) c0384).width, true);
            childMeasureSpec = childMeasureSpec3;
            childMeasureSpec2 = childMeasureSpec4;
        }
        m1633(view, childMeasureSpec2, childMeasureSpec, z);
    }

    /* JADX INFO: renamed from: མ, reason: contains not printable characters */
    public final void m1617(float f, int i) {
        m1634(java.lang.Math.max(java.lang.Math.round(f * this.f1505), i));
    }

    /* JADX INFO: renamed from: ᑯ, reason: contains not printable characters */
    public final void m1618() {
        int height;
        int paddingTop;
        if (m1652() == 1) {
            height = getWidth() - getPaddingRight();
            paddingTop = getPaddingLeft();
        } else {
            height = getHeight() - getPaddingBottom();
            paddingTop = getPaddingTop();
        }
        m1634(height - paddingTop);
    }

    /* JADX INFO: renamed from: ᓶ, reason: contains not printable characters */
    public int m1619() {
        return this.f1505;
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager
    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public android.view.View mo1620(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401, boolean z, boolean z2) {
        int i;
        int childCount;
        int childCount2 = getChildCount();
        int i2 = 1;
        if (z2) {
            childCount = getChildCount() - 1;
            i = -1;
            i2 = -1;
        } else {
            i = childCount2;
            childCount = 0;
        }
        int iM1870 = c0401.m1870();
        ensureLayoutState();
        int iMo2231 = this.f1524.mo2231();
        int iMo2221 = this.f1524.mo2221();
        android.view.View view = null;
        android.view.View view2 = null;
        while (childCount != i) {
            android.view.View childAt = getChildAt(childCount);
            int position = getPosition(childAt);
            if (position >= 0 && position < iM1870 && m1630(c0411, c0401, position) == 0) {
                if (((androidx.recyclerview.widget.RecyclerView.C0426) childAt.getLayoutParams()).m2036()) {
                    if (view2 == null) {
                        view2 = childAt;
                    }
                } else {
                    if (this.f1524.mo2225(childAt) < iMo2221 && this.f1524.mo2227(childAt) >= iMo2231) {
                        return childAt;
                    }
                    if (view == null) {
                        view = childAt;
                    }
                }
            }
            childCount += i2;
        }
        return view != null ? view : view2;
    }

    /* JADX INFO: renamed from: ឡ, reason: contains not printable characters */
    public int m1621(int i, int i2) {
        if (this.f1519 != 1 || !m1666()) {
            int[] iArr = this.f1506;
            return iArr[i2 + i] - iArr[i];
        }
        int[] iArr2 = this.f1506;
        int i3 = this.f1505;
        return iArr2[i3 - i] - iArr2[(i3 - i) - i2];
    }

    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public final int m1622(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (getChildCount() != 0 && c0401.m1870() != 0) {
            ensureLayoutState();
            android.view.View viewM1658 = m1658(!m1669(), true);
            android.view.View viewM1648 = m1648(!m1669(), true);
            if (viewM1658 != null && viewM1648 != null) {
                if (!m1669()) {
                    return this.f1502.m1641(c0401.m1870() - 1, this.f1505) + 1;
                }
                return (int) (((this.f1524.mo2227(viewM1648) - this.f1524.mo2225(viewM1658)) / ((this.f1502.m1641(getPosition(viewM1648), this.f1505) - this.f1502.m1641(getPosition(viewM1658), this.f1505)) + 1)) * (this.f1502.m1641(c0401.m1870() - 1, this.f1505) + 1));
            }
        }
        return 0;
    }

    /* JADX INFO: renamed from: Ḙ, reason: contains not printable characters */
    public final int m1623(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401, int i) {
        if (!c0401.m1876()) {
            return this.f1502.m1641(i, this.f1505);
        }
        int iM1930 = c0411.m1930(i);
        if (iM1930 == -1) {
            return 0;
        }
        return this.f1502.m1641(iM1930, this.f1505);
    }

    /* JADX INFO: renamed from: Ὗ, reason: contains not printable characters */
    public final void m1624() {
        android.view.View[] viewArr = this.f1507;
        if (viewArr == null || viewArr.length != this.f1505) {
            this.f1507 = new android.view.View[this.f1505];
        }
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void mo1625(androidx.recyclerview.widget.RecyclerView.C0401 c0401, androidx.recyclerview.widget.LinearLayoutManager.C0388 c0388, androidx.recyclerview.widget.RecyclerView.AbstractC0395.InterfaceC0397 interfaceC0397) {
        int iMo1643 = this.f1505;
        for (int i = 0; i < this.f1505 && c0388.m1685(c0401) && iMo1643 > 0; i++) {
            int i2 = c0388.f1542;
            interfaceC0397.mo1867(i2, java.lang.Math.max(0, c0388.f1540));
            iMo1643 -= this.f1502.mo1643(i2);
            c0388.f1542 += c0388.f1546;
        }
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager
    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public void mo1626(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401, androidx.recyclerview.widget.LinearLayoutManager.C0389 c0389, int i) {
        super.mo1626(c0411, c0401, c0389, i);
        m1618();
        if (c0401.m1870() > 0 && !c0401.m1876()) {
            m1628(c0411, c0401, c0389, i);
        }
        m1624();
    }

    /* JADX INFO: renamed from: ⲻ, reason: contains not printable characters */
    public final int m1627(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401, int i) {
        if (!c0401.m1876()) {
            return this.f1502.mo1643(i);
        }
        int i2 = this.f1503.get(i, -1);
        if (i2 != -1) {
            return i2;
        }
        int iM1930 = c0411.m1930(i);
        if (iM1930 == -1) {
            return 1;
        }
        return this.f1502.mo1643(iM1930);
    }

    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public final void m1628(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401, androidx.recyclerview.widget.LinearLayoutManager.C0389 c0389, int i) {
        boolean z = i == 1;
        int iM1630 = m1630(c0411, c0401, c0389.f1547);
        if (z) {
            while (iM1630 > 0) {
                int i2 = c0389.f1547;
                if (i2 <= 0) {
                    return;
                }
                int i3 = i2 - 1;
                c0389.f1547 = i3;
                iM1630 = m1630(c0411, c0401, i3);
            }
            return;
        }
        int iM1870 = c0401.m1870() - 1;
        int i4 = c0389.f1547;
        while (i4 < iM1870) {
            int i5 = i4 + 1;
            int iM1631 = m1630(c0411, c0401, i5);
            if (iM1631 <= iM1630) {
                break;
            }
            i4 = i5;
            iM1630 = iM1631;
        }
        c0389.f1547 = i4;
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager
    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public void mo1629(boolean z) {
        if (z) {
            throw new java.lang.UnsupportedOperationException("GridLayoutManager does not support stack from end. Consider using reverse layout");
        }
        super.mo1629(false);
    }

    /* JADX INFO: renamed from: 㜿, reason: contains not printable characters */
    public final int m1630(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401, int i) {
        if (!c0401.m1876()) {
            return this.f1502.m1642(i, this.f1505);
        }
        int i2 = this.f1504.get(i, -1);
        if (i2 != -1) {
            return i2;
        }
        int iM1930 = c0411.m1930(i);
        if (iM1930 == -1) {
            return 0;
        }
        return this.f1502.m1642(iM1930, this.f1505);
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager
    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public void mo1631(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401, androidx.recyclerview.widget.LinearLayoutManager.C0388 c0388, androidx.recyclerview.widget.LinearLayoutManager.C0387 c0387) {
        int i;
        int i2;
        int paddingLeft;
        int paddingTop;
        int iMo2223;
        int iMo2224;
        int i3;
        int childMeasureSpec;
        int childMeasureSpec2;
        android.view.View viewM1688;
        int iMo2228 = this.f1524.mo2228();
        boolean z = iMo2228 != 1073741824;
        int i4 = getChildCount() > 0 ? this.f1506[this.f1505] : 0;
        if (z) {
            m1618();
        }
        boolean z2 = c0388.f1546 == 1;
        int iM1630 = this.f1505;
        if (!z2) {
            iM1630 = m1630(c0411, c0401, c0388.f1542) + m1627(c0411, c0401, c0388.f1542);
        }
        int i5 = 0;
        while (i5 < this.f1505 && c0388.m1685(c0401) && iM1630 > 0) {
            int i6 = c0388.f1542;
            int iM1627 = m1627(c0411, c0401, i6);
            if (iM1627 > this.f1505) {
                throw new java.lang.IllegalArgumentException("Item at position " + i6 + " requires " + iM1627 + " spans but GridLayoutManager has only " + this.f1505 + " spans.");
            }
            iM1630 -= iM1627;
            if (iM1630 < 0 || (viewM1688 = c0388.m1688(c0411)) == null) {
                break;
            }
            this.f1507[i5] = viewM1688;
            i5++;
        }
        if (i5 == 0) {
            c0387.f1530 = true;
            return;
        }
        m1636(c0411, c0401, i5, z2);
        float f = 0.0f;
        int i7 = 0;
        for (int i8 = 0; i8 < i5; i8++) {
            android.view.View view = this.f1507[i8];
            if (c0388.f1543 == null) {
                if (z2) {
                    addView(view);
                } else {
                    addView(view, 0);
                }
            } else if (z2) {
                addDisappearingView(view);
            } else {
                addDisappearingView(view, 0);
            }
            calculateItemDecorationsForChild(view, this.f1500);
            m1616(view, iMo2228, false);
            int iMo2232 = this.f1524.mo2232(view);
            if (iMo2232 > i7) {
                i7 = iMo2232;
            }
            float fMo2223 = (this.f1524.mo2223(view) * 1.0f) / ((androidx.recyclerview.widget.GridLayoutManager.C0384) view.getLayoutParams()).f1509;
            if (fMo2223 > f) {
                f = fMo2223;
            }
        }
        if (z) {
            m1617(f, i4);
            i7 = 0;
            for (int i9 = 0; i9 < i5; i9++) {
                android.view.View view2 = this.f1507[i9];
                m1616(view2, 1073741824, true);
                int iMo2233 = this.f1524.mo2232(view2);
                if (iMo2233 > i7) {
                    i7 = iMo2233;
                }
            }
        }
        for (int i10 = 0; i10 < i5; i10++) {
            android.view.View view3 = this.f1507[i10];
            if (this.f1524.mo2232(view3) != i7) {
                androidx.recyclerview.widget.GridLayoutManager.C0384 c0384 = (androidx.recyclerview.widget.GridLayoutManager.C0384) view3.getLayoutParams();
                android.graphics.Rect rect = c0384.f1735;
                int i11 = rect.top + rect.bottom + ((android.view.ViewGroup.MarginLayoutParams) c0384).topMargin + ((android.view.ViewGroup.MarginLayoutParams) c0384).bottomMargin;
                int i12 = rect.left + rect.right + ((android.view.ViewGroup.MarginLayoutParams) c0384).leftMargin + ((android.view.ViewGroup.MarginLayoutParams) c0384).rightMargin;
                int iM1621 = m1621(c0384.f1508, c0384.f1509);
                if (this.f1519 == 1) {
                    childMeasureSpec2 = androidx.recyclerview.widget.RecyclerView.AbstractC0395.getChildMeasureSpec(iM1621, 1073741824, i12, ((android.view.ViewGroup.MarginLayoutParams) c0384).width, false);
                    childMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(i7 - i11, 1073741824);
                } else {
                    int iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(i7 - i12, 1073741824);
                    childMeasureSpec = androidx.recyclerview.widget.RecyclerView.AbstractC0395.getChildMeasureSpec(iM1621, 1073741824, i11, ((android.view.ViewGroup.MarginLayoutParams) c0384).height, false);
                    childMeasureSpec2 = iMakeMeasureSpec;
                }
                m1633(view3, childMeasureSpec2, childMeasureSpec, true);
            }
        }
        c0387.f1532 = i7;
        if (this.f1519 == 1) {
            if (c0388.f1538 == -1) {
                iMo2224 = c0388.f1536;
                i3 = iMo2224 - i7;
            } else {
                i3 = c0388.f1536;
                iMo2224 = i3 + i7;
            }
            paddingTop = i3;
            iMo2223 = 0;
            paddingLeft = 0;
        } else {
            if (c0388.f1538 == -1) {
                i2 = c0388.f1536;
                i = i2 - i7;
            } else {
                i = c0388.f1536;
                i2 = i + i7;
            }
            paddingLeft = i;
            paddingTop = 0;
            iMo2223 = i2;
            iMo2224 = 0;
        }
        for (int i13 = 0; i13 < i5; i13++) {
            android.view.View view4 = this.f1507[i13];
            androidx.recyclerview.widget.GridLayoutManager.C0384 c0385 = (androidx.recyclerview.widget.GridLayoutManager.C0384) view4.getLayoutParams();
            if (this.f1519 != 1) {
                paddingTop = this.f1506[c0385.f1508] + getPaddingTop();
                iMo2224 = this.f1524.mo2223(view4) + paddingTop;
            } else if (m1666()) {
                iMo2223 = getPaddingLeft() + this.f1506[this.f1505 - c0385.f1508];
                paddingLeft = iMo2223 - this.f1524.mo2223(view4);
            } else {
                paddingLeft = this.f1506[c0385.f1508] + getPaddingLeft();
                iMo2223 = this.f1524.mo2223(view4) + paddingLeft;
            }
            int i14 = iMo2224;
            int i15 = paddingTop;
            int i16 = iMo2223;
            int i17 = paddingLeft;
            layoutDecoratedWithMargins(view4, i17, i15, i16, i14);
            iMo2224 = i14;
            paddingLeft = i17;
            iMo2223 = i16;
            paddingTop = i15;
            if (c0385.m2036() || c0385.m2034()) {
                c0387.f1531 = true;
            }
            c0387.f1533 = view4.hasFocusable() | c0387.f1533;
        }
        java.util.Arrays.fill(this.f1507, (java.lang.Object) null);
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public final void m1632() {
        this.f1503.clear();
        this.f1504.clear();
    }

    /* JADX INFO: renamed from: 㾪, reason: contains not printable characters */
    public final void m1633(android.view.View view, int i, int i2, boolean z) {
        androidx.recyclerview.widget.RecyclerView.C0426 c0426 = (androidx.recyclerview.widget.RecyclerView.C0426) view.getLayoutParams();
        if (z ? shouldReMeasureChild(view, i, i2, c0426) : shouldMeasureChild(view, i, i2, c0426)) {
            view.measure(i, i2);
        }
    }

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public final void m1634(int i) {
        this.f1506 = m1613(this.f1506, this.f1505, i);
    }

    /* JADX INFO: renamed from: 䆚, reason: contains not printable characters */
    public void m1635(int i) {
        if (i == this.f1505) {
            return;
        }
        this.f1501 = true;
        if (i >= 1) {
            this.f1505 = i;
            this.f1502.m1640();
            requestLayout();
        } else {
            throw new java.lang.IllegalArgumentException("Span count should be at least 1. Provided " + i);
        }
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public final void m1636(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401, int i, boolean z) {
        int i2;
        int i3;
        int i4;
        int i5 = 0;
        if (z) {
            i4 = 1;
            i3 = i;
            i2 = 0;
        } else {
            i2 = i - 1;
            i3 = -1;
            i4 = -1;
        }
        while (i2 != i3) {
            android.view.View view = this.f1507[i2];
            androidx.recyclerview.widget.GridLayoutManager.C0384 c0384 = (androidx.recyclerview.widget.GridLayoutManager.C0384) view.getLayoutParams();
            int iM1627 = m1627(c0411, c0401, getPosition(view));
            c0384.f1509 = iM1627;
            c0384.f1508 = i5;
            i5 += iM1627;
            i2 += i4;
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public androidx.recyclerview.widget.RecyclerView.C0426 generateLayoutParams(android.view.ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof android.view.ViewGroup.MarginLayoutParams ? new androidx.recyclerview.widget.GridLayoutManager.C0384((android.view.ViewGroup.MarginLayoutParams) layoutParams) : new androidx.recyclerview.widget.GridLayoutManager.C0384(layoutParams);
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.GridLayoutManager$ᡋ, reason: contains not printable characters */
    public static class C0384 extends androidx.recyclerview.widget.RecyclerView.C0426 {

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public int f1508;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public int f1509;

        public C0384(android.content.Context context, android.util.AttributeSet attributeSet) {
            super(context, attributeSet);
            this.f1508 = -1;
            this.f1509 = 0;
        }

        /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
        public int m1637() {
            return this.f1508;
        }

        /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
        public int m1638() {
            return this.f1509;
        }

        public C0384(int i, int i2) {
            super(i, i2);
            this.f1508 = -1;
            this.f1509 = 0;
        }

        public C0384(android.view.ViewGroup.MarginLayoutParams marginLayoutParams) {
            super(marginLayoutParams);
            this.f1508 = -1;
            this.f1509 = 0;
        }

        public C0384(android.view.ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
            this.f1508 = -1;
            this.f1509 = 0;
        }
    }

    public GridLayoutManager(android.content.Context context, int i, int i2, boolean z) {
        super(context, i2, z);
        this.f1501 = false;
        this.f1505 = -1;
        this.f1503 = new android.util.SparseIntArray();
        this.f1504 = new android.util.SparseIntArray();
        this.f1502 = new androidx.recyclerview.widget.GridLayoutManager.C0386();
        this.f1500 = new android.graphics.Rect();
        m1635(i);
    }
}
