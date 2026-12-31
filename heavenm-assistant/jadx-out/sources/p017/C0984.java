package p017;

/* JADX INFO: renamed from: எ.䆛, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0984 extends java.util.ArrayList<com.lineagem.botv3.model.C0752> {
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public boolean m4884(java.lang.String str) {
        int size = size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0752 c0752 = get(i);
            i++;
            com.lineagem.botv3.model.C0752 c0753 = c0752;
            if (c0753.m3838() && str.equals(c0753.m3843())) {
                return c0753.m3847();
            }
        }
        return false;
    }
}
