package androidx.appcompat.widget;

/* JADX INFO: loaded from: classes.dex */
@android.annotation.SuppressLint({"UnknownNullness"})
public class ActionBarOverlayLayout extends android.view.ViewGroup implements p141.InterfaceC2666, p116.InterfaceC2398, p116.InterfaceC2402 {

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public static final int[] f456 = {p078.C1688.f8523, android.R.attr.windowContentOverlay};

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public androidx.appcompat.widget.ActionBarOverlayLayout.InterfaceC0097 f457;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean f458;

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public p116.C2488 f459;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final android.graphics.Rect f460;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public final android.graphics.Rect f461;

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public final android.animation.AnimatorListenerAdapter f462;

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public p116.C2488 f463;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public final android.graphics.Rect f464;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean f465;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public int f466;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f467;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public p116.C2488 f468;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f469;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p141.InterfaceC2750 f470;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public p116.C2488 f471;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public final android.graphics.Rect f472;

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public final java.lang.Runnable f473;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public final android.graphics.Rect f474;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f475;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public final android.graphics.Rect f476;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public boolean f477;

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public final p116.C2470 f478;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public androidx.appcompat.widget.ContentFrameLayout f479;

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public android.view.ViewPropertyAnimator f480;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean f481;

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public final java.lang.Runnable f482;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public final android.graphics.Rect f483;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean f484;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public int f485;

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public android.widget.OverScroller f486;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public androidx.appcompat.widget.ActionBarContainer f487;

    /* JADX INFO: renamed from: androidx.appcompat.widget.ActionBarOverlayLayout$ᡋ, reason: contains not printable characters */
    public class RunnableC0094 implements java.lang.Runnable {
        public RunnableC0094() {
        }

