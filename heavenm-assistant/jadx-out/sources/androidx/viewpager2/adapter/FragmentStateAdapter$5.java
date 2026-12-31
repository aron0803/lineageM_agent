package androidx.viewpager2.adapter;

/* JADX INFO: loaded from: classes.dex */
class FragmentStateAdapter$5 implements androidx.lifecycle.InterfaceC0343 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final /* synthetic */ java.lang.Runnable f2126;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final /* synthetic */ android.os.Handler f2127;

    @Override // androidx.lifecycle.InterfaceC0343
    /* JADX INFO: renamed from: 㫗 */
    public void mo126(androidx.lifecycle.InterfaceC0380 interfaceC0380, androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361) {
        if (enumC0361 == androidx.lifecycle.AbstractC0360.EnumC0361.ON_DESTROY) {
            this.f2127.removeCallbacks(this.f2126);
            interfaceC0380.mo120().mo1553(this);
        }
    }
}
