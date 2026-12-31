package p017;

/* JADX INFO: renamed from: எ.䅮, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0983 extends java.util.ArrayList<com.lineagem.botv3.model.C0749> {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean m4881(int i) {
        int size = size();
        int i2 = 0;
        while (i2 < size) {
            com.lineagem.botv3.model.C0749 c0749 = get(i2);
            i2++;
            if (c0749.m3828() == i) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean m4882(int i) {
        int size = size();
        int i2 = 0;
        while (i2 < size) {
            com.lineagem.botv3.model.C0749 c0749 = get(i2);
            i2++;
            com.lineagem.botv3.model.C0749 c07410 = c0749;
            if (c07410.m3828() == i && c07410.m3829()) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public boolean m4883(int... iArr) {
        for (int i : iArr) {
            if (!m4882(i)) {
                return false;
            }
        }
        return true;
    }
}
