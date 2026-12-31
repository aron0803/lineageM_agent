package p017;

/* JADX INFO: renamed from: எ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0978 extends java.util.ArrayList<com.lineagem.botv3.model.C0739> {
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int m4852(java.lang.String str) {
        int size = size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0739 c0739 = get(i);
            i++;
            com.lineagem.botv3.model.C0739 c07310 = c0739;
            if (c07310.m3757() && str.equals(c07310.m3756())) {
                return c07310.m3759();
            }
        }
        return -1;
    }
}
