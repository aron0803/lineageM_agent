package androidx.fragment.app;

/* JADX INFO: loaded from: classes.dex */
class FragmentManager$6 implements androidx.lifecycle.InterfaceC0343 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final /* synthetic */ androidx.lifecycle.AbstractC0360 f1048;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final /* synthetic */ androidx.fragment.app.AbstractC0254 f1049;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final /* synthetic */ java.lang.String f1050;

    @Override // androidx.lifecycle.InterfaceC0343
    /* JADX INFO: renamed from: 㫗 */
    public void mo126(androidx.lifecycle.InterfaceC0380 interfaceC0380, androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361) {
        if (enumC0361 == androidx.lifecycle.AbstractC0360.EnumC0361.ON_START && ((android.os.Bundle) this.f1049.f1159.get(this.f1050)) != null) {
            throw null;
        }
        if (enumC0361 == androidx.lifecycle.AbstractC0360.EnumC0361.ON_DESTROY) {
            this.f1048.mo1553(this);
            this.f1049.f1152.remove(this.f1050);
        }
    }
}
