package p076;

/* JADX INFO: renamed from: ⰼ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1680 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public volatile android.content.Context f8432;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.util.Set<p076.InterfaceC1679> f8433 = new java.util.concurrent.CopyOnWriteArraySet();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m6897() {
        this.f8432 = null;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m6898(android.content.Context context) {
        this.f8432 = context;
        java.util.Iterator<p076.InterfaceC1679> it = this.f8433.iterator();
        while (it.hasNext()) {
            it.next().mo128(context);
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m6899(p076.InterfaceC1679 interfaceC1679) {
        if (this.f8432 != null) {
            interfaceC1679.mo128(this.f8432);
        }
        this.f8433.add(interfaceC1679);
    }
}
