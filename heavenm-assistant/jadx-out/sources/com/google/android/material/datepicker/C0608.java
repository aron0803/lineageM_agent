package com.google.android.material.datepicker;

/* JADX INFO: renamed from: com.google.android.material.datepicker.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C0608<S> extends com.google.android.material.datepicker.AbstractC0621<S> {

    /* JADX INFO: renamed from: ڙ, reason: contains not printable characters */
    public androidx.recyclerview.widget.RecyclerView f2741;

    /* JADX INFO: renamed from: ࠇ, reason: contains not printable characters */
    public com.google.android.material.datepicker.InterfaceC0647<S> f2742;

    /* JADX INFO: renamed from: མ, reason: contains not printable characters */
    public int f2743;

    /* JADX INFO: renamed from: ᑯ, reason: contains not printable characters */
    public com.google.android.material.datepicker.C0608.EnumC0616 f2744;

    /* JADX INFO: renamed from: ᱼ, reason: contains not printable characters */
    public android.view.View f2745;

    /* JADX INFO: renamed from: 㡅, reason: contains not printable characters */
    public com.google.android.material.datepicker.C0633 f2746;

    /* JADX INFO: renamed from: 㵑, reason: contains not printable characters */
    public androidx.recyclerview.widget.RecyclerView f2747;

    /* JADX INFO: renamed from: 㾪, reason: contains not printable characters */
    public com.google.android.material.datepicker.C0636 f2748;

    /* JADX INFO: renamed from: 䆚, reason: contains not printable characters */
    public com.google.android.material.datepicker.C0648 f2749;

    /* JADX INFO: renamed from: 䈻, reason: contains not printable characters */
    public android.view.View f2750;

    /* JADX INFO: renamed from: 䄒, reason: contains not printable characters */
    public static final java.lang.Object f2740 = "MONTHS_VIEW_GROUP_TAG";

    /* JADX INFO: renamed from: Ⲵ, reason: contains not printable characters */
    public static final java.lang.Object f2737 = "NAVIGATION_PREV_TAG";

    /* JADX INFO: renamed from: ⷞ, reason: contains not printable characters */
    public static final java.lang.Object f2738 = "NAVIGATION_NEXT_TAG";

    /* JADX INFO: renamed from: 㝬, reason: contains not printable characters */
    public static final java.lang.Object f2739 = "SELECTOR_TOGGLE_TAG";

    /* JADX INFO: renamed from: com.google.android.material.datepicker.Խ$Խ, reason: contains not printable characters */
    public class ViewOnClickListenerC0609 implements android.view.View.OnClickListener {
        public ViewOnClickListenerC0609() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(android.view.View view) {
            com.google.android.material.datepicker.C0608.this.m3169();
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.datepicker.Խ$ᜩ, reason: contains not printable characters */
    public class ViewOnClickListenerC0610 implements android.view.View.OnClickListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ com.google.android.material.datepicker.C0629 f2752;

        public ViewOnClickListenerC0610(com.google.android.material.datepicker.C0629 c0629) {
            this.f2752 = c0629;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(android.view.View view) {
            int iFindFirstVisibleItemPosition = com.google.android.material.datepicker.C0608.this.m3170().findFirstVisibleItemPosition() + 1;
            if (iFindFirstVisibleItemPosition < com.google.android.material.datepicker.C0608.this.f2747.getAdapter().mo1848()) {
                com.google.android.material.datepicker.C0608.this.m3164(this.f2752.m3202(iFindFirstVisibleItemPosition));
            }
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.datepicker.Խ$ᡋ, reason: contains not printable characters */
    public class C0611 extends p116.C2459 {
        public C0611() {
        }

        @Override // p116.C2459
        /* JADX INFO: renamed from: 㫗 */
        public void mo829(android.view.View view, p098.C2044 c2044) {
            super.mo829(view, c2044);
            c2044.m7370(null);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.datepicker.Խ$ⰼ, reason: contains not printable characters */
    public class C0612 extends com.google.android.material.datepicker.C0650 {

        /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
        public final /* synthetic */ int f2755;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C0612(android.content.Context context, int i, boolean z, int i2) {
            super(context, i, z);
            this.f2755 = i2;
        }

        @Override // androidx.recyclerview.widget.LinearLayoutManager
        /* JADX INFO: renamed from: ᡋ */
        public void mo1660(androidx.recyclerview.widget.RecyclerView.C0401 c0401, int[] iArr) {
            if (this.f2755 == 0) {
                iArr[0] = com.google.android.material.datepicker.C0608.this.f2747.getWidth();
                iArr[1] = com.google.android.material.datepicker.C0608.this.f2747.getWidth();
            } else {
                iArr[0] = com.google.android.material.datepicker.C0608.this.f2747.getHeight();
                iArr[1] = com.google.android.material.datepicker.C0608.this.f2747.getHeight();
            }
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.datepicker.Խ$ⱍ, reason: contains not printable characters */
    public class C0613 extends p116.C2459 {
        public C0613() {
        }

        @Override // p116.C2459
        /* JADX INFO: renamed from: 㫗 */
        public void mo829(android.view.View view, p098.C2044 c2044) {
            super.mo829(view, c2044);
            c2044.m7413(com.google.android.material.datepicker.C0608.this.f2750.getVisibility() == 0 ? com.google.android.material.datepicker.C0608.this.m1083(p012.C0868.f3783) : com.google.android.material.datepicker.C0608.this.m1083(p012.C0868.f3791));
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.datepicker.Խ$Ⲩ, reason: contains not printable characters */
    public class RunnableC0614 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ int f2758;

        public RunnableC0614(int i) {
            this.f2758 = i;
        }

        @Override // java.lang.Runnable
        public void run() {
            com.google.android.material.datepicker.C0608.this.f2747.m1711(this.f2758);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.datepicker.Խ$㫗, reason: contains not printable characters */
    public class C0615 extends androidx.recyclerview.widget.RecyclerView.AbstractC0417 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ com.google.android.material.button.MaterialButton f2760;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ com.google.android.material.datepicker.C0629 f2762;

        public C0615(com.google.android.material.datepicker.C0629 c0629, com.google.android.material.button.MaterialButton materialButton) {
            this.f2762 = c0629;
            this.f2760 = materialButton;
        }

        @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0417
        /* JADX INFO: renamed from: ᡋ */
        public void mo1956(androidx.recyclerview.widget.RecyclerView recyclerView, int i, int i2) {
            int iFindFirstVisibleItemPosition = i < 0 ? com.google.android.material.datepicker.C0608.this.m3170().findFirstVisibleItemPosition() : com.google.android.material.datepicker.C0608.this.m3170().findLastVisibleItemPosition();
            com.google.android.material.datepicker.C0608.this.f2749 = this.f2762.m3202(iFindFirstVisibleItemPosition);
            this.f2760.setText(this.f2762.m3203(iFindFirstVisibleItemPosition));
        }

        @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0417
        /* JADX INFO: renamed from: Ⲩ */
        public void mo1957(androidx.recyclerview.widget.RecyclerView recyclerView, int i) {
            if (i == 0) {
                recyclerView.announceForAccessibility(this.f2760.getText());
            }
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.datepicker.Խ$㭈, reason: contains not printable characters */
    public enum EnumC0616 {
        DAY,
        YEAR
    }

    /* JADX INFO: renamed from: com.google.android.material.datepicker.Խ$㷘, reason: contains not printable characters */
    public class C0617 implements com.google.android.material.datepicker.C0608.InterfaceC0618 {
        public C0617() {
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // com.google.android.material.datepicker.C0608.InterfaceC0618
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo3174(long j) {
            if (com.google.android.material.datepicker.C0608.this.f2748.m3225().mo3212(j)) {
                com.google.android.material.datepicker.C0608.this.f2742.m3259(j);
                java.util.Iterator<com.google.android.material.datepicker.AbstractC0623<S>> it = com.google.android.material.datepicker.C0608.this.f2772.iterator();
                while (it.hasNext()) {
                    it.next().mo3180(com.google.android.material.datepicker.C0608.this.f2742.m3254());
                }
                com.google.android.material.datepicker.C0608.this.f2747.getAdapter().m1854();
                if (com.google.android.material.datepicker.C0608.this.f2741 != null) {
                    com.google.android.material.datepicker.C0608.this.f2741.getAdapter().m1854();
                }
            }
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.datepicker.Խ$㿊, reason: contains not printable characters */
    public interface InterfaceC0618 {
        /* JADX INFO: renamed from: Ⲩ */
        void mo3174(long j);
    }

    /* JADX INFO: renamed from: com.google.android.material.datepicker.Խ$䅮, reason: contains not printable characters */
    public class ViewOnClickListenerC0619 implements android.view.View.OnClickListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ com.google.android.material.datepicker.C0629 f2767;

        public ViewOnClickListenerC0619(com.google.android.material.datepicker.C0629 c0629) {
            this.f2767 = c0629;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(android.view.View view) {
            int iFindLastVisibleItemPosition = com.google.android.material.datepicker.C0608.this.m3170().findLastVisibleItemPosition() - 1;
            if (iFindLastVisibleItemPosition >= 0) {
                com.google.android.material.datepicker.C0608.this.m3164(this.f2767.m3202(iFindLastVisibleItemPosition));
            }
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.datepicker.Խ$䊌, reason: contains not printable characters */
    public class C0620 extends androidx.recyclerview.widget.RecyclerView.AbstractC0403 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.util.Calendar f2771 = com.google.android.material.datepicker.C0640.m3241();

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.util.Calendar f2769 = com.google.android.material.datepicker.C0640.m3241();

        public C0620() {
        }

        @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0403
        /* JADX INFO: renamed from: ᜩ */
        public void mo1879(android.graphics.Canvas canvas, androidx.recyclerview.widget.RecyclerView recyclerView, androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
            if ((recyclerView.getAdapter() instanceof com.google.android.material.datepicker.C0641) && (recyclerView.getLayoutManager() instanceof androidx.recyclerview.widget.GridLayoutManager)) {
                com.google.android.material.datepicker.C0641 c0641 = (com.google.android.material.datepicker.C0641) recyclerView.getAdapter();
                androidx.recyclerview.widget.GridLayoutManager gridLayoutManager = (androidx.recyclerview.widget.GridLayoutManager) recyclerView.getLayoutManager();
                for (p132.C2594<java.lang.Long, java.lang.Long> c2594 : com.google.android.material.datepicker.C0608.this.f2742.m3256()) {
                    java.lang.Long l = c2594.f11275;
                    if (l != null && c2594.f11274 != null) {
                        this.f2771.setTimeInMillis(l.longValue());
                        this.f2769.setTimeInMillis(c2594.f11274.longValue());
                        int iM3246 = c0641.m3246(this.f2771.get(1));
                        int iM3247 = c0641.m3246(this.f2769.get(1));
                        android.view.View viewFindViewByPosition = gridLayoutManager.findViewByPosition(iM3246);
                        android.view.View viewFindViewByPosition2 = gridLayoutManager.findViewByPosition(iM3247);
                        int iM1619 = iM3246 / gridLayoutManager.m1619();
                        int iM16110 = iM3247 / gridLayoutManager.m1619();
                        int i = iM1619;
                        while (i <= iM16110) {
                            android.view.View viewFindViewByPosition3 = gridLayoutManager.findViewByPosition(gridLayoutManager.m1619() * i);
                            if (viewFindViewByPosition3 != null) {
                                canvas.drawRect(i == iM1619 ? viewFindViewByPosition.getLeft() + (viewFindViewByPosition.getWidth() / 2) : 0, viewFindViewByPosition3.getTop() + com.google.android.material.datepicker.C0608.this.f2746.f2820.m3209(), i == iM16110 ? viewFindViewByPosition2.getLeft() + (viewFindViewByPosition2.getWidth() / 2) : recyclerView.getWidth(), viewFindViewByPosition3.getBottom() - com.google.android.material.datepicker.C0608.this.f2746.f2820.m3208(), com.google.android.material.datepicker.C0608.this.f2746.f2814);
                            }
                            i++;
                        }
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: ᕎ, reason: contains not printable characters */
    public static int m3159(android.content.Context context) {
        return context.getResources().getDimensionPixelSize(p012.C0875.f4194);
    }

    /* JADX INFO: renamed from: ᘼ, reason: contains not printable characters */
    public static <T> com.google.android.material.datepicker.C0608<T> m3160(com.google.android.material.datepicker.InterfaceC0647<T> interfaceC0647, int i, com.google.android.material.datepicker.C0636 c0636) {
        com.google.android.material.datepicker.C0608<T> c0608 = new com.google.android.material.datepicker.C0608<>();
        android.os.Bundle bundle = new android.os.Bundle();
        bundle.putInt("THEME_RES_ID_KEY", i);
        bundle.putParcelable("GRID_SELECTOR_KEY", interfaceC0647);
        bundle.putParcelable("CALENDAR_CONSTRAINTS_KEY", c0636);
        bundle.putParcelable("CURRENT_MONTH_KEY", c0636.m3224());
        c0608.m1048(bundle);
        return c0608;
    }

    /* JADX INFO: renamed from: ᐫ, reason: contains not printable characters */
    public com.google.android.material.datepicker.InterfaceC0647<S> m3163() {
        return this.f2742;
    }

    /* JADX INFO: renamed from: ᛒ, reason: contains not printable characters */
    public void m3164(com.google.android.material.datepicker.C0648 c0648) {
        com.google.android.material.datepicker.C0629 c0629 = (com.google.android.material.datepicker.C0629) this.f2747.getAdapter();
        int iM3206 = c0629.m3206(c0648);
        int iM3207 = iM3206 - c0629.m3206(this.f2749);
        boolean z = java.lang.Math.abs(iM3207) > 3;
        boolean z2 = iM3207 > 0;
        this.f2749 = c0648;
        if (z && z2) {
            this.f2747.m1744(iM3206 - 3);
            m3167(iM3206);
        } else if (!z) {
            m3167(iM3206);
        } else {
            this.f2747.m1744(iM3206 + 3);
            m3167(iM3206);
        }
    }

    /* JADX INFO: renamed from: ᰣ, reason: contains not printable characters */
    public void m3165(com.google.android.material.datepicker.C0608.EnumC0616 enumC0616) {
        this.f2744 = enumC0616;
        if (enumC0616 == com.google.android.material.datepicker.C0608.EnumC0616.YEAR) {
            this.f2741.getLayoutManager().scrollToPosition(((com.google.android.material.datepicker.C0641) this.f2741.getAdapter()).m3246(this.f2749.f2853));
            this.f2745.setVisibility(0);
            this.f2750.setVisibility(8);
        } else if (enumC0616 == com.google.android.material.datepicker.C0608.EnumC0616.DAY) {
            this.f2745.setVisibility(8);
            this.f2750.setVisibility(0);
            m3164(this.f2749);
        }
    }

    @Override // androidx.fragment.app.Fragment
    /* JADX INFO: renamed from: Ⲵ */
    public android.view.View mo1031(android.view.LayoutInflater layoutInflater, android.view.ViewGroup viewGroup, android.os.Bundle bundle) {
        int i;
        int i2;
        android.view.ContextThemeWrapper contextThemeWrapper = new android.view.ContextThemeWrapper(m1079(), this.f2743);
        this.f2746 = new com.google.android.material.datepicker.C0633(contextThemeWrapper);
        android.view.LayoutInflater layoutInflaterCloneInContext = layoutInflater.cloneInContext(contextThemeWrapper);
        com.google.android.material.datepicker.C0648 c0648M3221 = this.f2748.m3221();
        if (com.google.android.material.datepicker.C0624.m3188(contextThemeWrapper)) {
            i = p012.C0867.f3769;
            i2 = 1;
        } else {
            i = p012.C0867.f3773;
            i2 = 0;
        }
        android.view.View viewInflate = layoutInflaterCloneInContext.inflate(i, viewGroup, false);
        android.widget.GridView gridView = (android.widget.GridView) viewInflate.findViewById(p012.C0871.f3848);
        p116.C2415.m8650(gridView, new com.google.android.material.datepicker.C0608.C0611());
        gridView.setAdapter((android.widget.ListAdapter) new com.google.android.material.datepicker.C0644());
        gridView.setNumColumns(c0648M3221.f2850);
        gridView.setEnabled(false);
        this.f2747 = (androidx.recyclerview.widget.RecyclerView) viewInflate.findViewById(p012.C0871.f3837);
        this.f2747.setLayoutManager(new com.google.android.material.datepicker.C0608.C0612(m1079(), i2, false, i2));
        this.f2747.setTag(f2740);
        com.google.android.material.datepicker.C0629 c0629 = new com.google.android.material.datepicker.C0629(contextThemeWrapper, this.f2742, this.f2748, new com.google.android.material.datepicker.C0608.C0617());
        this.f2747.setAdapter(c0629);
        int integer = contextThemeWrapper.getResources().getInteger(p012.C0873.f3861);
        androidx.recyclerview.widget.RecyclerView recyclerView = (androidx.recyclerview.widget.RecyclerView) viewInflate.findViewById(p012.C0871.f3835);
        this.f2741 = recyclerView;
        if (recyclerView != null) {
            recyclerView.setHasFixedSize(true);
            this.f2741.setLayoutManager(new androidx.recyclerview.widget.GridLayoutManager((android.content.Context) contextThemeWrapper, integer, 1, false));
            this.f2741.setAdapter(new com.google.android.material.datepicker.C0641(this));
            this.f2741.m1743(m3171());
        }
        if (viewInflate.findViewById(p012.C0871.f3841) != null) {
            m3166(viewInflate, c0629);
        }
        if (!com.google.android.material.datepicker.C0624.m3188(contextThemeWrapper)) {
            new androidx.recyclerview.widget.C0497().m2193(this.f2747);
        }
        this.f2747.m1744(c0629.m3206(this.f2749));
        return viewInflate;
    }

    /* JADX INFO: renamed from: ⴢ, reason: contains not printable characters */
    public final void m3166(android.view.View view, com.google.android.material.datepicker.C0629 c0629) {
        com.google.android.material.button.MaterialButton materialButton = (com.google.android.material.button.MaterialButton) view.findViewById(p012.C0871.f3841);
        materialButton.setTag(f2739);
        p116.C2415.m8650(materialButton, new com.google.android.material.datepicker.C0608.C0613());
        com.google.android.material.button.MaterialButton materialButton2 = (com.google.android.material.button.MaterialButton) view.findViewById(p012.C0871.f3829);
        materialButton2.setTag(f2737);
        com.google.android.material.button.MaterialButton materialButton3 = (com.google.android.material.button.MaterialButton) view.findViewById(p012.C0871.f3846);
        materialButton3.setTag(f2738);
        this.f2745 = view.findViewById(p012.C0871.f3835);
        this.f2750 = view.findViewById(p012.C0871.f3853);
        m3165(com.google.android.material.datepicker.C0608.EnumC0616.DAY);
        materialButton.setText(this.f2749.m3266());
        this.f2747.m1824(new com.google.android.material.datepicker.C0608.C0615(c0629, materialButton));
        materialButton.setOnClickListener(new com.google.android.material.datepicker.C0608.ViewOnClickListenerC0609());
        materialButton3.setOnClickListener(new com.google.android.material.datepicker.C0608.ViewOnClickListenerC0610(c0629));
        materialButton2.setOnClickListener(new com.google.android.material.datepicker.C0608.ViewOnClickListenerC0619(c0629));
    }

    /* JADX INFO: renamed from: ⶻ, reason: contains not printable characters */
    public final void m3167(int i) {
        this.f2747.post(new com.google.android.material.datepicker.C0608.RunnableC0614(i));
    }

    /* JADX INFO: renamed from: 㡘, reason: contains not printable characters */
    public com.google.android.material.datepicker.C0648 m3168() {
        return this.f2749;
    }

    /* JADX INFO: renamed from: 㧣, reason: contains not printable characters */
    public void m3169() {
        com.google.android.material.datepicker.C0608.EnumC0616 enumC0616 = this.f2744;
        com.google.android.material.datepicker.C0608.EnumC0616 enumC0617 = com.google.android.material.datepicker.C0608.EnumC0616.YEAR;
        if (enumC0616 == enumC0617) {
            m3165(com.google.android.material.datepicker.C0608.EnumC0616.DAY);
        } else if (enumC0616 == com.google.android.material.datepicker.C0608.EnumC0616.DAY) {
            m3165(enumC0617);
        }
    }

    /* JADX INFO: renamed from: 㪕, reason: contains not printable characters */
    public androidx.recyclerview.widget.LinearLayoutManager m3170() {
        return (androidx.recyclerview.widget.LinearLayoutManager) this.f2747.getLayoutManager();
    }

    @Override // androidx.fragment.app.Fragment
    /* JADX INFO: renamed from: 㵑 */
    public void mo1066(android.os.Bundle bundle) {
        super.mo1066(bundle);
        if (bundle == null) {
            bundle = m997();
        }
        this.f2743 = bundle.getInt("THEME_RES_ID_KEY");
        this.f2742 = (com.google.android.material.datepicker.InterfaceC0647) bundle.getParcelable("GRID_SELECTOR_KEY");
        this.f2748 = (com.google.android.material.datepicker.C0636) bundle.getParcelable("CALENDAR_CONSTRAINTS_KEY");
        this.f2749 = (com.google.android.material.datepicker.C0648) bundle.getParcelable("CURRENT_MONTH_KEY");
    }

    /* JADX INFO: renamed from: 㶊, reason: contains not printable characters */
    public final androidx.recyclerview.widget.RecyclerView.AbstractC0403 m3171() {
        return new com.google.android.material.datepicker.C0608.C0620();
    }

    @Override // androidx.fragment.app.Fragment
    /* JADX INFO: renamed from: 㾙 */
    public void mo1070(android.os.Bundle bundle) {
        super.mo1070(bundle);
        bundle.putInt("THEME_RES_ID_KEY", this.f2743);
        bundle.putParcelable("GRID_SELECTOR_KEY", this.f2742);
        bundle.putParcelable("CALENDAR_CONSTRAINTS_KEY", this.f2748);
        bundle.putParcelable("CURRENT_MONTH_KEY", this.f2749);
    }

    /* JADX INFO: renamed from: 䂄, reason: contains not printable characters */
    public com.google.android.material.datepicker.C0636 m3172() {
        return this.f2748;
    }

    /* JADX INFO: renamed from: 䊋, reason: contains not printable characters */
    public com.google.android.material.datepicker.C0633 m3173() {
        return this.f2746;
    }
}
