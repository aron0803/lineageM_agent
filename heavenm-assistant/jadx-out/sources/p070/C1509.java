package p070;

/* JADX INFO: renamed from: Ὗ.ϖ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1509 implements p070.InterfaceC1577 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.view.ViewOverlay f8083;

    public C1509(android.view.View view) {
        this.f8083 = view.getOverlay();
    }

    @Override // p070.InterfaceC1577
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void mo6585(android.graphics.drawable.Drawable drawable) {
        this.f8083.add(drawable);
    }

    @Override // p070.InterfaceC1577
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void mo6586(android.graphics.drawable.Drawable drawable) {
        this.f8083.remove(drawable);
    }
}
