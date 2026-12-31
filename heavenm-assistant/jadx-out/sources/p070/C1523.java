package p070;

/* JADX INFO: renamed from: Ὗ.ᓕ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1523 extends p070.C1531 {

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static boolean f8114 = true;

    @Override // p070.C1533
    @android.annotation.SuppressLint({"NewApi"})
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void mo6645(android.view.View view, int i) {
        if (android.os.Build.VERSION.SDK_INT == 28) {
            super.mo6645(view, i);
        } else if (f8114) {
            try {
                view.setTransitionVisibility(i);
            } catch (java.lang.NoSuchMethodError unused) {
                f8114 = false;
            }
        }
    }
}
