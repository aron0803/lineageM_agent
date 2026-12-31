package androidx.appcompat.view.menu;

/* JADX INFO: renamed from: androidx.appcompat.view.menu.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class ViewOnKeyListenerC0071 extends p131.AbstractC2586 implements androidx.appcompat.view.menu.InterfaceC0069, android.view.View.OnKeyListener, android.widget.PopupWindow.OnDismissListener {

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public static final int f280 = p078.C1689.f8569;

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public android.view.ViewTreeObserver f281;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final android.os.Handler f282;

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 f283;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public android.view.View f284;

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public boolean f286;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public int f290;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.content.Context f291;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final int f292;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public boolean f294;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public boolean f295;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final boolean f296;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public int f297;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final int f299;

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public boolean f300;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public android.view.View f302;

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public android.widget.PopupWindow.OnDismissListener f305;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final int f306;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final java.util.List<androidx.appcompat.view.menu.C0090> f288 = new java.util.ArrayList();

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final java.util.List<androidx.appcompat.view.menu.ViewOnKeyListenerC0071.C0076> f303 = new java.util.ArrayList();

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final android.view.ViewTreeObserver.OnGlobalLayoutListener f298 = new androidx.appcompat.view.menu.ViewOnKeyListenerC0071.ViewTreeObserverOnGlobalLayoutListenerC0075();

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final android.view.View.OnAttachStateChangeListener f301 = new androidx.appcompat.view.menu.ViewOnKeyListenerC0071.ViewOnAttachStateChangeListenerC0072();

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final p141.InterfaceC2696 f304 = new androidx.appcompat.view.menu.ViewOnKeyListenerC0071.C0073();

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public int f289 = 0;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public int f287 = 0;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public boolean f293 = false;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public int f285 = m273();

    /* JADX INFO: renamed from: androidx.appcompat.view.menu.ᡋ$ᡋ, reason: contains not printable characters */
    public class ViewOnAttachStateChangeListenerC0072 implements android.view.View.OnAttachStateChangeListener {
        public ViewOnAttachStateChangeListenerC0072() {
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewAttachedToWindow(android.view.View view) {
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewDetachedFromWindow(android.view.View view) {
            android.view.ViewTreeObserver viewTreeObserver = androidx.appcompat.view.menu.ViewOnKeyListenerC0071.this.f281;
            if (viewTreeObserver != null) {
                if (!viewTreeObserver.isAlive()) {
                    androidx.appcompat.view.menu.ViewOnKeyListenerC0071.this.f281 = view.getViewTreeObserver();
                }
                androidx.appcompat.view.menu.ViewOnKeyListenerC0071 viewOnKeyListenerC0071 = androidx.appcompat.view.menu.ViewOnKeyListenerC0071.this;
                viewOnKeyListenerC0071.f281.removeGlobalOnLayoutListener(viewOnKeyListenerC0071.f298);
            }
            view.removeOnAttachStateChangeListener(this);
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.view.menu.ᡋ$ⰼ, reason: contains not printable characters */
    public class C0073 implements p141.InterfaceC2696 {

        /* JADX INFO: renamed from: androidx.appcompat.view.menu.ᡋ$ⰼ$Ⲩ, reason: contains not printable characters */
        public class RunnableC0074 implements java.lang.Runnable {

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public final /* synthetic */ androidx.appcompat.view.menu.ViewOnKeyListenerC0071.C0076 f309;

            /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
            public final /* synthetic */ android.view.MenuItem f310;

            /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
            public final /* synthetic */ androidx.appcompat.view.menu.C0090 f311;

            public RunnableC0074(androidx.appcompat.view.menu.ViewOnKeyListenerC0071.C0076 c0076, android.view.MenuItem menuItem, androidx.appcompat.view.menu.C0090 c0090) {
                this.f309 = c0076;
                this.f310 = menuItem;
                this.f311 = c0090;
            }

            @Override // java.lang.Runnable
            public void run() {
                androidx.appcompat.view.menu.ViewOnKeyListenerC0071.C0076 c0076 = this.f309;
                if (c0076 != null) {
                    androidx.appcompat.view.menu.ViewOnKeyListenerC0071.this.f300 = true;
                    c0076.f314.m390(false);
                    androidx.appcompat.view.menu.ViewOnKeyListenerC0071.this.f300 = false;
                }
                if (this.f310.isEnabled() && this.f310.hasSubMenu()) {
                    this.f311.m357(this.f310, 4);
                }
            }
        }

        public C0073() {
        }

        @Override // p141.InterfaceC2696
        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public void mo283(androidx.appcompat.view.menu.C0090 c0090, android.view.MenuItem menuItem) {
            androidx.appcompat.view.menu.ViewOnKeyListenerC0071.this.f282.removeCallbacksAndMessages(c0090);
        }

        @Override // p141.InterfaceC2696
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo284(androidx.appcompat.view.menu.C0090 c0090, android.view.MenuItem menuItem) {
            androidx.appcompat.view.menu.ViewOnKeyListenerC0071.this.f282.removeCallbacksAndMessages(null);
            int size = androidx.appcompat.view.menu.ViewOnKeyListenerC0071.this.f303.size();
            int i = 0;
            while (true) {
                if (i >= size) {
                    i = -1;
                    break;
                } else if (c0090 == androidx.appcompat.view.menu.ViewOnKeyListenerC0071.this.f303.get(i).f314) {
                    break;
                } else {
                    i++;
                }
            }
            if (i == -1) {
                return;
            }
            int i2 = i + 1;
            androidx.appcompat.view.menu.ViewOnKeyListenerC0071.this.f282.postAtTime(new androidx.appcompat.view.menu.ViewOnKeyListenerC0071.C0073.RunnableC0074(i2 < androidx.appcompat.view.menu.ViewOnKeyListenerC0071.this.f303.size() ? androidx.appcompat.view.menu.ViewOnKeyListenerC0071.this.f303.get(i2) : null, menuItem, c0090), c0090, android.os.SystemClock.uptimeMillis() + 200);
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.view.menu.ᡋ$Ⲩ, reason: contains not printable characters */
    public class ViewTreeObserverOnGlobalLayoutListenerC0075 implements android.view.ViewTreeObserver.OnGlobalLayoutListener {
        public ViewTreeObserverOnGlobalLayoutListenerC0075() {
        }

        @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
        public void onGlobalLayout() {
            if (!androidx.appcompat.view.menu.ViewOnKeyListenerC0071.this.mo270() || androidx.appcompat.view.menu.ViewOnKeyListenerC0071.this.f303.size() <= 0 || androidx.appcompat.view.menu.ViewOnKeyListenerC0071.this.f303.get(0).f316.m9675()) {
                return;
            }
            android.view.View view = androidx.appcompat.view.menu.ViewOnKeyListenerC0071.this.f302;
            if (view == null || !view.isShown()) {
                androidx.appcompat.view.menu.ViewOnKeyListenerC0071.this.dismiss();
                return;
            }
            java.util.Iterator<androidx.appcompat.view.menu.ViewOnKeyListenerC0071.C0076> it = androidx.appcompat.view.menu.ViewOnKeyListenerC0071.this.f303.iterator();
            while (it.hasNext()) {
                it.next().f316.mo282();
            }
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.view.menu.ᡋ$㷘, reason: contains not printable characters */
    public static class C0076 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final androidx.appcompat.view.menu.C0090 f314;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final int f315;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final p141.C2678 f316;

        public C0076(p141.C2678 c2678, androidx.appcompat.view.menu.C0090 c0090, int i) {
            this.f316 = c2678;
            this.f314 = c0090;
            this.f315 = i;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public android.widget.ListView m285() {
            return this.f316.mo265();
        }
    }

    public ViewOnKeyListenerC0071(android.content.Context context, android.view.View view, int i, int i2, boolean z) {
        this.f291 = context;
        this.f284 = view;
        this.f306 = i;
        this.f292 = i2;
        this.f296 = z;
        android.content.res.Resources resources = context.getResources();
        this.f299 = java.lang.Math.max(resources.getDisplayMetrics().widthPixels / 2, resources.getDimensionPixelSize(p078.C1690.f8580));
        this.f282 = new android.os.Handler();
    }

    @Override // p131.InterfaceC2583
    public void dismiss() {
        int size = this.f303.size();
        if (size > 0) {
            androidx.appcompat.view.menu.ViewOnKeyListenerC0071.C0076[] c0076Arr = (androidx.appcompat.view.menu.ViewOnKeyListenerC0071.C0076[]) this.f303.toArray(new androidx.appcompat.view.menu.ViewOnKeyListenerC0071.C0076[size]);
            for (int i = size - 1; i >= 0; i--) {
                androidx.appcompat.view.menu.ViewOnKeyListenerC0071.C0076 c0076 = c0076Arr[i];
                if (c0076.f316.mo270()) {
                    c0076.f316.dismiss();
                }
            }
        }
    }

    @Override // android.widget.PopupWindow.OnDismissListener
    public void onDismiss() {
        androidx.appcompat.view.menu.ViewOnKeyListenerC0071.C0076 c0076;
        int size = this.f303.size();
        int i = 0;
        while (true) {
            if (i >= size) {
                c0076 = null;
                break;
            }
            c0076 = this.f303.get(i);
            if (!c0076.f316.mo270()) {
                break;
            } else {
                i++;
            }
        }
        if (c0076 != null) {
            c0076.f314.m390(false);
        }
    }

    @Override // android.view.View.OnKeyListener
    public boolean onKey(android.view.View view, int i, android.view.KeyEvent keyEvent) {
        if (keyEvent.getAction() != 1 || i != 82) {
            return false;
        }
        dismiss();
        return true;
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final p141.C2678 m264() {
        p141.C2678 c2678 = new p141.C2678(this.f291, null, this.f306, this.f292);
        c2678.m9539(this.f304);
        c2678.m9658(this);
        c2678.m9656(this);
        c2678.m9666(this.f284);
        c2678.m9668(this.f287);
        c2678.m9662(true);
        c2678.m9670(2);
        return c2678;
    }

    @Override // p131.InterfaceC2583
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public android.widget.ListView mo265() {
        if (this.f303.isEmpty()) {
            return null;
        }
        java.util.List<androidx.appcompat.view.menu.ViewOnKeyListenerC0071.C0076> list = this.f303;
        return list.get(list.size() - 1).m285();
    }

    @Override // p131.AbstractC2586
    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public void mo266(android.view.View view) {
        if (this.f284 != view) {
            this.f284 = view;
            this.f287 = p116.C2478.m8950(this.f289, p116.C2415.m8647(view));
        }
    }

    @Override // p131.AbstractC2586
    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public void mo267(boolean z) {
        this.f293 = z;
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public final android.view.View m268(androidx.appcompat.view.menu.ViewOnKeyListenerC0071.C0076 c0076, androidx.appcompat.view.menu.C0090 c0090) {
        androidx.appcompat.view.menu.C0086 c0086;
        int headersCount;
        int firstVisiblePosition;
        android.view.MenuItem menuItemM277 = m277(c0076.f314, c0090);
        if (menuItemM277 == null) {
            return null;
        }
        android.widget.ListView listViewM285 = c0076.m285();
        android.widget.ListAdapter adapter = listViewM285.getAdapter();
        int i = 0;
        if (adapter instanceof android.widget.HeaderViewListAdapter) {
            android.widget.HeaderViewListAdapter headerViewListAdapter = (android.widget.HeaderViewListAdapter) adapter;
            headersCount = headerViewListAdapter.getHeadersCount();
            c0086 = (androidx.appcompat.view.menu.C0086) headerViewListAdapter.getWrappedAdapter();
        } else {
            c0086 = (androidx.appcompat.view.menu.C0086) adapter;
            headersCount = 0;
        }
        int count = c0086.getCount();
        while (true) {
            if (i >= count) {
                i = -1;
                break;
            }
            if (menuItemM277 == c0086.getItem(i)) {
                break;
            }
            i++;
        }
        if (i != -1 && (firstVisiblePosition = (i + headersCount) - listViewM285.getFirstVisiblePosition()) >= 0 && firstVisiblePosition < listViewM285.getChildCount()) {
            return listViewM285.getChildAt(firstVisiblePosition);
        }
        return null;
    }

    @Override // p131.AbstractC2586
    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public void mo269(boolean z) {
        this.f286 = z;
    }

    @Override // p131.InterfaceC2583
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean mo270() {
        return this.f303.size() > 0 && this.f303.get(0).f316.mo270();
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: ⱍ */
    public void mo256(boolean z) {
        java.util.Iterator<androidx.appcompat.view.menu.ViewOnKeyListenerC0071.C0076> it = this.f303.iterator();
        while (it.hasNext()) {
            p131.AbstractC2586.m9298(it.next().m285().getAdapter()).notifyDataSetChanged();
        }
    }

    @Override // p131.AbstractC2586
    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public void mo271(int i) {
        this.f295 = true;
        this.f290 = i;
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: Ⲩ */
    public void mo257(androidx.appcompat.view.menu.C0090 c0090, boolean z) {
        int iM281 = m281(c0090);
        if (iM281 < 0) {
            return;
        }
        int i = iM281 + 1;
        if (i < this.f303.size()) {
            this.f303.get(i).f314.m390(false);
        }
        androidx.appcompat.view.menu.ViewOnKeyListenerC0071.C0076 c0076Remove = this.f303.remove(iM281);
        c0076Remove.f314.m351(this);
        if (this.f300) {
            c0076Remove.f316.m9537(null);
            c0076Remove.f316.m9677(0);
        }
        c0076Remove.f316.dismiss();
        int size = this.f303.size();
        if (size > 0) {
            this.f285 = this.f303.get(size - 1).f315;
        } else {
            this.f285 = m273();
        }
        if (size != 0) {
            if (z) {
                this.f303.get(0).f314.m390(false);
                return;
            }
            return;
        }
        dismiss();
        androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 interfaceC0070 = this.f283;
        if (interfaceC0070 != null) {
            interfaceC0070.mo263(c0090, true);
        }
        android.view.ViewTreeObserver viewTreeObserver = this.f281;
        if (viewTreeObserver != null) {
            if (viewTreeObserver.isAlive()) {
                this.f281.removeGlobalOnLayoutListener(this.f298);
            }
            this.f281 = null;
        }
        this.f302.removeOnAttachStateChangeListener(this.f301);
        this.f305.onDismiss();
    }

    @Override // p131.AbstractC2586
    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void mo272(int i) {
        if (this.f289 != i) {
            this.f289 = i;
            this.f287 = p116.C2478.m8950(i, p116.C2415.m8647(this.f284));
        }
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public final int m273() {
        return p116.C2415.m8647(this.f284) == 1 ? 0 : 1;
    }

    @Override // p131.AbstractC2586
    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public void mo274(int i) {
        this.f294 = true;
        this.f297 = i;
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: 㫗 */
    public boolean mo258() {
        return false;
    }

    @Override // p131.AbstractC2586
    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public void mo275(android.widget.PopupWindow.OnDismissListener onDismissListener) {
        this.f305 = onDismissListener;
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: 㭈 */
    public void mo259(androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 interfaceC0070) {
        this.f283 = interfaceC0070;
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public final void m276(androidx.appcompat.view.menu.C0090 c0090) {
        androidx.appcompat.view.menu.ViewOnKeyListenerC0071.C0076 c0076;
        android.view.View viewM268;
        int i;
        int i2;
        int i3;
        android.view.LayoutInflater layoutInflaterFrom = android.view.LayoutInflater.from(this.f291);
        androidx.appcompat.view.menu.C0086 c0086 = new androidx.appcompat.view.menu.C0086(c0090, layoutInflaterFrom, this.f296, f280);
        if (!mo270() && this.f293) {
            c0086.m333(true);
        } else if (mo270()) {
            c0086.m333(p131.AbstractC2586.m9299(c0090));
        }
        int iM9300 = p131.AbstractC2586.m9300(c0086, null, this.f291, this.f299);
        p141.C2678 c2678M264 = m264();
        c2678M264.mo460(c0086);
        c2678M264.m9673(iM9300);
        c2678M264.m9668(this.f287);
        if (this.f303.size() > 0) {
            java.util.List<androidx.appcompat.view.menu.ViewOnKeyListenerC0071.C0076> list = this.f303;
            c0076 = list.get(list.size() - 1);
            viewM268 = m268(c0076, c0090);
        } else {
            c0076 = null;
            viewM268 = null;
        }
        if (viewM268 != null) {
            c2678M264.m9536(false);
            c2678M264.m9540(null);
            int iM279 = m279(iM9300);
            boolean z = iM279 == 1;
            this.f285 = iM279;
            if (android.os.Build.VERSION.SDK_INT >= 26) {
                c2678M264.m9666(viewM268);
                i2 = 0;
                i = 0;
            } else {
                int[] iArr = new int[2];
                this.f284.getLocationOnScreen(iArr);
                int[] iArr2 = new int[2];
                viewM268.getLocationOnScreen(iArr2);
                if ((this.f287 & 7) == 5) {
                    iArr[0] = iArr[0] + this.f284.getWidth();
                    iArr2[0] = iArr2[0] + viewM268.getWidth();
                }
                i = iArr2[0] - iArr[0];
                i2 = iArr2[1] - iArr[1];
            }
            if ((this.f287 & 5) == 5) {
                if (z) {
                    i3 = i + iM9300;
                } else {
                    iM9300 = viewM268.getWidth();
                    i3 = i - iM9300;
                }
            } else if (z) {
                iM9300 = viewM268.getWidth();
                i3 = i + iM9300;
            } else {
                i3 = i - iM9300;
            }
            c2678M264.m9676(i3);
            c2678M264.m9667(true);
            c2678M264.m9679(i2);
        } else {
            if (this.f294) {
                c2678M264.m9676(this.f297);
            }
            if (this.f295) {
                c2678M264.m9679(this.f290);
            }
            c2678M264.m9659(m9301());
        }
        this.f303.add(new androidx.appcompat.view.menu.ViewOnKeyListenerC0071.C0076(c2678M264, c0090, this.f285));
        c2678M264.mo282();
        android.widget.ListView listViewMo265 = c2678M264.mo265();
        listViewMo265.setOnKeyListener(this);
        if (c0076 == null && this.f286 && c0090.m356() != null) {
            android.widget.FrameLayout frameLayout = (android.widget.FrameLayout) layoutInflaterFrom.inflate(p078.C1689.f8565, (android.view.ViewGroup) listViewMo265, false);
            android.widget.TextView textView = (android.widget.TextView) frameLayout.findViewById(android.R.id.title);
            frameLayout.setEnabled(false);
            textView.setText(c0090.m356());
            listViewMo265.addHeaderView(frameLayout, null, false);
            c2678M264.mo282();
        }
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: 㷘 */
    public boolean mo260(androidx.appcompat.view.menu.SubMenuC0087 subMenuC0087) {
        for (androidx.appcompat.view.menu.ViewOnKeyListenerC0071.C0076 c0076 : this.f303) {
            if (subMenuC0087 == c0076.f314) {
                c0076.m285().requestFocus();
                return true;
            }
        }
        if (!subMenuC0087.hasVisibleItems()) {
            return false;
        }
        mo278(subMenuC0087);
        androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 interfaceC0070 = this.f283;
        if (interfaceC0070 != null) {
            interfaceC0070.mo262(subMenuC0087);
        }
        return true;
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public final android.view.MenuItem m277(androidx.appcompat.view.menu.C0090 c0090, androidx.appcompat.view.menu.C0090 c0091) {
        int size = c0090.size();
        for (int i = 0; i < size; i++) {
            android.view.MenuItem item = c0090.getItem(i);
            if (item.hasSubMenu() && c0091 == item.getSubMenu()) {
                return item;
            }
        }
        return null;
    }

    @Override // p131.AbstractC2586
    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public void mo278(androidx.appcompat.view.menu.C0090 c0090) {
        c0090.m370(this, this.f291);
        if (mo270()) {
            m276(c0090);
        } else {
            this.f288.add(c0090);
        }
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public final int m279(int i) {
        java.util.List<androidx.appcompat.view.menu.ViewOnKeyListenerC0071.C0076> list = this.f303;
        android.widget.ListView listViewM285 = list.get(list.size() - 1).m285();
        int[] iArr = new int[2];
        listViewM285.getLocationOnScreen(iArr);
        android.graphics.Rect rect = new android.graphics.Rect();
        this.f302.getWindowVisibleDisplayFrame(rect);
        if (this.f285 == 1) {
            return (iArr[0] + listViewM285.getWidth()) + i > rect.right ? 0 : 1;
        }
        return iArr[0] - i < 0 ? 1 : 0;
    }

    @Override // p131.AbstractC2586
    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public boolean mo280() {
        return false;
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public final int m281(androidx.appcompat.view.menu.C0090 c0090) {
        int size = this.f303.size();
        for (int i = 0; i < size; i++) {
            if (c0090 == this.f303.get(i).f314) {
                return i;
            }
        }
        return -1;
    }

    @Override // p131.InterfaceC2583
    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void mo282() {
        if (mo270()) {
            return;
        }
        java.util.Iterator<androidx.appcompat.view.menu.C0090> it = this.f288.iterator();
        while (it.hasNext()) {
            m276(it.next());
        }
        this.f288.clear();
        android.view.View view = this.f284;
        this.f302 = view;
        if (view != null) {
            boolean z = this.f281 == null;
            android.view.ViewTreeObserver viewTreeObserver = view.getViewTreeObserver();
            this.f281 = viewTreeObserver;
            if (z) {
                viewTreeObserver.addOnGlobalLayoutListener(this.f298);
            }
            this.f302.addOnAttachStateChangeListener(this.f301);
        }
    }
}
