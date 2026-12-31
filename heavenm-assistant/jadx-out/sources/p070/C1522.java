package p070;

/* JADX INFO: renamed from: Ὗ.ᐂ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1522 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static boolean f8113 = true;

    @android.annotation.SuppressLint({"NewApi"})
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m6642(android.view.ViewGroup viewGroup, boolean z) {
        if (f8113) {
            try {
                viewGroup.suppressLayout(z);
            } catch (java.lang.NoSuchMethodError unused) {
                f8113 = false;
            }
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static void m6643(android.view.ViewGroup viewGroup, boolean z) {
        if (android.os.Build.VERSION.SDK_INT >= 29) {
            viewGroup.suppressLayout(z);
        } else {
            m6642(viewGroup, z);
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static p070.InterfaceC1532 m6644(android.view.ViewGroup viewGroup) {
        return new p070.C1556(viewGroup);
    }
}
