package p112;

/* JADX INFO: renamed from: 㫗.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class DialogC2287 extends android.app.Dialog implements p112.InterfaceC2280 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p112.AbstractC2281 f10633;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p116.C2481.InterfaceC2482 f10634;

    /* JADX INFO: renamed from: 㫗.㫗$Ⲩ, reason: contains not printable characters */
    public class C2288 implements p116.C2481.InterfaceC2482 {
        public C2288() {
        }

        @Override // p116.C2481.InterfaceC2482
        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public boolean mo8341(android.view.KeyEvent keyEvent) {
            return p112.DialogC2287.this.m8338(keyEvent);
        }
    }

    public DialogC2287(android.content.Context context, int i) {
        super(context, m8337(context, i));
        this.f10634 = new p112.DialogC2287.C2288();
        p112.AbstractC2281 abstractC2281M8339 = m8339();
        abstractC2281M8339.mo8304(m8337(context, i));
        abstractC2281M8339.mo8312(null);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static int m8337(android.content.Context context, int i) {
        if (i != 0) {
            return i;
        }
        android.util.TypedValue typedValue = new android.util.TypedValue();
        context.getTheme().resolveAttribute(p078.C1688.f8510, typedValue, true);
        return typedValue.resourceId;
    }

    @Override // android.app.Dialog
    public void addContentView(android.view.View view, android.view.ViewGroup.LayoutParams layoutParams) {
        m8339().mo8308(view, layoutParams);
    }

    @Override // android.app.Dialog, android.content.DialogInterface
    public void dismiss() {
        super.dismiss();
        m8339().mo8295();
    }

    @Override // android.app.Dialog, android.view.Window.Callback
    public boolean dispatchKeyEvent(android.view.KeyEvent keyEvent) {
        return p116.C2481.m8958(this.f10634, getWindow().getDecorView(), this, keyEvent);
    }

    @Override // android.app.Dialog
    public <T extends android.view.View> T findViewById(int i) {
        return (T) m8339().mo8298(i);
    }

    @Override // android.app.Dialog
    public void invalidateOptionsMenu() {
        m8339().mo8297();
    }

    @Override // android.app.Dialog
    public void onCreate(android.os.Bundle bundle) {
        m8339().mo8299();
        super.onCreate(bundle);
        m8339().mo8312(bundle);
    }

    @Override // android.app.Dialog
    public void onStop() {
        super.onStop();
        m8339().mo8302();
    }

    @Override // android.app.Dialog
    public void setContentView(int i) {
        m8339().mo8314(i);
    }

    @Override // android.app.Dialog
    public void setTitle(java.lang.CharSequence charSequence) {
        super.setTitle(charSequence);
        m8339().mo8311(charSequence);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean m8338(android.view.KeyEvent keyEvent) {
        return super.dispatchKeyEvent(keyEvent);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p112.AbstractC2281 m8339() {
        if (this.f10633 == null) {
            this.f10633 = p112.AbstractC2281.m8287(this, this);
        }
        return this.f10633;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean m8340(int i) {
        return m8339().mo8293(i);
    }

    @Override // p112.InterfaceC2280
    /* JADX INFO: renamed from: 䆛 */
    public p114.AbstractC2369 mo200(p114.AbstractC2369.InterfaceC2370 interfaceC2370) {
        return null;
    }

    @Override // android.app.Dialog
    public void setContentView(android.view.View view) {
        m8339().mo8309(view);
    }

    @Override // android.app.Dialog
    public void setContentView(android.view.View view, android.view.ViewGroup.LayoutParams layoutParams) {
        m8339().mo8296(view, layoutParams);
    }

    @Override // android.app.Dialog
    public void setTitle(int i) {
        super.setTitle(i);
        m8339().mo8311(getContext().getString(i));
    }

    @Override // p112.InterfaceC2280
    /* JADX INFO: renamed from: Խ */
    public void mo184(p114.AbstractC2369 abstractC2369) {
    }

    @Override // p112.InterfaceC2280
    /* JADX INFO: renamed from: ⱍ */
    public void mo192(p114.AbstractC2369 abstractC2369) {
    }
}
