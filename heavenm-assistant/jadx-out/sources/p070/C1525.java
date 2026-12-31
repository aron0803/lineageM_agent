package p070;

/* JADX INFO: renamed from: Ὗ.ᚑ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1525 extends p070.C1572 {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static boolean f8115 = true;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static boolean f8116 = true;

    @Override // p070.C1533
    @android.annotation.SuppressLint({"NewApi"})
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void mo6646(android.view.View view, android.graphics.Matrix matrix) {
        if (f8116) {
            try {
                view.transformMatrixToLocal(matrix);
            } catch (java.lang.NoSuchMethodError unused) {
                f8116 = false;
            }
        }
    }

    @Override // p070.C1533
    @android.annotation.SuppressLint({"NewApi"})
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void mo6647(android.view.View view, android.graphics.Matrix matrix) {
        if (f8115) {
            try {
                view.transformMatrixToGlobal(matrix);
            } catch (java.lang.NoSuchMethodError unused) {
                f8115 = false;
            }
        }
    }
}
