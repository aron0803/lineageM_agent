package p114;

/* JADX INFO: renamed from: 㭈.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2380 extends p114.AbstractC2369 implements androidx.appcompat.view.menu.C0090.InterfaceC0092 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean f10953;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean f10954;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p114.AbstractC2369.InterfaceC2370 f10955;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.view.View> f10956;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.content.Context f10957;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0090 f10958;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public androidx.appcompat.widget.ActionBarContextView f10959;

    public C2380(android.content.Context context, androidx.appcompat.widget.ActionBarContextView actionBarContextView, p114.AbstractC2369.InterfaceC2370 interfaceC2370, boolean z) {
        this.f10957 = context;
        this.f10959 = actionBarContextView;
        this.f10955 = interfaceC2370;
        androidx.appcompat.view.menu.C0090 c0090M364 = new androidx.appcompat.view.menu.C0090(actionBarContextView.getContext()).m364(1);
        this.f10958 = c0090M364;
        c0090M364.mo343(this);
        this.f10954 = z;
    }

    @Override // p114.AbstractC2369
    /* JADX INFO: renamed from: ฝ */
    public void mo8453(java.lang.CharSequence charSequence) {
        this.f10959.setTitle(charSequence);
    }

    @Override // p114.AbstractC2369
    /* JADX INFO: renamed from: ᔫ */
    public void mo8454(java.lang.CharSequence charSequence) {
        this.f10959.setSubtitle(charSequence);
    }

    @Override // p114.AbstractC2369
    /* JADX INFO: renamed from: ᜩ */
    public java.lang.CharSequence mo8455() {
        return this.f10959.getTitle();
    }

    @Override // p114.AbstractC2369
    /* JADX INFO: renamed from: ᠰ */
    public void mo8456(int i) {
        mo8454(this.f10957.getString(i));
    }

    @Override // androidx.appcompat.view.menu.C0090.InterfaceC0092
    /* JADX INFO: renamed from: ᡋ */
    public void mo391(androidx.appcompat.view.menu.C0090 c0090) {
        mo8462();
        this.f10959.m400();
    }

    @Override // p114.AbstractC2369
    /* JADX INFO: renamed from: ⰼ */
    public void mo8457() {
        if (this.f10953) {
            return;
        }
        this.f10953 = true;
        this.f10955.mo8417(this);
    }

    @Override // p114.AbstractC2369
    /* JADX INFO: renamed from: ⱍ */
    public android.view.MenuInflater mo8458() {
        return new p114.C2375(this.f10959.getContext());
    }

    @Override // androidx.appcompat.view.menu.C0090.InterfaceC0092
    /* JADX INFO: renamed from: Ⲩ */
    public boolean mo392(androidx.appcompat.view.menu.C0090 c0090, android.view.MenuItem menuItem) {
        return this.f10955.mo8420(this, menuItem);
    }

    @Override // p114.AbstractC2369
    /* JADX INFO: renamed from: わ */
    public void mo8459(boolean z) {
        super.mo8459(z);
        this.f10959.setTitleOptional(z);
    }

    @Override // p114.AbstractC2369
    /* JADX INFO: renamed from: 㫗 */
    public java.lang.CharSequence mo8461() {
        return this.f10959.getSubtitle();
    }

    @Override // p114.AbstractC2369
    /* JADX INFO: renamed from: 㭈 */
    public void mo8462() {
        this.f10955.mo8419(this, this.f10958);
    }

    @Override // p114.AbstractC2369
    /* JADX INFO: renamed from: 㷘 */
    public android.view.View mo8463() {
        java.lang.ref.WeakReference<android.view.View> weakReference = this.f10956;
        if (weakReference != null) {
            return weakReference.get();
        }
        return null;
    }

    @Override // p114.AbstractC2369
    /* JADX INFO: renamed from: 㿊 */
    public boolean mo8464() {
        return this.f10959.m401();
    }

    @Override // p114.AbstractC2369
    /* JADX INFO: renamed from: 䅗 */
    public void mo8465(int i) {
        mo8453(this.f10957.getString(i));
    }

    @Override // p114.AbstractC2369
    /* JADX INFO: renamed from: 䆛 */
    public void mo8466(android.view.View view) {
        this.f10959.setCustomView(view);
        this.f10956 = view != null ? new java.lang.ref.WeakReference<>(view) : null;
    }

    @Override // p114.AbstractC2369
    /* JADX INFO: renamed from: 䊌 */
    public android.view.Menu mo8467() {
        return this.f10958;
    }
}
