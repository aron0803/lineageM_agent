package p141;

/* JADX INFO: renamed from: 䆛.ᓶ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2678 extends p141.C2710 implements p141.InterfaceC2696 {

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public static java.lang.reflect.Method f11555;

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public p141.InterfaceC2696 f11556;

    /* JADX INFO: renamed from: 䆛.ᓶ$Ⲩ, reason: contains not printable characters */
    public static class C2679 extends p141.C2742 {

        /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
        public final int f11557;

        /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
        public p141.InterfaceC2696 f11558;

        /* JADX INFO: renamed from: わ, reason: contains not printable characters */
        public android.view.MenuItem f11559;

        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public final int f11560;

        public C2679(android.content.Context context, boolean z) {
            super(context, z);
            if (1 == context.getResources().getConfiguration().getLayoutDirection()) {
                this.f11557 = 21;
                this.f11560 = 22;
            } else {
                this.f11557 = 22;
                this.f11560 = 21;
            }
        }

        @Override // p141.C2742, android.view.ViewGroup, android.view.View
        public /* bridge */ /* synthetic */ boolean hasFocus() {
            return super.hasFocus();
        }

        @Override // p141.C2742, android.view.View
        public /* bridge */ /* synthetic */ boolean hasWindowFocus() {
            return super.hasWindowFocus();
        }

        @Override // p141.C2742, android.view.View
        public /* bridge */ /* synthetic */ boolean isFocused() {
            return super.isFocused();
        }

        @Override // p141.C2742, android.view.View
        public /* bridge */ /* synthetic */ boolean isInTouchMode() {
            return super.isInTouchMode();
        }

        @Override // p141.C2742, android.view.View
        public boolean onHoverEvent(android.view.MotionEvent motionEvent) {
            androidx.appcompat.view.menu.C0086 c0086;
            int headersCount;
            int iPointToPosition;
            int i;
            if (this.f11558 != null) {
                android.widget.ListAdapter adapter = getAdapter();
                if (adapter instanceof android.widget.HeaderViewListAdapter) {
                    android.widget.HeaderViewListAdapter headerViewListAdapter = (android.widget.HeaderViewListAdapter) adapter;
                    headersCount = headerViewListAdapter.getHeadersCount();
                    c0086 = (androidx.appcompat.view.menu.C0086) headerViewListAdapter.getWrappedAdapter();
                } else {
                    c0086 = (androidx.appcompat.view.menu.C0086) adapter;
                    headersCount = 0;
                }
                androidx.appcompat.view.menu.C0081 item = (motionEvent.getAction() == 10 || (iPointToPosition = pointToPosition((int) motionEvent.getX(), (int) motionEvent.getY())) == -1 || (i = iPointToPosition - headersCount) < 0 || i >= c0086.getCount()) ? null : c0086.getItem(i);
                android.view.MenuItem menuItem = this.f11559;
                if (menuItem != item) {
                    androidx.appcompat.view.menu.C0090 c0090M330 = c0086.m330();
                    if (menuItem != null) {
                        this.f11558.mo283(c0090M330, menuItem);
                    }
                    this.f11559 = item;
                    if (item != null) {
                        this.f11558.mo284(c0090M330, item);
                    }
                }
            }
            return super.onHoverEvent(motionEvent);
        }

        @Override // android.widget.ListView, android.widget.AbsListView, android.view.View, android.view.KeyEvent.Callback
        public boolean onKeyDown(int i, android.view.KeyEvent keyEvent) {
            androidx.appcompat.view.menu.ListMenuItemView listMenuItemView = (androidx.appcompat.view.menu.ListMenuItemView) getSelectedView();
            if (listMenuItemView != null && i == this.f11557) {
                if (listMenuItemView.isEnabled() && listMenuItemView.getItemData().hasSubMenu()) {
                    performItemClick(listMenuItemView, getSelectedItemPosition(), getSelectedItemId());
                }
                return true;
            }
            if (listMenuItemView == null || i != this.f11560) {
                return super.onKeyDown(i, keyEvent);
            }
            setSelection(-1);
            android.widget.ListAdapter adapter = getAdapter();
            (adapter instanceof android.widget.HeaderViewListAdapter ? (androidx.appcompat.view.menu.C0086) ((android.widget.HeaderViewListAdapter) adapter).getWrappedAdapter() : (androidx.appcompat.view.menu.C0086) adapter).m330().m390(false);
            return true;
        }

        @Override // p141.C2742, android.widget.AbsListView, android.view.View
        public /* bridge */ /* synthetic */ boolean onTouchEvent(android.view.MotionEvent motionEvent) {
            return super.onTouchEvent(motionEvent);
        }

        public void setHoverListener(p141.InterfaceC2696 interfaceC2696) {
            this.f11558 = interfaceC2696;
        }

        @Override // p141.C2742, android.widget.AbsListView
        public /* bridge */ /* synthetic */ void setSelector(android.graphics.drawable.Drawable drawable) {
            super.setSelector(drawable);
        }

        @Override // p141.C2742
        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public /* bridge */ /* synthetic */ int mo9541(int i, int i2, int i3, int i4, int i5) {
            return super.mo9541(i, i2, i3, i4, i5);
        }

        @Override // p141.C2742
        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public /* bridge */ /* synthetic */ boolean mo9542(android.view.MotionEvent motionEvent, int i) {
            return super.mo9542(motionEvent, i);
        }
    }

    static {
        try {
            if (android.os.Build.VERSION.SDK_INT <= 28) {
                f11555 = android.widget.PopupWindow.class.getDeclaredMethod("setTouchModal", java.lang.Boolean.TYPE);
            }
        } catch (java.lang.NoSuchMethodException unused) {
        }
    }

    public C2678(android.content.Context context, android.util.AttributeSet attributeSet, int i, int i2) {
        super(context, attributeSet, i, i2);
    }

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public void m9536(boolean z) {
        if (android.os.Build.VERSION.SDK_INT > 28) {
            this.f11670.setTouchModal(z);
            return;
        }
        java.lang.reflect.Method method = f11555;
        if (method != null) {
            try {
                method.invoke(this.f11670, java.lang.Boolean.valueOf(z));
            } catch (java.lang.Exception unused) {
            }
        }
    }

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public void m9537(java.lang.Object obj) {
        this.f11670.setExitTransition((android.transition.Transition) obj);
    }

    @Override // p141.InterfaceC2696
    /* JADX INFO: renamed from: ⱍ */
    public void mo283(androidx.appcompat.view.menu.C0090 c0090, android.view.MenuItem menuItem) {
        p141.InterfaceC2696 interfaceC2696 = this.f11556;
        if (interfaceC2696 != null) {
            interfaceC2696.mo283(c0090, menuItem);
        }
    }

    @Override // p141.InterfaceC2696
    /* JADX INFO: renamed from: Ⲩ */
    public void mo284(androidx.appcompat.view.menu.C0090 c0090, android.view.MenuItem menuItem) {
        p141.InterfaceC2696 interfaceC2696 = this.f11556;
        if (interfaceC2696 != null) {
            interfaceC2696.mo284(c0090, menuItem);
        }
    }

    @Override // p141.C2710
    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public p141.C2742 mo9538(android.content.Context context, boolean z) {
        p141.C2678.C2679 c2679 = new p141.C2678.C2679(context, z);
        c2679.setHoverListener(this);
        return c2679;
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public void m9539(p141.InterfaceC2696 interfaceC2696) {
        this.f11556 = interfaceC2696;
    }

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public void m9540(java.lang.Object obj) {
        this.f11670.setEnterTransition((android.transition.Transition) obj);
    }
}
