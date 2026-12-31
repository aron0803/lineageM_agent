package com.google.android.flexbox;

/* JADX INFO: loaded from: classes.dex */
public class FlexboxLayoutManager extends androidx.recyclerview.widget.RecyclerView.AbstractC0395 implements com.google.android.flexbox.InterfaceC0556, androidx.recyclerview.widget.RecyclerView.AbstractC0421.InterfaceC0422 {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final boolean DEBUG = false;
    private static final java.lang.String TAG = "FlexboxLayoutManager";
    private static final android.graphics.Rect TEMP_RECT = new android.graphics.Rect();
    private int mAlignItems;
    private com.google.android.flexbox.FlexboxLayoutManager.C0547 mAnchorInfo;
    private final android.content.Context mContext;
    private int mDirtyPosition;
    private int mFlexDirection;
    private java.util.List<com.google.android.flexbox.C0555> mFlexLines;
    private com.google.android.flexbox.C0557.C0558 mFlexLinesResult;
    private int mFlexWrap;
    private final com.google.android.flexbox.C0557 mFlexboxHelper;
    private boolean mFromBottomToTop;
    private boolean mIsRtl;
    private int mJustifyContent;
    private int mLastHeight;
    private int mLastWidth;
    private com.google.android.flexbox.FlexboxLayoutManager.C0551 mLayoutState;
    private int mMaxLine;
    private androidx.recyclerview.widget.AbstractC0452 mOrientationHelper;
    private android.view.View mParent;
    private com.google.android.flexbox.FlexboxLayoutManager.C0552 mPendingSavedState;
    private int mPendingScrollPosition;
    private int mPendingScrollPositionOffset;
    private boolean mRecycleChildrenOnDetach;
    private androidx.recyclerview.widget.RecyclerView.C0411 mRecycler;
    private androidx.recyclerview.widget.RecyclerView.C0401 mState;
    private androidx.recyclerview.widget.AbstractC0452 mSubOrientationHelper;
    private android.util.SparseArray<android.view.View> mViewCache;

    /* JADX INFO: renamed from: com.google.android.flexbox.FlexboxLayoutManager$ᡋ, reason: contains not printable characters */
    public class C0547 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f2377;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f2378;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public boolean f2379;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int f2380;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public boolean f2381;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f2382;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public boolean f2383;

        public C0547() {
            this.f2382 = 0;
        }

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public static /* synthetic */ int m2650(com.google.android.flexbox.FlexboxLayoutManager.C0547 c0547, int i) {
            int i2 = c0547.f2382 + i;
            c0547.f2382 = i2;
            return i2;
        }

        public java.lang.String toString() {
            return "AnchorInfo{mPosition=" + this.f2380 + ", mFlexLinePosition=" + this.f2377 + ", mCoordinate=" + this.f2378 + ", mPerpendicularCoordinate=" + this.f2382 + ", mLayoutFromEnd=" + this.f2383 + ", mValid=" + this.f2379 + ", mAssignedFromSavedState=" + this.f2381 + '}';
        }

        /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
        public final void m2655() {
            if (com.google.android.flexbox.FlexboxLayoutManager.this.isMainAxisDirectionHorizontal() || !com.google.android.flexbox.FlexboxLayoutManager.this.mIsRtl) {
                this.f2378 = this.f2383 ? com.google.android.flexbox.FlexboxLayoutManager.this.mOrientationHelper.mo2221() : com.google.android.flexbox.FlexboxLayoutManager.this.mOrientationHelper.mo2231();
            } else {
                this.f2378 = this.f2383 ? com.google.android.flexbox.FlexboxLayoutManager.this.mOrientationHelper.mo2221() : com.google.android.flexbox.FlexboxLayoutManager.this.getWidth() - com.google.android.flexbox.FlexboxLayoutManager.this.mOrientationHelper.mo2231();
            }
        }

        /* JADX INFO: renamed from: わ, reason: contains not printable characters */
        public final void m2656(android.view.View view) {
            androidx.recyclerview.widget.AbstractC0452 abstractC0452 = com.google.android.flexbox.FlexboxLayoutManager.this.mFlexWrap == 0 ? com.google.android.flexbox.FlexboxLayoutManager.this.mSubOrientationHelper : com.google.android.flexbox.FlexboxLayoutManager.this.mOrientationHelper;
            if (com.google.android.flexbox.FlexboxLayoutManager.this.isMainAxisDirectionHorizontal() || !com.google.android.flexbox.FlexboxLayoutManager.this.mIsRtl) {
                if (this.f2383) {
                    this.f2378 = abstractC0452.mo2227(view) + abstractC0452.m2220();
                } else {
                    this.f2378 = abstractC0452.mo2225(view);
                }
            } else if (this.f2383) {
                this.f2378 = abstractC0452.mo2225(view) + abstractC0452.m2220();
            } else {
                this.f2378 = abstractC0452.mo2227(view);
            }
            this.f2380 = com.google.android.flexbox.FlexboxLayoutManager.this.getPosition(view);
            this.f2381 = false;
            int[] iArr = com.google.android.flexbox.FlexboxLayoutManager.this.mFlexboxHelper.f2424;
            int i = this.f2380;
            if (i == -1) {
                i = 0;
            }
            int i2 = iArr[i];
            this.f2377 = i2 != -1 ? i2 : 0;
            if (com.google.android.flexbox.FlexboxLayoutManager.this.mFlexLines.size() > this.f2377) {
                this.f2380 = ((com.google.android.flexbox.C0555) com.google.android.flexbox.FlexboxLayoutManager.this.mFlexLines.get(this.f2377)).f2408;
            }
        }

