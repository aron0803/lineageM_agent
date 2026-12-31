package androidx.activity.result;

/* JADX INFO: loaded from: classes.dex */
class ActivityResultRegistry$1 implements androidx.lifecycle.InterfaceC0343 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final /* synthetic */ androidx.activity.result.InterfaceC0040 f102;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final /* synthetic */ p123.AbstractC2536 f103;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final /* synthetic */ java.lang.String f104;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final /* synthetic */ androidx.activity.result.AbstractC0044 f105;

    @Override // androidx.lifecycle.InterfaceC0343
    /* JADX INFO: renamed from: 㫗 */
    public void mo126(androidx.lifecycle.InterfaceC0380 interfaceC0380, androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361) {
        if (!androidx.lifecycle.AbstractC0360.EnumC0361.ON_START.equals(enumC0361)) {
            if (androidx.lifecycle.AbstractC0360.EnumC0361.ON_STOP.equals(enumC0361)) {
                this.f105.f111.remove(this.f104);
                return;
            } else {
                if (androidx.lifecycle.AbstractC0360.EnumC0361.ON_DESTROY.equals(enumC0361)) {
                    this.f105.m141(this.f104);
                    return;
                }
                return;
            }
        }
        this.f105.f111.put(this.f104, new androidx.activity.result.AbstractC0044.C0045<>(this.f102, this.f103));
        if (this.f105.f113.containsKey(this.f104)) {
            java.lang.Object obj = this.f105.f113.get(this.f104);
            this.f105.f113.remove(this.f104);
            this.f102.mo133(obj);
        }
        androidx.activity.result.C0042 c0042 = (androidx.activity.result.C0042) this.f105.f108.getParcelable(this.f104);
        if (c0042 != null) {
            this.f105.f108.remove(this.f104);
            this.f102.mo133(this.f103.mo1307(c0042.m136(), c0042.m137()));
        }
    }
}
