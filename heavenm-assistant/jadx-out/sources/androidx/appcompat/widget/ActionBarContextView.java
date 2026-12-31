package androidx.appcompat.widget;

/* JADX INFO: loaded from: classes.dex */
public class ActionBarContextView extends p141.AbstractC2701 {

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public android.widget.TextView f442;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public int f443;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public android.widget.LinearLayout f444;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public android.view.View f445;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public int f446;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public boolean f447;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public int f448;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public java.lang.CharSequence f449;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public android.view.View f450;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public android.widget.TextView f451;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public java.lang.CharSequence f452;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public android.view.View f453;

    /* JADX INFO: renamed from: androidx.appcompat.widget.ActionBarContextView$Ⲩ, reason: contains not printable characters */
    public class ViewOnClickListenerC0093 implements android.view.View.OnClickListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ p114.AbstractC2369 f454;

        public ViewOnClickListenerC0093(p114.AbstractC2369 abstractC2369) {
            this.f454 = abstractC2369;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(android.view.View view) {
            this.f454.mo8457();
        }
    }

    public ActionBarContextView(android.content.Context context) {
        this(context, null);
    }

    @Override // android.view.ViewGroup
    public android.view.ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return new android.view.ViewGroup.MarginLayoutParams(-1, -2);
    }

    @Override // android.view.ViewGroup
    public android.view.ViewGroup.LayoutParams generateLayoutParams(android.util.AttributeSet attributeSet) {
        return new android.view.ViewGroup.MarginLayoutParams(getContext(), attributeSet);
    }

    @Override // p141.AbstractC2701
    public /* bridge */ /* synthetic */ int getAnimatedVisibility() {
        return super.getAnimatedVisibility();
    }

    @Override // p141.AbstractC2701
    public /* bridge */ /* synthetic */ int getContentHeight() {
        return super.getContentHeight();
    }

    public java.lang.CharSequence getSubtitle() {
        return this.f449;
    }

    public java.lang.CharSequence getTitle() {
        return this.f452;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        androidx.appcompat.widget.C0150 c0150 = this.f11622;
        if (c0150 != null) {
            c0150.m621();
            this.f11622.m613();
        }
    }

    @Override // p141.AbstractC2701, android.view.View
    public /* bridge */ /* synthetic */ boolean onHoverEvent(android.view.MotionEvent motionEvent) {
        return super.onHoverEvent(motionEvent);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onLayout(boolean z, int i, int i2, int i3, int i4) {
        boolean zM9611 = p141.C2695.m9611(this);
        int paddingRight = zM9611 ? (i3 - i) - getPaddingRight() : getPaddingLeft();
        int paddingTop = getPaddingTop();
        int paddingTop2 = ((i4 - i2) - getPaddingTop()) - getPaddingBottom();
        android.view.View view = this.f450;
        if (view != null && view.getVisibility() != 8) {
            android.view.ViewGroup.MarginLayoutParams marginLayoutParams = (android.view.ViewGroup.MarginLayoutParams) this.f450.getLayoutParams();
            int i5 = zM9611 ? marginLayoutParams.rightMargin : marginLayoutParams.leftMargin;
            int i6 = zM9611 ? marginLayoutParams.leftMargin : marginLayoutParams.rightMargin;
            int iM9629 = p141.AbstractC2701.m9629(paddingRight, i5, zM9611);
            paddingRight = p141.AbstractC2701.m9629(iM9629 + m9631(this.f450, iM9629, paddingTop, paddingTop2, zM9611), i6, zM9611);
        }
        int iM9631 = paddingRight;
        android.widget.LinearLayout linearLayout = this.f444;
        if (linearLayout != null && this.f445 == null && linearLayout.getVisibility() != 8) {
            iM9631 += m9631(this.f444, iM9631, paddingTop, paddingTop2, zM9611);
        }
        android.view.View view2 = this.f445;
        if (view2 != null) {
            m9631(view2, iM9631, paddingTop, paddingTop2, zM9611);
        }
        int paddingLeft = zM9611 ? getPaddingLeft() : (i3 - i) - getPaddingRight();
        androidx.appcompat.widget.ActionMenuView actionMenuView = this.f11621;
        if (actionMenuView != null) {
            m9631(actionMenuView, paddingLeft, paddingTop, paddingTop2, !zM9611);
        }
    }

    @Override // android.view.View
    public void onMeasure(int i, int i2) {
        if (android.view.View.MeasureSpec.getMode(i) != 1073741824) {
            throw new java.lang.IllegalStateException(getClass().getSimpleName() + " can only be used with android:layout_width=\"match_parent\" (or fill_parent)");
        }
        if (android.view.View.MeasureSpec.getMode(i2) == 0) {
            throw new java.lang.IllegalStateException(getClass().getSimpleName() + " can only be used with android:layout_height=\"wrap_content\"");
        }
        int size = android.view.View.MeasureSpec.getSize(i);
        int size2 = this.f11619;
        if (size2 <= 0) {
            size2 = android.view.View.MeasureSpec.getSize(i2);
        }
        int paddingTop = getPaddingTop() + getPaddingBottom();
        int paddingLeft = (size - getPaddingLeft()) - getPaddingRight();
        int iMin = size2 - paddingTop;
        int iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(iMin, Integer.MIN_VALUE);
        android.view.View view = this.f450;
        if (view != null) {
            int iM9630 = m9630(view, paddingLeft, iMakeMeasureSpec, 0);
            android.view.ViewGroup.MarginLayoutParams marginLayoutParams = (android.view.ViewGroup.MarginLayoutParams) this.f450.getLayoutParams();
            paddingLeft = iM9630 - (marginLayoutParams.leftMargin + marginLayoutParams.rightMargin);
        }
        androidx.appcompat.widget.ActionMenuView actionMenuView = this.f11621;
        if (actionMenuView != null && actionMenuView.getParent() == this) {
            paddingLeft = m9630(this.f11621, paddingLeft, iMakeMeasureSpec, 0);
        }
        android.widget.LinearLayout linearLayout = this.f444;
        if (linearLayout != null && this.f445 == null) {
            if (this.f447) {
                this.f444.measure(android.view.View.MeasureSpec.makeMeasureSpec(0, 0), iMakeMeasureSpec);
                int measuredWidth = this.f444.getMeasuredWidth();
                boolean z = measuredWidth <= paddingLeft;
                if (z) {
                    paddingLeft -= measuredWidth;
                }
                this.f444.setVisibility(z ? 0 : 8);
            } else {
                paddingLeft = m9630(linearLayout, paddingLeft, iMakeMeasureSpec, 0);
            }
        }
        android.view.View view2 = this.f445;
        if (view2 != null) {
            android.view.ViewGroup.LayoutParams layoutParams = view2.getLayoutParams();
            int i3 = layoutParams.width;
            int i4 = i3 != -2 ? 1073741824 : Integer.MIN_VALUE;
            if (i3 >= 0) {
                paddingLeft = java.lang.Math.min(i3, paddingLeft);
            }
            int i5 = layoutParams.height;
            int i6 = i5 == -2 ? Integer.MIN_VALUE : 1073741824;
            if (i5 >= 0) {
                iMin = java.lang.Math.min(i5, iMin);
            }
            this.f445.measure(android.view.View.MeasureSpec.makeMeasureSpec(paddingLeft, i4), android.view.View.MeasureSpec.makeMeasureSpec(iMin, i6));
        }
        if (this.f11619 > 0) {
            setMeasuredDimension(size, size2);
            return;
        }
        int childCount = getChildCount();
        int i7 = 0;
        for (int i8 = 0; i8 < childCount; i8++) {
            int measuredHeight = getChildAt(i8).getMeasuredHeight() + paddingTop;
            if (measuredHeight > i7) {
                i7 = measuredHeight;
            }
        }
        setMeasuredDimension(size, i7);
    }

    @Override // p141.AbstractC2701, android.view.View
    public /* bridge */ /* synthetic */ boolean onTouchEvent(android.view.MotionEvent motionEvent) {
        return super.onTouchEvent(motionEvent);
    }

    @Override // p141.AbstractC2701
    public void setContentHeight(int i) {
        this.f11619 = i;
    }

    public void setCustomView(android.view.View view) {
        android.widget.LinearLayout linearLayout;
        android.view.View view2 = this.f445;
        if (view2 != null) {
            removeView(view2);
        }
        this.f445 = view;
        if (view != null && (linearLayout = this.f444) != null) {
            removeView(linearLayout);
            this.f444 = null;
        }
        if (view != null) {
            addView(view);
        }
        requestLayout();
    }

    public void setSubtitle(java.lang.CharSequence charSequence) {
        this.f449 = charSequence;
        m396();
    }

    public void setTitle(java.lang.CharSequence charSequence) {
        this.f452 = charSequence;
        m396();
        p116.C2415.m8724(this, charSequence);
    }

    public void setTitleOptional(boolean z) {
        if (z != this.f447) {
            requestLayout();
        }
        this.f447 = z;
    }

    @Override // p141.AbstractC2701, android.view.View
    public /* bridge */ /* synthetic */ void setVisibility(int i) {
        super.setVisibility(i);
    }

    @Override // android.view.ViewGroup
    public boolean shouldDelayChildPressedState() {
        return false;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m395(p114.AbstractC2369 abstractC2369) {
        android.view.View view = this.f450;
        if (view == null) {
            android.view.View viewInflate = android.view.LayoutInflater.from(getContext()).inflate(this.f448, (android.view.ViewGroup) this, false);
            this.f450 = viewInflate;
            addView(viewInflate);
        } else if (view.getParent() == null) {
            addView(this.f450);
        }
        android.view.View viewFindViewById = this.f450.findViewById(p078.C1687.f8480);
        this.f453 = viewFindViewById;
        viewFindViewById.setOnClickListener(new androidx.appcompat.widget.ActionBarContextView.ViewOnClickListenerC0093(abstractC2369));
        androidx.appcompat.view.menu.C0090 c0090 = (androidx.appcompat.view.menu.C0090) abstractC2369.mo8467();
        androidx.appcompat.widget.C0150 c0150 = this.f11622;
        if (c0150 != null) {
            c0150.m612();
        }
        androidx.appcompat.widget.C0150 c0151 = new androidx.appcompat.widget.C0150(getContext());
        this.f11622 = c0151;
        c0151.m616(true);
        android.view.ViewGroup.LayoutParams layoutParams = new android.view.ViewGroup.LayoutParams(-2, -1);
        c0090.m370(this.f11622, this.f11618);
        androidx.appcompat.widget.ActionMenuView actionMenuView = (androidx.appcompat.widget.ActionMenuView) this.f11622.mo294(this);
        this.f11621 = actionMenuView;
        p116.C2415.m8717(actionMenuView, null);
        addView(this.f11621, layoutParams);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final void m396() {
        if (this.f444 == null) {
            android.view.LayoutInflater.from(getContext()).inflate(p078.C1689.f8559, this);
            android.widget.LinearLayout linearLayout = (android.widget.LinearLayout) getChildAt(getChildCount() - 1);
            this.f444 = linearLayout;
            this.f442 = (android.widget.TextView) linearLayout.findViewById(p078.C1687.f8509);
            this.f451 = (android.widget.TextView) this.f444.findViewById(p078.C1687.f8500);
            if (this.f443 != 0) {
                this.f442.setTextAppearance(getContext(), this.f443);
            }
            if (this.f446 != 0) {
                this.f451.setTextAppearance(getContext(), this.f446);
            }
        }
        this.f442.setText(this.f452);
        this.f451.setText(this.f449);
        boolean zIsEmpty = android.text.TextUtils.isEmpty(this.f452);
        boolean zIsEmpty2 = android.text.TextUtils.isEmpty(this.f449);
        this.f451.setVisibility(!zIsEmpty2 ? 0 : 8);
        this.f444.setVisibility((zIsEmpty && zIsEmpty2) ? 8 : 0);
        if (this.f444.getParent() == null) {
            addView(this.f444);
        }
    }

    @Override // p141.AbstractC2701
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public /* bridge */ /* synthetic */ p116.C2473 mo397(int i, long j) {
        return super.mo397(i, j);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m398() {
        if (this.f450 == null) {
            m399();
        }
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public void m399() {
        removeAllViews();
        this.f445 = null;
        this.f11621 = null;
        this.f11622 = null;
        android.view.View view = this.f453;
        if (view != null) {
            view.setOnClickListener(null);
        }
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean m400() {
        androidx.appcompat.widget.C0150 c0150 = this.f11622;
        if (c0150 != null) {
            return c0150.m614();
        }
        return false;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean m401() {
        return this.f447;
    }

    public ActionBarContextView(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, p078.C1688.f8546);
    }

    public ActionBarContextView(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        p141.C2689 c2689M9561 = p141.C2689.m9561(context, attributeSet, p078.C1691.f8595, i, 0);
        p116.C2415.m8717(this, c2689M9561.m9576(p078.C1691.f8585));
        this.f443 = c2689M9561.m9569(p078.C1691.f8728, 0);
        this.f446 = c2689M9561.m9569(p078.C1691.f8621, 0);
        this.f11619 = c2689M9561.m9582(p078.C1691.f8795, 0);
        this.f448 = c2689M9561.m9569(p078.C1691.f8815, p078.C1689.f8564);
        c2689M9561.m9573();
    }
}
