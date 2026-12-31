package p017;

/* JADX INFO: renamed from: எ.ᠰ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0974 extends java.util.ArrayList<com.lineagem.botv3.model.C0747> {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean m4810(java.lang.String str) {
        int size = size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0747 c0747 = get(i);
            i++;
            com.lineagem.botv3.model.C0747 c0748 = c0747;
            if (c0748.m3809() && str.equals(c0748.m3811())) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.lang.String m4811(java.lang.String str) {
        int size = size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0747 c0747 = get(i);
            i++;
            com.lineagem.botv3.model.C0747 c0748 = c0747;
            if (c0748.m3809() && str.equals(c0748.m3811())) {
                return c0748.m3808();
            }
        }
        return null;
    }
}