        /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
        public final void m2657() {
            this.f2380 = -1;
            this.f2377 = -1;
            this.f2378 = Integer.MIN_VALUE;
            this.f2379 = false;
            this.f2381 = false;
            if (com.google.android.flexbox.FlexboxLayoutManager.this.isMainAxisDirectionHorizontal()) {
                if (com.google.android.flexbox.FlexboxLayoutManager.this.mFlexWrap == 0) {
                    this.f2383 = com.google.android.flexbox.FlexboxLayoutManager.this.mFlexDirection == 1;
                    return;
                } else {
                    this.f2383 = com.google.android.flexbox.FlexboxLayoutManager.this.mFlexWrap == 2;
                    return;
                }
            }
            if (com.google.android.flexbox.FlexboxLayoutManager.this.mFlexWrap == 0) {
                this.f2383 = com.google.android.flexbox.FlexboxLayoutManager.this.mFlexDirection == 3;
            } else {
                this.f2383 = com.google.android.flexbox.FlexboxLayoutManager.this.mFlexWrap == 2;
            }
        }
    }

    /* JADX INFO: renamed from: com.google.android.flexbox.FlexboxLayoutManager$㷘, reason: contains not printable characters */
    public static class C0551 {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public int f2393;

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public int f2394;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public boolean f2395;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f2396;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public int f2397;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int f2398;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public int f2399;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f2400;

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public boolean f2401;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int f2402;

        public C0551() {
            this.f2393 = 1;
            this.f2394 = 1;
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public static /* synthetic */ int m2668(com.google.android.flexbox.FlexboxLayoutManager.C0551 c0551, int i) {
            int i2 = c0551.f2398 - i;
            c0551.f2398 = i2;
            return i2;
        }

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public static /* synthetic */ int m2669(com.google.android.flexbox.FlexboxLayoutManager.C0551 c0551, int i) {
            int i2 = c0551.f2396 + i;
            c0551.f2396 = i2;
            return i2;
        }

        /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
        public static /* synthetic */ int m2671(com.google.android.flexbox.FlexboxLayoutManager.C0551 c0551, int i) {
            int i2 = c0551.f2400 - i;
            c0551.f2400 = i2;
            return i2;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static /* synthetic */ int m2672(com.google.android.flexbox.FlexboxLayoutManager.C0551 c0551, int i) {
            int i2 = c0551.f2402 + i;
            c0551.f2402 = i2;
            return i2;
        }

        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public static /* synthetic */ int m2679(com.google.android.flexbox.FlexboxLayoutManager.C0551 c0551, int i) {
            int i2 = c0551.f2400 + i;
            c0551.f2400 = i2;
            return i2;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public static /* synthetic */ int m2681(com.google.android.flexbox.FlexboxLayoutManager.C0551 c0551, int i) {
            int i2 = c0551.f2402 - i;
            c0551.f2402 = i2;
            return i2;
        }

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public static /* synthetic */ int m2683(com.google.android.flexbox.FlexboxLayoutManager.C0551 c0551) {
            int i = c0551.f2396;
            c0551.f2396 = i + 1;
            return i;
        }

        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public static /* synthetic */ int m2684(com.google.android.flexbox.FlexboxLayoutManager.C0551 c0551, int i) {
            int i2 = c0551.f2397 + i;
            c0551.f2397 = i2;
            return i2;
        }

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public static /* synthetic */ int m2686(com.google.android.flexbox.FlexboxLayoutManager.C0551 c0551) {
            int i = c0551.f2396;
            c0551.f2396 = i - 1;
            return i;
        }

        public java.lang.String toString() {
            return "LayoutState{mAvailable=" + this.f2398 + ", mFlexLinePosition=" + this.f2396 + ", mPosition=" + this.f2400 + ", mOffset=" + this.f2402 + ", mScrollingOffset=" + this.f2397 + ", mLastScrollDelta=" + this.f2399 + ", mItemDirection=" + this.f2393 + ", mLayoutDirection=" + this.f2394 + '}';
        }

        /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
        public final boolean m2689(androidx.recyclerview.widget.RecyclerView.C0401 c0401, java.util.List<com.google.android.flexbox.C0555> list) {
            int i;
            int i2 = this.f2400;
            return i2 >= 0 && i2 < c0401.m1870() && (i = this.f2396) >= 0 && i < list.size();
        }
    }

    public FlexboxLayoutManager(android.content.Context context) {
        this(context, 0, 1);
    }

    private boolean canViewBeRecycledFromEnd(android.view.View view, int i) {
        if (isMainAxisDirectionHorizontal() || !this.mIsRtl) {
            return this.mOrientationHelper.mo2225(view) >= this.mOrientationHelper.mo2217() - i;
        }
        return this.mOrientationHelper.mo2227(view) <= i;
    }

    private boolean canViewBeRecycledFromStart(android.view.View view, int i) {
        if (isMainAxisDirectionHorizontal() || !this.mIsRtl) {
            return this.mOrientationHelper.mo2227(view) <= i;
        }
        return this.mOrientationHelper.mo2217() - this.mOrientationHelper.mo2225(view) <= i;
    }

    private void clearFlexLines() {
        this.mFlexLines.clear();
        this.mAnchorInfo.m2657();
        this.mAnchorInfo.f2382 = 0;
    }

    private int computeScrollExtent(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (getChildCount() == 0) {
            return 0;
        }
        int iM1870 = c0401.m1870();
        ensureOrientationHelper();
        android.view.View viewFindFirstReferenceChild = findFirstReferenceChild(iM1870);
        android.view.View viewFindLastReferenceChild = findLastReferenceChild(iM1870);
        if (c0401.m1870() == 0 || viewFindFirstReferenceChild == null || viewFindLastReferenceChild == null) {
            return 0;
        }
        return java.lang.Math.min(this.mOrientationHelper.mo2222(), this.mOrientationHelper.mo2227(viewFindLastReferenceChild) - this.mOrientationHelper.mo2225(viewFindFirstReferenceChild));
    }

    private int computeScrollOffset(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (getChildCount() == 0) {
            return 0;
        }
        int iM1870 = c0401.m1870();
        android.view.View viewFindFirstReferenceChild = findFirstReferenceChild(iM1870);
        android.view.View viewFindLastReferenceChild = findLastReferenceChild(iM1870);
        if (c0401.m1870() != 0 && viewFindFirstReferenceChild != null && viewFindLastReferenceChild != null) {
            int position = getPosition(viewFindFirstReferenceChild);
            int position2 = getPosition(viewFindLastReferenceChild);
            int iAbs = java.lang.Math.abs(this.mOrientationHelper.mo2227(viewFindLastReferenceChild) - this.mOrientationHelper.mo2225(viewFindFirstReferenceChild));
            int[] iArr = this.mFlexboxHelper.f2424;
            int i = iArr[position];
            if (i != 0 && i != -1) {
                return java.lang.Math.round((i * (iAbs / ((iArr[position2] - i) + 1))) + (this.mOrientationHelper.mo2231() - this.mOrientationHelper.mo2225(viewFindFirstReferenceChild)));
            }
        }
        return 0;
    }

    private int computeScrollRange(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (getChildCount() == 0) {
            return 0;
        }
        int iM1870 = c0401.m1870();
        android.view.View viewFindFirstReferenceChild = findFirstReferenceChild(iM1870);
        android.view.View viewFindLastReferenceChild = findLastReferenceChild(iM1870);
        if (c0401.m1870() == 0 || viewFindFirstReferenceChild == null || viewFindLastReferenceChild == null) {
            return 0;
        }
        return (int) ((java.lang.Math.abs(this.mOrientationHelper.mo2227(viewFindLastReferenceChild) - this.mOrientationHelper.mo2225(viewFindFirstReferenceChild)) / ((findLastVisibleItemPosition() - findFirstVisibleItemPosition()) + 1)) * c0401.m1870());
    }

    private void ensureLayoutState() {
        if (this.mLayoutState == null) {
            this.mLayoutState = new com.google.android.flexbox.FlexboxLayoutManager.C0551();
        }
    }

    private void ensureOrientationHelper() {
        if (this.mOrientationHelper != null) {
            return;
        }
        if (isMainAxisDirectionHorizontal()) {
            if (this.mFlexWrap == 0) {
                this.mOrientationHelper = androidx.recyclerview.widget.AbstractC0452.m2216(this);
                this.mSubOrientationHelper = androidx.recyclerview.widget.AbstractC0452.m2215(this);
                return;
            } else {
                this.mOrientationHelper = androidx.recyclerview.widget.AbstractC0452.m2215(this);
                this.mSubOrientationHelper = androidx.recyclerview.widget.AbstractC0452.m2216(this);
                return;
            }
        }
        if (this.mFlexWrap == 0) {
            this.mOrientationHelper = androidx.recyclerview.widget.AbstractC0452.m2215(this);
            this.mSubOrientationHelper = androidx.recyclerview.widget.AbstractC0452.m2216(this);
        } else {
            this.mOrientationHelper = androidx.recyclerview.widget.AbstractC0452.m2216(this);
            this.mSubOrientationHelper = androidx.recyclerview.widget.AbstractC0452.m2215(this);
        }
    }

    private int fill(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401, com.google.android.flexbox.FlexboxLayoutManager.C0551 c0551) {
        if (c0551.f2397 != Integer.MIN_VALUE) {
            if (c0551.f2398 < 0) {
                com.google.android.flexbox.FlexboxLayoutManager.C0551.m2684(c0551, c0551.f2398);
            }
            recycleByLayoutState(c0411, c0551);
        }
        int i = c0551.f2398;
        int iM2702 = c0551.f2398;
        boolean zIsMainAxisDirectionHorizontal = isMainAxisDirectionHorizontal();
        int iLayoutFlexLine = 0;
        while (true) {
            if ((iM2702 <= 0 && !this.mLayoutState.f2395) || !c0551.m2689(c0401, this.mFlexLines)) {
                break;
            }
            com.google.android.flexbox.C0555 c0555 = this.mFlexLines.get(c0551.f2396);
            c0551.f2400 = c0555.f2408;
            iLayoutFlexLine += layoutFlexLine(c0555, c0551);
            if (zIsMainAxisDirectionHorizontal || !this.mIsRtl) {
                com.google.android.flexbox.FlexboxLayoutManager.C0551.m2672(c0551, c0555.m2702() * c0551.f2394);
            } else {
                com.google.android.flexbox.FlexboxLayoutManager.C0551.m2681(c0551, c0555.m2702() * c0551.f2394);
            }
            iM2702 -= c0555.m2702();
        }
        com.google.android.flexbox.FlexboxLayoutManager.C0551.m2668(c0551, iLayoutFlexLine);
        if (c0551.f2397 != Integer.MIN_VALUE) {
            com.google.android.flexbox.FlexboxLayoutManager.C0551.m2684(c0551, iLayoutFlexLine);
            if (c0551.f2398 < 0) {
                com.google.android.flexbox.FlexboxLayoutManager.C0551.m2684(c0551, c0551.f2398);
            }
            recycleByLayoutState(c0411, c0551);
        }
        return i - c0551.f2398;
    }

    private android.view.View findFirstReferenceChild(int i) {
        android.view.View viewFindReferenceChild = findReferenceChild(0, getChildCount(), i);
        if (viewFindReferenceChild == null) {
            return null;
        }
        int i2 = this.mFlexboxHelper.f2424[getPosition(viewFindReferenceChild)];
        if (i2 == -1) {
            return null;
        }
        return findFirstReferenceViewInLine(viewFindReferenceChild, this.mFlexLines.get(i2));
    }

    /* JADX WARN: Code duplicated, block: B:17:0x003b  */
    private android.view.View findFirstReferenceViewInLine(android.view.View view, com.google.android.flexbox.C0555 c0555) {
        boolean zIsMainAxisDirectionHorizontal = isMainAxisDirectionHorizontal();
        int i = c0555.f2405;
        for (int i2 = 1; i2 < i; i2++) {
            android.view.View childAt = getChildAt(i2);
            if (childAt != null && childAt.getVisibility() != 8) {
                if (!this.mIsRtl || zIsMainAxisDirectionHorizontal) {
                    if (this.mOrientationHelper.mo2225(view) > this.mOrientationHelper.mo2225(childAt)) {
                        view = childAt;
                    }
                } else if (this.mOrientationHelper.mo2227(view) < this.mOrientationHelper.mo2227(childAt)) {
                    view = childAt;
                }
            }
        }
        return view;
    }

    private android.view.View findLastReferenceChild(int i) {
        android.view.View viewFindReferenceChild = findReferenceChild(getChildCount() - 1, -1, i);
        if (viewFindReferenceChild == null) {
            return null;
        }
        return findLastReferenceViewInLine(viewFindReferenceChild, this.mFlexLines.get(this.mFlexboxHelper.f2424[getPosition(viewFindReferenceChild)]));
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0047  */
    private android.view.View findLastReferenceViewInLine(android.view.View view, com.google.android.flexbox.C0555 c0555) {
        boolean zIsMainAxisDirectionHorizontal = isMainAxisDirectionHorizontal();
        int childCount = (getChildCount() - c0555.f2405) - 1;
        for (int childCount2 = getChildCount() - 2; childCount2 > childCount; childCount2--) {
            android.view.View childAt = getChildAt(childCount2);
            if (childAt != null && childAt.getVisibility() != 8) {
                if (!this.mIsRtl || zIsMainAxisDirectionHorizontal) {
                    if (this.mOrientationHelper.mo2227(view) < this.mOrientationHelper.mo2227(childAt)) {
                        view = childAt;
                    }
                } else if (this.mOrientationHelper.mo2225(view) > this.mOrientationHelper.mo2225(childAt)) {
                    view = childAt;
                }
            }
        }
        return view;
    }

    private android.view.View findOneVisibleChild(int i, int i2, boolean z) {
        int i3 = i2 > i ? 1 : -1;
        while (i != i2) {
            android.view.View childAt = getChildAt(i);
            if (isViewVisible(childAt, z)) {
                return childAt;
            }
            i += i3;
        }
        return null;
    }

    private android.view.View findReferenceChild(int i, int i2, int i3) {
        int position;
        ensureOrientationHelper();
        ensureLayoutState();
        int iMo2231 = this.mOrientationHelper.mo2231();
        int iMo2221 = this.mOrientationHelper.mo2221();
        int i4 = i2 > i ? 1 : -1;
        android.view.View view = null;
        android.view.View view2 = null;
        while (i != i2) {
            android.view.View childAt = getChildAt(i);
            if (childAt != null && (position = getPosition(childAt)) >= 0 && position < i3) {
                if (((androidx.recyclerview.widget.RecyclerView.C0426) childAt.getLayoutParams()).m2036()) {
                    if (view2 == null) {
                        view2 = childAt;
                    }
                } else {
                    if (this.mOrientationHelper.mo2225(childAt) >= iMo2231 && this.mOrientationHelper.mo2227(childAt) <= iMo2221) {
                        return childAt;
                    }
                    if (view == null) {
                        view = childAt;
                    }
                }
            }
            i += i4;
        }
        return view != null ? view : view2;
    }

    private int fixLayoutEndGap(int i, androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401, boolean z) {
        int iHandleScrollingMainOrientation;
        int iMo2221;
        if (isMainAxisDirectionHorizontal() || !this.mIsRtl) {
            int iMo2222 = this.mOrientationHelper.mo2221() - i;
            if (iMo2222 <= 0) {
                return 0;
            }
            iHandleScrollingMainOrientation = -handleScrollingMainOrientation(-iMo2222, c0411, c0401);
        } else {
            int iMo2231 = i - this.mOrientationHelper.mo2231();
            if (iMo2231 <= 0) {
                return 0;
            }
            iHandleScrollingMainOrientation = handleScrollingMainOrientation(iMo2231, c0411, c0401);
        }
        int i2 = i + iHandleScrollingMainOrientation;
        if (!z || (iMo2221 = this.mOrientationHelper.mo2221() - i2) <= 0) {
            return iHandleScrollingMainOrientation;
        }
        this.mOrientationHelper.mo2219(iMo2221);
        return iMo2221 + iHandleScrollingMainOrientation;
    }

    private int fixLayoutStartGap(int i, androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401, boolean z) {
        int iHandleScrollingMainOrientation;
        int iMo2231;
        if (isMainAxisDirectionHorizontal() || !this.mIsRtl) {
            int iMo2232 = i - this.mOrientationHelper.mo2231();
            if (iMo2232 <= 0) {
                return 0;
            }
            iHandleScrollingMainOrientation = -handleScrollingMainOrientation(iMo2232, c0411, c0401);
        } else {
            int iMo2221 = this.mOrientationHelper.mo2221() - i;
            if (iMo2221 <= 0) {
                return 0;
            }
            iHandleScrollingMainOrientation = handleScrollingMainOrientation(-iMo2221, c0411, c0401);
        }
        int i2 = i + iHandleScrollingMainOrientation;
        if (!z || (iMo2231 = i2 - this.mOrientationHelper.mo2231()) <= 0) {
            return iHandleScrollingMainOrientation;
        }
        this.mOrientationHelper.mo2219(-iMo2231);
        return iHandleScrollingMainOrientation - iMo2231;
    }

    private int getChildBottom(android.view.View view) {
        return getDecoratedBottom(view) + ((android.view.ViewGroup.MarginLayoutParams) ((androidx.recyclerview.widget.RecyclerView.C0426) view.getLayoutParams())).bottomMargin;
    }

    private android.view.View getChildClosestToStart() {
        return getChildAt(0);
    }

    private int getChildLeft(android.view.View view) {
        return getDecoratedLeft(view) - ((android.view.ViewGroup.MarginLayoutParams) ((androidx.recyclerview.widget.RecyclerView.C0426) view.getLayoutParams())).leftMargin;
    }

    private int getChildRight(android.view.View view) {
        return getDecoratedRight(view) + ((android.view.ViewGroup.MarginLayoutParams) ((androidx.recyclerview.widget.RecyclerView.C0426) view.getLayoutParams())).rightMargin;
    }

    private int getChildTop(android.view.View view) {
        return getDecoratedTop(view) - ((android.view.ViewGroup.MarginLayoutParams) ((androidx.recyclerview.widget.RecyclerView.C0426) view.getLayoutParams())).topMargin;
    }

    private int handleScrollingMainOrientation(int i, androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (getChildCount() == 0 || i == 0) {
            return 0;
        }
        ensureOrientationHelper();
        int i2 = 1;
        this.mLayoutState.f2401 = true;
        boolean z = !isMainAxisDirectionHorizontal() && this.mIsRtl;
        if (!z ? i <= 0 : i >= 0) {
            i2 = -1;
        }
        int iAbs = java.lang.Math.abs(i);
        updateLayoutState(i2, iAbs);
        int iFill = this.mLayoutState.f2397 + fill(c0411, c0401, this.mLayoutState);
        if (iFill < 0) {
            return 0;
        }
        if (z) {
            if (iAbs > iFill) {
                i = (-i2) * iFill;
            }
        } else if (iAbs > iFill) {
            i = i2 * iFill;
        }
        this.mOrientationHelper.mo2219(-i);
        this.mLayoutState.f2399 = i;
        return i;
    }

    private int handleScrollingSubOrientation(int i) {
        if (getChildCount() == 0 || i == 0) {
            return 0;
        }
        ensureOrientationHelper();
        boolean zIsMainAxisDirectionHorizontal = isMainAxisDirectionHorizontal();
        android.view.View view = this.mParent;
        int width = zIsMainAxisDirectionHorizontal ? view.getWidth() : view.getHeight();
        int width2 = zIsMainAxisDirectionHorizontal ? getWidth() : getHeight();
        if (getLayoutDirection() == 1) {
            int iAbs = java.lang.Math.abs(i);
            if (i < 0) {
                return -java.lang.Math.min((width2 + this.mAnchorInfo.f2382) - width, iAbs);
            }
            if (this.mAnchorInfo.f2382 + i > 0) {
                return -this.mAnchorInfo.f2382;
            }
        } else {
            if (i > 0) {
                return java.lang.Math.min((width2 - this.mAnchorInfo.f2382) - width, i);
            }
            if (this.mAnchorInfo.f2382 + i < 0) {
                return -this.mAnchorInfo.f2382;
            }
        }
        return i;
    }

    private static boolean isMeasurementUpToDate(int i, int i2, int i3) {
        int mode = android.view.View.MeasureSpec.getMode(i2);
        int size = android.view.View.MeasureSpec.getSize(i2);
        if (i3 > 0 && i != i3) {
            return false;
        }
        if (mode == Integer.MIN_VALUE) {
            return size >= i;
        }
        if (mode != 0) {
            return mode == 1073741824 && size == i;
        }
        return true;
    }

    private boolean isViewVisible(android.view.View view, boolean z) {
        int paddingLeft = getPaddingLeft();
        int paddingTop = getPaddingTop();
        int width = getWidth() - getPaddingRight();
        int height = getHeight() - getPaddingBottom();
        int childLeft = getChildLeft(view);
        int childTop = getChildTop(view);
        int childRight = getChildRight(view);
        int childBottom = getChildBottom(view);
        boolean z2 = paddingLeft <= childLeft && width >= childRight;
        boolean z3 = childLeft >= width || childRight >= paddingLeft;
        boolean z4 = paddingTop <= childTop && height >= childBottom;
        boolean z5 = childTop >= height || childBottom >= paddingTop;
        if (z) {
            return z2 && z4;
        }
        return z3 && z5;
    }

    private int layoutFlexLine(com.google.android.flexbox.C0555 c0555, com.google.android.flexbox.FlexboxLayoutManager.C0551 c0551) {
        return isMainAxisDirectionHorizontal() ? layoutFlexLineMainAxisHorizontal(c0555, c0551) : layoutFlexLineMainAxisVertical(c0555, c0551);
    }

    /* JADX WARN: Code duplicated, block: B:40:0x00cc  */
    /* JADX WARN: Code duplicated, block: B:42:0x00d3  */
    /* JADX WARN: Code duplicated, block: B:43:0x00d7  */
    /* JADX WARN: Code duplicated, block: B:45:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:47:0x00e7  */
    /* JADX WARN: Code duplicated, block: B:50:0x0110  */
    /* JADX WARN: Code duplicated, block: B:53:0x0131  */
    /* JADX WARN: Code duplicated, block: B:54:0x0149  */
    private int layoutFlexLineMainAxisHorizontal(com.google.android.flexbox.C0555 c0555, com.google.android.flexbox.FlexboxLayoutManager.C0551 c0551) {
        float f;
        float f2;
        float f3;
        float measuredWidth;
        float measuredWidth2;
        float fMax;
        int iM2700;
        int i;
        int i2;
        float f4;
        android.view.View flexItemAt;
        float f5;
        int iM2706;
        int iM2714;
        com.google.android.flexbox.FlexboxLayoutManager.C0548 c0548;
        float leftDecorationWidth;
        float rightDecorationWidth;
        int topDecorationHeight;
        com.google.android.flexbox.C0555 c0556 = c0555;
        int paddingLeft = getPaddingLeft();
        int paddingRight = getPaddingRight();
        int width = getWidth();
        int i3 = c0551.f2402;
        if (c0551.f2394 == -1) {
            i3 -= c0556.f2415;
        }
        int i4 = i3;
        int i5 = c0551.f2400;
        int i6 = this.mJustifyContent;
        int i7 = 1;
        if (i6 == 0) {
            f = paddingLeft;
            f2 = width - paddingRight;
        } else {
            if (i6 != 1) {
                if (i6 == 2) {
                    int i8 = c0556.f2422;
                    f = paddingLeft + ((width - i8) / 2.0f);
                    f2 = (width - paddingRight) - ((width - i8) / 2.0f);
                } else if (i6 == 3) {
                    f = paddingLeft;
                    int i9 = c0556.f2405;
                    f3 = (width - c0556.f2422) / (i9 != 1 ? i9 - 1 : 1.0f);
                    f2 = width - paddingRight;
                } else if (i6 == 4) {
                    int i10 = c0556.f2405;
                    f3 = i10 != 0 ? (width - c0556.f2422) / i10 : 0.0f;
                    float f6 = f3 / 2.0f;
                    f = paddingLeft + f6;
                    f2 = (width - paddingRight) - f6;
                } else {
                    if (i6 != 5) {
                        throw new java.lang.IllegalStateException("Invalid justifyContent is set: " + this.mJustifyContent);
                    }
                    int i11 = c0556.f2405;
                    f3 = i11 != 0 ? (width - c0556.f2422) / (i11 + 1) : 0.0f;
                    f = paddingLeft + f3;
                    f2 = (width - paddingRight) - f3;
                }
                measuredWidth = f - this.mAnchorInfo.f2382;
                measuredWidth2 = f2 - this.mAnchorInfo.f2382;
                fMax = java.lang.Math.max(f3, 0.0f);
                iM2700 = c0556.m2700();
                i = 0;
                i2 = i5;
                while (i2 < i5 + iM2700) {
                    f4 = measuredWidth2;
                    flexItemAt = getFlexItemAt(i2);
                    if (flexItemAt == null) {
                        measuredWidth2 = f4;
                        f5 = fMax;
                    } else {
                        if (c0551.f2394 == i7) {
                            calculateItemDecorationsForChild(flexItemAt, TEMP_RECT);
                            addView(flexItemAt);
                        } else {
                            calculateItemDecorationsForChild(flexItemAt, TEMP_RECT);
                            addView(flexItemAt, i);
                            i++;
                        }
                        int i12 = i;
                        com.google.android.flexbox.C0557 c0557 = this.mFlexboxHelper;
                        f5 = fMax;
                        long j = c0557.f2426[i2];
                        iM2706 = c0557.m2706(j);
                        iM2714 = this.mFlexboxHelper.m2714(j);
                        c0548 = (com.google.android.flexbox.FlexboxLayoutManager.C0548) flexItemAt.getLayoutParams();
                        if (shouldMeasureChild(flexItemAt, iM2706, iM2714, c0548)) {
                            flexItemAt.measure(iM2706, iM2714);
                        }
                        leftDecorationWidth = measuredWidth + ((android.view.ViewGroup.MarginLayoutParams) c0548).leftMargin + getLeftDecorationWidth(flexItemAt);
                        rightDecorationWidth = f4 - (((android.view.ViewGroup.MarginLayoutParams) c0548).rightMargin + getRightDecorationWidth(flexItemAt));
                        topDecorationHeight = i4 + getTopDecorationHeight(flexItemAt);
                        if (this.mIsRtl) {
                            this.mFlexboxHelper.m2709(flexItemAt, c0556, java.lang.Math.round(rightDecorationWidth) - flexItemAt.getMeasuredWidth(), topDecorationHeight, java.lang.Math.round(rightDecorationWidth), flexItemAt.getMeasuredHeight() + topDecorationHeight);
                        } else {
                            this.mFlexboxHelper.m2709(flexItemAt, c0555, java.lang.Math.round(leftDecorationWidth), topDecorationHeight, flexItemAt.getMeasuredWidth() + java.lang.Math.round(leftDecorationWidth), topDecorationHeight + flexItemAt.getMeasuredHeight());
                        }
                        measuredWidth = leftDecorationWidth + flexItemAt.getMeasuredWidth() + ((android.view.ViewGroup.MarginLayoutParams) c0548).rightMargin + getRightDecorationWidth(flexItemAt) + f5;
                        i = i12;
                        measuredWidth2 = rightDecorationWidth - (((flexItemAt.getMeasuredWidth() + ((android.view.ViewGroup.MarginLayoutParams) c0548).leftMargin) + getLeftDecorationWidth(flexItemAt)) + f5);
                    }
                    i2++;
                    c0556 = c0555;
                    fMax = f5;
                    i7 = 1;
                }
                com.google.android.flexbox.FlexboxLayoutManager.C0551.m2669(c0551, this.mLayoutState.f2394);
                return c0555.m2702();
            }
            int i13 = c0556.f2422;
            float f7 = (width - i13) + paddingRight;
            f2 = i13 - paddingLeft;
            f = f7;
        }
        f3 = 0.0f;
        measuredWidth = f - this.mAnchorInfo.f2382;
        measuredWidth2 = f2 - this.mAnchorInfo.f2382;
        fMax = java.lang.Math.max(f3, 0.0f);
        iM2700 = c0556.m2700();
        i = 0;
        i2 = i5;
        while (i2 < i5 + iM2700) {
            f4 = measuredWidth2;
            flexItemAt = getFlexItemAt(i2);
            if (flexItemAt == null) {
                measuredWidth2 = f4;
                f5 = fMax;
            } else {
                if (c0551.f2394 == i7) {
                    calculateItemDecorationsForChild(flexItemAt, TEMP_RECT);
                    addView(flexItemAt);
                } else {
                    calculateItemDecorationsForChild(flexItemAt, TEMP_RECT);
                    addView(flexItemAt, i);
                    i++;
                }
                int i14 = i;
                com.google.android.flexbox.C0557 c0558 = this.mFlexboxHelper;
                f5 = fMax;
                long j2 = c0558.f2426[i2];
                iM2706 = c0558.m2706(j2);
                iM2714 = this.mFlexboxHelper.m2714(j2);
                c0548 = (com.google.android.flexbox.FlexboxLayoutManager.C0548) flexItemAt.getLayoutParams();
                if (shouldMeasureChild(flexItemAt, iM2706, iM2714, c0548)) {
                    flexItemAt.measure(iM2706, iM2714);
                }
                leftDecorationWidth = measuredWidth + ((android.view.ViewGroup.MarginLayoutParams) c0548).leftMargin + getLeftDecorationWidth(flexItemAt);
                rightDecorationWidth = f4 - (((android.view.ViewGroup.MarginLayoutParams) c0548).rightMargin + getRightDecorationWidth(flexItemAt));
                topDecorationHeight = i4 + getTopDecorationHeight(flexItemAt);
                if (this.mIsRtl) {
                    this.mFlexboxHelper.m2709(flexItemAt, c0556, java.lang.Math.round(rightDecorationWidth) - flexItemAt.getMeasuredWidth(), topDecorationHeight, java.lang.Math.round(rightDecorationWidth), flexItemAt.getMeasuredHeight() + topDecorationHeight);
                } else {
                    this.mFlexboxHelper.m2709(flexItemAt, c0555, java.lang.Math.round(leftDecorationWidth), topDecorationHeight, flexItemAt.getMeasuredWidth() + java.lang.Math.round(leftDecorationWidth), topDecorationHeight + flexItemAt.getMeasuredHeight());
                }
                measuredWidth = leftDecorationWidth + flexItemAt.getMeasuredWidth() + ((android.view.ViewGroup.MarginLayoutParams) c0548).rightMargin + getRightDecorationWidth(flexItemAt) + f5;
                i = i14;
                measuredWidth2 = rightDecorationWidth - (((flexItemAt.getMeasuredWidth() + ((android.view.ViewGroup.MarginLayoutParams) c0548).leftMargin) + getLeftDecorationWidth(flexItemAt)) + f5);
            }
            i2++;
            c0556 = c0555;
            fMax = f5;
            i7 = 1;
        }
        com.google.android.flexbox.FlexboxLayoutManager.C0551.m2669(c0551, this.mLayoutState.f2394);
        return c0555.m2702();
    }

    /* JADX WARN: Code duplicated, block: B:40:0x00d2  */
    /* JADX WARN: Code duplicated, block: B:42:0x00d9  */
    /* JADX WARN: Code duplicated, block: B:43:0x00e0  */
    /* JADX WARN: Code duplicated, block: B:45:0x00ff  */
    /* JADX WARN: Code duplicated, block: B:48:0x011d  */
    /* JADX WARN: Code duplicated, block: B:50:0x0128  */
    /* JADX WARN: Code duplicated, block: B:53:0x0142  */
    /* JADX WARN: Code duplicated, block: B:55:0x0146  */
    /* JADX WARN: Code duplicated, block: B:56:0x0164  */
    /* JADX WARN: Code duplicated, block: B:57:0x0181  */
    /* JADX WARN: Code duplicated, block: B:59:0x0187  */
    /* JADX WARN: Code duplicated, block: B:60:0x01a4  */
    private int layoutFlexLineMainAxisVertical(com.google.android.flexbox.C0555 c0555, com.google.android.flexbox.FlexboxLayoutManager.C0551 c0551) {
        float f;
        float f2;
        float f3;
        float measuredHeight;
        float measuredHeight2;
        float fMax;
        int iM2700;
        int i;
        int i2;
        float f4;
        android.view.View flexItemAt;
        float f5;
        int iM2706;
        int iM2714;
        com.google.android.flexbox.FlexboxLayoutManager.C0548 c0548;
        float topDecorationHeight;
        float bottomDecorationHeight;
        int leftDecorationWidth;
        int rightDecorationWidth;
        boolean z;
        boolean z2;
        com.google.android.flexbox.C0555 c0556 = c0555;
        int paddingTop = getPaddingTop();
        int paddingBottom = getPaddingBottom();
        int height = getHeight();
        int i3 = c0551.f2402;
        int i4 = c0551.f2402;
        if (c0551.f2394 == -1) {
            int i5 = c0556.f2415;
            i3 -= i5;
            i4 += i5;
        }
        int i6 = i3;
        int i7 = i4;
        int i8 = c0551.f2400;
        int i9 = this.mJustifyContent;
        boolean z3 = true;
        if (i9 == 0) {
            f = paddingTop;
            f2 = height - paddingBottom;
        } else {
            if (i9 != 1) {
                if (i9 == 2) {
                    int i10 = c0556.f2422;
                    f = paddingTop + ((height - i10) / 2.0f);
                    f2 = (height - paddingBottom) - ((height - i10) / 2.0f);
                } else if (i9 == 3) {
                    f = paddingTop;
                    int i11 = c0556.f2405;
                    f3 = (height - c0556.f2422) / (i11 != 1 ? i11 - 1 : 1.0f);
                    f2 = height - paddingBottom;
                } else if (i9 == 4) {
                    int i12 = c0556.f2405;
                    f3 = i12 != 0 ? (height - c0556.f2422) / i12 : 0.0f;
                    float f6 = f3 / 2.0f;
                    f = paddingTop + f6;
                    f2 = (height - paddingBottom) - f6;
                } else {
                    if (i9 != 5) {
                        throw new java.lang.IllegalStateException("Invalid justifyContent is set: " + this.mJustifyContent);
                    }
                    int i13 = c0556.f2405;
                    f3 = i13 != 0 ? (height - c0556.f2422) / (i13 + 1) : 0.0f;
                    f = paddingTop + f3;
                    f2 = (height - paddingBottom) - f3;
                }
                measuredHeight = f - this.mAnchorInfo.f2382;
                measuredHeight2 = f2 - this.mAnchorInfo.f2382;
                fMax = java.lang.Math.max(f3, 0.0f);
                iM2700 = c0556.m2700();
                i = 0;
                i2 = i8;
                while (i2 < i8 + iM2700) {
                    f4 = measuredHeight2;
                    flexItemAt = getFlexItemAt(i2);
                    if (flexItemAt == null) {
                        measuredHeight2 = f4;
                        z2 = z3;
                        f5 = fMax;
                    } else {
                        com.google.android.flexbox.C0557 c0557 = this.mFlexboxHelper;
                        f5 = fMax;
                        long j = c0557.f2426[i2];
                        iM2706 = c0557.m2706(j);
                        iM2714 = this.mFlexboxHelper.m2714(j);
                        c0548 = (com.google.android.flexbox.FlexboxLayoutManager.C0548) flexItemAt.getLayoutParams();
                        if (shouldMeasureChild(flexItemAt, iM2706, iM2714, c0548)) {
                            flexItemAt.measure(iM2706, iM2714);
                        }
                        topDecorationHeight = measuredHeight + ((android.view.ViewGroup.MarginLayoutParams) c0548).topMargin + getTopDecorationHeight(flexItemAt);
                        bottomDecorationHeight = f4 - (((android.view.ViewGroup.MarginLayoutParams) c0548).rightMargin + getBottomDecorationHeight(flexItemAt));
                        if (c0551.f2394 == 1) {
                            calculateItemDecorationsForChild(flexItemAt, TEMP_RECT);
                            addView(flexItemAt);
                        } else {
                            calculateItemDecorationsForChild(flexItemAt, TEMP_RECT);
                            addView(flexItemAt, i);
                            i++;
                        }
                        int i14 = i;
                        leftDecorationWidth = getLeftDecorationWidth(flexItemAt) + i6;
                        rightDecorationWidth = i7 - getRightDecorationWidth(flexItemAt);
                        z = this.mIsRtl;
                        if (z) {
                            z2 = true;
                            if (this.mFromBottomToTop) {
                                this.mFlexboxHelper.m2749(flexItemAt, c0555, z, leftDecorationWidth, java.lang.Math.round(bottomDecorationHeight) - flexItemAt.getMeasuredHeight(), leftDecorationWidth + flexItemAt.getMeasuredWidth(), java.lang.Math.round(bottomDecorationHeight));
                            } else {
                                this.mFlexboxHelper.m2749(flexItemAt, c0555, z, leftDecorationWidth, java.lang.Math.round(topDecorationHeight), leftDecorationWidth + flexItemAt.getMeasuredWidth(), flexItemAt.getMeasuredHeight() + java.lang.Math.round(topDecorationHeight));
                            }
                        } else if (this.mFromBottomToTop) {
                            z2 = true;
                            this.mFlexboxHelper.m2749(flexItemAt, c0556, z, rightDecorationWidth - flexItemAt.getMeasuredWidth(), java.lang.Math.round(bottomDecorationHeight) - flexItemAt.getMeasuredHeight(), rightDecorationWidth, java.lang.Math.round(bottomDecorationHeight));
                        } else {
                            z2 = true;
                            this.mFlexboxHelper.m2749(flexItemAt, c0555, z, rightDecorationWidth - flexItemAt.getMeasuredWidth(), java.lang.Math.round(topDecorationHeight), rightDecorationWidth, flexItemAt.getMeasuredHeight() + java.lang.Math.round(topDecorationHeight));
                        }
                        measuredHeight = topDecorationHeight + flexItemAt.getMeasuredHeight() + ((android.view.ViewGroup.MarginLayoutParams) c0548).topMargin + getBottomDecorationHeight(flexItemAt) + f5;
                        i = i14;
                        measuredHeight2 = bottomDecorationHeight - (((flexItemAt.getMeasuredHeight() + ((android.view.ViewGroup.MarginLayoutParams) c0548).bottomMargin) + getTopDecorationHeight(flexItemAt)) + f5);
                    }
                    i2++;
                    c0556 = c0555;
                    fMax = f5;
                    z3 = z2;
                }
                com.google.android.flexbox.FlexboxLayoutManager.C0551.m2669(c0551, this.mLayoutState.f2394);
                return c0555.m2702();
            }
            int i15 = c0556.f2422;
            float f7 = (height - i15) + paddingBottom;
            f2 = i15 - paddingTop;
            f = f7;
        }
        f3 = 0.0f;
        measuredHeight = f - this.mAnchorInfo.f2382;
        measuredHeight2 = f2 - this.mAnchorInfo.f2382;
        fMax = java.lang.Math.max(f3, 0.0f);
        iM2700 = c0556.m2700();
        i = 0;
        i2 = i8;
        while (i2 < i8 + iM2700) {
            f4 = measuredHeight2;
            flexItemAt = getFlexItemAt(i2);
            if (flexItemAt == null) {
                measuredHeight2 = f4;
                z2 = z3;
                f5 = fMax;
            } else {
                com.google.android.flexbox.C0557 c0558 = this.mFlexboxHelper;
                f5 = fMax;
                long j2 = c0558.f2426[i2];
                iM2706 = c0558.m2706(j2);
                iM2714 = this.mFlexboxHelper.m2714(j2);
                c0548 = (com.google.android.flexbox.FlexboxLayoutManager.C0548) flexItemAt.getLayoutParams();
                if (shouldMeasureChild(flexItemAt, iM2706, iM2714, c0548)) {
                    flexItemAt.measure(iM2706, iM2714);
                }
                topDecorationHeight = measuredHeight + ((android.view.ViewGroup.MarginLayoutParams) c0548).topMargin + getTopDecorationHeight(flexItemAt);
                bottomDecorationHeight = f4 - (((android.view.ViewGroup.MarginLayoutParams) c0548).rightMargin + getBottomDecorationHeight(flexItemAt));
                if (c0551.f2394 == 1) {
                    calculateItemDecorationsForChild(flexItemAt, TEMP_RECT);
                    addView(flexItemAt);
                } else {
                    calculateItemDecorationsForChild(flexItemAt, TEMP_RECT);
                    addView(flexItemAt, i);
                    i++;
                }
                int i16 = i;
                leftDecorationWidth = getLeftDecorationWidth(flexItemAt) + i6;
                rightDecorationWidth = i7 - getRightDecorationWidth(flexItemAt);
                z = this.mIsRtl;
                if (z) {
                    z2 = true;
                    if (this.mFromBottomToTop) {
                        this.mFlexboxHelper.m2749(flexItemAt, c0555, z, leftDecorationWidth, java.lang.Math.round(bottomDecorationHeight) - flexItemAt.getMeasuredHeight(), leftDecorationWidth + flexItemAt.getMeasuredWidth(), java.lang.Math.round(bottomDecorationHeight));
                    } else {
                        this.mFlexboxHelper.m2749(flexItemAt, c0555, z, leftDecorationWidth, java.lang.Math.round(topDecorationHeight), leftDecorationWidth + flexItemAt.getMeasuredWidth(), flexItemAt.getMeasuredHeight() + java.lang.Math.round(topDecorationHeight));
                    }
                } else if (this.mFromBottomToTop) {
                    z2 = true;
                    this.mFlexboxHelper.m2749(flexItemAt, c0556, z, rightDecorationWidth - flexItemAt.getMeasuredWidth(), java.lang.Math.round(bottomDecorationHeight) - flexItemAt.getMeasuredHeight(), rightDecorationWidth, java.lang.Math.round(bottomDecorationHeight));
                } else {
                    z2 = true;
                    this.mFlexboxHelper.m2749(flexItemAt, c0555, z, rightDecorationWidth - flexItemAt.getMeasuredWidth(), java.lang.Math.round(topDecorationHeight), rightDecorationWidth, flexItemAt.getMeasuredHeight() + java.lang.Math.round(topDecorationHeight));
                }
                measuredHeight = topDecorationHeight + flexItemAt.getMeasuredHeight() + ((android.view.ViewGroup.MarginLayoutParams) c0548).topMargin + getBottomDecorationHeight(flexItemAt) + f5;
                i = i16;
                measuredHeight2 = bottomDecorationHeight - (((flexItemAt.getMeasuredHeight() + ((android.view.ViewGroup.MarginLayoutParams) c0548).bottomMargin) + getTopDecorationHeight(flexItemAt)) + f5);
            }
            i2++;
            c0556 = c0555;
            fMax = f5;
            z3 = z2;
        }
        com.google.android.flexbox.FlexboxLayoutManager.C0551.m2669(c0551, this.mLayoutState.f2394);
        return c0555.m2702();
    }

    private void recycleByLayoutState(androidx.recyclerview.widget.RecyclerView.C0411 c0411, com.google.android.flexbox.FlexboxLayoutManager.C0551 c0551) {
        if (c0551.f2401) {
            if (c0551.f2394 == -1) {
                recycleFlexLinesFromEnd(c0411, c0551);
            } else {
                recycleFlexLinesFromStart(c0411, c0551);
            }
        }
    }

    private void recycleChildren(androidx.recyclerview.widget.RecyclerView.C0411 c0411, int i, int i2) {
        while (i2 >= i) {
            removeAndRecycleViewAt(i2, c0411);
            i2--;
        }
    }

    private void recycleFlexLinesFromEnd(androidx.recyclerview.widget.RecyclerView.C0411 c0411, com.google.android.flexbox.FlexboxLayoutManager.C0551 c0551) {
        int childCount;
        int i;
        android.view.View childAt;
        int i2;
        if (c0551.f2397 < 0 || (childCount = getChildCount()) == 0 || (childAt = getChildAt((i = childCount - 1))) == null || (i2 = this.mFlexboxHelper.f2424[getPosition(childAt)]) == -1) {
            return;
        }
        com.google.android.flexbox.C0555 c0555 = this.mFlexLines.get(i2);
        for (int i3 = i; i3 >= 0; i3--) {
            android.view.View childAt2 = getChildAt(i3);
            if (childAt2 != null) {
                if (!canViewBeRecycledFromEnd(childAt2, c0551.f2397)) {
                    break;
                }
                if (c0555.f2408 != getPosition(childAt2)) {
                    continue;
                } else if (i2 <= 0) {
                    childCount = i3;
                    break;
                } else {
                    i2 += c0551.f2394;
                    c0555 = this.mFlexLines.get(i2);
                    childCount = i3;
                }
            }
        }
        recycleChildren(c0411, childCount, i);
    }

    private void recycleFlexLinesFromStart(androidx.recyclerview.widget.RecyclerView.C0411 c0411, com.google.android.flexbox.FlexboxLayoutManager.C0551 c0551) {
        int childCount;
        android.view.View childAt;
        if (c0551.f2397 < 0 || (childCount = getChildCount()) == 0 || (childAt = getChildAt(0)) == null) {
            return;
        }
        int i = this.mFlexboxHelper.f2424[getPosition(childAt)];
        int i2 = -1;
        if (i == -1) {
            return;
        }
        com.google.android.flexbox.C0555 c0555 = this.mFlexLines.get(i);
        for (int i3 = 0; i3 < childCount; i3++) {
            android.view.View childAt2 = getChildAt(i3);
            if (childAt2 != null) {
                if (!canViewBeRecycledFromStart(childAt2, c0551.f2397)) {
                    break;
                }
                if (c0555.f2406 != getPosition(childAt2)) {
                    continue;
                } else if (i >= this.mFlexLines.size() - 1) {
                    i2 = i3;
                    break;
                } else {
                    i += c0551.f2394;
                    c0555 = this.mFlexLines.get(i);
                    i2 = i3;
                }
            }
        }
        recycleChildren(c0411, 0, i2);
    }

    private void resolveInfiniteAmount() {
        int heightMode = isMainAxisDirectionHorizontal() ? getHeightMode() : getWidthMode();
        this.mLayoutState.f2395 = heightMode == 0 || heightMode == Integer.MIN_VALUE;
    }

    private void resolveLayoutDirection() {
        int layoutDirection = getLayoutDirection();
        int i = this.mFlexDirection;
        if (i == 0) {
            this.mIsRtl = layoutDirection == 1;
            this.mFromBottomToTop = this.mFlexWrap == 2;
            return;
        }
        if (i == 1) {
            this.mIsRtl = layoutDirection != 1;
            this.mFromBottomToTop = this.mFlexWrap == 2;
            return;
        }
        if (i == 2) {
            boolean z = layoutDirection == 1;
            this.mIsRtl = z;
            if (this.mFlexWrap == 2) {
                this.mIsRtl = !z;
            }
            this.mFromBottomToTop = false;
            return;
        }
        if (i != 3) {
            this.mIsRtl = false;
            this.mFromBottomToTop = false;
            return;
        }
        boolean z2 = layoutDirection == 1;
        this.mIsRtl = z2;
        if (this.mFlexWrap == 2) {
            this.mIsRtl = !z2;
        }
        this.mFromBottomToTop = true;
    }

    private boolean shouldMeasureChild(android.view.View view, int i, int i2, androidx.recyclerview.widget.RecyclerView.C0426 c0426) {
        return (!view.isLayoutRequested() && isMeasurementCacheEnabled() && isMeasurementUpToDate(view.getWidth(), i, ((android.view.ViewGroup.MarginLayoutParams) c0426).width) && isMeasurementUpToDate(view.getHeight(), i2, ((android.view.ViewGroup.MarginLayoutParams) c0426).height)) ? false : true;
    }

    private boolean updateAnchorFromChildren(androidx.recyclerview.widget.RecyclerView.C0401 c0401, com.google.android.flexbox.FlexboxLayoutManager.C0547 c0547) {
        if (getChildCount() == 0) {
            return false;
        }
        android.view.View viewFindLastReferenceChild = c0547.f2383 ? findLastReferenceChild(c0401.m1870()) : findFirstReferenceChild(c0401.m1870());
        if (viewFindLastReferenceChild == null) {
            return false;
        }
        c0547.m2656(viewFindLastReferenceChild);
        if (c0401.m1876() || !supportsPredictiveItemAnimations()) {
            return true;
        }
        if (this.mOrientationHelper.mo2225(viewFindLastReferenceChild) < this.mOrientationHelper.mo2221() && this.mOrientationHelper.mo2227(viewFindLastReferenceChild) >= this.mOrientationHelper.mo2231()) {
            return true;
        }
        c0547.f2378 = c0547.f2383 ? this.mOrientationHelper.mo2221() : this.mOrientationHelper.mo2231();
        return true;
    }

    private boolean updateAnchorFromPendingState(androidx.recyclerview.widget.RecyclerView.C0401 c0401, com.google.android.flexbox.FlexboxLayoutManager.C0547 c0547, com.google.android.flexbox.FlexboxLayoutManager.C0552 c0552) {
        int i;
        android.view.View childAt;
        if (!c0401.m1876() && (i = this.mPendingScrollPosition) != -1) {
            if (i >= 0 && i < c0401.m1870()) {
                c0547.f2380 = this.mPendingScrollPosition;
                c0547.f2377 = this.mFlexboxHelper.f2424[c0547.f2380];
                com.google.android.flexbox.FlexboxLayoutManager.C0552 c0553 = this.mPendingSavedState;
                if (c0553 != null && c0553.m2697(c0401.m1870())) {
                    c0547.f2378 = this.mOrientationHelper.mo2231() + c0552.f2404;
                    c0547.f2381 = true;
                    c0547.f2377 = -1;
                    return true;
                }
                if (this.mPendingScrollPositionOffset != Integer.MIN_VALUE) {
                    if (isMainAxisDirectionHorizontal() || !this.mIsRtl) {
                        c0547.f2378 = this.mOrientationHelper.mo2231() + this.mPendingScrollPositionOffset;
                    } else {
                        c0547.f2378 = this.mPendingScrollPositionOffset - this.mOrientationHelper.mo2230();
                    }
                    return true;
                }
                android.view.View viewFindViewByPosition = findViewByPosition(this.mPendingScrollPosition);
                if (viewFindViewByPosition == null) {
                    if (getChildCount() > 0 && (childAt = getChildAt(0)) != null) {
                        c0547.f2383 = this.mPendingScrollPosition < getPosition(childAt);
                    }
                    c0547.m2655();
                } else {
                    if (this.mOrientationHelper.mo2232(viewFindViewByPosition) > this.mOrientationHelper.mo2222()) {
                        c0547.m2655();
                        return true;
                    }
                    if (this.mOrientationHelper.mo2225(viewFindViewByPosition) - this.mOrientationHelper.mo2231() < 0) {
                        c0547.f2378 = this.mOrientationHelper.mo2231();
                        c0547.f2383 = false;
                        return true;
                    }
                    if (this.mOrientationHelper.mo2221() - this.mOrientationHelper.mo2227(viewFindViewByPosition) < 0) {
                        c0547.f2378 = this.mOrientationHelper.mo2221();
                        c0547.f2383 = true;
                        return true;
                    }
                    c0547.f2378 = c0547.f2383 ? this.mOrientationHelper.mo2227(viewFindViewByPosition) + this.mOrientationHelper.m2220() : this.mOrientationHelper.mo2225(viewFindViewByPosition);
                }
                return true;
            }
            this.mPendingScrollPosition = -1;
            this.mPendingScrollPositionOffset = Integer.MIN_VALUE;
        }
        return false;
    }

    private void updateAnchorInfoForLayout(androidx.recyclerview.widget.RecyclerView.C0401 c0401, com.google.android.flexbox.FlexboxLayoutManager.C0547 c0547) {
        if (updateAnchorFromPendingState(c0401, c0547, this.mPendingSavedState) || updateAnchorFromChildren(c0401, c0547)) {
            return;
        }
        c0547.m2655();
        c0547.f2380 = 0;
        c0547.f2377 = 0;
    }

    private void updateDirtyPosition(int i) {
        if (i >= findLastVisibleItemPosition()) {
            return;
        }
        int childCount = getChildCount();
        this.mFlexboxHelper.m2738(childCount);
        this.mFlexboxHelper.m2741(childCount);
        this.mFlexboxHelper.m2733(childCount);
        if (i >= this.mFlexboxHelper.f2424.length) {
            return;
        }
        this.mDirtyPosition = i;
        android.view.View childClosestToStart = getChildClosestToStart();
        if (childClosestToStart == null) {
            return;
        }
        this.mPendingScrollPosition = getPosition(childClosestToStart);
        if (isMainAxisDirectionHorizontal() || !this.mIsRtl) {
            this.mPendingScrollPositionOffset = this.mOrientationHelper.mo2225(childClosestToStart) - this.mOrientationHelper.mo2231();
        } else {
            this.mPendingScrollPositionOffset = this.mOrientationHelper.mo2227(childClosestToStart) + this.mOrientationHelper.mo2230();
        }
    }

    private void updateFlexLines(int i) {
        int i2;
        int i3;
        int iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(getWidth(), getWidthMode());
        int iMakeMeasureSpec2 = android.view.View.MeasureSpec.makeMeasureSpec(getHeight(), getHeightMode());
        int width = getWidth();
        int height = getHeight();
        boolean z = false;
        if (isMainAxisDirectionHorizontal()) {
            int i4 = this.mLastWidth;
            if (i4 != Integer.MIN_VALUE && i4 != width) {
                z = true;
            }
            i2 = this.mLayoutState.f2395 ? this.mContext.getResources().getDisplayMetrics().heightPixels : this.mLayoutState.f2398;
        } else {
            int i5 = this.mLastHeight;
            if (i5 != Integer.MIN_VALUE && i5 != height) {
                z = true;
            }
            i2 = this.mLayoutState.f2395 ? this.mContext.getResources().getDisplayMetrics().widthPixels : this.mLayoutState.f2398;
        }
        int i6 = i2;
        this.mLastWidth = width;
        this.mLastHeight = height;
        int i7 = this.mDirtyPosition;
        if (i7 == -1 && (this.mPendingScrollPosition != -1 || z)) {
            if (this.mAnchorInfo.f2383) {
                return;
            }
            this.mFlexLines.clear();
            this.mFlexLinesResult.m2756();
            if (isMainAxisDirectionHorizontal()) {
                this.mFlexboxHelper.m2755(this.mFlexLinesResult, iMakeMeasureSpec, iMakeMeasureSpec2, i6, this.mAnchorInfo.f2380, this.mFlexLines);
            } else {
                this.mFlexboxHelper.m2705(this.mFlexLinesResult, iMakeMeasureSpec, iMakeMeasureSpec2, i6, this.mAnchorInfo.f2380, this.mFlexLines);
            }
            this.mFlexLines = this.mFlexLinesResult.f2429;
            this.mFlexboxHelper.m2708(iMakeMeasureSpec, iMakeMeasureSpec2);
            this.mFlexboxHelper.m2727();
            com.google.android.flexbox.FlexboxLayoutManager.C0547 c0547 = this.mAnchorInfo;
            c0547.f2377 = this.mFlexboxHelper.f2424[c0547.f2380];
            this.mLayoutState.f2396 = this.mAnchorInfo.f2377;
            return;
        }
        int iMin = i7 != -1 ? java.lang.Math.min(i7, this.mAnchorInfo.f2380) : this.mAnchorInfo.f2380;
        this.mFlexLinesResult.m2756();
        if (!isMainAxisDirectionHorizontal()) {
            i3 = iMin;
            if (this.mFlexLines.size() > 0) {
                this.mFlexboxHelper.m2751(this.mFlexLines, i3);
                iMin = i3;
                this.mFlexboxHelper.m2722(this.mFlexLinesResult, iMakeMeasureSpec2, iMakeMeasureSpec, i6, iMin, this.mAnchorInfo.f2380, this.mFlexLines);
                iMakeMeasureSpec2 = iMakeMeasureSpec2;
                iMakeMeasureSpec = iMakeMeasureSpec;
                i3 = iMin;
            } else {
                this.mFlexboxHelper.m2733(i);
                this.mFlexboxHelper.m2740(this.mFlexLinesResult, iMakeMeasureSpec, iMakeMeasureSpec2, i6, 0, this.mFlexLines);
            }
        } else if (this.mFlexLines.size() > 0) {
            this.mFlexboxHelper.m2751(this.mFlexLines, iMin);
            this.mFlexboxHelper.m2722(this.mFlexLinesResult, iMakeMeasureSpec, iMakeMeasureSpec2, i6, iMin, this.mAnchorInfo.f2380, this.mFlexLines);
            i3 = iMin;
        } else {
            i3 = iMin;
            this.mFlexboxHelper.m2733(i);
            this.mFlexboxHelper.m2744(this.mFlexLinesResult, iMakeMeasureSpec, iMakeMeasureSpec2, i6, 0, this.mFlexLines);
        }
        this.mFlexLines = this.mFlexLinesResult.f2429;
        this.mFlexboxHelper.m2750(iMakeMeasureSpec, iMakeMeasureSpec2, i3);
        this.mFlexboxHelper.m2720(i3);
    }

    private void updateLayoutState(int i, int i2) {
        this.mLayoutState.f2394 = i;
        boolean zIsMainAxisDirectionHorizontal = isMainAxisDirectionHorizontal();
        int iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(getWidth(), getWidthMode());
        int iMakeMeasureSpec2 = android.view.View.MeasureSpec.makeMeasureSpec(getHeight(), getHeightMode());
        boolean z = !zIsMainAxisDirectionHorizontal && this.mIsRtl;
        if (i == 1) {
            android.view.View childAt = getChildAt(getChildCount() - 1);
            if (childAt == null) {
                return;
            }
            this.mLayoutState.f2402 = this.mOrientationHelper.mo2227(childAt);
            int position = getPosition(childAt);
            android.view.View viewFindLastReferenceViewInLine = findLastReferenceViewInLine(childAt, this.mFlexLines.get(this.mFlexboxHelper.f2424[position]));
            this.mLayoutState.f2393 = 1;
            com.google.android.flexbox.FlexboxLayoutManager.C0551 c0551 = this.mLayoutState;
            c0551.f2400 = position + c0551.f2393;
            if (this.mFlexboxHelper.f2424.length <= this.mLayoutState.f2400) {
                this.mLayoutState.f2396 = -1;
            } else {
                com.google.android.flexbox.FlexboxLayoutManager.C0551 c0552 = this.mLayoutState;
                c0552.f2396 = this.mFlexboxHelper.f2424[c0552.f2400];
            }
            if (z) {
                this.mLayoutState.f2402 = this.mOrientationHelper.mo2225(viewFindLastReferenceViewInLine);
                this.mLayoutState.f2397 = (-this.mOrientationHelper.mo2225(viewFindLastReferenceViewInLine)) + this.mOrientationHelper.mo2231();
                com.google.android.flexbox.FlexboxLayoutManager.C0551 c0553 = this.mLayoutState;
                c0553.f2397 = java.lang.Math.max(c0553.f2397, 0);
            } else {
                this.mLayoutState.f2402 = this.mOrientationHelper.mo2227(viewFindLastReferenceViewInLine);
                this.mLayoutState.f2397 = this.mOrientationHelper.mo2227(viewFindLastReferenceViewInLine) - this.mOrientationHelper.mo2221();
            }
            if ((this.mLayoutState.f2396 == -1 || this.mLayoutState.f2396 > this.mFlexLines.size() - 1) && this.mLayoutState.f2400 <= getFlexItemCount()) {
                int i3 = i2 - this.mLayoutState.f2397;
                this.mFlexLinesResult.m2756();
                if (i3 > 0) {
                    if (zIsMainAxisDirectionHorizontal) {
                        this.mFlexboxHelper.m2744(this.mFlexLinesResult, iMakeMeasureSpec, iMakeMeasureSpec2, i3, this.mLayoutState.f2400, this.mFlexLines);
                    } else {
                        this.mFlexboxHelper.m2740(this.mFlexLinesResult, iMakeMeasureSpec, iMakeMeasureSpec2, i3, this.mLayoutState.f2400, this.mFlexLines);
                    }
                    this.mFlexboxHelper.m2750(iMakeMeasureSpec, iMakeMeasureSpec2, this.mLayoutState.f2400);
                    this.mFlexboxHelper.m2720(this.mLayoutState.f2400);
                }
            }
        } else {
            android.view.View childAt2 = getChildAt(0);
            if (childAt2 == null) {
                return;
            }
            this.mLayoutState.f2402 = this.mOrientationHelper.mo2225(childAt2);
            int position2 = getPosition(childAt2);
            android.view.View viewFindFirstReferenceViewInLine = findFirstReferenceViewInLine(childAt2, this.mFlexLines.get(this.mFlexboxHelper.f2424[position2]));
            this.mLayoutState.f2393 = 1;
            int i4 = this.mFlexboxHelper.f2424[position2];
            if (i4 == -1) {
                i4 = 0;
            }
            if (i4 > 0) {
                this.mLayoutState.f2400 = position2 - this.mFlexLines.get(i4 - 1).m2700();
            } else {
                this.mLayoutState.f2400 = -1;
            }
            this.mLayoutState.f2396 = i4 > 0 ? i4 - 1 : 0;
            if (z) {
                this.mLayoutState.f2402 = this.mOrientationHelper.mo2227(viewFindFirstReferenceViewInLine);
                this.mLayoutState.f2397 = this.mOrientationHelper.mo2227(viewFindFirstReferenceViewInLine) - this.mOrientationHelper.mo2221();
                com.google.android.flexbox.FlexboxLayoutManager.C0551 c0554 = this.mLayoutState;
                c0554.f2397 = java.lang.Math.max(c0554.f2397, 0);
            } else {
                this.mLayoutState.f2402 = this.mOrientationHelper.mo2225(viewFindFirstReferenceViewInLine);
                this.mLayoutState.f2397 = (-this.mOrientationHelper.mo2225(viewFindFirstReferenceViewInLine)) + this.mOrientationHelper.mo2231();
            }
        }
        com.google.android.flexbox.FlexboxLayoutManager.C0551 c0555 = this.mLayoutState;
        c0555.f2398 = i2 - c0555.f2397;
    }

    private void updateLayoutStateToFillEnd(com.google.android.flexbox.FlexboxLayoutManager.C0547 c0547, boolean z, boolean z2) {
        if (z2) {
            resolveInfiniteAmount();
        } else {
            this.mLayoutState.f2395 = false;
        }
        if (isMainAxisDirectionHorizontal() || !this.mIsRtl) {
            this.mLayoutState.f2398 = this.mOrientationHelper.mo2221() - c0547.f2378;
        } else {
            this.mLayoutState.f2398 = c0547.f2378 - getPaddingRight();
        }
        this.mLayoutState.f2400 = c0547.f2380;
        this.mLayoutState.f2393 = 1;
        this.mLayoutState.f2394 = 1;
        this.mLayoutState.f2402 = c0547.f2378;
        this.mLayoutState.f2397 = Integer.MIN_VALUE;
        this.mLayoutState.f2396 = c0547.f2377;
        if (!z || this.mFlexLines.size() <= 1 || c0547.f2377 < 0 || c0547.f2377 >= this.mFlexLines.size() - 1) {
            return;
        }
        com.google.android.flexbox.C0555 c0555 = this.mFlexLines.get(c0547.f2377);
        com.google.android.flexbox.FlexboxLayoutManager.C0551.m2683(this.mLayoutState);
        com.google.android.flexbox.FlexboxLayoutManager.C0551.m2679(this.mLayoutState, c0555.m2700());
    }

    private void updateLayoutStateToFillStart(com.google.android.flexbox.FlexboxLayoutManager.C0547 c0547, boolean z, boolean z2) {
        if (z2) {
            resolveInfiniteAmount();
        } else {
            this.mLayoutState.f2395 = false;
        }
        if (isMainAxisDirectionHorizontal() || !this.mIsRtl) {
            this.mLayoutState.f2398 = c0547.f2378 - this.mOrientationHelper.mo2231();
        } else {
            this.mLayoutState.f2398 = (this.mParent.getWidth() - c0547.f2378) - this.mOrientationHelper.mo2231();
        }
        this.mLayoutState.f2400 = c0547.f2380;
        this.mLayoutState.f2393 = 1;
        this.mLayoutState.f2394 = -1;
        this.mLayoutState.f2402 = c0547.f2378;
        this.mLayoutState.f2397 = Integer.MIN_VALUE;
        this.mLayoutState.f2396 = c0547.f2377;
        if (!z || c0547.f2377 <= 0 || this.mFlexLines.size() <= c0547.f2377) {
            return;
        }
        com.google.android.flexbox.C0555 c0555 = this.mFlexLines.get(c0547.f2377);
        com.google.android.flexbox.FlexboxLayoutManager.C0551.m2686(this.mLayoutState);
        com.google.android.flexbox.FlexboxLayoutManager.C0551.m2671(this.mLayoutState, c0555.m2700());
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public boolean canScrollHorizontally() {
        if (this.mFlexWrap == 0) {
            return isMainAxisDirectionHorizontal();
        }
        if (!isMainAxisDirectionHorizontal()) {
            return true;
        }
        int width = getWidth();
        android.view.View view = this.mParent;
        return width > (view != null ? view.getWidth() : 0);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public boolean canScrollVertically() {
        if (this.mFlexWrap == 0) {
            return !isMainAxisDirectionHorizontal();
        }
        if (!isMainAxisDirectionHorizontal()) {
            int height = getHeight();
            android.view.View view = this.mParent;
            if (height <= (view != null ? view.getHeight() : 0)) {
                return false;
            }
        }
        return true;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public boolean checkLayoutParams(androidx.recyclerview.widget.RecyclerView.C0426 c0426) {
        return c0426 instanceof com.google.android.flexbox.FlexboxLayoutManager.C0548;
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
        android.view.View childAt;
        if (getChildCount() == 0 || (childAt = getChildAt(0)) == null) {
            return null;
        }
        int i2 = i < getPosition(childAt) ? -1 : 1;
        return isMainAxisDirectionHorizontal() ? new android.graphics.PointF(0.0f, i2) : new android.graphics.PointF(i2, 0.0f);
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

    public int findFirstCompletelyVisibleItemPosition() {
        android.view.View viewFindOneVisibleChild = findOneVisibleChild(0, getChildCount(), true);
        if (viewFindOneVisibleChild == null) {
            return -1;
        }
        return getPosition(viewFindOneVisibleChild);
    }

    public int findFirstVisibleItemPosition() {
        android.view.View viewFindOneVisibleChild = findOneVisibleChild(0, getChildCount(), false);
        if (viewFindOneVisibleChild == null) {
            return -1;
        }
        return getPosition(viewFindOneVisibleChild);
    }

    public int findLastCompletelyVisibleItemPosition() {
        android.view.View viewFindOneVisibleChild = findOneVisibleChild(getChildCount() - 1, -1, true);
        if (viewFindOneVisibleChild == null) {
            return -1;
        }
        return getPosition(viewFindOneVisibleChild);
    }

    public int findLastVisibleItemPosition() {
        android.view.View viewFindOneVisibleChild = findOneVisibleChild(getChildCount() - 1, -1, false);
        if (viewFindOneVisibleChild == null) {
            return -1;
        }
        return getPosition(viewFindOneVisibleChild);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public androidx.recyclerview.widget.RecyclerView.C0426 generateDefaultLayoutParams() {
        return new com.google.android.flexbox.FlexboxLayoutManager.C0548(-2, -2);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public androidx.recyclerview.widget.RecyclerView.C0426 generateLayoutParams(android.content.Context context, android.util.AttributeSet attributeSet) {
        return new com.google.android.flexbox.FlexboxLayoutManager.C0548(context, attributeSet);
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getAlignContent() {
        return 5;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getAlignItems() {
        return this.mAlignItems;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getChildHeightMeasureSpec(int i, int i2, int i3) {
        return androidx.recyclerview.widget.RecyclerView.AbstractC0395.getChildMeasureSpec(getHeight(), getHeightMode(), i2, i3, canScrollVertically());
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getChildWidthMeasureSpec(int i, int i2, int i3) {
        return androidx.recyclerview.widget.RecyclerView.AbstractC0395.getChildMeasureSpec(getWidth(), getWidthMode(), i2, i3, canScrollHorizontally());
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getDecorationLengthCrossAxis(android.view.View view) {
        int leftDecorationWidth;
        int rightDecorationWidth;
        if (isMainAxisDirectionHorizontal()) {
            leftDecorationWidth = getTopDecorationHeight(view);
            rightDecorationWidth = getBottomDecorationHeight(view);
        } else {
            leftDecorationWidth = getLeftDecorationWidth(view);
            rightDecorationWidth = getRightDecorationWidth(view);
        }
        return leftDecorationWidth + rightDecorationWidth;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getDecorationLengthMainAxis(android.view.View view, int i, int i2) {
        int topDecorationHeight;
        int bottomDecorationHeight;
        if (isMainAxisDirectionHorizontal()) {
            topDecorationHeight = getLeftDecorationWidth(view);
            bottomDecorationHeight = getRightDecorationWidth(view);
        } else {
            topDecorationHeight = getTopDecorationHeight(view);
            bottomDecorationHeight = getBottomDecorationHeight(view);
        }
        return topDecorationHeight + bottomDecorationHeight;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getFlexDirection() {
        return this.mFlexDirection;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public android.view.View getFlexItemAt(int i) {
        android.view.View view = this.mViewCache.get(i);
        return view != null ? view : this.mRecycler.m1922(i);
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getFlexItemCount() {
        return this.mState.m1870();
    }

    public java.util.List<com.google.android.flexbox.C0555> getFlexLines() {
        java.util.ArrayList arrayList = new java.util.ArrayList(this.mFlexLines.size());
        int size = this.mFlexLines.size();
        for (int i = 0; i < size; i++) {
            com.google.android.flexbox.C0555 c0555 = this.mFlexLines.get(i);
            if (c0555.m2700() != 0) {
                arrayList.add(c0555);
            }
        }
        return arrayList;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public java.util.List<com.google.android.flexbox.C0555> getFlexLinesInternal() {
        return this.mFlexLines;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getFlexWrap() {
        return this.mFlexWrap;
    }

    public int getJustifyContent() {
        return this.mJustifyContent;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getLargestMainSize() {
        if (this.mFlexLines.size() == 0) {
            return 0;
        }
        int size = this.mFlexLines.size();
        int iMax = Integer.MIN_VALUE;
        for (int i = 0; i < size; i++) {
            iMax = java.lang.Math.max(iMax, this.mFlexLines.get(i).f2422);
        }
        return iMax;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getMaxLine() {
        return this.mMaxLine;
    }

    public int getPositionToFlexLineIndex(int i) {
        return this.mFlexboxHelper.f2424[i];
    }

    public boolean getRecycleChildrenOnDetach() {
        return this.mRecycleChildrenOnDetach;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public android.view.View getReorderedFlexItemAt(int i) {
        return getFlexItemAt(i);
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public int getSumOfCrossSize() {
        int size = this.mFlexLines.size();
        int i = 0;
        for (int i2 = 0; i2 < size; i2++) {
            i += this.mFlexLines.get(i2).f2415;
        }
        return i;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public boolean isAutoMeasureEnabled() {
        return true;
    }

    public boolean isLayoutRtl() {
        return this.mIsRtl;
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public boolean isMainAxisDirectionHorizontal() {
        int i = this.mFlexDirection;
        return i == 0 || i == 1;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onAdapterChanged(androidx.recyclerview.widget.RecyclerView.AbstractC0393 abstractC0393, androidx.recyclerview.widget.RecyclerView.AbstractC0393 abstractC0394) {
        removeAllViews();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onAttachedToWindow(androidx.recyclerview.widget.RecyclerView recyclerView) {
        super.onAttachedToWindow(recyclerView);
        this.mParent = (android.view.View) recyclerView.getParent();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onDetachedFromWindow(androidx.recyclerview.widget.RecyclerView recyclerView, androidx.recyclerview.widget.RecyclerView.C0411 c0411) {
        super.onDetachedFromWindow(recyclerView, c0411);
        if (this.mRecycleChildrenOnDetach) {
            removeAndRecycleAllViews(c0411);
            c0411.m1929();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onItemsAdded(androidx.recyclerview.widget.RecyclerView recyclerView, int i, int i2) {
        super.onItemsAdded(recyclerView, i, i2);
        updateDirtyPosition(i);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onItemsMoved(androidx.recyclerview.widget.RecyclerView recyclerView, int i, int i2, int i3) {
        super.onItemsMoved(recyclerView, i, i2, i3);
        updateDirtyPosition(java.lang.Math.min(i, i2));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onItemsRemoved(androidx.recyclerview.widget.RecyclerView recyclerView, int i, int i2) {
        super.onItemsRemoved(recyclerView, i, i2);
        updateDirtyPosition(i);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onItemsUpdated(androidx.recyclerview.widget.RecyclerView recyclerView, int i, int i2, java.lang.Object obj) {
        super.onItemsUpdated(recyclerView, i, i2, obj);
        updateDirtyPosition(i);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onLayoutChildren(androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        int i;
        int i2;
        this.mRecycler = c0411;
        this.mState = c0401;
        int iM1870 = c0401.m1870();
        if (iM1870 == 0 && c0401.m1876()) {
            return;
        }
        resolveLayoutDirection();
        ensureOrientationHelper();
        ensureLayoutState();
        this.mFlexboxHelper.m2738(iM1870);
        this.mFlexboxHelper.m2741(iM1870);
        this.mFlexboxHelper.m2733(iM1870);
        this.mLayoutState.f2401 = false;
        com.google.android.flexbox.FlexboxLayoutManager.C0552 c0552 = this.mPendingSavedState;
        if (c0552 != null && c0552.m2697(iM1870)) {
            this.mPendingScrollPosition = this.mPendingSavedState.f2403;
        }
        if (!this.mAnchorInfo.f2379 || this.mPendingScrollPosition != -1 || this.mPendingSavedState != null) {
            this.mAnchorInfo.m2657();
            updateAnchorInfoForLayout(c0401, this.mAnchorInfo);
            this.mAnchorInfo.f2379 = true;
        }
        detachAndScrapAttachedViews(c0411);
        if (this.mAnchorInfo.f2383) {
            updateLayoutStateToFillStart(this.mAnchorInfo, false, true);
        } else {
            updateLayoutStateToFillEnd(this.mAnchorInfo, false, true);
        }
        updateFlexLines(iM1870);
        fill(c0411, c0401, this.mLayoutState);
        if (this.mAnchorInfo.f2383) {
            i2 = this.mLayoutState.f2402;
            updateLayoutStateToFillEnd(this.mAnchorInfo, true, false);
            fill(c0411, c0401, this.mLayoutState);
            i = this.mLayoutState.f2402;
        } else {
            i = this.mLayoutState.f2402;
            updateLayoutStateToFillStart(this.mAnchorInfo, true, false);
            fill(c0411, c0401, this.mLayoutState);
            i2 = this.mLayoutState.f2402;
        }
        if (getChildCount() > 0) {
            if (this.mAnchorInfo.f2383) {
                fixLayoutStartGap(i2 + fixLayoutEndGap(i, c0411, c0401, true), c0411, c0401, false);
            } else {
                fixLayoutEndGap(i + fixLayoutStartGap(i2, c0411, c0401, true), c0411, c0401, false);
            }
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onLayoutCompleted(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        super.onLayoutCompleted(c0401);
        this.mPendingSavedState = null;
        this.mPendingScrollPosition = -1;
        this.mPendingScrollPositionOffset = Integer.MIN_VALUE;
        this.mDirtyPosition = -1;
        this.mAnchorInfo.m2657();
        this.mViewCache.clear();
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public void onNewFlexItemAdded(android.view.View view, int i, int i2, com.google.android.flexbox.C0555 c0555) {
        calculateItemDecorationsForChild(view, TEMP_RECT);
        if (isMainAxisDirectionHorizontal()) {
            int leftDecorationWidth = getLeftDecorationWidth(view) + getRightDecorationWidth(view);
            c0555.f2422 += leftDecorationWidth;
            c0555.f2413 += leftDecorationWidth;
        } else {
            int topDecorationHeight = getTopDecorationHeight(view) + getBottomDecorationHeight(view);
            c0555.f2422 += topDecorationHeight;
            c0555.f2413 += topDecorationHeight;
        }
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public void onNewFlexLineAdded(com.google.android.flexbox.C0555 c0555) {
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onRestoreInstanceState(android.os.Parcelable parcelable) {
        if (parcelable instanceof com.google.android.flexbox.FlexboxLayoutManager.C0552) {
            this.mPendingSavedState = (com.google.android.flexbox.FlexboxLayoutManager.C0552) parcelable;
            requestLayout();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public android.os.Parcelable onSaveInstanceState() {
        if (this.mPendingSavedState != null) {
            return new com.google.android.flexbox.FlexboxLayoutManager.C0552(this.mPendingSavedState);
        }
        com.google.android.flexbox.FlexboxLayoutManager.C0552 c0552 = new com.google.android.flexbox.FlexboxLayoutManager.C0552();
        if (getChildCount() <= 0) {
            c0552.m2696();
            return c0552;
        }
        android.view.View childClosestToStart = getChildClosestToStart();
        c0552.f2403 = getPosition(childClosestToStart);
        c0552.f2404 = this.mOrientationHelper.mo2225(childClosestToStart) - this.mOrientationHelper.mo2231();
        return c0552;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public int scrollHorizontallyBy(int i, androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (!isMainAxisDirectionHorizontal() || this.mFlexWrap == 0) {
            int iHandleScrollingMainOrientation = handleScrollingMainOrientation(i, c0411, c0401);
            this.mViewCache.clear();
            return iHandleScrollingMainOrientation;
        }
        int iHandleScrollingSubOrientation = handleScrollingSubOrientation(i);
        com.google.android.flexbox.FlexboxLayoutManager.C0547.m2650(this.mAnchorInfo, iHandleScrollingSubOrientation);
        this.mSubOrientationHelper.mo2219(-iHandleScrollingSubOrientation);
        return iHandleScrollingSubOrientation;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void scrollToPosition(int i) {
        this.mPendingScrollPosition = i;
        this.mPendingScrollPositionOffset = Integer.MIN_VALUE;
        com.google.android.flexbox.FlexboxLayoutManager.C0552 c0552 = this.mPendingSavedState;
        if (c0552 != null) {
            c0552.m2696();
        }
        requestLayout();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public int scrollVerticallyBy(int i, androidx.recyclerview.widget.RecyclerView.C0411 c0411, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        if (isMainAxisDirectionHorizontal() || (this.mFlexWrap == 0 && !isMainAxisDirectionHorizontal())) {
            int iHandleScrollingMainOrientation = handleScrollingMainOrientation(i, c0411, c0401);
            this.mViewCache.clear();
            return iHandleScrollingMainOrientation;
        }
        int iHandleScrollingSubOrientation = handleScrollingSubOrientation(i);
        com.google.android.flexbox.FlexboxLayoutManager.C0547.m2650(this.mAnchorInfo, iHandleScrollingSubOrientation);
        this.mSubOrientationHelper.mo2219(-iHandleScrollingSubOrientation);
        return iHandleScrollingSubOrientation;
    }

    public void setAlignContent(int i) {
        throw new java.lang.UnsupportedOperationException("Setting the alignContent in the FlexboxLayoutManager is not supported. Use FlexboxLayout if you need to use this attribute.");
    }

    public void setAlignItems(int i) {
        int i2 = this.mAlignItems;
        if (i2 != i) {
            if (i2 == 4 || i == 4) {
                removeAllViews();
                clearFlexLines();
            }
            this.mAlignItems = i;
            requestLayout();
        }
    }

    public void setFlexDirection(int i) {
        if (this.mFlexDirection != i) {
            removeAllViews();
            this.mFlexDirection = i;
            this.mOrientationHelper = null;
            this.mSubOrientationHelper = null;
            clearFlexLines();
            requestLayout();
        }
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public void setFlexLines(java.util.List<com.google.android.flexbox.C0555> list) {
        this.mFlexLines = list;
    }

    public void setFlexWrap(int i) {
        if (i == 2) {
            throw new java.lang.UnsupportedOperationException("wrap_reverse is not supported in FlexboxLayoutManager");
        }
        int i2 = this.mFlexWrap;
        if (i2 != i) {
            if (i2 == 0 || i == 0) {
                removeAllViews();
                clearFlexLines();
            }
            this.mFlexWrap = i;
            this.mOrientationHelper = null;
            this.mSubOrientationHelper = null;
            requestLayout();
        }
    }

    public void setJustifyContent(int i) {
        if (this.mJustifyContent != i) {
            this.mJustifyContent = i;
            requestLayout();
        }
    }

    public void setMaxLine(int i) {
        if (this.mMaxLine != i) {
            this.mMaxLine = i;
            requestLayout();
        }
    }

    public void setRecycleChildrenOnDetach(boolean z) {
        this.mRecycleChildrenOnDetach = z;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void smoothScrollToPosition(androidx.recyclerview.widget.RecyclerView recyclerView, androidx.recyclerview.widget.RecyclerView.C0401 c0401, int i) {
        androidx.recyclerview.widget.C0495 c0495 = new androidx.recyclerview.widget.C0495(recyclerView.getContext());
        c0495.m2005(i);
        startSmoothScroll(c0495);
    }

    @Override // com.google.android.flexbox.InterfaceC0556
    public void updateViewCache(int i, android.view.View view) {
        this.mViewCache.put(i, view);
    }

    /* JADX INFO: renamed from: com.google.android.flexbox.FlexboxLayoutManager$䊌, reason: contains not printable characters */
    public static class C0552 implements android.os.Parcelable {
        public static final android.os.Parcelable.Creator<com.google.android.flexbox.FlexboxLayoutManager.C0552> CREATOR = new com.google.android.flexbox.FlexboxLayoutManager.C0552.C0553();

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f2403;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f2404;

        /* JADX INFO: renamed from: com.google.android.flexbox.FlexboxLayoutManager$䊌$Ⲩ, reason: contains not printable characters */
        public class C0553 implements android.os.Parcelable.Creator<com.google.android.flexbox.FlexboxLayoutManager.C0552> {
            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public com.google.android.flexbox.FlexboxLayoutManager.C0552[] newArray(int i) {
                return new com.google.android.flexbox.FlexboxLayoutManager.C0552[i];
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public com.google.android.flexbox.FlexboxLayoutManager.C0552 createFromParcel(android.os.Parcel parcel) {
                return new com.google.android.flexbox.FlexboxLayoutManager.C0552(parcel);
            }
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public java.lang.String toString() {
            return "SavedState{mAnchorPosition=" + this.f2403 + ", mAnchorOffset=" + this.f2404 + '}';
        }

        @Override // android.os.Parcelable
        public void writeToParcel(android.os.Parcel parcel, int i) {
            parcel.writeInt(this.f2403);
            parcel.writeInt(this.f2404);
        }

        /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
        public final void m2696() {
            this.f2403 = -1;
        }

        /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
        public final boolean m2697(int i) {
            int i2 = this.f2403;
            return i2 >= 0 && i2 < i;
        }

        public C0552() {
        }

        public C0552(android.os.Parcel parcel) {
            this.f2403 = parcel.readInt();
            this.f2404 = parcel.readInt();
        }

        public C0552(com.google.android.flexbox.FlexboxLayoutManager.C0552 c0552) {
            this.f2403 = c0552.f2403;
            this.f2404 = c0552.f2404;
        }
    }

    public FlexboxLayoutManager(android.content.Context context, int i) {
        this(context, i, 1);
    }

    public FlexboxLayoutManager(android.content.Context context, int i, int i2) {
        this.mMaxLine = -1;
        this.mFlexLines = new java.util.ArrayList();
        this.mFlexboxHelper = new com.google.android.flexbox.C0557(this);
        this.mAnchorInfo = new com.google.android.flexbox.FlexboxLayoutManager.C0547();
        this.mPendingScrollPosition = -1;
        this.mPendingScrollPositionOffset = Integer.MIN_VALUE;
        this.mLastWidth = Integer.MIN_VALUE;
        this.mLastHeight = Integer.MIN_VALUE;
        this.mViewCache = new android.util.SparseArray<>();
        this.mDirtyPosition = -1;
        this.mFlexLinesResult = new com.google.android.flexbox.C0557.C0558();
        setFlexDirection(i);
        setFlexWrap(i2);
        setAlignItems(4);
        this.mContext = context;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0395
    public void onItemsUpdated(androidx.recyclerview.widget.RecyclerView recyclerView, int i, int i2) {
        super.onItemsUpdated(recyclerView, i, i2);
        updateDirtyPosition(i);
    }

    /* JADX INFO: renamed from: com.google.android.flexbox.FlexboxLayoutManager$ⰼ, reason: contains not printable characters */
    public static class C0548 extends androidx.recyclerview.widget.RecyclerView.C0426 implements com.google.android.flexbox.InterfaceC0554 {
        public static final android.os.Parcelable.Creator<com.google.android.flexbox.FlexboxLayoutManager.C0548> CREATOR = new com.google.android.flexbox.FlexboxLayoutManager.C0548.C0549();

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public int f2384;

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public float f2385;

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public boolean f2386;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public float f2387;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public float f2388;

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public int f2389;

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public int f2390;

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public int f2391;

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public int f2392;

        /* JADX INFO: renamed from: com.google.android.flexbox.FlexboxLayoutManager$ⰼ$Ⲩ, reason: contains not printable characters */
        public class C0549 implements android.os.Parcelable.Creator<com.google.android.flexbox.FlexboxLayoutManager.C0548> {
            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public com.google.android.flexbox.FlexboxLayoutManager.C0548[] newArray(int i) {
                return new com.google.android.flexbox.FlexboxLayoutManager.C0548[i];
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public com.google.android.flexbox.FlexboxLayoutManager.C0548 createFromParcel(android.os.Parcel parcel) {
                return new com.google.android.flexbox.FlexboxLayoutManager.C0548(parcel);
            }
        }

        public C0548(android.content.Context context, android.util.AttributeSet attributeSet) {
            super(context, attributeSet);
            this.f2387 = 0.0f;
            this.f2388 = 1.0f;
            this.f2384 = -1;
            this.f2385 = -1.0f;
            this.f2390 = 16777215;
            this.f2392 = 16777215;
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        public int getOrder() {
            return 1;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(android.os.Parcel parcel, int i) {
            parcel.writeFloat(this.f2387);
            parcel.writeFloat(this.f2388);
            parcel.writeInt(this.f2384);
            parcel.writeFloat(this.f2385);
            parcel.writeInt(this.f2391);
            parcel.writeInt(this.f2389);
            parcel.writeInt(this.f2390);
            parcel.writeInt(this.f2392);
            parcel.writeByte(this.f2386 ? (byte) 1 : (byte) 0);
            parcel.writeInt(((android.view.ViewGroup.MarginLayoutParams) this).bottomMargin);
            parcel.writeInt(((android.view.ViewGroup.MarginLayoutParams) this).leftMargin);
            parcel.writeInt(((android.view.ViewGroup.MarginLayoutParams) this).rightMargin);
            parcel.writeInt(((android.view.ViewGroup.MarginLayoutParams) this).topMargin);
            parcel.writeInt(((android.view.ViewGroup.MarginLayoutParams) this).height);
            parcel.writeInt(((android.view.ViewGroup.MarginLayoutParams) this).width);
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: ϖ */
        public int mo2619() {
            return ((android.view.ViewGroup.MarginLayoutParams) this).bottomMargin;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: Խ */
        public int mo2620() {
            return ((android.view.ViewGroup.MarginLayoutParams) this).height;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: խ */
        public void mo2621(int i) {
            this.f2391 = i;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: ᐂ */
        public int mo2622() {
            return this.f2392;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: ᔫ */
        public float mo2623() {
            return this.f2388;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: ᠰ */
        public int mo2624() {
            return this.f2384;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: ᡋ */
        public void mo2625(int i) {
            this.f2389 = i;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: Ṝ */
        public int mo2626() {
            return ((android.view.ViewGroup.MarginLayoutParams) this).width;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: わ */
        public int mo2627() {
            return this.f2389;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: 㔋 */
        public int mo2628() {
            return this.f2390;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: 㧷 */
        public int mo2629() {
            return this.f2391;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: 㬸 */
        public boolean mo2630() {
            return this.f2386;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: 㭈 */
        public float mo2631() {
            return this.f2385;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: 䀻 */
        public int mo2632() {
            return ((android.view.ViewGroup.MarginLayoutParams) this).topMargin;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: 䅗 */
        public int mo2633() {
            return ((android.view.ViewGroup.MarginLayoutParams) this).rightMargin;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: 䇄 */
        public int mo2634() {
            return ((android.view.ViewGroup.MarginLayoutParams) this).leftMargin;
        }

        @Override // com.google.android.flexbox.InterfaceC0554
        /* JADX INFO: renamed from: 䊌 */
        public float mo2635() {
            return this.f2387;
        }

        public C0548(int i, int i2) {
            super(i, i2);
            this.f2387 = 0.0f;
            this.f2388 = 1.0f;
            this.f2384 = -1;
            this.f2385 = -1.0f;
            this.f2390 = 16777215;
            this.f2392 = 16777215;
        }

        public C0548(android.os.Parcel parcel) {
            super(-2, -2);
            this.f2387 = 0.0f;
            this.f2388 = 1.0f;
            this.f2384 = -1;
            this.f2385 = -1.0f;
            this.f2390 = 16777215;
            this.f2392 = 16777215;
            this.f2387 = parcel.readFloat();
            this.f2388 = parcel.readFloat();
            this.f2384 = parcel.readInt();
            this.f2385 = parcel.readFloat();
            this.f2391 = parcel.readInt();
            this.f2389 = parcel.readInt();
            this.f2390 = parcel.readInt();
            this.f2392 = parcel.readInt();
            this.f2386 = parcel.readByte() != 0;
            ((android.view.ViewGroup.MarginLayoutParams) this).bottomMargin = parcel.readInt();
            ((android.view.ViewGroup.MarginLayoutParams) this).leftMargin = parcel.readInt();
            ((android.view.ViewGroup.MarginLayoutParams) this).rightMargin = parcel.readInt();
            ((android.view.ViewGroup.MarginLayoutParams) this).topMargin = parcel.readInt();
            ((android.view.ViewGroup.MarginLayoutParams) this).height = parcel.readInt();
            ((android.view.ViewGroup.MarginLayoutParams) this).width = parcel.readInt();
        }
    }

    public FlexboxLayoutManager(android.content.Context context, android.util.AttributeSet attributeSet, int i, int i2) {
        this.mMaxLine = -1;
        this.mFlexLines = new java.util.ArrayList();
        this.mFlexboxHelper = new com.google.android.flexbox.C0557(this);
        this.mAnchorInfo = new com.google.android.flexbox.FlexboxLayoutManager.C0547();
        this.mPendingScrollPosition = -1;
        this.mPendingScrollPositionOffset = Integer.MIN_VALUE;
        this.mLastWidth = Integer.MIN_VALUE;
        this.mLastHeight = Integer.MIN_VALUE;
        this.mViewCache = new android.util.SparseArray<>();
        this.mDirtyPosition = -1;
        this.mFlexLinesResult = new com.google.android.flexbox.C0557.C0558();
        androidx.recyclerview.widget.RecyclerView.AbstractC0395.C0399 properties = androidx.recyclerview.widget.RecyclerView.AbstractC0395.getProperties(context, attributeSet, i, i2);
        int i3 = properties.f1653;
        if (i3 != 0) {
            if (i3 == 1) {
                if (properties.f1652) {
                    setFlexDirection(3);
                } else {
                    setFlexDirection(2);
                }
            }
        } else if (properties.f1652) {
            setFlexDirection(1);
        } else {
            setFlexDirection(0);
        }
        setFlexWrap(1);
        setAlignItems(4);
        this.mContext = context;
    }
}
