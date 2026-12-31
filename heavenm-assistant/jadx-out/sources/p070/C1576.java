package p070;

/* JADX INFO: renamed from: Ὗ.䆺, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1576 implements p070.InterfaceC1514 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.view.WindowId f8228;

    public C1576(android.view.View view) {
        this.f8228 = view.getWindowId();
    }

    public boolean equals(java.lang.Object obj) {
        return (obj instanceof p070.C1576) && ((p070.C1576) obj).f8228.equals(this.f8228);
    }

    public int hashCode() {
        return this.f8228.hashCode();
    }
}
