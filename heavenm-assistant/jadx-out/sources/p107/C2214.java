package p107;

/* JADX INFO: renamed from: 㡅.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2214 extends p065.AbstractC1486 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.util.List<java.lang.String> f10367 = new java.util.ArrayList();

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.util.List<android.view.View> f10368 = new java.util.ArrayList();

    @Override // p065.AbstractC1486
    /* JADX INFO: renamed from: Խ */
    public java.lang.Object mo6492(android.view.ViewGroup viewGroup, int i) {
        viewGroup.addView(this.f10368.get(i));
        return this.f10368.get(i);
    }

    @Override // p065.AbstractC1486
    /* JADX INFO: renamed from: ᜩ */
    public boolean mo6495(android.view.View view, java.lang.Object obj) {
        return view == obj;
    }

    @Override // p065.AbstractC1486
    /* JADX INFO: renamed from: ⱍ */
    public java.lang.CharSequence mo6499(int i) {
        return this.f10367.get(i);
    }

    @Override // p065.AbstractC1486
    /* JADX INFO: renamed from: Ⲩ */
    public void mo6500(android.view.ViewGroup viewGroup, int i, java.lang.Object obj) {
        viewGroup.removeView(this.f10368.get(i));
    }

    @Override // p065.AbstractC1486
    /* JADX INFO: renamed from: 㷘 */
    public int mo6503() {
        return this.f10368.size();
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public void m7952(java.lang.String str, android.view.View view) {
        this.f10367.add(str);
        this.f10368.add(view);
    }
}
