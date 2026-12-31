package androidx.appcompat.widget;

/* JADX INFO: renamed from: androidx.appcompat.widget.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0158 implements p141.InterfaceC2750 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean f752;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public int f753;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public int f754;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public java.lang.CharSequence f755;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public androidx.appcompat.widget.C0150 f756;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f757;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.view.View f758;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f759;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public androidx.appcompat.widget.Toolbar f760;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f761;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public java.lang.CharSequence f762;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.view.View f763;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public android.view.Window.Callback f764;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f765;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public java.lang.CharSequence f766;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public boolean f767;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f768;

    /* JADX INFO: renamed from: androidx.appcompat.widget.㷘$ᡋ, reason: contains not printable characters */
    public class C0159 extends p116.C2396 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ int f769;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean f771 = false;

        public C0159(int i) {
            this.f769 = i;
        }

        @Override // p116.InterfaceC2462
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void mo658(android.view.View view) {
            if (this.f771) {
                return;
            }
            androidx.appcompat.widget.C0158.this.f760.setVisibility(this.f769);
        }

        @Override // p116.C2396, p116.InterfaceC2462
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void mo659(android.view.View view) {
            androidx.appcompat.widget.C0158.this.f760.setVisibility(0);
        }

        @Override // p116.C2396, p116.InterfaceC2462
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo660(android.view.View view) {
            this.f771 = true;
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.widget.㷘$Ⲩ, reason: contains not printable characters */
    public class ViewOnClickListenerC0160 implements android.view.View.OnClickListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p131.C2584 f772;

        public ViewOnClickListenerC0160() {
            this.f772 = new p131.C2584(androidx.appcompat.widget.C0158.this.f760.getContext(), 0, android.R.id.home, 0, 0, androidx.appcompat.widget.C0158.this.f755);
        }

        @Override // android.view.View.OnClickListener
        public void onClick(android.view.View view) {
            androidx.appcompat.widget.C0158 c0158 = androidx.appcompat.widget.C0158.this;
            android.view.Window.Callback callback = c0158.f764;
            if (callback == null || !c0158.f767) {
                return;
            }
            callback.onMenuItemSelected(0, this.f772);
        }
    }

    public C0158(androidx.appcompat.widget.Toolbar toolbar, boolean z) {
        this(toolbar, z, p078.C1683.f8448, p078.C1692.f8836);
    }

    @Override // p141.InterfaceC2750
    public void collapseActionView() {
        this.f760.m571();
    }

    @Override // p141.InterfaceC2750
    public android.content.Context getContext() {
        return this.f760.getContext();
    }

    @Override // p141.InterfaceC2750
    public java.lang.CharSequence getTitle() {
        return this.f760.getTitle();
    }

    @Override // p141.InterfaceC2750
    public void setIcon(int i) {
        setIcon(i != 0 ? p002.C0824.m4338(getContext(), i) : null);
    }

    @Override // p141.InterfaceC2750
    public void setWindowCallback(android.view.Window.Callback callback) {
        this.f764 = callback;
    }

    @Override // p141.InterfaceC2750
    public void setWindowTitle(java.lang.CharSequence charSequence) {
        if (this.f752) {
            return;
        }
        m642(charSequence);
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public void m625(java.lang.CharSequence charSequence) {
        this.f762 = charSequence;
        m652();
    }

    @Override // p141.InterfaceC2750
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void mo626() {
        this.f760.m549();
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public void m627(int i) {
        m625(i == 0 ? null : getContext().getString(i));
    }

    @Override // p141.InterfaceC2750
    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public int mo628() {
        return this.f754;
    }

    @Override // p141.InterfaceC2750
    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public void mo629() {
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public void m630(java.lang.CharSequence charSequence) {
        this.f752 = true;
        m642(charSequence);
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public void m631(android.graphics.drawable.Drawable drawable) {
        this.f759 = drawable;
        m643();
    }

    @Override // p141.InterfaceC2750
    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public void mo632(int i) {
        m631(i != 0 ? p002.C0824.m4338(getContext(), i) : null);
    }

    @Override // p141.InterfaceC2750
    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public void mo633(int i) {
        this.f760.setVisibility(i);
    }

    @Override // p141.InterfaceC2750
    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public int mo634() {
        return this.f757;
    }

    @Override // p141.InterfaceC2750
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean mo635() {
        return this.f760.m563();
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public void m636(android.view.View view) {
        android.view.View view2 = this.f763;
        if (view2 != null && (this.f757 & 16) != 0) {
            this.f760.removeView(view2);
        }
        this.f763 = view;
        if (view == null || (this.f757 & 16) == 0) {
            return;
        }
        this.f760.addView(view);
    }

    @Override // p141.InterfaceC2750
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void mo637() {
        this.f767 = true;
    }

    @Override // p141.InterfaceC2750
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean mo638() {
        return this.f760.m569();
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public void m639(int i) {
        if (i == this.f753) {
            return;
        }
        this.f753 = i;
        if (android.text.TextUtils.isEmpty(this.f760.getNavigationContentDescription())) {
            m627(this.f753);
        }
    }

    @Override // p141.InterfaceC2750
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void mo640(android.view.Menu menu, androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 interfaceC0070) {
        if (this.f756 == null) {
            androidx.appcompat.widget.C0150 c0150 = new androidx.appcompat.widget.C0150(this.f760.getContext());
            this.f756 = c0150;
            c0150.m293(p078.C1687.f8496);
        }
        this.f756.mo259(interfaceC0070);
        this.f760.m537((androidx.appcompat.view.menu.C0090) menu, this.f756);
    }

    @Override // p141.InterfaceC2750
    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void mo641() {
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public final void m642(java.lang.CharSequence charSequence) {
        this.f755 = charSequence;
        if ((this.f757 & 8) != 0) {
            this.f760.setTitle(charSequence);
            if (this.f752) {
                p116.C2415.m8724(this.f760.getRootView(), charSequence);
            }
        }
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public final void m643() {
        android.graphics.drawable.Drawable drawable;
        int i = this.f757;
        if ((i & 2) == 0) {
            drawable = null;
        } else if ((i & 1) == 0 || (drawable = this.f759) == null) {
            drawable = this.f768;
        }
        this.f760.setLogo(drawable);
    }

    @Override // p141.InterfaceC2750
    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public void mo644(boolean z) {
        this.f760.setCollapsible(z);
    }

    @Override // p141.InterfaceC2750
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean mo645() {
        return this.f760.m562();
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public final int m646() {
        if (this.f760.getNavigationIcon() == null) {
            return 11;
        }
        this.f765 = this.f760.getNavigationIcon();
        return 15;
    }

    @Override // p141.InterfaceC2750
    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public void mo647(boolean z) {
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public final void m648() {
        if ((this.f757 & 4) == 0) {
            this.f760.setNavigationIcon((android.graphics.drawable.Drawable) null);
            return;
        }
        androidx.appcompat.widget.Toolbar toolbar = this.f760;
        android.graphics.drawable.Drawable drawable = this.f761;
        if (drawable == null) {
            drawable = this.f765;
        }
        toolbar.setNavigationIcon(drawable);
    }

    @Override // p141.InterfaceC2750
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean mo649() {
        return this.f760.m570();
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public void m650(java.lang.CharSequence charSequence) {
        this.f766 = charSequence;
        if ((this.f757 & 8) != 0) {
            this.f760.setSubtitle(charSequence);
        }
    }

    @Override // p141.InterfaceC2750
    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean mo651() {
        return this.f760.m546();
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public final void m652() {
        if ((this.f757 & 4) != 0) {
            if (android.text.TextUtils.isEmpty(this.f762)) {
                this.f760.setNavigationContentDescription(this.f753);
            } else {
                this.f760.setNavigationContentDescription(this.f762);
            }
        }
    }

    @Override // p141.InterfaceC2750
    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public p116.C2473 mo653(int i, long j) {
        return p116.C2415.m8710(this.f760).m8942(i == 0 ? 1.0f : 0.0f).m8945(j).m8941(new androidx.appcompat.widget.C0158.C0159(i));
    }

    @Override // p141.InterfaceC2750
    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void mo654(androidx.appcompat.widget.C0145 c0145) {
        android.view.View view = this.f758;
        if (view != null) {
            android.view.ViewParent parent = view.getParent();
            androidx.appcompat.widget.Toolbar toolbar = this.f760;
            if (parent == toolbar) {
                toolbar.removeView(this.f758);
            }
        }
        this.f758 = c0145;
        if (c0145 == null || this.f754 != 2) {
            return;
        }
        this.f760.addView(c0145, 0);
        androidx.appcompat.widget.Toolbar.C0141 c0141 = (androidx.appcompat.widget.Toolbar.C0141) this.f758.getLayoutParams();
        ((android.view.ViewGroup.MarginLayoutParams) c0141).width = -2;
        ((android.view.ViewGroup.MarginLayoutParams) c0141).height = -2;
        c0141.f10632 = 8388691;
        c0145.setAllowCollapse(true);
    }

    @Override // p141.InterfaceC2750
    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public void mo655(int i) {
        android.view.View view;
        int i2 = this.f757 ^ i;
        this.f757 = i;
        if (i2 != 0) {
            if ((i2 & 4) != 0) {
                if ((i & 4) != 0) {
                    m652();
                }
                m648();
            }
            if ((i2 & 3) != 0) {
                m643();
            }
            if ((i2 & 8) != 0) {
                if ((i & 8) != 0) {
                    this.f760.setTitle(this.f755);
                    this.f760.setSubtitle(this.f766);
                } else {
                    this.f760.setTitle((java.lang.CharSequence) null);
                    this.f760.setSubtitle((java.lang.CharSequence) null);
                }
            }
            if ((i2 & 16) == 0 || (view = this.f763) == null) {
                return;
            }
            if ((i & 16) != 0) {
                this.f760.addView(view);
            } else {
                this.f760.removeView(view);
            }
        }
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public void m656(android.graphics.drawable.Drawable drawable) {
        this.f761 = drawable;
        m648();
    }

    @Override // p141.InterfaceC2750
    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean mo657() {
        return this.f760.m550();
    }

    public C0158(androidx.appcompat.widget.Toolbar toolbar, boolean z, int i, int i2) {
        android.graphics.drawable.Drawable drawable;
        this.f754 = 0;
        this.f753 = 0;
        this.f760 = toolbar;
        this.f755 = toolbar.getTitle();
        this.f766 = toolbar.getSubtitle();
        this.f752 = this.f755 != null;
        this.f761 = toolbar.getNavigationIcon();
        p141.C2689 c2689M9561 = p141.C2689.m9561(toolbar.getContext(), null, p078.C1691.f8707, p078.C1688.f8527, 0);
        this.f765 = c2689M9561.m9576(p078.C1691.f8798);
        if (z) {
            java.lang.CharSequence charSequenceM9565 = c2689M9561.m9565(p078.C1691.f8618);
            if (!android.text.TextUtils.isEmpty(charSequenceM9565)) {
                m630(charSequenceM9565);
            }
            java.lang.CharSequence charSequenceM9566 = c2689M9561.m9565(p078.C1691.f8600);
            if (!android.text.TextUtils.isEmpty(charSequenceM9566)) {
                m650(charSequenceM9566);
            }
            android.graphics.drawable.Drawable drawableM9576 = c2689M9561.m9576(p078.C1691.f8661);
            if (drawableM9576 != null) {
                m631(drawableM9576);
            }
            android.graphics.drawable.Drawable drawableM9577 = c2689M9561.m9576(p078.C1691.f8813);
            if (drawableM9577 != null) {
                setIcon(drawableM9577);
            }
            if (this.f761 == null && (drawable = this.f765) != null) {
                m656(drawable);
            }
            mo655(c2689M9561.m9577(p078.C1691.f8592, 0));
            int iM9569 = c2689M9561.m9569(p078.C1691.f8762, 0);
            if (iM9569 != 0) {
                m636(android.view.LayoutInflater.from(this.f760.getContext()).inflate(iM9569, (android.view.ViewGroup) this.f760, false));
                mo655(this.f757 | 16);
            }
            int iM9582 = c2689M9561.m9582(p078.C1691.f8811, 0);
            if (iM9582 > 0) {
                android.view.ViewGroup.LayoutParams layoutParams = this.f760.getLayoutParams();
                layoutParams.height = iM9582;
                this.f760.setLayoutParams(layoutParams);
            }
            int iM9583 = c2689M9561.m9583(p078.C1691.f8703, -1);
            int iM9584 = c2689M9561.m9583(p078.C1691.f8819, -1);
            if (iM9583 >= 0 || iM9584 >= 0) {
                this.f760.m545(java.lang.Math.max(iM9583, 0), java.lang.Math.max(iM9584, 0));
            }
            int iM95610 = c2689M9561.m9569(p078.C1691.f8718, 0);
            if (iM95610 != 0) {
                androidx.appcompat.widget.Toolbar toolbar2 = this.f760;
                toolbar2.m554(toolbar2.getContext(), iM95610);
            }
            int iM95611 = c2689M9561.m9569(p078.C1691.f8809, 0);
            if (iM95611 != 0) {
                androidx.appcompat.widget.Toolbar toolbar3 = this.f760;
                toolbar3.m539(toolbar3.getContext(), iM95611);
            }
            int iM95612 = c2689M9561.m9569(p078.C1691.f8646, 0);
            if (iM95612 != 0) {
                this.f760.setPopupTheme(iM95612);
            }
        } else {
            this.f757 = m646();
        }
        c2689M9561.m9573();
        m639(i);
        this.f762 = this.f760.getNavigationContentDescription();
        this.f760.setNavigationOnClickListener(new androidx.appcompat.widget.C0158.ViewOnClickListenerC0160());
    }

    @Override // p141.InterfaceC2750
    public void setIcon(android.graphics.drawable.Drawable drawable) {
        this.f768 = drawable;
        m643();
    }
}
