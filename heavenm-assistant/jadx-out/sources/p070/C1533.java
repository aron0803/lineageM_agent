package p070;

/* JADX INFO: renamed from: Ὗ.₪, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1533 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean f8127;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.reflect.Field f8128;

    /* JADX INFO: renamed from: Խ */
    public void mo6646(android.view.View view, android.graphics.Matrix matrix) {
        throw null;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public float mo6657(android.view.View view) {
        throw null;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void mo6658(android.view.View view) {
        throw null;
    }

    /* JADX INFO: renamed from: ⱍ */
    public void mo6645(android.view.View view, int i) {
        if (!f8127) {
            try {
                java.lang.reflect.Field declaredField = android.view.View.class.getDeclaredField("mViewFlags");
                f8128 = declaredField;
                declaredField.setAccessible(true);
            } catch (java.lang.NoSuchFieldException unused) {
            }
            f8127 = true;
        }
        java.lang.reflect.Field field = f8128;
        if (field != null) {
            try {
                f8128.setInt(view, i | (field.getInt(view) & (-13)));
            } catch (java.lang.IllegalAccessException unused2) {
            }
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void mo6659(android.view.View view) {
        throw null;
    }

    /* JADX INFO: renamed from: 㫗 */
    public void mo6647(android.view.View view, android.graphics.Matrix matrix) {
        throw null;
    }

    /* JADX INFO: renamed from: 㷘 */
    public void mo6654(android.view.View view, int i, int i2, int i3, int i4) {
        throw null;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void mo6660(android.view.View view, float f) {
        throw null;
    }
}
