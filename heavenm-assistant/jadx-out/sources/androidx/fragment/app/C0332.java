package androidx.fragment.app;

/* JADX INFO: renamed from: androidx.fragment.app.䇄, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0332 implements androidx.savedstate.InterfaceC0511, androidx.lifecycle.InterfaceC0350 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final androidx.fragment.app.Fragment f1401;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final androidx.lifecycle.C0364 f1402;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public androidx.lifecycle.C0375 f1403 = null;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public androidx.savedstate.C0510 f1404 = null;

    public C0332(androidx.fragment.app.Fragment fragment, androidx.lifecycle.C0364 c0364) {
        this.f1401 = fragment;
        this.f1402 = c0364;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m1496(android.os.Bundle bundle) {
        this.f1404.m2480(bundle);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public void m1497(androidx.lifecycle.AbstractC0360.EnumC0362 enumC0362) {
        this.f1403.m1587(enumC0362);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m1498(androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361) {
        this.f1403.m1585(enumC0361);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean m1499() {
        return this.f1403 != null;
    }

    @Override // androidx.lifecycle.InterfaceC0380
    /* JADX INFO: renamed from: Ⲩ */
    public androidx.lifecycle.AbstractC0360 mo120() {
        m1501();
        return this.f1403;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m1500(android.os.Bundle bundle) {
        this.f1404.m2479(bundle);
    }

    @Override // androidx.savedstate.InterfaceC0511
    /* JADX INFO: renamed from: 㷘 */
    public androidx.savedstate.SavedStateRegistry mo123() {
        m1501();
        return this.f1404.m2478();
    }

    @Override // androidx.lifecycle.InterfaceC0350
    /* JADX INFO: renamed from: 䅮 */
    public androidx.lifecycle.C0364 mo125() {
        m1501();
        return this.f1402;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m1501() {
        if (this.f1403 == null) {
            this.f1403 = new androidx.lifecycle.C0375(this);
            this.f1404 = androidx.savedstate.C0510.m2477(this);
        }
    }
}
