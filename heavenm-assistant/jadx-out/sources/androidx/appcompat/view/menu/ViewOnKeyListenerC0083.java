package androidx.appcompat.view.menu;

/* JADX INFO: renamed from: androidx.appcompat.view.menu.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class ViewOnKeyListenerC0083 extends p131.AbstractC2586 implements android.widget.PopupWindow.OnDismissListener, android.widget.AdapterView.OnItemClickListener, androidx.appcompat.view.menu.InterfaceC0069, android.view.View.OnKeyListener {

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public static final int f374 = p078.C1689.f8568;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final int f375;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 f376;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public boolean f377;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public android.view.View f378;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final int f379;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public android.view.View f380;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public boolean f381;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.content.Context f382;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final boolean f383;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public boolean f384;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public int f385;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final int f386;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final androidx.appcompat.view.menu.C0090 f389;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public android.view.ViewTreeObserver f391;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final p141.C2678 f392;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public android.widget.PopupWindow.OnDismissListener f393;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final androidx.appcompat.view.menu.C0086 f394;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final android.view.ViewTreeObserver.OnGlobalLayoutListener f388 = new androidx.appcompat.view.menu.ViewOnKeyListenerC0083.ViewTreeObserverOnGlobalLayoutListenerC0085();

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final android.view.View.OnAttachStateChangeListener f390 = new androidx.appcompat.view.menu.ViewOnKeyListenerC0083.ViewOnAttachStateChangeListenerC0084();

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public int f387 = 0;

    /* JADX INFO: renamed from: androidx.appcompat.view.menu.㭈$ᡋ, reason: contains not printable characters */
    public class ViewOnAttachStateChangeListenerC0084 implements android.view.View.OnAttachStateChangeListener {
        public ViewOnAttachStateChangeListenerC0084() {
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewAttachedToWindow(android.view.View view) {
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewDetachedFromWindow(android.view.View view) {
            android.view.ViewTreeObserver viewTreeObserver = androidx.appcompat.view.menu.ViewOnKeyListenerC0083.this.f391;
            if (viewTreeObserver != null) {
                if (!viewTreeObserver.isAlive()) {
                    androidx.appcompat.view.menu.ViewOnKeyListenerC0083.this.f391 = view.getViewTreeObserver();
                }
                androidx.appcompat.view.menu.ViewOnKeyListenerC0083 viewOnKeyListenerC0083 = androidx.appcompat.view.menu.ViewOnKeyListenerC0083.this;
                viewOnKeyListenerC0083.f391.removeGlobalOnLayoutListener(viewOnKeyListenerC0083.f388);
            }
            view.removeOnAttachStateChangeListener(this);
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.view.menu.㭈$Ⲩ, reason: contains not printable characters */
    public class ViewTreeObserverOnGlobalLayoutListenerC0085 implements android.view.ViewTreeObserver.OnGlobalLayoutListener {
        public ViewTreeObserverOnGlobalLayoutListenerC0085() {
        }

        @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
        public void onGlobalLayout() {
            if (!androidx.appcompat.view.menu.ViewOnKeyListenerC0083.this.mo270() || androidx.appcompat.view.menu.ViewOnKeyListenerC0083.this.f392.m9675()) {
                return;
            }
            android.view.View view = androidx.appcompat.view.menu.ViewOnKeyListenerC0083.this.f378;
            if (view == null || !view.isShown()) {
                androidx.appcompat.view.menu.ViewOnKeyListenerC0083.this.dismiss();
            } else {
                androidx.appcompat.view.menu.ViewOnKeyListenerC0083.this.f392.mo282();
            }
        }
    }

    public ViewOnKeyListenerC0083(android.content.Context context, androidx.appcompat.view.menu.C0090 c0090, android.view.View view, int i, int i2, boolean z) {
        this.f382 = context;
        this.f389 = c0090;
        this.f383 = z;
        this.f394 = new androidx.appcompat.view.menu.C0086(c0090, android.view.LayoutInflater.from(context), z, f374);
        this.f375 = i;
        this.f379 = i2;
        android.content.res.Resources resources = context.getResources();
        this.f386 = java.lang.Math.max(resources.getDisplayMetrics().widthPixels / 2, resources.getDimensionPixelSize(p078.C1690.f8580));
        this.f380 = view;
        this.f392 = new p141.C2678(context, null, i, i2);
        c0090.m370(this, context);
    }

    @Override // p131.InterfaceC2583
    public void dismiss() {
        if (mo270()) {
            this.f392.dismiss();
        }
    }

    @Override // android.widget.PopupWindow.OnDismissListener
    public void onDismiss() {
        this.f377 = true;
        this.f389.close();
        android.view.ViewTreeObserver viewTreeObserver = this.f391;
        if (viewTreeObserver != null) {
            if (!viewTreeObserver.isAlive()) {
                this.f391 = this.f378.getViewTreeObserver();
            }
            this.f391.removeGlobalOnLayoutListener(this.f388);
            this.f391 = null;
        }
        this.f378.removeOnAttachStateChangeListener(this.f390);
        android.widget.PopupWindow.OnDismissListener onDismissListener = this.f393;
        if (onDismissListener != null) {
            onDismissListener.onDismiss();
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
    public final boolean m329() {
        android.view.View view;
        if (mo270()) {
            return true;
        }
        if (this.f377 || (view = this.f380) == null) {
            return false;
        }
        this.f378 = view;
        this.f392.m9656(this);
        this.f392.m9658(this);
        this.f392.m9662(true);
        android.view.View view2 = this.f378;
        boolean z = this.f391 == null;
        android.view.ViewTreeObserver viewTreeObserver = view2.getViewTreeObserver();
        this.f391 = viewTreeObserver;
        if (z) {
            viewTreeObserver.addOnGlobalLayoutListener(this.f388);
        }
        view2.addOnAttachStateChangeListener(this.f390);
        this.f392.m9666(view2);
        this.f392.m9668(this.f387);
        if (!this.f384) {
            this.f385 = p131.AbstractC2586.m9300(this.f394, null, this.f382, this.f386);
            this.f384 = true;
        }
        this.f392.m9673(this.f385);
        this.f392.m9670(2);
        this.f392.m9659(m9301());
        this.f392.mo282();
        android.widget.ListView listViewMo265 = this.f392.mo265();
        listViewMo265.setOnKeyListener(this);
        if (this.f381 && this.f389.m356() != null) {
            android.widget.FrameLayout frameLayout = (android.widget.FrameLayout) android.view.LayoutInflater.from(this.f382).inflate(p078.C1689.f8565, (android.view.ViewGroup) listViewMo265, false);
            android.widget.TextView textView = (android.widget.TextView) frameLayout.findViewById(android.R.id.title);
            if (textView != null) {
                textView.setText(this.f389.m356());
            }
            frameLayout.setEnabled(false);
            listViewMo265.addHeaderView(frameLayout, null, false);
        }
        this.f392.mo460(this.f394);
        this.f392.mo282();
        return true;
    }

    @Override // p131.InterfaceC2583
    /* JADX INFO: renamed from: Խ */
    public android.widget.ListView mo265() {
        return this.f392.mo265();
    }

    @Override // p131.AbstractC2586
    /* JADX INFO: renamed from: ܓ */
    public void mo266(android.view.View view) {
        this.f380 = view;
    }

    @Override // p131.AbstractC2586
    /* JADX INFO: renamed from: ฝ */
    public void mo267(boolean z) {
        this.f394.m333(z);
    }

    @Override // p131.AbstractC2586
    /* JADX INFO: renamed from: Ṝ */
    public void mo269(boolean z) {
        this.f381 = z;
    }

    @Override // p131.InterfaceC2583
    /* JADX INFO: renamed from: ⰼ */
    public boolean mo270() {
        return !this.f377 && this.f392.mo270();
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: ⱍ */
    public void mo256(boolean z) {
        this.f384 = false;
        androidx.appcompat.view.menu.C0086 c0086 = this.f394;
        if (c0086 != null) {
            c0086.notifyDataSetChanged();
        }
    }

    @Override // p131.AbstractC2586
    /* JADX INFO: renamed from: ⲏ */
    public void mo271(int i) {
        this.f392.m9679(i);
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: Ⲩ */
    public void mo257(androidx.appcompat.view.menu.C0090 c0090, boolean z) {
        if (c0090 != this.f389) {
            return;
        }
        dismiss();
        androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 interfaceC0070 = this.f376;
        if (interfaceC0070 != null) {
            interfaceC0070.mo263(c0090, z);
        }
    }

    @Override // p131.AbstractC2586
    /* JADX INFO: renamed from: わ */
    public void mo272(int i) {
        this.f387 = i;
    }

    @Override // p131.AbstractC2586
    /* JADX INFO: renamed from: 㧷 */
    public void mo274(int i) {
        this.f392.m9676(i);
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: 㫗 */
    public boolean mo258() {
        return false;
    }

    @Override // p131.AbstractC2586
    /* JADX INFO: renamed from: 㬸 */
    public void mo275(android.widget.PopupWindow.OnDismissListener onDismissListener) {
        this.f393 = onDismissListener;
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: 㭈 */
    public void mo259(androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 interfaceC0070) {
        this.f376 = interfaceC0070;
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: 㷘 */
    public boolean mo260(androidx.appcompat.view.menu.SubMenuC0087 subMenuC0087) {
        if (subMenuC0087.hasVisibleItems()) {
            androidx.appcompat.view.menu.C0067 c0067 = new androidx.appcompat.view.menu.C0067(this.f382, subMenuC0087, this.f378, this.f383, this.f375, this.f379);
            c0067.m251(this.f376);
            c0067.m247(p131.AbstractC2586.m9299(subMenuC0087));
            c0067.m241(this.f393);
            this.f393 = null;
            this.f389.m390(false);
            int iM9674 = this.f392.m9674();
            int iM9660 = this.f392.m9660();
            if ((android.view.Gravity.getAbsoluteGravity(this.f387, p116.C2415.m8647(this.f380)) & 7) == 5) {
                iM9674 += this.f380.getWidth();
            }
            if (c0067.m242(iM9674, iM9660)) {
                androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 interfaceC0070 = this.f376;
                if (interfaceC0070 == null) {
                    return true;
                }
                interfaceC0070.mo262(subMenuC0087);
                return true;
            }
        }
        return false;
    }

    @Override // p131.AbstractC2586
    /* JADX INFO: renamed from: 㿊 */
    public void mo278(androidx.appcompat.view.menu.C0090 c0090) {
    }

    @Override // p131.InterfaceC2583
    /* JADX INFO: renamed from: 䊌 */
    public void mo282() {
        if (!m329()) {
            throw new java.lang.IllegalStateException("StandardMenuPopup cannot be used without an anchor");
        }
    }
}
