package p112;

/* JADX INFO: renamed from: 㫗.䆛, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2316 extends p112.AbstractC2283 implements androidx.appcompat.widget.ActionBarOverlayLayout.InterfaceC0097 {

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public boolean f10754;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public android.view.View f10755;

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public p114.C2366 f10756;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public boolean f10757;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public boolean f10758;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public p114.AbstractC2369.InterfaceC2370 f10761;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public androidx.appcompat.widget.C0145 f10762;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public p114.AbstractC2369 f10763;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.content.Context f10764;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public boolean f10765;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.app.Activity f10766;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p141.InterfaceC2750 f10767;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public boolean f10768;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.content.Context f10769;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public androidx.appcompat.widget.ActionBarContextView f10773;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public boolean f10774;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public androidx.appcompat.widget.ActionBarOverlayLayout f10776;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean f10778;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public p112.C2316.C2320 f10781;

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public boolean f10782;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public androidx.appcompat.widget.ActionBarContainer f10783;

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public static final android.view.animation.Interpolator f10753 = new android.view.animation.AccelerateInterpolator();

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public static final android.view.animation.Interpolator f10752 = new android.view.animation.DecelerateInterpolator();

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public java.util.ArrayList<java.lang.Object> f10780 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int f10775 = -1;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public java.util.ArrayList<p112.AbstractC2283.InterfaceC2284> f10779 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public int f10770 = 0;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public boolean f10772 = true;

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public boolean f10760 = true;

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public final p116.InterfaceC2462 f10777 = new p112.C2316.C2319();

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public final p116.InterfaceC2462 f10759 = new p112.C2316.C2317();

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public final p116.InterfaceC2392 f10771 = new p112.C2316.C2318();

    /* JADX INFO: renamed from: 㫗.䆛$ᡋ, reason: contains not printable characters */
    public class C2317 extends p116.C2396 {
        public C2317() {
        }

        @Override // p116.InterfaceC2462
        /* JADX INFO: renamed from: ᡋ */
        public void mo658(android.view.View view) {
            p112.C2316 c2316 = p112.C2316.this;
            c2316.f10756 = null;
            c2316.f10783.requestLayout();
        }
    }

    /* JADX INFO: renamed from: 㫗.䆛$ⰼ, reason: contains not printable characters */
    public class C2318 implements p116.InterfaceC2392 {
        public C2318() {
        }

        @Override // p116.InterfaceC2392
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo8452(android.view.View view) {
            ((android.view.View) p112.C2316.this.f10783.getParent()).invalidate();
        }
    }

    /* JADX INFO: renamed from: 㫗.䆛$Ⲩ, reason: contains not printable characters */
    public class C2319 extends p116.C2396 {
        public C2319() {
        }

        @Override // p116.InterfaceC2462
        /* JADX INFO: renamed from: ᡋ */
        public void mo658(android.view.View view) {
            android.view.View view2;
            p112.C2316 c2316 = p112.C2316.this;
            if (c2316.f10772 && (view2 = c2316.f10755) != null) {
                view2.setTranslationY(0.0f);
                p112.C2316.this.f10783.setTranslationY(0.0f);
            }
            p112.C2316.this.f10783.setVisibility(8);
            p112.C2316.this.f10783.setTransitioning(false);
            p112.C2316 c2317 = p112.C2316.this;
            c2317.f10756 = null;
            c2317.m8439();
            androidx.appcompat.widget.ActionBarOverlayLayout actionBarOverlayLayout = p112.C2316.this.f10776;
            if (actionBarOverlayLayout != null) {
                p116.C2415.m8720(actionBarOverlayLayout);
            }
        }
    }

    /* JADX INFO: renamed from: 㫗.䆛$㷘, reason: contains not printable characters */
    public class C2320 extends p114.AbstractC2369 implements androidx.appcompat.view.menu.C0090.InterfaceC0092 {

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public p114.AbstractC2369.InterfaceC2370 f10788;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public java.lang.ref.WeakReference<android.view.View> f10789;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final android.content.Context f10790;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final androidx.appcompat.view.menu.C0090 f10791;

        public C2320(android.content.Context context, p114.AbstractC2369.InterfaceC2370 interfaceC2370) {
            this.f10790 = context;
            this.f10788 = interfaceC2370;
            androidx.appcompat.view.menu.C0090 c0090M364 = new androidx.appcompat.view.menu.C0090(context).m364(1);
            this.f10791 = c0090M364;
            c0090M364.mo343(this);
        }

        @Override // p114.AbstractC2369
        /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
        public void mo8453(java.lang.CharSequence charSequence) {
            p112.C2316.this.f10773.setTitle(charSequence);
        }

        @Override // p114.AbstractC2369
        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public void mo8454(java.lang.CharSequence charSequence) {
            p112.C2316.this.f10773.setSubtitle(charSequence);
        }

        @Override // p114.AbstractC2369
        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public java.lang.CharSequence mo8455() {
            return p112.C2316.this.f10773.getTitle();
        }

        @Override // p114.AbstractC2369
        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public void mo8456(int i) {
            mo8454(p112.C2316.this.f10769.getResources().getString(i));
        }

        @Override // androidx.appcompat.view.menu.C0090.InterfaceC0092
        /* JADX INFO: renamed from: ᡋ */
        public void mo391(androidx.appcompat.view.menu.C0090 c0090) {
            if (this.f10788 == null) {
                return;
            }
            mo8462();
            p112.C2316.this.f10773.m400();
        }

        @Override // p114.AbstractC2369
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void mo8457() {
            p112.C2316 c2316 = p112.C2316.this;
            if (c2316.f10781 != this) {
                return;
            }
            if (p112.C2316.m8434(c2316.f10774, c2316.f10765, false)) {
                this.f10788.mo8417(this);
            } else {
                p112.C2316 c2317 = p112.C2316.this;
                c2317.f10763 = this;
                c2317.f10761 = this.f10788;
            }
            this.f10788 = null;
            p112.C2316.this.m8443(false);
            p112.C2316.this.f10773.m398();
            p112.C2316 c2318 = p112.C2316.this;
            c2318.f10776.setHideOnContentScrollEnabled(c2318.f10782);
            p112.C2316.this.f10781 = null;
        }

        @Override // p114.AbstractC2369
        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public android.view.MenuInflater mo8458() {
            return new p114.C2375(this.f10790);
        }

        @Override // androidx.appcompat.view.menu.C0090.InterfaceC0092
        /* JADX INFO: renamed from: Ⲩ */
        public boolean mo392(androidx.appcompat.view.menu.C0090 c0090, android.view.MenuItem menuItem) {
            p114.AbstractC2369.InterfaceC2370 interfaceC2370 = this.f10788;
            if (interfaceC2370 != null) {
                return interfaceC2370.mo8420(this, menuItem);
            }
            return false;
        }

        @Override // p114.AbstractC2369
        /* JADX INFO: renamed from: わ, reason: contains not printable characters */
        public void mo8459(boolean z) {
            super.mo8459(z);
            p112.C2316.this.f10773.setTitleOptional(z);
        }

        /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
        public boolean m8460() {
            this.f10791.m353();
            try {
                return this.f10788.mo8418(this, this.f10791);
            } finally {
                this.f10791.m373();
            }
        }

        @Override // p114.AbstractC2369
        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public java.lang.CharSequence mo8461() {
            return p112.C2316.this.f10773.getSubtitle();
        }

        @Override // p114.AbstractC2369
        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public void mo8462() {
            if (p112.C2316.this.f10781 != this) {
                return;
            }
            this.f10791.m353();
            try {
                this.f10788.mo8419(this, this.f10791);
            } finally {
                this.f10791.m373();
            }
        }

        @Override // p114.AbstractC2369
        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public android.view.View mo8463() {
            java.lang.ref.WeakReference<android.view.View> weakReference = this.f10789;
            if (weakReference != null) {
                return weakReference.get();
            }
            return null;
        }

        @Override // p114.AbstractC2369
        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public boolean mo8464() {
            return p112.C2316.this.f10773.m401();
        }

        @Override // p114.AbstractC2369
        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public void mo8465(int i) {
            mo8453(p112.C2316.this.f10769.getResources().getString(i));
        }

        @Override // p114.AbstractC2369
        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public void mo8466(android.view.View view) {
            p112.C2316.this.f10773.setCustomView(view);
            this.f10789 = new java.lang.ref.WeakReference<>(view);
        }

        @Override // p114.AbstractC2369
        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public android.view.Menu mo8467() {
            return this.f10791;
        }
    }

    public C2316(android.app.Activity activity, boolean z) {
        this.f10766 = activity;
        android.view.View decorView = activity.getWindow().getDecorView();
        m8444(decorView);
        if (z) {
            return;
        }
        this.f10755 = decorView.findViewById(android.R.id.content);
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public static boolean m8434(boolean z, boolean z2, boolean z3) {
        if (z3) {
            return true;
        }
        return (z || z2) ? false : true;
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public void m8435(boolean z) {
        android.view.View view;
        android.view.View view2;
        p114.C2366 c2366 = this.f10756;
        if (c2366 != null) {
            c2366.m8561();
        }
        this.f10783.setVisibility(0);
        if (this.f10770 == 0 && (this.f10754 || z)) {
            this.f10783.setTranslationY(0.0f);
            float f = -this.f10783.getHeight();
            if (z) {
                int[] iArr = {0, 0};
                this.f10783.getLocationInWindow(iArr);
                f -= iArr[1];
            }
            this.f10783.setTranslationY(f);
            p114.C2366 c2367 = new p114.C2366();
            p116.C2473 c2473M8944 = p116.C2415.m8710(this.f10783).m8944(0.0f);
            c2473M8944.m8938(this.f10771);
            c2367.m8559(c2473M8944);
            if (this.f10772 && (view2 = this.f10755) != null) {
                view2.setTranslationY(f);
                c2367.m8559(p116.C2415.m8710(this.f10755).m8944(0.0f));
            }
            c2367.m8560(f10752);
            c2367.m8564(250L);
            c2367.m8562(this.f10759);
            this.f10756 = c2367;
            c2367.m8557();
        } else {
            this.f10783.setAlpha(1.0f);
            this.f10783.setTranslationY(0.0f);
            if (this.f10772 && (view = this.f10755) != null) {
                view.setTranslationY(0.0f);
            }
            this.f10759.mo658(null);
        }
        androidx.appcompat.widget.ActionBarOverlayLayout actionBarOverlayLayout = this.f10776;
        if (actionBarOverlayLayout != null) {
            p116.C2415.m8720(actionBarOverlayLayout);
        }
    }

    @Override // p112.AbstractC2283
    /* JADX INFO: renamed from: Խ */
    public boolean mo8317() {
        p141.InterfaceC2750 interfaceC2750 = this.f10767;
        if (interfaceC2750 == null || !interfaceC2750.mo651()) {
            return false;
        }
        this.f10767.collapseActionView();
        return true;
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public void m8436(boolean z) {
        android.view.View view;
        p114.C2366 c2366 = this.f10756;
        if (c2366 != null) {
            c2366.m8561();
        }
        if (this.f10770 != 0 || (!this.f10754 && !z)) {
            this.f10777.mo658(null);
            return;
        }
        this.f10783.setAlpha(1.0f);
        this.f10783.setTransitioning(true);
        p114.C2366 c2367 = new p114.C2366();
        float f = -this.f10783.getHeight();
        if (z) {
            int[] iArr = {0, 0};
            this.f10783.getLocationInWindow(iArr);
            f -= iArr[1];
        }
        p116.C2473 c2473M8944 = p116.C2415.m8710(this.f10783).m8944(f);
        c2473M8944.m8938(this.f10771);
        c2367.m8559(c2473M8944);
        if (this.f10772 && (view = this.f10755) != null) {
            c2367.m8559(p116.C2415.m8710(view).m8944(f));
        }
        c2367.m8560(f10753);
        c2367.m8564(250L);
        c2367.m8562(this.f10777);
        this.f10756 = c2367;
        c2367.m8557();
    }

    @Override // p112.AbstractC2283
    /* JADX INFO: renamed from: ฝ */
    public void mo8319(boolean z) {
        if (this.f10778) {
            return;
        }
        m8450(z);
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public final void m8437() {
        if (this.f10768) {
            this.f10768 = false;
            androidx.appcompat.widget.ActionBarOverlayLayout actionBarOverlayLayout = this.f10776;
            if (actionBarOverlayLayout != null) {
                actionBarOverlayLayout.setShowingForActionMode(false);
            }
            m8445(false);
        }
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public final boolean m8438() {
        return p116.C2415.m8656(this.f10783);
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public void m8439() {
        p114.AbstractC2369.InterfaceC2370 interfaceC2370 = this.f10761;
        if (interfaceC2370 != null) {
            interfaceC2370.mo8417(this.f10763);
            this.f10763 = null;
            this.f10761 = null;
        }
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public final void m8440() {
        if (this.f10768) {
            return;
        }
        this.f10768 = true;
        androidx.appcompat.widget.ActionBarOverlayLayout actionBarOverlayLayout = this.f10776;
        if (actionBarOverlayLayout != null) {
            actionBarOverlayLayout.setShowingForActionMode(true);
        }
        m8445(false);
    }

    @Override // p112.AbstractC2283
    /* JADX INFO: renamed from: ᔫ */
    public boolean mo8320(int i, android.view.KeyEvent keyEvent) {
        android.view.Menu menuMo8467;
        p112.C2316.C2320 c2320 = this.f10781;
        if (c2320 == null || (menuMo8467 = c2320.mo8467()) == null) {
            return false;
        }
        menuMo8467.setQwertyMode(android.view.KeyCharacterMap.load(keyEvent != null ? keyEvent.getDeviceId() : -1).getKeyboardType() != 1);
        return menuMo8467.performShortcut(i, keyEvent, 0);
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public final void m8441(boolean z) {
        this.f10758 = z;
        if (z) {
            this.f10783.setTabContainer(null);
            this.f10767.mo654(this.f10762);
        } else {
            this.f10767.mo654(null);
            this.f10783.setTabContainer(this.f10762);
        }
        boolean z2 = m8449() == 2;
        androidx.appcompat.widget.C0145 c0145 = this.f10762;
        if (c0145 != null) {
            if (z2) {
                c0145.setVisibility(0);
                androidx.appcompat.widget.ActionBarOverlayLayout actionBarOverlayLayout = this.f10776;
                if (actionBarOverlayLayout != null) {
                    p116.C2415.m8720(actionBarOverlayLayout);
                }
            } else {
                c0145.setVisibility(8);
            }
        }
        this.f10767.mo644(!this.f10758 && z2);
        this.f10776.setHasNonEmbeddedTabs(!this.f10758 && z2);
    }

    @Override // p112.AbstractC2283
    /* JADX INFO: renamed from: ᜩ */
    public void mo8321(boolean z) {
        if (z == this.f10757) {
            return;
        }
        this.f10757 = z;
        int size = this.f10779.size();
        for (int i = 0; i < size; i++) {
            this.f10779.get(i).onMenuVisibilityChanged(z);
        }
    }

    @Override // androidx.appcompat.widget.ActionBarOverlayLayout.InterfaceC0097
    /* JADX INFO: renamed from: ᡋ */
    public void mo430() {
        p114.C2366 c2366 = this.f10756;
        if (c2366 != null) {
            c2366.m8561();
            this.f10756 = null;
        }
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public void m8442(boolean z) {
        this.f10767.mo647(z);
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public void m8443(boolean z) {
        p116.C2473 c2473Mo653;
        p116.C2473 c2473Mo397;
        if (z) {
            m8440();
        } else {
            m8437();
        }
        if (!m8438()) {
            if (z) {
                this.f10767.mo633(4);
                this.f10773.setVisibility(0);
                return;
            } else {
                this.f10767.mo633(0);
                this.f10773.setVisibility(8);
                return;
            }
        }
        if (z) {
            c2473Mo397 = this.f10767.mo653(4, 100L);
            c2473Mo653 = this.f10773.mo397(0, 200L);
        } else {
            c2473Mo653 = this.f10767.mo653(0, 200L);
            c2473Mo397 = this.f10773.mo397(8, 100L);
        }
        p114.C2366 c2366 = new p114.C2366();
        c2366.m8563(c2473Mo397, c2473Mo653);
        c2366.m8557();
    }

    @Override // androidx.appcompat.widget.ActionBarOverlayLayout.InterfaceC0097
    /* JADX INFO: renamed from: ⰼ */
    public void mo431(int i) {
        this.f10770 = i;
    }

    @Override // androidx.appcompat.widget.ActionBarOverlayLayout.InterfaceC0097
    /* JADX INFO: renamed from: ⱍ */
    public void mo432() {
        if (this.f10765) {
            return;
        }
        this.f10765 = true;
        m8445(true);
    }

    @Override // androidx.appcompat.widget.ActionBarOverlayLayout.InterfaceC0097
    /* JADX INFO: renamed from: Ⲩ */
    public void mo433() {
        if (this.f10765) {
            this.f10765 = false;
            m8445(true);
        }
    }

    @Override // p112.AbstractC2283
    /* JADX INFO: renamed from: わ */
    public void mo8323(boolean z) {
        p114.C2366 c2366;
        this.f10754 = z;
        if (z || (c2366 = this.f10756) == null) {
            return;
        }
        c2366.m8561();
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public final void m8444(android.view.View view) {
        androidx.appcompat.widget.ActionBarOverlayLayout actionBarOverlayLayout = (androidx.appcompat.widget.ActionBarOverlayLayout) view.findViewById(p078.C1687.f8471);
        this.f10776 = actionBarOverlayLayout;
        if (actionBarOverlayLayout != null) {
            actionBarOverlayLayout.setActionBarVisibilityCallback(this);
        }
        this.f10767 = m8451(view.findViewById(p078.C1687.f8489));
        this.f10773 = (androidx.appcompat.widget.ActionBarContextView) view.findViewById(p078.C1687.f8487);
        androidx.appcompat.widget.ActionBarContainer actionBarContainer = (androidx.appcompat.widget.ActionBarContainer) view.findViewById(p078.C1687.f8486);
        this.f10783 = actionBarContainer;
        p141.InterfaceC2750 interfaceC2750 = this.f10767;
        if (interfaceC2750 == null || this.f10773 == null || actionBarContainer == null) {
            throw new java.lang.IllegalStateException(getClass().getSimpleName() + " can only be used with a compatible window decor layout");
        }
        this.f10769 = interfaceC2750.getContext();
        boolean z = (this.f10767.mo634() & 4) != 0;
        if (z) {
            this.f10778 = true;
        }
        p114.C2374 c2374M8572 = p114.C2374.m8572(this.f10769);
        m8442(c2374M8572.m8576() || z);
        m8441(c2374M8572.m8577());
        android.content.res.TypedArray typedArrayObtainStyledAttributes = this.f10769.obtainStyledAttributes(null, p078.C1691.f8707, p078.C1688.f8527, 0);
        if (typedArrayObtainStyledAttributes.getBoolean(p078.C1691.f8764, false)) {
            m8447(true);
        }
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(p078.C1691.f8657, 0);
        if (dimensionPixelSize != 0) {
            m8446(dimensionPixelSize);
        }
        typedArrayObtainStyledAttributes.recycle();
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public final void m8445(boolean z) {
        if (m8434(this.f10774, this.f10765, this.f10768)) {
            if (this.f10760) {
                return;
            }
            this.f10760 = true;
            m8435(z);
            return;
        }
        if (this.f10760) {
            this.f10760 = false;
            m8436(z);
        }
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public void m8446(float f) {
        p116.C2415.m8648(this.f10783, f);
    }

    @Override // p112.AbstractC2283
    /* JADX INFO: renamed from: 㧷 */
    public void mo8324(java.lang.CharSequence charSequence) {
        this.f10767.setWindowTitle(charSequence);
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public void m8447(boolean z) {
        if (z && !this.f10776.m415()) {
            throw new java.lang.IllegalStateException("Action bar must be in overlay mode (Window.FEATURE_OVERLAY_ACTION_BAR) to enable hide on content scroll");
        }
        this.f10782 = z;
        this.f10776.setHideOnContentScrollEnabled(z);
    }

    @Override // p112.AbstractC2283
    /* JADX INFO: renamed from: 㬸 */
    public p114.AbstractC2369 mo8326(p114.AbstractC2369.InterfaceC2370 interfaceC2370) {
        p112.C2316.C2320 c2320 = this.f10781;
        if (c2320 != null) {
            c2320.mo8457();
        }
        this.f10776.setHideOnContentScrollEnabled(false);
        this.f10773.m399();
        p112.C2316.C2320 c2321 = new p112.C2316.C2320(this.f10773.getContext(), interfaceC2370);
        if (!c2321.m8460()) {
            return null;
        }
        this.f10781 = c2321;
        c2321.mo8462();
        this.f10773.m395(c2321);
        m8443(true);
        return c2321;
    }

    @Override // p112.AbstractC2283
    /* JADX INFO: renamed from: 㭈 */
    public android.content.Context mo8327() {
        if (this.f10764 == null) {
            android.util.TypedValue typedValue = new android.util.TypedValue();
            this.f10769.getTheme().resolveAttribute(p078.C1688.f8537, typedValue, true);
            int i = typedValue.resourceId;
            if (i != 0) {
                this.f10764 = new android.view.ContextThemeWrapper(this.f10769, i);
            } else {
                this.f10764 = this.f10769;
            }
        }
        return this.f10764;
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public void m8448(int i, int i2) {
        int iMo634 = this.f10767.mo634();
        if ((i2 & 4) != 0) {
            this.f10778 = true;
        }
        this.f10767.mo655((i & i2) | ((~i2) & iMo634));
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public int m8449() {
        return this.f10767.mo628();
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public void m8450(boolean z) {
        m8448(z ? 4 : 0, 4);
    }

    @Override // p112.AbstractC2283
    /* JADX INFO: renamed from: 䅮 */
    public int mo8330() {
        return this.f10767.mo634();
    }

    @Override // p112.AbstractC2283
    /* JADX INFO: renamed from: 䆛 */
    public void mo8331(android.content.res.Configuration configuration) {
        m8441(p114.C2374.m8572(this.f10769).m8577());
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public final p141.InterfaceC2750 m8451(android.view.View view) {
        if (view instanceof p141.InterfaceC2750) {
            return (p141.InterfaceC2750) view;
        }
        if (view instanceof androidx.appcompat.widget.Toolbar) {
            return ((androidx.appcompat.widget.Toolbar) view).getWrapper();
        }
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        sb.append("Can't make a decor toolbar out of ");
        sb.append(view != 0 ? view.getClass().getSimpleName() : "null");
        throw new java.lang.IllegalStateException(sb.toString());
    }

    @Override // androidx.appcompat.widget.ActionBarOverlayLayout.InterfaceC0097
    /* JADX INFO: renamed from: 䊌 */
    public void mo435(boolean z) {
        this.f10772 = z;
    }

    public C2316(android.app.Dialog dialog) {
        m8444(dialog.getWindow().getDecorView());
    }

    @Override // androidx.appcompat.widget.ActionBarOverlayLayout.InterfaceC0097
    /* JADX INFO: renamed from: 㷘 */
    public void mo434() {
    }
}
