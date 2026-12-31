package p017;

/* JADX INFO: renamed from: எ.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0980 extends java.util.ArrayList<com.lineagem.botv3.model.C0735> {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean m4855(int i) {
        int size = size();
        int i2 = 0;
        while (i2 < size) {
            com.lineagem.botv3.model.C0735 c0735 = get(i2);
            i2++;
            if (i == c0735.m3730()) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public com.lineagem.botv3.model.C0735 m4856(java.lang.String str) {
        int size = size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0735 c0735 = get(i);
            i++;
            com.lineagem.botv3.model.C0735 c0736 = c0735;
            if (str.equals(c0736.m3729()) && c0736.m3730() != 95152) {
                return c0736;
            }
        }
        return null;
    }
}
