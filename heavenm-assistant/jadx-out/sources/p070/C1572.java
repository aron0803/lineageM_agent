package p070;

/* JADX INFO: renamed from: Ὗ.䀻, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1572 extends p070.C1533 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static boolean f8226 = true;

    @Override // p070.C1533
    @android.annotation.SuppressLint({"NewApi"})
    /* JADX INFO: renamed from: ᡋ */
    public float mo6657(android.view.View view) {
        if (f8226) {
            try {
                return view.getTransitionAlpha();
            } catch (java.lang.NoSuchMethodError unused) {
                f8226 = false;
            }
        }
        return view.getAlpha();
    }

    @Override // p070.C1533
    @android.annotation.SuppressLint({"NewApi"})
    /* JADX INFO: renamed from: 䊌 */
    public void mo6660(android.view.View view, float f) {
        if (f8226) {
            try {
                view.setTransitionAlpha(f);
                return;
            } catch (java.lang.NoSuchMethodError unused) {
                f8226 = false;
            }
        }
        view.setAlpha(f);
    }

    @Override // p070.C1533
    /* JADX INFO: renamed from: ⰼ */
    public void mo6658(android.view.View view) {
    }

    @Override // p070.C1533
    /* JADX INFO: renamed from: Ⲩ */
    public void mo6659(android.view.View view) {
    }
}
