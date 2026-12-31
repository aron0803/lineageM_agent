package androidx.appcompat.view.menu;

/* JADX INFO: renamed from: androidx.appcompat.view.menu.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0067 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean f267;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 f268;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final androidx.appcompat.view.menu.C0090 f269;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final boolean f270;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public android.view.View f271;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.content.Context f272;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f273;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public android.widget.PopupWindow.OnDismissListener f274;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final int f275;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final android.widget.PopupWindow.OnDismissListener f276;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public p131.AbstractC2586 f277;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final int f278;

    /* JADX INFO: renamed from: androidx.appcompat.view.menu.Խ$Ⲩ, reason: contains not printable characters */
    public class C0068 implements android.widget.PopupWindow.OnDismissListener {
        public C0068() {
        }

        @Override // android.widget.PopupWindow.OnDismissListener
        public void onDismiss() {
            androidx.appcompat.view.menu.C0067.this.mo253();
        }
    }

    public C0067(android.content.Context context, androidx.appcompat.view.menu.C0090 c0090, android.view.View view, boolean z, int i) {
        this(context, c0090, view, z, i, 0);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m240(int i) {
        this.f273 = i;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public void m241(android.widget.PopupWindow.OnDismissListener onDismissListener) {
        this.f274 = onDismissListener;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean m242(int i, int i2) {
        if (m249()) {
            return true;
        }
        if (this.f271 == null) {
            return false;
        }
        m250(i, i2, true, true);
        return true;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m243() {
        if (m249()) {
            this.f277.dismiss();
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p131.AbstractC2586 m244() {
        if (this.f277 == null) {
            this.f277 = m246();
        }
        return this.f277;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m245(android.view.View view) {
        this.f271 = view;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p131.AbstractC2586 m246() {
        android.view.Display defaultDisplay = ((android.view.WindowManager) this.f272.getSystemService("window")).getDefaultDisplay();
        android.graphics.Point point = new android.graphics.Point();
        defaultDisplay.getRealSize(point);
        p131.AbstractC2586 viewOnKeyListenerC0071 = java.lang.Math.min(point.x, point.y) >= this.f272.getResources().getDimensionPixelSize(p078.C1690.f8575) ? new androidx.appcompat.view.menu.ViewOnKeyListenerC0071(this.f272, this.f271, this.f275, this.f278, this.f270) : new androidx.appcompat.view.menu.ViewOnKeyListenerC0083(this.f272, this.f269, this.f271, this.f275, this.f278, this.f270);
        viewOnKeyListenerC0071.mo278(this.f269);
        viewOnKeyListenerC0071.mo275(this.f276);
        viewOnKeyListenerC0071.mo266(this.f271);
        viewOnKeyListenerC0071.mo259(this.f268);
        viewOnKeyListenerC0071.mo267(this.f267);
        viewOnKeyListenerC0071.mo272(this.f273);
        return viewOnKeyListenerC0071;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m247(boolean z) {
        this.f267 = z;
        p131.AbstractC2586 abstractC2586 = this.f277;
        if (abstractC2586 != null) {
            abstractC2586.mo267(z);
        }
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public void m248() {
        if (!m252()) {
            throw new java.lang.IllegalStateException("MenuPopupHelper cannot be used without an anchor");
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean m249() {
        p131.AbstractC2586 abstractC2586 = this.f277;
        return abstractC2586 != null && abstractC2586.mo270();
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final void m250(int i, int i2, boolean z, boolean z2) {
        p131.AbstractC2586 abstractC2586M244 = m244();
        abstractC2586M244.mo269(z2);
        if (z) {
            if ((p116.C2478.m8950(this.f273, p116.C2415.m8647(this.f271)) & 7) == 5) {
                i -= this.f271.getWidth();
            }
            abstractC2586M244.mo274(i);
            abstractC2586M244.mo271(i2);
            int i3 = (int) ((this.f272.getResources().getDisplayMetrics().density * 48.0f) / 2.0f);
            abstractC2586M244.m9302(new android.graphics.Rect(i - i3, i2 - i3, i + i3, i2 + i3));
        }
        abstractC2586M244.mo282();
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m251(androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 interfaceC0070) {
        this.f268 = interfaceC0070;
        p131.AbstractC2586 abstractC2586 = this.f277;
        if (abstractC2586 != null) {
            abstractC2586.mo259(interfaceC0070);
        }
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public boolean m252() {
        if (m249()) {
            return true;
        }
        if (this.f271 == null) {
            return false;
        }
        m250(0, 0, false, false);
        return true;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void mo253() {
        this.f277 = null;
        android.widget.PopupWindow.OnDismissListener onDismissListener = this.f274;
        if (onDismissListener != null) {
            onDismissListener.onDismiss();
        }
    }

    public C0067(android.content.Context context, androidx.appcompat.view.menu.C0090 c0090, android.view.View view, boolean z, int i, int i2) {
        this.f273 = 8388611;
        this.f276 = new androidx.appcompat.view.menu.C0067.C0068();
        this.f272 = context;
        this.f269 = c0090;
        this.f271 = view;
        this.f270 = z;
        this.f275 = i;
        this.f278 = i2;
    }
}
