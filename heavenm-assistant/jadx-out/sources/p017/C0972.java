package p017;

/* JADX INFO: renamed from: எ.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0972 extends java.util.ArrayList<com.lineagem.botv3.model.C0731> {
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public com.lineagem.botv3.model.C0731 m4804(int i, int i2) {
        int size = size();
        int i3 = 0;
        while (i3 < size) {
            com.lineagem.botv3.model.C0731 c0731 = get(i3);
            i3++;
            com.lineagem.botv3.model.C0731 c0732 = c0731;
            if (c0732.m3706() == i && c0732.m3707() == i2) {
                return c0732;
            }
        }
        return null;
    }
}
