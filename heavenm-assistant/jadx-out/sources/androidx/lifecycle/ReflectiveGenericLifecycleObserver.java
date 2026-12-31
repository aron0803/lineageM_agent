package androidx.lifecycle;

/* JADX INFO: loaded from: classes.dex */
@java.lang.Deprecated
class ReflectiveGenericLifecycleObserver implements androidx.lifecycle.InterfaceC0343 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final androidx.lifecycle.C0365.C0367 f1437;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.Object f1438;

    public ReflectiveGenericLifecycleObserver(java.lang.Object obj) {
        this.f1438 = obj;
        this.f1437 = androidx.lifecycle.C0365.f1467.m1564(obj.getClass());
    }

    @Override // androidx.lifecycle.InterfaceC0343
    /* JADX INFO: renamed from: 㫗 */
    public void mo126(androidx.lifecycle.InterfaceC0380 interfaceC0380, androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361) {
        this.f1437.m1570(interfaceC0380, enumC0361, this.f1438);
    }
}
