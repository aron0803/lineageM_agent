package androidx.lifecycle;

/* JADX INFO: loaded from: classes.dex */
class CompositeGeneratedAdaptersObserver implements androidx.lifecycle.InterfaceC0343 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final androidx.lifecycle.InterfaceC0383[] f1413;

    public CompositeGeneratedAdaptersObserver(androidx.lifecycle.InterfaceC0383[] interfaceC0383Arr) {
        this.f1413 = interfaceC0383Arr;
    }

    @Override // androidx.lifecycle.InterfaceC0343
    /* JADX INFO: renamed from: 㫗 */
    public void mo126(androidx.lifecycle.InterfaceC0380 interfaceC0380, androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361) {
        androidx.lifecycle.C0353 c0353 = new androidx.lifecycle.C0353();
        for (androidx.lifecycle.InterfaceC0383 interfaceC0383 : this.f1413) {
            interfaceC0383.m1606(interfaceC0380, enumC0361, false, c0353);
        }
        for (androidx.lifecycle.InterfaceC0383 interfaceC0384 : this.f1413) {
            interfaceC0384.m1606(interfaceC0380, enumC0361, true, c0353);
        }
    }
}
