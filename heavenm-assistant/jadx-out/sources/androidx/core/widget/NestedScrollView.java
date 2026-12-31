package androidx.core.widget;

/* JADX INFO: loaded from: classes.dex */
public class NestedScrollView extends android.widget.FrameLayout implements p116.InterfaceC2402, p116.InterfaceC2479 {

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public float f846;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean f847;

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final p116.C2440 f848;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public int f849;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public int f850;

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public final p116.C2470 f851;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public int f852;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean f853;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean f854;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public long f855;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public int f856;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.graphics.Rect f857;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public android.widget.EdgeEffect f858;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public androidx.core.widget.NestedScrollView.C0175 f859;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public final int[] f860;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public final int[] f861;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f862;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public int f863;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public boolean f864;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.widget.OverScroller f865;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public android.view.VelocityTracker f866;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public int f867;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public android.view.View f868;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public boolean f869;

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public androidx.core.widget.NestedScrollView.InterfaceC0174 f870;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.widget.EdgeEffect f871;

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public static final androidx.core.widget.NestedScrollView.C0177 f845 = new androidx.core.widget.NestedScrollView.C0177();

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public static final int[] f844 = {android.R.attr.fillViewport};

    /* JADX INFO: renamed from: androidx.core.widget.NestedScrollView$ᡋ, reason: contains not printable characters */
    public interface InterfaceC0174 {
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        void m825(androidx.core.widget.NestedScrollView nestedScrollView, int i, int i2, int i3, int i4);
    }

    /* JADX INFO: renamed from: androidx.core.widget.NestedScrollView$ⰼ, reason: contains not printable characters */
    public static class C0175 extends android.view.View.BaseSavedState {
        public static final android.os.Parcelable.Creator<androidx.core.widget.NestedScrollView.C0175> CREATOR = new androidx.core.widget.NestedScrollView.C0175.C0176();

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f872;

        /* JADX INFO: renamed from: androidx.core.widget.NestedScrollView$ⰼ$Ⲩ, reason: contains not printable characters */
        public class C0176 implements android.os.Parcelable.Creator<androidx.core.widget.NestedScrollView.C0175> {
            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public androidx.core.widget.NestedScrollView.C0175[] newArray(int i) {
                return new androidx.core.widget.NestedScrollView.C0175[i];
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public androidx.core.widget.NestedScrollView.C0175 createFromParcel(android.os.Parcel parcel) {
                return new androidx.core.widget.NestedScrollView.C0175(parcel);
            }
        }

        public C0175(android.os.Parcelable parcelable) {
            super(parcelable);
        }

        public java.lang.String toString() {
            return "HorizontalScrollView.SavedState{" + java.lang.Integer.toHexString(java.lang.System.identityHashCode(this)) + " scrollPosition=" + this.f872 + "}";
        }

        @Override // android.view.View.BaseSavedState, android.view.AbsSavedState, android.os.Parcelable
        public void writeToParcel(android.os.Parcel parcel, int i) {
            super.writeToParcel(parcel, i);
            parcel.writeInt(this.f872);
        }

        public C0175(android.os.Parcel parcel) {
            super(parcel);
            this.f872 = parcel.readInt();
        }
    }

    /* JADX INFO: renamed from: androidx.core.widget.NestedScrollView$Ⲩ, reason: contains not printable characters */
    public static class C0177 extends p116.C2459 {
        @Override // p116.C2459
        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public void mo828(android.view.View view, android.view.accessibility.AccessibilityEvent accessibilityEvent) {
            super.mo828(view, accessibilityEvent);
            androidx.core.widget.NestedScrollView nestedScrollView = (androidx.core.widget.NestedScrollView) view;
            accessibilityEvent.setClassName(android.widget.ScrollView.class.getName());
            accessibilityEvent.setScrollable(nestedScrollView.getScrollRange() > 0);
            accessibilityEvent.setScrollX(nestedScrollView.getScrollX());
            accessibilityEvent.setScrollY(nestedScrollView.getScrollY());
            p098.C2053.m7431(accessibilityEvent, nestedScrollView.getScrollX());
            p098.C2053.m7429(accessibilityEvent, nestedScrollView.getScrollRange());
        }

        @Override // p116.C2459
        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public void mo829(android.view.View view, p098.C2044 c2044) {
            int scrollRange;
            super.mo829(view, c2044);
            androidx.core.widget.NestedScrollView nestedScrollView = (androidx.core.widget.NestedScrollView) view;
            c2044.m7391(android.widget.ScrollView.class.getName());
            if (!nestedScrollView.isEnabled() || (scrollRange = nestedScrollView.getScrollRange()) <= 0) {
                return;
            }
            c2044.m7410(true);
            if (nestedScrollView.getScrollY() > 0) {
                c2044.m7372(p098.C2044.C2047.f9763);
                c2044.m7372(p098.C2044.C2047.f9764);
            }
            if (nestedScrollView.getScrollY() < scrollRange) {
                c2044.m7372(p098.C2044.C2047.f9790);
                c2044.m7372(p098.C2044.C2047.f9789);
            }
        }

        @Override // p116.C2459
        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public boolean mo830(android.view.View view, int i, android.os.Bundle bundle) {
            if (super.mo830(view, i, bundle)) {
                return true;
            }
            androidx.core.widget.NestedScrollView nestedScrollView = (androidx.core.widget.NestedScrollView) view;
            if (!nestedScrollView.isEnabled()) {
                return false;
            }
            if (i != 4096) {
                if (i == 8192 || i == 16908344) {
                    int iMax = java.lang.Math.max(nestedScrollView.getScrollY() - ((nestedScrollView.getHeight() - nestedScrollView.getPaddingBottom()) - nestedScrollView.getPaddingTop()), 0);
                    if (iMax == nestedScrollView.getScrollY()) {
                        return false;
                    }
                    nestedScrollView.m823(0, iMax, true);
                    return true;
                }
                if (i != 16908346) {
                    return false;
                }
            }
            int iMin = java.lang.Math.min(nestedScrollView.getScrollY() + ((nestedScrollView.getHeight() - nestedScrollView.getPaddingBottom()) - nestedScrollView.getPaddingTop()), nestedScrollView.getScrollRange());
            if (iMin == nestedScrollView.getScrollY()) {
                return false;
            }
            nestedScrollView.m823(0, iMin, true);
            return true;
        }
    }

    public NestedScrollView(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, p109.C2223.f10445);
    }

