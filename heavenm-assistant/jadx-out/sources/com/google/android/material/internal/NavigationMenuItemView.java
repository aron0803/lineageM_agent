package com.google.android.material.internal;

/* JADX INFO: loaded from: classes.dex */
public class NavigationMenuItemView extends p101.C2092 implements androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089 {

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public static final int[] f2955 = {android.R.attr.state_checked};

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final android.widget.CheckedTextView f2956;

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public boolean f2957;

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public android.content.res.ColorStateList f2958;

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public boolean f2959;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public int f2960;

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public boolean f2961;

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public final p116.C2459 f2962;

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0081 f2963;

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f2964;

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public android.widget.FrameLayout f2965;

    /* JADX INFO: renamed from: com.google.android.material.internal.NavigationMenuItemView$Ⲩ, reason: contains not printable characters */
    public class C0680 extends p116.C2459 {
        public C0680() {
        }

        @Override // p116.C2459
        /* JADX INFO: renamed from: 㫗 */
        public void mo829(android.view.View view, p098.C2044 c2044) {
            super.mo829(view, c2044);
            c2044.m7356(com.google.android.material.internal.NavigationMenuItemView.this.f2957);
        }
    }

    public NavigationMenuItemView(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    private void setActionView(android.view.View view) {
        if (view != null) {
            if (this.f2965 == null) {
                this.f2965 = (android.widget.FrameLayout) ((android.view.ViewStub) findViewById(p012.C0871.f3840)).inflate();
            }
            this.f2965.removeAllViews();
            this.f2965.addView(view);
        }
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089
    public androidx.appcompat.view.menu.C0081 getItemData() {
        return this.f2963;
    }

    @Override // android.view.ViewGroup, android.view.View
    public int[] onCreateDrawableState(int i) {
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i + 1);
        androidx.appcompat.view.menu.C0081 c0081 = this.f2963;
        if (c0081 != null && c0081.isCheckable() && this.f2963.isChecked()) {
            android.view.View.mergeDrawableStates(iArrOnCreateDrawableState, f2955);
        }
        return iArrOnCreateDrawableState;
    }

    public void setCheckable(boolean z) {
        refreshDrawableState();
        if (this.f2957 != z) {
            this.f2957 = z;
            this.f2962.mo2211(this.f2956, 2048);
        }
    }

    public void setChecked(boolean z) {
        refreshDrawableState();
        this.f2956.setChecked(z);
    }

    public void setHorizontalPadding(int i) {
        setPadding(i, 0, i, 0);
    }

    public void setIcon(android.graphics.drawable.Drawable drawable) {
        if (drawable != null) {
            if (this.f2961) {
                android.graphics.drawable.Drawable.ConstantState constantState = drawable.getConstantState();
                if (constantState != null) {
                    drawable = constantState.newDrawable();
                }
                drawable = p003.C0826.m4351(drawable).mutate();
                p003.C0826.m4343(drawable, this.f2958);
            }
            int i = this.f2960;
            drawable.setBounds(0, 0, i, i);
        } else if (this.f2959) {
            if (this.f2964 == null) {
                android.graphics.drawable.Drawable drawableM6947 = p079.C1696.m6947(getResources(), p012.C0877.f4221, getContext().getTheme());
                this.f2964 = drawableM6947;
                if (drawableM6947 != null) {
                    int i2 = this.f2960;
                    drawableM6947.setBounds(0, 0, i2, i2);
                }
            }
            drawable = this.f2964;
        }
        p110.C2243.m8036(this.f2956, drawable, null, null, null);
    }

    public void setIconPadding(int i) {
        this.f2956.setCompoundDrawablePadding(i);
    }

    public void setIconSize(int i) {
        this.f2960 = i;
    }

    public void setIconTintList(android.content.res.ColorStateList colorStateList) {
        this.f2958 = colorStateList;
        this.f2961 = colorStateList != null;
        androidx.appcompat.view.menu.C0081 c0081 = this.f2963;
        if (c0081 != null) {
            setIcon(c0081.getIcon());
        }
    }

    public void setMaxLines(int i) {
        this.f2956.setMaxLines(i);
    }

    public void setNeedsEmptyIcon(boolean z) {
        this.f2959 = z;
    }

    public void setTextAppearance(int i) {
        p110.C2243.m8037(this.f2956, i);
    }

    public void setTextColor(android.content.res.ColorStateList colorStateList) {
        this.f2956.setTextColor(colorStateList);
    }

    public void setTitle(java.lang.CharSequence charSequence) {
        this.f2956.setText(charSequence);
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final void m3412() {
        if (m3413()) {
            this.f2956.setVisibility(8);
            android.widget.FrameLayout frameLayout = this.f2965;
            if (frameLayout != null) {
                androidx.appcompat.widget.C0143.C0144 c0144 = (androidx.appcompat.widget.C0143.C0144) frameLayout.getLayoutParams();
                ((android.widget.LinearLayout.LayoutParams) c0144).width = -1;
                this.f2965.setLayoutParams(c0144);
                return;
            }
            return;
        }
        this.f2956.setVisibility(0);
        android.widget.FrameLayout frameLayout2 = this.f2965;
        if (frameLayout2 != null) {
            androidx.appcompat.widget.C0143.C0144 c0145 = (androidx.appcompat.widget.C0143.C0144) frameLayout2.getLayoutParams();
            ((android.widget.LinearLayout.LayoutParams) c0145).width = -2;
            this.f2965.setLayoutParams(c0145);
        }
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089
    /* JADX INFO: renamed from: ⰼ */
    public boolean mo224() {
        return false;
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089
    /* JADX INFO: renamed from: 㷘 */
    public void mo228(androidx.appcompat.view.menu.C0081 c0081, int i) {
        this.f2963 = c0081;
        if (c0081.getItemId() > 0) {
            setId(c0081.getItemId());
        }
        setVisibility(c0081.isVisible() ? 0 : 8);
        if (getBackground() == null) {
            p116.C2415.m8717(this, m3414());
        }
        setCheckable(c0081.isCheckable());
        setChecked(c0081.isChecked());
        setEnabled(c0081.isEnabled());
        setTitle(c0081.getTitle());
        setIcon(c0081.getIcon());
        setActionView(c0081.getActionView());
        setContentDescription(c0081.getContentDescription());
        p141.C2703.m9633(this, c0081.getTooltipText());
        m3412();
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public final boolean m3413() {
        return this.f2963.getTitle() == null && this.f2963.getIcon() == null && this.f2963.getActionView() != null;
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public final android.graphics.drawable.StateListDrawable m3414() {
        android.util.TypedValue typedValue = new android.util.TypedValue();
        if (!getContext().getTheme().resolveAttribute(p078.C1688.f8529, typedValue, true)) {
            return null;
        }
        android.graphics.drawable.StateListDrawable stateListDrawable = new android.graphics.drawable.StateListDrawable();
        stateListDrawable.addState(f2955, new android.graphics.drawable.ColorDrawable(typedValue.data));
        stateListDrawable.addState(android.view.ViewGroup.EMPTY_STATE_SET, new android.graphics.drawable.ColorDrawable(0));
        return stateListDrawable;
    }

    public NavigationMenuItemView(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        com.google.android.material.internal.NavigationMenuItemView.C0680 c0680 = new com.google.android.material.internal.NavigationMenuItemView.C0680();
        this.f2962 = c0680;
        setOrientation(0);
        android.view.LayoutInflater.from(context).inflate(p012.C0867.f3774, (android.view.ViewGroup) this, true);
        setIconSize(context.getResources().getDimensionPixelSize(p012.C0875.f4199));
        android.widget.CheckedTextView checkedTextView = (android.widget.CheckedTextView) findViewById(p012.C0871.f3849);
        this.f2956 = checkedTextView;
        checkedTextView.setDuplicateParentStateEnabled(true);
        p116.C2415.m8650(checkedTextView, c0680);
    }
}
