package p017;

/* JADX INFO: renamed from: எ.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0979 extends java.util.ArrayList<com.lineagem.botv3.model.C0733> {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean m4853(int i) {
        int size = size();
        int i2 = 0;
        while (i2 < size) {
            com.lineagem.botv3.model.C0733 c0733 = get(i2);
            i2++;
            com.lineagem.botv3.model.C0733 c0734 = c0733;
            if (c0734.m3724() == i) {
                return c0734.m3723();
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public boolean m4854(int i) {
        int size = size();
        int i2 = 0;
        while (i2 < size) {
            com.lineagem.botv3.model.C0733 c0733 = get(i2);
            i2++;
            if (c0733.m3724() == i) {
                return true;
            }
        }
        return false;
    }
}