        @Override // java.lang.Runnable
        public void run() {
            androidx.appcompat.widget.ActionBarOverlayLayout.this.m420();
            androidx.appcompat.widget.ActionBarOverlayLayout actionBarOverlayLayout = androidx.appcompat.widget.ActionBarOverlayLayout.this;
            actionBarOverlayLayout.f480 = actionBarOverlayLayout.f487.animate().translationY(0.0f).setListener(androidx.appcompat.widget.ActionBarOverlayLayout.this.f462);
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.ActionBarOverlayLayout$ⰼ, reason: contains not printable characters */
    public class RunnableC0095 implements java.lang.Runnable {
        public RunnableC0095() {
        }

        @Override // java.lang.Runnable
        public void run() {
            androidx.appcompat.widget.ActionBarOverlayLayout.this.m420();
            androidx.appcompat.widget.ActionBarOverlayLayout actionBarOverlayLayout = androidx.appcompat.widget.ActionBarOverlayLayout.this;
            actionBarOverlayLayout.f480 = actionBarOverlayLayout.f487.animate().translationY(-androidx.appcompat.widget.ActionBarOverlayLayout.this.f487.getHeight()).setListener(androidx.appcompat.widget.ActionBarOverlayLayout.this.f462);
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.ActionBarOverlayLayout$Ⲩ, reason: contains not printable characters */
    public class C0096 extends android.animation.AnimatorListenerAdapter {
        public C0096() {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationCancel(android.animation.Animator animator) {
            androidx.appcompat.widget.ActionBarOverlayLayout actionBarOverlayLayout = androidx.appcompat.widget.ActionBarOverlayLayout.this;
            actionBarOverlayLayout.f480 = null;
            actionBarOverlayLayout.f481 = false;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            androidx.appcompat.widget.ActionBarOverlayLayout actionBarOverlayLayout = androidx.appcompat.widget.ActionBarOverlayLayout.this;
            actionBarOverlayLayout.f480 = null;
            actionBarOverlayLayout.f481 = false;
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.ActionBarOverlayLayout$㷘, reason: contains not printable characters */
    public interface InterfaceC0097 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        void mo430();

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        void mo431(int i);

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        void mo432();

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        void mo433();

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        void mo434();

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        void mo435(boolean z);
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.ActionBarOverlayLayout$䊌, reason: contains not printable characters */
    public static class C0098 extends android.view.ViewGroup.MarginLayoutParams {
        public C0098(android.content.Context context, android.util.AttributeSet attributeSet) {
            super(context, attributeSet);
        }

        public C0098(int i, int i2) {
            super(i, i2);
        }

        public C0098(android.view.ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
        }
    }

    public ActionBarOverlayLayout(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f469 = 0;
        this.f464 = new android.graphics.Rect();
        this.f460 = new android.graphics.Rect();
        this.f483 = new android.graphics.Rect();
        this.f461 = new android.graphics.Rect();
        this.f472 = new android.graphics.Rect();
        this.f474 = new android.graphics.Rect();
        this.f476 = new android.graphics.Rect();
        p116.C2488 c2488 = p116.C2488.f11034;
        this.f468 = c2488;
        this.f471 = c2488;
        this.f463 = c2488;
        this.f459 = c2488;
        this.f462 = new androidx.appcompat.widget.ActionBarOverlayLayout.C0096();
        this.f473 = new androidx.appcompat.widget.ActionBarOverlayLayout.RunnableC0094();
        this.f482 = new androidx.appcompat.widget.ActionBarOverlayLayout.RunnableC0095();
        m412(context);
        this.f478 = new p116.C2470(this);
    }

    @Override // android.view.ViewGroup
    public boolean checkLayoutParams(android.view.ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof androidx.appcompat.widget.ActionBarOverlayLayout.C0098;
    }

    @Override // android.view.View
    public void draw(android.graphics.Canvas canvas) {
        super.draw(canvas);
        if (this.f475 == null || this.f458) {
            return;
        }
        int bottom = this.f487.getVisibility() == 0 ? (int) (this.f487.getBottom() + this.f487.getTranslationY() + 0.5f) : 0;
        this.f475.setBounds(0, bottom, getWidth(), this.f475.getIntrinsicHeight() + bottom);
        this.f475.draw(canvas);
    }

    @Override // android.view.View
    public boolean fitSystemWindows(android.graphics.Rect rect) {
        return super.fitSystemWindows(rect);
    }

    public int getActionBarHideOffset() {
        androidx.appcompat.widget.ActionBarContainer actionBarContainer = this.f487;
        if (actionBarContainer != null) {
            return -((int) actionBarContainer.getTranslationY());
        }
        return 0;
    }

    @Override // android.view.ViewGroup
    public int getNestedScrollAxes() {
        return this.f478.m8932();
    }

    public java.lang.CharSequence getTitle() {
        m402();
        return this.f470.getTitle();
    }

    @Override // android.view.View
    public android.view.WindowInsets onApplyWindowInsets(android.view.WindowInsets windowInsets) {
        m402();
        p116.C2488 c2488M8971 = p116.C2488.m8971(windowInsets, this);
        boolean zM425 = m425(this.f487, new android.graphics.Rect(c2488M8971.m8989(), c2488M8971.m8987(), c2488M8971.m8985(), c2488M8971.m8976()), true, true, false, true);
        p116.C2415.m8725(this, c2488M8971, this.f464);
        android.graphics.Rect rect = this.f464;
        p116.C2488 c2488M8990 = c2488M8971.m8990(rect.left, rect.top, rect.right, rect.bottom);
        this.f468 = c2488M8990;
        boolean z = true;
        if (!this.f471.equals(c2488M8990)) {
            this.f471 = this.f468;
            zM425 = true;
        }
        if (this.f460.equals(this.f464)) {
            z = zM425;
        } else {
            this.f460.set(this.f464);
        }
        if (z) {
            requestLayout();
        }
        return c2488M8971.m8980().m8978().m8977().m8984();
    }

    @Override // android.view.View
    public void onConfigurationChanged(android.content.res.Configuration configuration) {
        super.onConfigurationChanged(configuration);
        m412(getContext());
        p116.C2415.m8720(this);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        m420();
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onLayout(boolean z, int i, int i2, int i3, int i4) {
        int childCount = getChildCount();
        int paddingLeft = getPaddingLeft();
        int paddingTop = getPaddingTop();
        for (int i5 = 0; i5 < childCount; i5++) {
            android.view.View childAt = getChildAt(i5);
            if (childAt.getVisibility() != 8) {
                androidx.appcompat.widget.ActionBarOverlayLayout.C0098 c0098 = (androidx.appcompat.widget.ActionBarOverlayLayout.C0098) childAt.getLayoutParams();
                int measuredWidth = childAt.getMeasuredWidth();
                int measuredHeight = childAt.getMeasuredHeight();
                int i6 = ((android.view.ViewGroup.MarginLayoutParams) c0098).leftMargin + paddingLeft;
                int i7 = ((android.view.ViewGroup.MarginLayoutParams) c0098).topMargin + paddingTop;
                childAt.layout(i6, i7, measuredWidth + i6, measuredHeight + i7);
            }
        }
    }

    @Override // android.view.View
    public void onMeasure(int i, int i2) {
        int measuredHeight;
        m402();
        measureChildWithMargins(this.f487, i, 0, i2, 0);
        androidx.appcompat.widget.ActionBarOverlayLayout.C0098 c0098 = (androidx.appcompat.widget.ActionBarOverlayLayout.C0098) this.f487.getLayoutParams();
        int iMax = java.lang.Math.max(0, this.f487.getMeasuredWidth() + ((android.view.ViewGroup.MarginLayoutParams) c0098).leftMargin + ((android.view.ViewGroup.MarginLayoutParams) c0098).rightMargin);
        int iMax2 = java.lang.Math.max(0, this.f487.getMeasuredHeight() + ((android.view.ViewGroup.MarginLayoutParams) c0098).topMargin + ((android.view.ViewGroup.MarginLayoutParams) c0098).bottomMargin);
        int iCombineMeasuredStates = android.view.View.combineMeasuredStates(0, this.f487.getMeasuredState());
        boolean z = (p116.C2415.m8669(this) & 256) != 0;
        if (z) {
            measuredHeight = this.f467;
            if (this.f484 && this.f487.getTabContainer() != null) {
                measuredHeight += this.f467;
            }
        } else {
            measuredHeight = this.f487.getVisibility() != 8 ? this.f487.getMeasuredHeight() : 0;
        }
        this.f483.set(this.f464);
        p116.C2488 c2488 = this.f468;
        this.f463 = c2488;
        if (this.f465 || z) {
            this.f463 = new p116.C2488.C2492(this.f463).m9001(p029.C1107.m5254(c2488.m8989(), this.f463.m8987() + measuredHeight, this.f463.m8985(), this.f463.m8976())).m9002();
        } else {
            android.graphics.Rect rect = this.f483;
            rect.top += measuredHeight;
            rect.bottom = rect.bottom;
            this.f463 = c2488.m8990(0, measuredHeight, 0, 0);
        }
        m425(this.f479, this.f483, true, true, true, true);
        if (!this.f459.equals(this.f463)) {
            p116.C2488 c2489 = this.f463;
            this.f459 = c2489;
            p116.C2415.m8688(this.f479, c2489);
        }
        measureChildWithMargins(this.f479, i, 0, i2, 0);
        androidx.appcompat.widget.ActionBarOverlayLayout.C0098 c0099 = (androidx.appcompat.widget.ActionBarOverlayLayout.C0098) this.f479.getLayoutParams();
        int iMax3 = java.lang.Math.max(iMax, this.f479.getMeasuredWidth() + ((android.view.ViewGroup.MarginLayoutParams) c0099).leftMargin + ((android.view.ViewGroup.MarginLayoutParams) c0099).rightMargin);
        int iMax4 = java.lang.Math.max(iMax2, this.f479.getMeasuredHeight() + ((android.view.ViewGroup.MarginLayoutParams) c0099).topMargin + ((android.view.ViewGroup.MarginLayoutParams) c0099).bottomMargin);
        int iCombineMeasuredStates2 = android.view.View.combineMeasuredStates(iCombineMeasuredStates, this.f479.getMeasuredState());
        setMeasuredDimension(android.view.View.resolveSizeAndState(java.lang.Math.max(iMax3 + getPaddingLeft() + getPaddingRight(), getSuggestedMinimumWidth()), i, iCombineMeasuredStates2), android.view.View.resolveSizeAndState(java.lang.Math.max(iMax4 + getPaddingTop() + getPaddingBottom(), getSuggestedMinimumHeight()), i2, iCombineMeasuredStates2 << 16));
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public boolean onNestedFling(android.view.View view, float f, float f2, boolean z) {
        if (!this.f477 || !z) {
            return false;
        }
        if (m423(f2)) {
            m405();
        } else {
            m428();
        }
        this.f481 = true;
        return true;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public boolean onNestedPreFling(android.view.View view, float f, float f2) {
        return false;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void onNestedPreScroll(android.view.View view, int i, int i2, int[] iArr) {
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void onNestedScroll(android.view.View view, int i, int i2, int i3, int i4) {
        int i5 = this.f485 + i2;
        this.f485 = i5;
        setActionBarHideOffset(i5);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void onNestedScrollAccepted(android.view.View view, android.view.View view2, int i) {
        this.f478.m8930(view, view2, i);
        this.f485 = getActionBarHideOffset();
        m420();
        androidx.appcompat.widget.ActionBarOverlayLayout.InterfaceC0097 interfaceC0097 = this.f457;
        if (interfaceC0097 != null) {
            interfaceC0097.mo430();
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public boolean onStartNestedScroll(android.view.View view, android.view.View view2, int i) {
        if ((i & 2) == 0 || this.f487.getVisibility() != 0) {
            return false;
        }
        return this.f477;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void onStopNestedScroll(android.view.View view) {
        if (this.f477 && !this.f481) {
            if (this.f485 <= this.f487.getHeight()) {
                m404();
            } else {
                m407();
            }
        }
        androidx.appcompat.widget.ActionBarOverlayLayout.InterfaceC0097 interfaceC0097 = this.f457;
        if (interfaceC0097 != null) {
            interfaceC0097.mo434();
        }
    }

    @Override // android.view.View
    @java.lang.Deprecated
    public void onWindowSystemUiVisibilityChanged(int i) {
        super.onWindowSystemUiVisibilityChanged(i);
        m402();
        int i2 = this.f466 ^ i;
        this.f466 = i;
        boolean z = (i & 4) == 0;
        boolean z2 = (i & 256) != 0;
        androidx.appcompat.widget.ActionBarOverlayLayout.InterfaceC0097 interfaceC0097 = this.f457;
        if (interfaceC0097 != null) {
            interfaceC0097.mo435(!z2);
            if (z || !z2) {
                this.f457.mo433();
            } else {
                this.f457.mo432();
            }
        }
        if ((i2 & 256) == 0 || this.f457 == null) {
            return;
        }
        p116.C2415.m8720(this);
    }

    @Override // android.view.View
    public void onWindowVisibilityChanged(int i) {
        super.onWindowVisibilityChanged(i);
        this.f469 = i;
        androidx.appcompat.widget.ActionBarOverlayLayout.InterfaceC0097 interfaceC0097 = this.f457;
        if (interfaceC0097 != null) {
            interfaceC0097.mo431(i);
        }
    }

    public void setActionBarHideOffset(int i) {
        m420();
        this.f487.setTranslationY(-java.lang.Math.max(0, java.lang.Math.min(i, this.f487.getHeight())));
    }

    public void setActionBarVisibilityCallback(androidx.appcompat.widget.ActionBarOverlayLayout.InterfaceC0097 interfaceC0097) {
        this.f457 = interfaceC0097;
        if (getWindowToken() != null) {
            this.f457.mo431(this.f469);
            int i = this.f466;
            if (i != 0) {
                onWindowSystemUiVisibilityChanged(i);
                p116.C2415.m8720(this);
            }
        }
    }

    public void setHasNonEmbeddedTabs(boolean z) {
        this.f484 = z;
    }

    public void setHideOnContentScrollEnabled(boolean z) {
        if (z != this.f477) {
            this.f477 = z;
            if (z) {
                return;
            }
            m420();
            setActionBarHideOffset(0);
        }
    }

    public void setIcon(int i) {
        m402();
        this.f470.setIcon(i);
    }

    public void setLogo(int i) {
        m402();
        this.f470.mo632(i);
    }

    public void setOverlayMode(boolean z) {
        this.f465 = z;
        this.f458 = z && getContext().getApplicationInfo().targetSdkVersion < 19;
    }

    public void setShowingForActionMode(boolean z) {
    }

    public void setUiOptions(int i) {
    }

    @Override // p141.InterfaceC2666
    public void setWindowCallback(android.view.Window.Callback callback) {
        m402();
        this.f470.setWindowCallback(callback);
    }

    @Override // p141.InterfaceC2666
    public void setWindowTitle(java.lang.CharSequence charSequence) {
        m402();
        this.f470.setWindowTitle(charSequence);
    }

    @Override // android.view.ViewGroup
    public boolean shouldDelayChildPressedState() {
        return false;
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public void m402() {
        if (this.f479 == null) {
            this.f479 = (androidx.appcompat.widget.ContentFrameLayout) findViewById(p078.C1687.f8482);
            this.f487 = (androidx.appcompat.widget.ActionBarContainer) findViewById(p078.C1687.f8486);
            this.f470 = m418(findViewById(p078.C1687.f8489));
        }
    }

    @Override // p116.InterfaceC2398
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void mo403(android.view.View view, android.view.View view2, int i, int i2) {
        if (i2 == 0) {
            onNestedScrollAccepted(view, view2, i);
        }
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final void m404() {
        m420();
        postDelayed(this.f473, 600L);
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final void m405() {
        m420();
        this.f482.run();
    }

    @Override // android.view.ViewGroup
    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public androidx.appcompat.widget.ActionBarOverlayLayout.C0098 generateDefaultLayoutParams() {
        return new androidx.appcompat.widget.ActionBarOverlayLayout.C0098(-1, -1);
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public final void m407() {
        m420();
        postDelayed(this.f482, 600L);
    }

    @Override // p116.InterfaceC2398
    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean mo408(android.view.View view, android.view.View view2, int i, int i2) {
        return i2 == 0 && onStartNestedScroll(view, view2, i);
    }

    @Override // p116.InterfaceC2398
    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public void mo409(android.view.View view, int i) {
        if (i == 0) {
            onStopNestedScroll(view);
        }
    }

    @Override // p116.InterfaceC2398
    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public void mo410(android.view.View view, int i, int i2, int i3, int i4, int i5) {
        if (i5 == 0) {
            onNestedScroll(view, i, i2, i3, i4);
        }
    }

    @Override // p141.InterfaceC2666
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean mo411() {
        m402();
        return this.f470.mo635();
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public final void m412(android.content.Context context) {
        android.content.res.TypedArray typedArrayObtainStyledAttributes = getContext().getTheme().obtainStyledAttributes(f456);
        this.f467 = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, 0);
        android.graphics.drawable.Drawable drawable = typedArrayObtainStyledAttributes.getDrawable(1);
        this.f475 = drawable;
        setWillNotDraw(drawable == null);
        typedArrayObtainStyledAttributes.recycle();
        this.f458 = context.getApplicationInfo().targetSdkVersion < 19;
        this.f486 = new android.widget.OverScroller(context);
    }

    @Override // p141.InterfaceC2666
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void mo413() {
        m402();
        this.f470.mo637();
    }

    @Override // p141.InterfaceC2666
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean mo414() {
        m402();
        return this.f470.mo638();
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public boolean m415() {
        return this.f465;
    }

    @Override // p141.InterfaceC2666
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void mo416(android.view.Menu menu, androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 interfaceC0070) {
        m402();
        this.f470.mo640(menu, interfaceC0070);
    }

    @Override // android.view.ViewGroup
    /* JADX INFO: renamed from: わ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public androidx.appcompat.widget.ActionBarOverlayLayout.C0098 generateLayoutParams(android.util.AttributeSet attributeSet) {
        return new androidx.appcompat.widget.ActionBarOverlayLayout.C0098(getContext(), attributeSet);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public final p141.InterfaceC2750 m418(android.view.View view) {
        if (view instanceof p141.InterfaceC2750) {
            return (p141.InterfaceC2750) view;
        }
        if (view instanceof androidx.appcompat.widget.Toolbar) {
            return ((androidx.appcompat.widget.Toolbar) view).getWrapper();
        }
        throw new java.lang.IllegalStateException("Can't make a decor toolbar out of " + view.getClass().getSimpleName());
    }

    @Override // p141.InterfaceC2666
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean mo419() {
        m402();
        return this.f470.mo645();
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public void m420() {
        removeCallbacks(this.f473);
        removeCallbacks(this.f482);
        android.view.ViewPropertyAnimator viewPropertyAnimator = this.f480;
        if (viewPropertyAnimator != null) {
            viewPropertyAnimator.cancel();
        }
    }

    @Override // p141.InterfaceC2666
    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public void mo421(int i) {
        m402();
        if (i == 2) {
            this.f470.mo629();
        } else if (i == 5) {
            this.f470.mo641();
        } else {
            if (i != 109) {
                return;
            }
            setOverlayMode(true);
        }
    }

    @Override // p141.InterfaceC2666
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean mo422() {
        m402();
        return this.f470.mo649();
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public final boolean m423(float f) {
        this.f486.fling(0, 0, 0, (int) f, 0, 0, Integer.MIN_VALUE, Integer.MAX_VALUE);
        return this.f486.getFinalY() > this.f487.getHeight();
    }

    @Override // p141.InterfaceC2666
    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public void mo424() {
        m402();
        this.f470.mo626();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public final boolean m425(android.view.View view, android.graphics.Rect rect, boolean z, boolean z2, boolean z3, boolean z4) {
        boolean z5;
        androidx.appcompat.widget.ActionBarOverlayLayout.C0098 c0098 = (androidx.appcompat.widget.ActionBarOverlayLayout.C0098) view.getLayoutParams();
        if (z) {
            int i = ((android.view.ViewGroup.MarginLayoutParams) c0098).leftMargin;
            int i2 = rect.left;
            if (i != i2) {
                ((android.view.ViewGroup.MarginLayoutParams) c0098).leftMargin = i2;
                z5 = true;
            } else {
                z5 = false;
            }
        } else {
            z5 = false;
        }
        if (z2) {
            int i3 = ((android.view.ViewGroup.MarginLayoutParams) c0098).topMargin;
            int i4 = rect.top;
            if (i3 != i4) {
                ((android.view.ViewGroup.MarginLayoutParams) c0098).topMargin = i4;
                z5 = true;
            }
        }
        if (z4) {
            int i5 = ((android.view.ViewGroup.MarginLayoutParams) c0098).rightMargin;
            int i6 = rect.right;
            if (i5 != i6) {
                ((android.view.ViewGroup.MarginLayoutParams) c0098).rightMargin = i6;
                z5 = true;
            }
        }
        if (z3) {
            int i7 = ((android.view.ViewGroup.MarginLayoutParams) c0098).bottomMargin;
            int i8 = rect.bottom;
            if (i7 != i8) {
                ((android.view.ViewGroup.MarginLayoutParams) c0098).bottomMargin = i8;
                return true;
            }
        }
        return z5;
    }

    @Override // p116.InterfaceC2398
    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void mo426(android.view.View view, int i, int i2, int[] iArr, int i3) {
        if (i3 == 0) {
            onNestedPreScroll(view, i, i2, iArr);
        }
    }

    @Override // p116.InterfaceC2402
    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public void mo427(android.view.View view, int i, int i2, int i3, int i4, int i5, int[] iArr) {
        mo410(view, i, i2, i3, i4, i5);
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public final void m428() {
        m420();
        this.f473.run();
    }

    @Override // p141.InterfaceC2666
    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean mo429() {
        m402();
        return this.f470.mo657();
    }

    @Override // android.view.ViewGroup
    public android.view.ViewGroup.LayoutParams generateLayoutParams(android.view.ViewGroup.LayoutParams layoutParams) {
        return new androidx.appcompat.widget.ActionBarOverlayLayout.C0098(layoutParams);
    }

    public void setIcon(android.graphics.drawable.Drawable drawable) {
        m402();
        this.f470.setIcon(drawable);
    }
}