    private float getVerticalScrollFactorCompat() {
        if (this.f846 == 0.0f) {
            android.util.TypedValue typedValue = new android.util.TypedValue();
            android.content.Context context = getContext();
            if (!context.getTheme().resolveAttribute(android.R.attr.listPreferredItemHeight, typedValue, true)) {
                throw new java.lang.IllegalStateException("Expected theme to define listPreferredItemHeight.");
            }
            this.f846 = typedValue.getDimension(context.getResources().getDisplayMetrics());
        }
        return this.f846;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static int m786(int i, int i2, int i3) {
        if (i2 >= i3 || i < 0) {
            return 0;
        }
        return i2 + i > i3 ? i3 - i2 : i;
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public static boolean m787(android.view.View view, android.view.View view2) {
        if (view == view2) {
            return true;
        }
        java.lang.Object parent = view.getParent();
        return (parent instanceof android.view.ViewGroup) && m787((android.view.View) parent, view2);
    }

    @Override // android.view.ViewGroup
    public void addView(android.view.View view) {
        if (getChildCount() > 0) {
            throw new java.lang.IllegalStateException("ScrollView can host only one direct child");
        }
        super.addView(view);
    }

    @Override // android.view.View
    public int computeHorizontalScrollExtent() {
        return super.computeHorizontalScrollExtent();
    }

    @Override // android.view.View
    public int computeHorizontalScrollOffset() {
        return super.computeHorizontalScrollOffset();
    }

    @Override // android.view.View
    public int computeHorizontalScrollRange() {
        return super.computeHorizontalScrollRange();
    }

    @Override // android.view.View
    public void computeScroll() {
        if (this.f865.isFinished()) {
            return;
        }
        this.f865.computeScrollOffset();
        int currY = this.f865.getCurrY();
        int i = currY - this.f856;
        this.f856 = currY;
        int[] iArr = this.f861;
        iArr[1] = 0;
        m805(0, i, iArr, null, 1);
        int i2 = i - this.f861[1];
        int scrollRange = getScrollRange();
        if (i2 != 0) {
            int scrollY = getScrollY();
            m820(0, i2, getScrollX(), scrollY, 0, scrollRange, 0, 0, false);
            int scrollY2 = getScrollY() - scrollY;
            int i3 = i2 - scrollY2;
            int[] iArr2 = this.f861;
            iArr2[1] = 0;
            m814(0, scrollY2, 0, i3, this.f860, 1, iArr2);
            i2 = i3 - this.f861[1];
        }
        if (i2 != 0) {
            int overScrollMode = getOverScrollMode();
            if (overScrollMode == 0 || (overScrollMode == 1 && scrollRange > 0)) {
                if (i2 < 0) {
                    if (this.f871.isFinished()) {
                        this.f871.onAbsorb((int) this.f865.getCurrVelocity());
                    }
                } else if (this.f858.isFinished()) {
                    this.f858.onAbsorb((int) this.f865.getCurrVelocity());
                }
            }
            m807();
        }
        if (this.f865.isFinished()) {
            m800(1);
        } else {
            p116.C2415.m8681(this);
        }
    }

    @Override // android.view.View
    public int computeVerticalScrollExtent() {
        return super.computeVerticalScrollExtent();
    }

    @Override // android.view.View
    public int computeVerticalScrollOffset() {
        return java.lang.Math.max(0, super.computeVerticalScrollOffset());
    }

    @Override // android.view.View
    public int computeVerticalScrollRange() {
        int childCount = getChildCount();
        int height = (getHeight() - getPaddingBottom()) - getPaddingTop();
        if (childCount == 0) {
            return height;
        }
        android.view.View childAt = getChildAt(0);
        int bottom = childAt.getBottom() + ((android.widget.FrameLayout.LayoutParams) childAt.getLayoutParams()).bottomMargin;
        int scrollY = getScrollY();
        int iMax = java.lang.Math.max(0, bottom - height);
        if (scrollY < 0) {
            return bottom - scrollY;
        }
        return scrollY > iMax ? bottom + (scrollY - iMax) : bottom;
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchKeyEvent(android.view.KeyEvent keyEvent) {
        return super.dispatchKeyEvent(keyEvent) || m822(keyEvent);
    }

    @Override // android.view.View
    public boolean dispatchNestedFling(float f, float f2, boolean z) {
        return this.f848.m8875(f, f2, z);
    }

    @Override // android.view.View
    public boolean dispatchNestedPreFling(float f, float f2) {
        return this.f848.m8872(f, f2);
    }

    @Override // android.view.View
    public boolean dispatchNestedPreScroll(int i, int i2, int[] iArr, int[] iArr2) {
        return m805(i, i2, iArr, iArr2, 0);
    }

    @Override // android.view.View
    public boolean dispatchNestedScroll(int i, int i2, int i3, int i4, int[] iArr) {
        return this.f848.m8874(i, i2, i3, i4, iArr);
    }

    @Override // android.view.View
    public void draw(android.graphics.Canvas canvas) {
        int paddingLeft;
        super.draw(canvas);
        int scrollY = getScrollY();
        int paddingLeft2 = 0;
        if (!this.f871.isFinished()) {
            int iSave = canvas.save();
            int width = getWidth();
            int height = getHeight();
            int iMin = java.lang.Math.min(0, scrollY);
            if (getClipToPadding()) {
                width -= getPaddingLeft() + getPaddingRight();
                paddingLeft = getPaddingLeft();
            } else {
                paddingLeft = 0;
            }
            if (getClipToPadding()) {
                height -= getPaddingTop() + getPaddingBottom();
                iMin += getPaddingTop();
            }
            canvas.translate(paddingLeft, iMin);
            this.f871.setSize(width, height);
            if (this.f871.draw(canvas)) {
                p116.C2415.m8681(this);
            }
            canvas.restoreToCount(iSave);
        }
        if (this.f858.isFinished()) {
            return;
        }
        int iSave2 = canvas.save();
        int width2 = getWidth();
        int height2 = getHeight();
        int iMax = java.lang.Math.max(getScrollRange(), scrollY) + height2;
        if (getClipToPadding()) {
            width2 -= getPaddingLeft() + getPaddingRight();
            paddingLeft2 = getPaddingLeft();
        }
        if (getClipToPadding()) {
            height2 -= getPaddingTop() + getPaddingBottom();
            iMax -= getPaddingBottom();
        }
        canvas.translate(paddingLeft2 - width2, iMax);
        canvas.rotate(180.0f, width2, 0.0f);
        this.f858.setSize(width2, height2);
        if (this.f858.draw(canvas)) {
            p116.C2415.m8681(this);
        }
        canvas.restoreToCount(iSave2);
    }

    @Override // android.view.View
    public float getBottomFadingEdgeStrength() {
        if (getChildCount() == 0) {
            return 0.0f;
        }
        android.view.View childAt = getChildAt(0);
        android.widget.FrameLayout.LayoutParams layoutParams = (android.widget.FrameLayout.LayoutParams) childAt.getLayoutParams();
        int verticalFadingEdgeLength = getVerticalFadingEdgeLength();
        int bottom = ((childAt.getBottom() + layoutParams.bottomMargin) - getScrollY()) - (getHeight() - getPaddingBottom());
        if (bottom < verticalFadingEdgeLength) {
            return bottom / verticalFadingEdgeLength;
        }
        return 1.0f;
    }

    public int getMaxScrollAmount() {
        return (int) (getHeight() * 0.5f);
    }

    @Override // android.view.ViewGroup
    public int getNestedScrollAxes() {
        return this.f851.m8932();
    }

    public int getScrollRange() {
        if (getChildCount() <= 0) {
            return 0;
        }
        android.view.View childAt = getChildAt(0);
        android.widget.FrameLayout.LayoutParams layoutParams = (android.widget.FrameLayout.LayoutParams) childAt.getLayoutParams();
        return java.lang.Math.max(0, ((childAt.getHeight() + layoutParams.topMargin) + layoutParams.bottomMargin) - ((getHeight() - getPaddingTop()) - getPaddingBottom()));
    }

    @Override // android.view.View
    public float getTopFadingEdgeStrength() {
        if (getChildCount() == 0) {
            return 0.0f;
        }
        int verticalFadingEdgeLength = getVerticalFadingEdgeLength();
        int scrollY = getScrollY();
        if (scrollY < verticalFadingEdgeLength) {
            return scrollY / verticalFadingEdgeLength;
        }
        return 1.0f;
    }

    @Override // android.view.View
    public boolean hasNestedScrollingParent() {
        return m815(0);
    }

    @Override // android.view.View
    public boolean isNestedScrollingEnabled() {
        return this.f848.m8879();
    }

    @Override // android.view.ViewGroup
    public void measureChild(android.view.View view, int i, int i2) {
        view.measure(android.view.ViewGroup.getChildMeasureSpec(i, getPaddingLeft() + getPaddingRight(), view.getLayoutParams().width), android.view.View.MeasureSpec.makeMeasureSpec(0, 0));
    }

    @Override // android.view.ViewGroup
    public void measureChildWithMargins(android.view.View view, int i, int i2, int i3, int i4) {
        android.view.ViewGroup.MarginLayoutParams marginLayoutParams = (android.view.ViewGroup.MarginLayoutParams) view.getLayoutParams();
        view.measure(android.view.ViewGroup.getChildMeasureSpec(i, getPaddingLeft() + getPaddingRight() + marginLayoutParams.leftMargin + marginLayoutParams.rightMargin + i2, marginLayoutParams.width), android.view.View.MeasureSpec.makeMeasureSpec(marginLayoutParams.topMargin + marginLayoutParams.bottomMargin, 0));
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.f853 = false;
    }

    @Override // android.view.View
    public boolean onGenericMotionEvent(android.view.MotionEvent motionEvent) {
        if ((motionEvent.getSource() & 2) != 0 && motionEvent.getAction() == 8 && !this.f864) {
            float axisValue = motionEvent.getAxisValue(9);
            if (axisValue != 0.0f) {
                int verticalScrollFactorCompat = (int) (axisValue * getVerticalScrollFactorCompat());
                int scrollRange = getScrollRange();
                int scrollY = getScrollY();
                int i = scrollY - verticalScrollFactorCompat;
                if (i < 0) {
                    scrollRange = 0;
                } else if (i <= scrollRange) {
                    scrollRange = i;
                }
                if (scrollRange != scrollY) {
                    super.scrollTo(getScrollX(), scrollRange);
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:31:0x0063  */
    /* JADX WARN: Code duplicated, block: B:33:0x0081  */
    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(android.view.MotionEvent motionEvent) {
        int iFindPointerIndex;
        int action = motionEvent.getAction();
        boolean z = true;
        if (action == 2 && this.f864) {
            return true;
        }
        int i = action & 255;
        if (i == 0) {
            int y = (int) motionEvent.getY();
            if (m802((int) motionEvent.getX(), y)) {
                this.f862 = y;
                this.f850 = motionEvent.getPointerId(0);
                m806();
                this.f866.addMovement(motionEvent);
                this.f865.computeScrollOffset();
                if (!m821(motionEvent) && this.f865.isFinished()) {
                    z = false;
                }
                this.f864 = z;
                m791(2, 0);
            } else {
                if (!m821(motionEvent) && this.f865.isFinished()) {
                    z = false;
                }
                this.f864 = z;
                m811();
            }
        } else if (i == 1) {
            this.f864 = false;
            this.f850 = -1;
            m811();
            if (this.f865.springBack(getScrollX(), getScrollY(), 0, 0, 0, getScrollRange())) {
                p116.C2415.m8681(this);
            }
            m800(0);
        } else if (i == 2) {
            int i2 = this.f850;
            if (i2 != -1 && (iFindPointerIndex = motionEvent.findPointerIndex(i2)) != -1) {
                int y2 = (int) motionEvent.getY(iFindPointerIndex);
                if (java.lang.Math.abs(y2 - this.f862) > this.f852 && (2 & getNestedScrollAxes()) == 0) {
                    this.f864 = true;
                    this.f862 = y2;
                    m789();
                    this.f866.addMovement(motionEvent);
                    this.f863 = 0;
                    android.view.ViewParent parent = getParent();
                    if (parent != null) {
                        parent.requestDisallowInterceptTouchEvent(true);
                    }
                }
            }
        } else if (i == 3) {
            this.f864 = false;
            this.f850 = -1;
            m811();
            if (this.f865.springBack(getScrollX(), getScrollY(), 0, 0, 0, getScrollRange())) {
                p116.C2415.m8681(this);
            }
            m800(0);
        } else if (i == 6) {
            m809(motionEvent);
        }
        return this.f864;
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    public void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        int measuredHeight = 0;
        this.f847 = false;
        android.view.View view = this.f868;
        if (view != null && m787(view, this)) {
            m795(this.f868);
        }
        this.f868 = null;
        if (!this.f853) {
            if (this.f859 != null) {
                scrollTo(getScrollX(), this.f859.f872);
                this.f859 = null;
            }
            if (getChildCount() > 0) {
                android.view.View childAt = getChildAt(0);
                android.widget.FrameLayout.LayoutParams layoutParams = (android.widget.FrameLayout.LayoutParams) childAt.getLayoutParams();
                measuredHeight = childAt.getMeasuredHeight() + layoutParams.topMargin + layoutParams.bottomMargin;
            }
            int paddingTop = ((i4 - i2) - getPaddingTop()) - getPaddingBottom();
            int scrollY = getScrollY();
            int iM786 = m786(scrollY, paddingTop, measuredHeight);
            if (iM786 != scrollY) {
                scrollTo(getScrollX(), iM786);
            }
        }
        scrollTo(getScrollX(), getScrollY());
        this.f853 = true;
    }

    @Override // android.widget.FrameLayout, android.view.View
    public void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        if (this.f869 && android.view.View.MeasureSpec.getMode(i2) != 0 && getChildCount() > 0) {
            android.view.View childAt = getChildAt(0);
            android.widget.FrameLayout.LayoutParams layoutParams = (android.widget.FrameLayout.LayoutParams) childAt.getLayoutParams();
            int measuredHeight = childAt.getMeasuredHeight();
            int measuredHeight2 = (((getMeasuredHeight() - getPaddingTop()) - getPaddingBottom()) - layoutParams.topMargin) - layoutParams.bottomMargin;
            if (measuredHeight < measuredHeight2) {
                childAt.measure(android.view.ViewGroup.getChildMeasureSpec(i, getPaddingLeft() + getPaddingRight() + layoutParams.leftMargin + layoutParams.rightMargin, layoutParams.width), android.view.View.MeasureSpec.makeMeasureSpec(measuredHeight2, 1073741824));
            }
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public boolean onNestedFling(android.view.View view, float f, float f2, boolean z) {
        if (z) {
            return false;
        }
        dispatchNestedFling(0.0f, f2, true);
        m808((int) f2);
        return true;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public boolean onNestedPreFling(android.view.View view, float f, float f2) {
        return dispatchNestedPreFling(f, f2);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void onNestedPreScroll(android.view.View view, int i, int i2, int[] iArr) {
        mo426(view, i, i2, iArr, 0);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void onNestedScroll(android.view.View view, int i, int i2, int i3, int i4) {
        m794(i4, 0, null);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void onNestedScrollAccepted(android.view.View view, android.view.View view2, int i) {
        mo403(view, view2, i, 0);
    }

    @Override // android.view.View
    public void onOverScrolled(int i, int i2, boolean z, boolean z2) {
        super.scrollTo(i, i2);
    }

    @Override // android.view.ViewGroup
    public boolean onRequestFocusInDescendants(int i, android.graphics.Rect rect) {
        if (i == 2) {
            i = 130;
        } else if (i == 1) {
            i = 33;
        }
        android.view.View viewFindNextFocus = rect == null ? android.view.FocusFinder.getInstance().findNextFocus(this, null, i) : android.view.FocusFinder.getInstance().findNextFocusFromRect(this, rect, i);
        if (viewFindNextFocus == null || m788(viewFindNextFocus)) {
            return false;
        }
        return viewFindNextFocus.requestFocus(i, rect);
    }

    @Override // android.view.View
    public void onRestoreInstanceState(android.os.Parcelable parcelable) {
        if (!(parcelable instanceof androidx.core.widget.NestedScrollView.C0175)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        androidx.core.widget.NestedScrollView.C0175 c0175 = (androidx.core.widget.NestedScrollView.C0175) parcelable;
        super.onRestoreInstanceState(c0175.getSuperState());
        this.f859 = c0175;
        requestLayout();
    }

    @Override // android.view.View
    public android.os.Parcelable onSaveInstanceState() {
        androidx.core.widget.NestedScrollView.C0175 c0175 = new androidx.core.widget.NestedScrollView.C0175(super.onSaveInstanceState());
        c0175.f872 = getScrollY();
        return c0175;
    }

    @Override // android.view.View
    public void onScrollChanged(int i, int i2, int i3, int i4) {
        super.onScrollChanged(i, i2, i3, i4);
        androidx.core.widget.NestedScrollView.InterfaceC0174 interfaceC0174 = this.f870;
        if (interfaceC0174 != null) {
            interfaceC0174.m825(this, i, i2, i3, i4);
        }
    }

    @Override // android.view.View
    public void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        android.view.View viewFindFocus = findFocus();
        if (viewFindFocus == null || this == viewFindFocus || !m818(viewFindFocus, 0, i4)) {
            return;
        }
        viewFindFocus.getDrawingRect(this.f857);
        offsetDescendantRectToMyCoords(viewFindFocus, this.f857);
        m816(m824(this.f857));
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public boolean onStartNestedScroll(android.view.View view, android.view.View view2, int i) {
        return mo408(view, view2, i, 0);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void onStopNestedScroll(android.view.View view) {
        mo409(view, 0);
    }

    /* JADX WARN: Code duplicated, block: B:76:0x01a4  */
    @Override // android.view.View
    public boolean onTouchEvent(android.view.MotionEvent motionEvent) {
        android.view.ViewParent parent;
        m789();
        int actionMasked = motionEvent.getActionMasked();
        boolean z = false;
        if (actionMasked == 0) {
            this.f863 = 0;
        }
        android.view.MotionEvent motionEventObtain = android.view.MotionEvent.obtain(motionEvent);
        motionEventObtain.offsetLocation(0.0f, this.f863);
        if (actionMasked != 0) {
            if (actionMasked == 1) {
                android.view.VelocityTracker velocityTracker = this.f866;
                velocityTracker.computeCurrentVelocity(1000, this.f867);
                int yVelocity = (int) velocityTracker.getYVelocity(this.f850);
                if (java.lang.Math.abs(yVelocity) >= this.f849) {
                    if (!m819(yVelocity)) {
                        int i = -yVelocity;
                        float f = i;
                        if (!dispatchNestedPreFling(0.0f, f)) {
                            dispatchNestedFling(0.0f, f, true);
                            m808(i);
                        }
                    }
                } else if (this.f865.springBack(getScrollX(), getScrollY(), 0, 0, 0, getScrollRange())) {
                    p116.C2415.m8681(this);
                }
                this.f850 = -1;
                m790();
            } else if (actionMasked == 2) {
                int iFindPointerIndex = motionEvent.findPointerIndex(this.f850);
                if (iFindPointerIndex != -1) {
                    int y = (int) motionEvent.getY(iFindPointerIndex);
                    int i2 = this.f862 - y;
                    int iM798 = i2 - m798(i2, motionEvent.getX(iFindPointerIndex));
                    if (!this.f864 && java.lang.Math.abs(iM798) > this.f852) {
                        android.view.ViewParent parent2 = getParent();
                        if (parent2 != null) {
                            parent2.requestDisallowInterceptTouchEvent(true);
                        }
                        this.f864 = true;
                        iM798 = iM798 > 0 ? iM798 - this.f852 : iM798 + this.f852;
                    }
                    int i3 = iM798;
                    if (this.f864) {
                        if (m805(0, i3, this.f861, this.f860, 0)) {
                            i3 -= this.f861[1];
                            this.f863 += this.f860[1];
                        }
                        this.f862 = y - this.f860[1];
                        int scrollY = getScrollY();
                        int scrollRange = getScrollRange();
                        int overScrollMode = getOverScrollMode();
                        boolean z2 = overScrollMode == 0 || (overScrollMode == 1 && scrollRange > 0);
                        int i4 = i3;
                        boolean z3 = m820(0, i3, 0, getScrollY(), 0, scrollRange, 0, 0, true) && !m815(0);
                        int scrollY2 = getScrollY() - scrollY;
                        int[] iArr = this.f861;
                        iArr[1] = 0;
                        m814(0, scrollY2, 0, i4 - scrollY2, this.f860, 0, iArr);
                        int i5 = this.f862;
                        int i6 = this.f860[1];
                        this.f862 = i5 - i6;
                        this.f863 += i6;
                        if (z2) {
                            int i7 = i4 - this.f861[1];
                            int i8 = scrollY + i7;
                            if (i8 < 0) {
                                p110.C2245.m8060(this.f871, (-i7) / getHeight(), motionEvent.getX(iFindPointerIndex) / getWidth());
                                if (!this.f858.isFinished()) {
                                    this.f858.onRelease();
                                }
                            } else if (i8 > scrollRange) {
                                p110.C2245.m8060(this.f858, i7 / getHeight(), 1.0f - (motionEvent.getX(iFindPointerIndex) / getWidth()));
                                if (!this.f871.isFinished()) {
                                    this.f871.onRelease();
                                }
                            }
                            if (this.f871.isFinished() && this.f858.isFinished()) {
                                z = z3;
                            } else {
                                p116.C2415.m8681(this);
                            }
                        } else {
                            z = z3;
                        }
                        if (z) {
                            this.f866.clear();
                        }
                    }
                }
            } else if (actionMasked == 3) {
                if (this.f864 && getChildCount() > 0 && this.f865.springBack(getScrollX(), getScrollY(), 0, 0, 0, getScrollRange())) {
                    p116.C2415.m8681(this);
                }
                this.f850 = -1;
                m790();
            } else if (actionMasked == 5) {
                int actionIndex = motionEvent.getActionIndex();
                this.f862 = (int) motionEvent.getY(actionIndex);
                this.f850 = motionEvent.getPointerId(actionIndex);
            } else if (actionMasked == 6) {
                m809(motionEvent);
                this.f862 = (int) motionEvent.getY(motionEvent.findPointerIndex(this.f850));
            }
        } else {
            if (getChildCount() == 0) {
                return false;
            }
            if (this.f864 && (parent = getParent()) != null) {
                parent.requestDisallowInterceptTouchEvent(true);
            }
            if (!this.f865.isFinished()) {
                m807();
            }
            this.f862 = (int) motionEvent.getY();
            this.f850 = motionEvent.getPointerId(0);
            m791(2, 0);
        }
        android.view.VelocityTracker velocityTracker2 = this.f866;
        if (velocityTracker2 != null) {
            velocityTracker2.addMovement(motionEventObtain);
        }
        motionEventObtain.recycle();
        return true;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void requestChildFocus(android.view.View view, android.view.View view2) {
        if (this.f847) {
            this.f868 = view2;
        } else {
            m795(view2);
        }
        super.requestChildFocus(view, view2);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public boolean requestChildRectangleOnScreen(android.view.View view, android.graphics.Rect rect, boolean z) {
        rect.offset(view.getLeft() - view.getScrollX(), view.getTop() - view.getScrollY());
        return m797(rect, z);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void requestDisallowInterceptTouchEvent(boolean z) {
        if (z) {
            m811();
        }
        super.requestDisallowInterceptTouchEvent(z);
    }

    @Override // android.view.View, android.view.ViewParent
    public void requestLayout() {
        this.f847 = true;
        super.requestLayout();
    }

    @Override // android.view.View
    public void scrollTo(int i, int i2) {
        if (getChildCount() > 0) {
            android.view.View childAt = getChildAt(0);
            android.widget.FrameLayout.LayoutParams layoutParams = (android.widget.FrameLayout.LayoutParams) childAt.getLayoutParams();
            int width = (getWidth() - getPaddingLeft()) - getPaddingRight();
            int width2 = childAt.getWidth() + layoutParams.leftMargin + layoutParams.rightMargin;
            int height = (getHeight() - getPaddingTop()) - getPaddingBottom();
            int height2 = childAt.getHeight() + layoutParams.topMargin + layoutParams.bottomMargin;
            int iM786 = m786(i, width, width2);
            int iM787 = m786(i2, height, height2);
            if (iM786 == getScrollX() && iM787 == getScrollY()) {
                return;
            }
            super.scrollTo(iM786, iM787);
        }
    }

    public void setFillViewport(boolean z) {
        if (z != this.f869) {
            this.f869 = z;
            requestLayout();
        }
    }

    @Override // android.view.View
    public void setNestedScrollingEnabled(boolean z) {
        this.f848.m8882(z);
    }

    public void setOnScrollChangeListener(androidx.core.widget.NestedScrollView.InterfaceC0174 interfaceC0174) {
        this.f870 = interfaceC0174;
    }

    public void setSmoothScrollingEnabled(boolean z) {
        this.f854 = z;
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup
    public boolean shouldDelayChildPressedState() {
        return true;
    }

    @Override // android.view.View
    public boolean startNestedScroll(int i) {
        return m791(i, 0);
    }

    @Override // android.view.View
    public void stopNestedScroll() {
        m800(0);
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final boolean m788(android.view.View view) {
        return !m818(view, 0, getHeight());
    }

    @Override // p116.InterfaceC2398
    /* JADX INFO: renamed from: Խ */
    public void mo403(android.view.View view, android.view.View view2, int i, int i2) {
        this.f851.m8931(view, view2, i, i2);
        m791(2, i2);
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final void m789() {
        if (this.f866 == null) {
            this.f866 = android.view.VelocityTracker.obtain();
        }
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final void m790() {
        this.f864 = false;
        m811();
        m800(0);
        this.f871.onRelease();
        this.f858.onRelease();
    }

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public boolean m791(int i, int i2) {
        return this.f848.m8867(i, i2);
    }

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public void m792(int i, int i2, int i3, boolean z) {
        m803(i - getScrollX(), i2 - getScrollY(), i3, z);
    }

    /* JADX WARN: Code duplicated, block: B:29:0x004f  */
    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public final android.view.View m793(boolean z, int i, int i2) {
        java.util.ArrayList<android.view.View> focusables = getFocusables(2);
        int size = focusables.size();
        android.view.View view = null;
        boolean z2 = false;
        for (int i3 = 0; i3 < size; i3++) {
            android.view.View view2 = focusables.get(i3);
            int top = view2.getTop();
            int bottom = view2.getBottom();
            if (i < bottom && top < i2) {
                boolean z3 = i < top && bottom < i2;
                if (view == null) {
                    view = view2;
                    z2 = z3;
                } else {
                    boolean z4 = (z && top < view.getTop()) || (!z && bottom > view.getBottom());
                    if (z2) {
                        if (z3 && z4) {
                            view = view2;
                        }
                    } else if (z3) {
                        view = view2;
                        z2 = true;
                    } else if (z4) {
                        view = view2;
                    }
                }
            }
        }
        return view;
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public final void m794(int i, int i2, int[] iArr) {
        int scrollY = getScrollY();
        scrollBy(0, i);
        int scrollY2 = getScrollY() - scrollY;
        if (iArr != null) {
            iArr[1] = iArr[1] + scrollY2;
        }
        this.f848.m8883(0, scrollY2, 0, i - scrollY2, null, i2, iArr);
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public final void m795(android.view.View view) {
        view.getDrawingRect(this.f857);
        offsetDescendantRectToMyCoords(view, this.f857);
        int iM824 = m824(this.f857);
        if (iM824 != 0) {
            scrollBy(0, iM824);
        }
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public final void m796() {
        this.f865 = new android.widget.OverScroller(getContext());
        setFocusable(true);
        setDescendantFocusability(262144);
        setWillNotDraw(false);
        android.view.ViewConfiguration viewConfiguration = android.view.ViewConfiguration.get(getContext());
        this.f852 = viewConfiguration.getScaledTouchSlop();
        this.f849 = viewConfiguration.getScaledMinimumFlingVelocity();
        this.f867 = viewConfiguration.getScaledMaximumFlingVelocity();
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public final boolean m797(android.graphics.Rect rect, boolean z) {
        int iM824 = m824(rect);
        boolean z2 = iM824 != 0;
        if (z2) {
            if (z) {
                scrollBy(0, iM824);
                return z2;
            }
            m810(0, iM824);
        }
        return z2;
    }

    @Override // p116.InterfaceC2398
    /* JADX INFO: renamed from: ᔫ */
    public boolean mo408(android.view.View view, android.view.View view2, int i, int i2) {
        return (i & 2) != 0;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0060  */
    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public final int m798(int i, float f) {
        float fM8060;
        int iRound;
        float width = f / getWidth();
        float height = i / getHeight();
        float f2 = 0.0f;
        if (p110.C2245.m8057(this.f871) == 0.0f) {
            if (p110.C2245.m8057(this.f858) != 0.0f) {
                fM8060 = p110.C2245.m8060(this.f858, height, 1.0f - width);
                if (p110.C2245.m8057(this.f858) == 0.0f) {
                    this.f858.onRelease();
                }
            }
            iRound = java.lang.Math.round(f2 * getHeight());
            if (iRound != 0) {
                invalidate();
            }
            return iRound;
        }
        fM8060 = -p110.C2245.m8060(this.f871, -height, width);
        if (p110.C2245.m8057(this.f871) == 0.0f) {
            this.f871.onRelease();
        }
        f2 = fM8060;
        iRound = java.lang.Math.round(f2 * getHeight());
        if (iRound != 0) {
            invalidate();
        }
        return iRound;
    }

    @Override // p116.InterfaceC2398
    /* JADX INFO: renamed from: ᜩ */
    public void mo409(android.view.View view, int i) {
        this.f851.m8933(view, i);
        m800(i);
    }

    @Override // p116.InterfaceC2398
    /* JADX INFO: renamed from: ᠰ */
    public void mo410(android.view.View view, int i, int i2, int i3, int i4, int i5) {
        m794(i4, i5, null);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean m799(int i) {
        android.view.View viewFindFocus = findFocus();
        if (viewFindFocus == this) {
            viewFindFocus = null;
        }
        android.view.View viewFindNextFocus = android.view.FocusFinder.getInstance().findNextFocus(this, viewFindFocus, i);
        int maxScrollAmount = getMaxScrollAmount();
        if (viewFindNextFocus == null || !m818(viewFindNextFocus, maxScrollAmount, getHeight())) {
            if (i == 33 && getScrollY() < maxScrollAmount) {
                maxScrollAmount = getScrollY();
            } else if (i == 130 && getChildCount() > 0) {
                android.view.View childAt = getChildAt(0);
                maxScrollAmount = java.lang.Math.min((childAt.getBottom() + ((android.widget.FrameLayout.LayoutParams) childAt.getLayoutParams()).bottomMargin) - ((getScrollY() + getHeight()) - getPaddingBottom()), maxScrollAmount);
            }
            if (maxScrollAmount == 0) {
                return false;
            }
            if (i != 130) {
                maxScrollAmount = -maxScrollAmount;
            }
            m816(maxScrollAmount);
        } else {
            viewFindNextFocus.getDrawingRect(this.f857);
            offsetDescendantRectToMyCoords(viewFindNextFocus, this.f857);
            m816(m824(this.f857));
            viewFindNextFocus.requestFocus(i);
        }
        if (viewFindFocus == null || !viewFindFocus.isFocused() || !m788(viewFindFocus)) {
            return true;
        }
        int descendantFocusability = getDescendantFocusability();
        setDescendantFocusability(131072);
        requestFocus();
        setDescendantFocusability(descendantFocusability);
        return true;
    }

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public void m800(int i) {
        this.f848.m8868(i);
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public final boolean m801(int i, int i2, int i3) {
        int height = getHeight();
        int scrollY = getScrollY();
        int i4 = height + scrollY;
        boolean z = false;
        boolean z2 = i == 33;
        android.view.View viewM793 = m793(z2, i2, i3);
        if (viewM793 == null) {
            viewM793 = this;
        }
        if (i2 < scrollY || i3 > i4) {
            m816(z2 ? i2 - scrollY : i3 - i4);
            z = true;
        }
        if (viewM793 != findFocus()) {
            viewM793.requestFocus(i);
        }
        return z;
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public final boolean m802(int i, int i2) {
        if (getChildCount() > 0) {
            int scrollY = getScrollY();
            android.view.View childAt = getChildAt(0);
            if (i2 >= childAt.getTop() - scrollY && i2 < childAt.getBottom() - scrollY && i >= childAt.getLeft() && i < childAt.getRight()) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public final void m803(int i, int i2, int i3, boolean z) {
        if (getChildCount() == 0) {
            return;
        }
        if (android.view.animation.AnimationUtils.currentAnimationTimeMillis() - this.f855 > 250) {
            android.view.View childAt = getChildAt(0);
            android.widget.FrameLayout.LayoutParams layoutParams = (android.widget.FrameLayout.LayoutParams) childAt.getLayoutParams();
            int height = childAt.getHeight() + layoutParams.topMargin + layoutParams.bottomMargin;
            int height2 = (getHeight() - getPaddingTop()) - getPaddingBottom();
            int scrollY = getScrollY();
            this.f865.startScroll(getScrollX(), scrollY, 0, java.lang.Math.max(0, java.lang.Math.min(i2 + scrollY, java.lang.Math.max(0, height - height2))) - scrollY, i3);
            m813(z);
        } else {
            if (!this.f865.isFinished()) {
                m807();
            }
            scrollBy(i, i2);
        }
        this.f855 = android.view.animation.AnimationUtils.currentAnimationTimeMillis();
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final boolean m804() {
        if (getChildCount() > 0) {
            android.view.View childAt = getChildAt(0);
            android.widget.FrameLayout.LayoutParams layoutParams = (android.widget.FrameLayout.LayoutParams) childAt.getLayoutParams();
            if (childAt.getHeight() + layoutParams.topMargin + layoutParams.bottomMargin > (getHeight() - getPaddingTop()) - getPaddingBottom()) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean m805(int i, int i2, int[] iArr, int[] iArr2, int i3) {
        return this.f848.m8878(i, i2, iArr, iArr2, i3);
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public final void m806() {
        android.view.VelocityTracker velocityTracker = this.f866;
        if (velocityTracker == null) {
            this.f866 = android.view.VelocityTracker.obtain();
        } else {
            velocityTracker.clear();
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m807() {
        this.f865.abortAnimation();
        m800(1);
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void m808(int i) {
        if (getChildCount() > 0) {
            this.f865.fling(getScrollX(), getScrollY(), 0, i, 0, 0, Integer.MIN_VALUE, Integer.MAX_VALUE, 0, 0);
            m813(true);
        }
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public final void m809(android.view.MotionEvent motionEvent) {
        int actionIndex = motionEvent.getActionIndex();
        if (motionEvent.getPointerId(actionIndex) == this.f850) {
            int i = actionIndex == 0 ? 1 : 0;
            this.f862 = (int) motionEvent.getY(i);
            this.f850 = motionEvent.getPointerId(i);
            android.view.VelocityTracker velocityTracker = this.f866;
            if (velocityTracker != null) {
                velocityTracker.clear();
            }
        }
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public final void m810(int i, int i2) {
        m803(i, i2, 250, false);
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public final void m811() {
        android.view.VelocityTracker velocityTracker = this.f866;
        if (velocityTracker != null) {
            velocityTracker.recycle();
            this.f866 = null;
        }
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public boolean m812(int i) {
        int childCount;
        boolean z = i == 130;
        int height = getHeight();
        android.graphics.Rect rect = this.f857;
        rect.top = 0;
        rect.bottom = height;
        if (z && (childCount = getChildCount()) > 0) {
            android.view.View childAt = getChildAt(childCount - 1);
            this.f857.bottom = childAt.getBottom() + ((android.widget.FrameLayout.LayoutParams) childAt.getLayoutParams()).bottomMargin + getPaddingBottom();
            android.graphics.Rect rect2 = this.f857;
            rect2.top = rect2.bottom - height;
        }
        android.graphics.Rect rect3 = this.f857;
        return m801(i, rect3.top, rect3.bottom);
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public final void m813(boolean z) {
        if (z) {
            m791(2, 1);
        } else {
            m800(1);
        }
        this.f856 = getScrollY();
        p116.C2415.m8681(this);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m814(int i, int i2, int i3, int i4, int[] iArr, int i5, int[] iArr2) {
        this.f848.m8883(i, i2, i3, i4, iArr, i5, iArr2);
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public boolean m815(int i) {
        return this.f848.m8877(i);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final void m816(int i) {
        if (i != 0) {
            if (this.f854) {
                m810(0, i);
            } else {
                scrollBy(0, i);
            }
        }
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public boolean m817(int i) {
        boolean z = i == 130;
        int height = getHeight();
        if (z) {
            this.f857.top = getScrollY() + height;
            int childCount = getChildCount();
            if (childCount > 0) {
                android.view.View childAt = getChildAt(childCount - 1);
                int bottom = childAt.getBottom() + ((android.widget.FrameLayout.LayoutParams) childAt.getLayoutParams()).bottomMargin + getPaddingBottom();
                android.graphics.Rect rect = this.f857;
                if (rect.top + height > bottom) {
                    rect.top = bottom - height;
                }
            }
        } else {
            this.f857.top = getScrollY() - height;
            android.graphics.Rect rect2 = this.f857;
            if (rect2.top < 0) {
                rect2.top = 0;
            }
        }
        android.graphics.Rect rect3 = this.f857;
        int i2 = rect3.top;
        int i3 = height + i2;
        rect3.bottom = i3;
        return m801(i, i2, i3);
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public final boolean m818(android.view.View view, int i, int i2) {
        view.getDrawingRect(this.f857);
        offsetDescendantRectToMyCoords(view, this.f857);
        return this.f857.bottom + i >= getScrollY() && this.f857.top - i <= getScrollY() + i2;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final boolean m819(int i) {
        if (p110.C2245.m8057(this.f871) != 0.0f) {
            this.f871.onAbsorb(i);
            return true;
        }
        if (p110.C2245.m8057(this.f858) == 0.0f) {
            return false;
        }
        this.f858.onAbsorb(-i);
        return true;
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public boolean m820(int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8, boolean z) {
        boolean z2;
        boolean z3;
        int i9;
        int overScrollMode = getOverScrollMode();
        boolean z4 = computeHorizontalScrollRange() > computeHorizontalScrollExtent();
        boolean z5 = computeVerticalScrollRange() > computeVerticalScrollExtent();
        boolean z6 = overScrollMode == 0 || (overScrollMode == 1 && z4);
        boolean z7 = overScrollMode == 0 || (overScrollMode == 1 && z5);
        int i10 = i3 + i;
        int i11 = !z6 ? 0 : i7;
        int i12 = i4 + i2;
        int i13 = !z7 ? 0 : i8;
        int i14 = -i11;
        int i15 = i11 + i5;
        int i16 = -i13;
        int i17 = i13 + i6;
        if (i10 > i15) {
            i10 = i15;
            z2 = true;
        } else if (i10 < i14) {
            z2 = true;
            i10 = i14;
        } else {
            z2 = false;
        }
        if (i12 > i17) {
            i12 = i17;
            z3 = true;
        } else if (i12 < i16) {
            z3 = true;
            i12 = i16;
        } else {
            z3 = false;
        }
        if (!z3 || m815(1)) {
            i9 = i10;
        } else {
            int i18 = i10;
            this.f865.springBack(i18, i12, 0, 0, 0, getScrollRange());
            i9 = i18;
        }
        onOverScrolled(i9, i12, z2, z3);
        return z2 || z3;
    }

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public final boolean m821(android.view.MotionEvent motionEvent) {
        boolean z;
        if (p110.C2245.m8057(this.f871) != 0.0f) {
            p110.C2245.m8060(this.f871, 0.0f, motionEvent.getY() / getHeight());
            z = true;
        } else {
            z = false;
        }
        if (p110.C2245.m8057(this.f858) == 0.0f) {
            return z;
        }
        p110.C2245.m8060(this.f858, 0.0f, 1.0f - (motionEvent.getY() / getHeight()));
        return true;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public boolean m822(android.view.KeyEvent keyEvent) {
        this.f857.setEmpty();
        if (m804()) {
            if (keyEvent.getAction() == 0) {
                int keyCode = keyEvent.getKeyCode();
                if (keyCode == 19) {
                    return !keyEvent.isAltPressed() ? m799(33) : m812(33);
                }
                if (keyCode == 20) {
                    return !keyEvent.isAltPressed() ? m799(130) : m812(130);
                }
                if (keyCode == 62) {
                    m817(keyEvent.isShiftPressed() ? 33 : 130);
                    return false;
                }
            }
            return false;
        }
        if (isFocused() && keyEvent.getKeyCode() != 4) {
            android.view.View viewFindFocus = findFocus();
            if (viewFindFocus == this) {
                viewFindFocus = null;
            }
            android.view.View viewFindNextFocus = android.view.FocusFinder.getInstance().findNextFocus(this, viewFindFocus, 130);
            if (viewFindNextFocus != null && viewFindNextFocus != this && viewFindNextFocus.requestFocus(130)) {
                return true;
            }
        }
        return false;
    }

    @Override // p116.InterfaceC2398
    /* JADX INFO: renamed from: 䅮 */
    public void mo426(android.view.View view, int i, int i2, int[] iArr, int i3) {
        m805(i, i2, iArr, null, i3);
    }

    @Override // p116.InterfaceC2402
    /* JADX INFO: renamed from: 䆛 */
    public void mo427(android.view.View view, int i, int i2, int i3, int i4, int i5, int[] iArr) {
        m794(i4, i5, iArr);
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public void m823(int i, int i2, boolean z) {
        m792(i, i2, 250, z);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int m824(android.graphics.Rect rect) {
        if (getChildCount() == 0) {
            return 0;
        }
        int height = getHeight();
        int scrollY = getScrollY();
        int i = scrollY + height;
        int verticalFadingEdgeLength = getVerticalFadingEdgeLength();
        if (rect.top > 0) {
            scrollY += verticalFadingEdgeLength;
        }
        android.view.View childAt = getChildAt(0);
        android.widget.FrameLayout.LayoutParams layoutParams = (android.widget.FrameLayout.LayoutParams) childAt.getLayoutParams();
        int i2 = rect.bottom < (childAt.getHeight() + layoutParams.topMargin) + layoutParams.bottomMargin ? i - verticalFadingEdgeLength : i;
        int i3 = rect.bottom;
        if (i3 > i2 && rect.top > scrollY) {
            return java.lang.Math.min(rect.height() > height ? rect.top - scrollY : rect.bottom - i2, (childAt.getBottom() + layoutParams.bottomMargin) - i);
        }
        if (rect.top >= scrollY || i3 >= i2) {
            return 0;
        }
        return java.lang.Math.max(rect.height() > height ? 0 - (i2 - rect.bottom) : 0 - (scrollY - rect.top), -getScrollY());
    }

    public NestedScrollView(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.f857 = new android.graphics.Rect();
        this.f847 = true;
        this.f853 = false;
        this.f868 = null;
        this.f864 = false;
        this.f854 = true;
        this.f850 = -1;
        this.f860 = new int[2];
        this.f861 = new int[2];
        this.f871 = p110.C2245.m8059(context, attributeSet);
        this.f858 = p110.C2245.m8059(context, attributeSet);
        m796();
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, f844, i, 0);
        setFillViewport(typedArrayObtainStyledAttributes.getBoolean(0, false));
        typedArrayObtainStyledAttributes.recycle();
        this.f851 = new p116.C2470(this);
        this.f848 = new p116.C2440(this);
        setNestedScrollingEnabled(true);
        p116.C2415.m8650(this, f845);
    }

    @Override // android.view.ViewGroup
    public void addView(android.view.View view, int i) {
        if (getChildCount() <= 0) {
            super.addView(view, i);
            return;
        }
        throw new java.lang.IllegalStateException("ScrollView can host only one direct child");
    }

    @Override // android.view.ViewGroup, android.view.ViewManager
    public void addView(android.view.View view, android.view.ViewGroup.LayoutParams layoutParams) {
        if (getChildCount() <= 0) {
            super.addView(view, layoutParams);
            return;
        }
        throw new java.lang.IllegalStateException("ScrollView can host only one direct child");
    }

    @Override // android.view.ViewGroup
    public void addView(android.view.View view, int i, android.view.ViewGroup.LayoutParams layoutParams) {
        if (getChildCount() <= 0) {
            super.addView(view, i, layoutParams);
            return;
        }
        throw new java.lang.IllegalStateException("ScrollView can host only one direct child");
    }
}
