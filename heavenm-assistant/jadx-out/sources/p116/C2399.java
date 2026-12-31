package p116;

/* JADX INFO: renamed from: 㳪.ᐂ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2399 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.util.concurrent.CopyOnWriteArrayList<p116.InterfaceC2471> f10965 = new java.util.concurrent.CopyOnWriteArrayList<>();

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.util.Map<p116.InterfaceC2471, java.lang.Object> f10966 = new java.util.HashMap();

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.Runnable f10967;

    public C2399(java.lang.Runnable runnable) {
        this.f10967 = runnable;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean m8618(android.view.MenuItem menuItem) {
        java.util.Iterator<p116.InterfaceC2471> it = this.f10965.iterator();
        while (it.hasNext()) {
            if (it.next().m8935(menuItem)) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m8619(android.view.Menu menu, android.view.MenuInflater menuInflater) {
        java.util.Iterator<p116.InterfaceC2471> it = this.f10965.iterator();
        while (it.hasNext()) {
            it.next().m8934(menu, menuInflater);
        }
    }
}
