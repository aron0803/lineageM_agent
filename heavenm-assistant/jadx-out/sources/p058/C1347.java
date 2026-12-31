package p058;

/* JADX INFO: renamed from: ᬉ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1347 extends p058.AbstractC1346 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p058.C1347.InterfaceC1348 f6357;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean f6358;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.graphics.Typeface f6359;

    /* JADX INFO: renamed from: ᬉ.Ⲩ$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC1348 {
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        void mo6182(android.graphics.Typeface typeface);
    }

    public C1347(p058.C1347.InterfaceC1348 interfaceC1348, android.graphics.Typeface typeface) {
        this.f6359 = typeface;
        this.f6357 = interfaceC1348;
    }

    @Override // p058.AbstractC1346
    /* JADX INFO: renamed from: ᡋ */
    public void mo2996(android.graphics.Typeface typeface, boolean z) {
        m6181(typeface);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m6180() {
        this.f6358 = true;
    }

    @Override // p058.AbstractC1346
    /* JADX INFO: renamed from: Ⲩ */
    public void mo2997(int i) {
        m6181(this.f6359);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final void m6181(android.graphics.Typeface typeface) {
        if (this.f6358) {
            return;
        }
        this.f6357.mo6182(typeface);
    }
}
