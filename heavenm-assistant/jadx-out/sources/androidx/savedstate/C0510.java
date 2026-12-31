package androidx.savedstate;

/* JADX INFO: renamed from: androidx.savedstate.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C0510 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final androidx.savedstate.SavedStateRegistry f2045 = new androidx.savedstate.SavedStateRegistry();

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final androidx.savedstate.InterfaceC0511 f2046;

    public C0510(androidx.savedstate.InterfaceC0511 interfaceC0511) {
        this.f2046 = interfaceC0511;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static androidx.savedstate.C0510 m2477(androidx.savedstate.InterfaceC0511 interfaceC0511) {
        return new androidx.savedstate.C0510(interfaceC0511);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public androidx.savedstate.SavedStateRegistry m2478() {
        return this.f2045;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m2479(android.os.Bundle bundle) {
        androidx.lifecycle.AbstractC0360 abstractC0360Mo120 = this.f2046.mo120();
        if (abstractC0360Mo120.mo1552() != androidx.lifecycle.AbstractC0360.EnumC0362.INITIALIZED) {
            throw new java.lang.IllegalStateException("Restarter must be created only during owner's initialization stage");
        }
        abstractC0360Mo120.mo1554(new androidx.savedstate.Recreator(this.f2046));
        this.f2045.m2472(abstractC0360Mo120, bundle);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m2480(android.os.Bundle bundle) {
        this.f2045.m2473(bundle);
    }
}
