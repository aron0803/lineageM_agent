package p113;

/* JADX INFO: renamed from: 㬸.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class ActivityC2365 extends android.app.Activity implements androidx.lifecycle.InterfaceC0380, p116.C2481.InterfaceC2482 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p137.C2615<java.lang.Class<java.lang.Object>, java.lang.Object> f10886 = new p137.C2615<>();

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public androidx.lifecycle.C0375 f10887 = new androidx.lifecycle.C0375(this);

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchKeyEvent(android.view.KeyEvent keyEvent) {
        android.view.View decorView = getWindow().getDecorView();
        if (decorView == null || !p116.C2481.m8957(decorView, keyEvent)) {
            return p116.C2481.m8958(this, decorView, this, keyEvent);
        }
        return true;
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchKeyShortcutEvent(android.view.KeyEvent keyEvent) {
        android.view.View decorView = getWindow().getDecorView();
        if (decorView == null || !p116.C2481.m8957(decorView, keyEvent)) {
            return super.dispatchKeyShortcutEvent(keyEvent);
        }
        return true;
    }

    @Override // android.app.Activity
    @android.annotation.SuppressLint({"RestrictedApi"})
    public void onCreate(android.os.Bundle bundle) {
        super.onCreate(bundle);
        androidx.lifecycle.FragmentC0369.m1574(this);
    }

    @Override // android.app.Activity
    public void onSaveInstanceState(android.os.Bundle bundle) {
        this.f10887.m1594(androidx.lifecycle.AbstractC0360.EnumC0362.CREATED);
        super.onSaveInstanceState(bundle);
    }

    /* JADX INFO: renamed from: Ⲩ */
    public androidx.lifecycle.AbstractC0360 mo120() {
        return this.f10887;
    }

    @Override // p116.C2481.InterfaceC2482
    /* JADX INFO: renamed from: 䊌 */
    public boolean mo8341(android.view.KeyEvent keyEvent) {
        return super.dispatchKeyEvent(keyEvent);
    }
}
