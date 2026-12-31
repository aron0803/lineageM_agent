package p070;

/* JADX INFO: renamed from: Ὗ.㬸, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1556 implements p070.InterfaceC1532 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.view.ViewGroupOverlay f8173;

    public C1556(android.view.ViewGroup viewGroup) {
        this.f8173 = viewGroup.getOverlay();
    }

    @Override // p070.InterfaceC1577
    /* JADX INFO: renamed from: ᡋ */
    public void mo6585(android.graphics.drawable.Drawable drawable) {
        this.f8173.add(drawable);
    }

    @Override // p070.InterfaceC1532
    /* JADX INFO: renamed from: ⰼ */
    public void mo6655(android.view.View view) {
        this.f8173.remove(view);
    }

    @Override // p070.InterfaceC1532
    /* JADX INFO: renamed from: Ⲩ */
    public void mo6656(android.view.View view) {
        this.f8173.add(view);
    }

    @Override // p070.InterfaceC1577
    /* JADX INFO: renamed from: 㷘 */
    public void mo6586(android.graphics.drawable.Drawable drawable) {
        this.f8173.remove(drawable);
    }
}
