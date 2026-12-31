package p070;

/* JADX INFO: renamed from: Ὗ.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1557 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.Runnable f8174;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.view.ViewGroup f8175;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p070.C1557 m6687(android.view.ViewGroup viewGroup) {
        return (p070.C1557) viewGroup.getTag(p070.C1526.f8117);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static void m6688(android.view.ViewGroup viewGroup, p070.C1557 c1557) {
        viewGroup.setTag(p070.C1526.f8117, c1557);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m6689() {
        java.lang.Runnable runnable;
        if (m6687(this.f8175) != this || (runnable = this.f8174) == null) {
            return;
        }
        runnable.run();
    }
}
