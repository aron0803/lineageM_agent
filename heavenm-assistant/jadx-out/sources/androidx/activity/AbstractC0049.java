package androidx.activity;

/* JADX INFO: renamed from: androidx.activity.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0049 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.util.concurrent.CopyOnWriteArrayList<androidx.activity.InterfaceC0051> f124 = new java.util.concurrent.CopyOnWriteArrayList<>();

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public boolean f125;

    public AbstractC0049(boolean z) {
        this.f125 = z;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public abstract void mo150();

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final boolean m151() {
        return this.f125;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final void m152(boolean z) {
        this.f125 = z;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m153(androidx.activity.InterfaceC0051 interfaceC0051) {
        this.f124.add(interfaceC0051);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final void m154() {
        java.util.Iterator<androidx.activity.InterfaceC0051> it = this.f124.iterator();
        while (it.hasNext()) {
            it.next().cancel();
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m155(androidx.activity.InterfaceC0051 interfaceC0051) {
        this.f124.remove(interfaceC0051);
    }
}
