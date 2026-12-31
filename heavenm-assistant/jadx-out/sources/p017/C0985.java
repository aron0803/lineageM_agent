package p017;

/* JADX INFO: renamed from: எ.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0985 extends java.util.ArrayList<com.lineagem.botv3.model.C0748> {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int m4885(int i, int i2, int i3) {
        int size = size();
        int i4 = 0;
        int i5 = 0;
        while (i5 < size) {
            com.lineagem.botv3.model.C0748 c0748 = get(i5);
            i5++;
            com.lineagem.botv3.model.C0748 c0749 = c0748;
            if (!c0749.m3823() && c0749.m3818() == i && p086.C1746.m7120(i2, i3, c0749.m3820(), c0749.m3814()) <= 40) {
                i4++;
            }
        }
        return i4;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean m4886(long j) {
        int size = size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0748 c0748 = get(i);
            i++;
            if (c0748.m3822() == j) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public com.lineagem.botv3.model.C0748 m4887() {
        int size = size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0748 c0748 = get(i);
            i++;
            com.lineagem.botv3.model.C0748 c0749 = c0748;
            if (c0749.m3821()) {
                return c0749;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean m4888() {
        int size = size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0748 c0748 = get(i);
            i++;
            com.lineagem.botv3.model.C0748 c0749 = c0748;
            if (c0749.m3823() && c0749.m3821()) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean m4889(int i, int i2, int i3) {
        com.lineagem.botv3.model.C0748 c0748M4887 = m4887();
        return c0748M4887 != null && c0748M4887.m3818() == i && p086.C1746.m7120(i2, i3, c0748M4887.m3820(), c0748M4887.m3814()) <= 40;
    }
}
