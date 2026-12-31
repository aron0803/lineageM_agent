package p070;

/* JADX INFO: renamed from: Ὗ.ᯤ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1531 extends p070.C1525 {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static boolean f8126 = true;

    @Override // p070.C1533
    @android.annotation.SuppressLint({"NewApi"})
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void mo6654(android.view.View view, int i, int i2, int i3, int i4) {
        if (f8126) {
            try {
                view.setLeftTopRightBottom(i, i2, i3, i4);
            } catch (java.lang.NoSuchMethodError unused) {
                f8126 = false;
            }
        }
    }
}
