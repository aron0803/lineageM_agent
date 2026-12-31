package p017;

/* JADX INFO: renamed from: எ.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0981 extends java.util.ArrayList<com.lineagem.botv3.model.C0744> {
    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public boolean m4857() {
        int size = size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0744 c0744 = get(i);
            i++;
            if (c0744.m3786()) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public boolean m4858(boolean z) {
        if (z) {
            int size = size();
            int i = 0;
            while (i < size) {
                com.lineagem.botv3.model.C0744 c0744 = get(i);
                i++;
                com.lineagem.botv3.model.C0744 c0745 = c0744;
                if (c0745.m3799() && !c0745.m3784() && !c0745.m3793() && c0745.m3798()) {
                    return true;
                }
            }
        } else {
            int size2 = size();
            int i2 = 0;
            while (i2 < size2) {
                com.lineagem.botv3.model.C0744 c0746 = get(i2);
                i2++;
                com.lineagem.botv3.model.C0744 c0747 = c0746;
                if (c0747.m3799() && !c0747.m3784() && !c0747.m3793()) {
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public boolean m4859(int i, java.lang.String str) {
        int size = size();
        int i2 = 0;
        while (i2 < size) {
            com.lineagem.botv3.model.C0744 c0744 = get(i2);
            i2++;
            com.lineagem.botv3.model.C0744 c0745 = c0744;
            if (c0745.m3795() == i && str.equals(c0745.m3797())) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public java.util.List<com.lineagem.botv3.model.C0744> m4860(java.lang.String str) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        int size = size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0744 c0744 = get(i);
            i++;
            com.lineagem.botv3.model.C0744 c0745 = c0744;
            if (str.equals(c0745.m3797())) {
                arrayList.add(c0745);
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public com.lineagem.botv3.model.C0744 m4861(int i, int i2, int i3) {
        int size = size();
        int i4 = 0;
        while (i4 < size) {
            com.lineagem.botv3.model.C0744 c0744 = get(i4);
            i4++;
            com.lineagem.botv3.model.C0744 c0745 = c0744;
            if (c0745.m3795() == i && c0745.m3783() == i2 && c0745.m3787() == i3) {
                return c0745;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public com.lineagem.botv3.model.C0744 m4862(int i, int i2, int i3) {
        int size = size();
        int i4 = 0;
        while (i4 < size) {
            com.lineagem.botv3.model.C0744 c0744 = get(i4);
            i4++;
            com.lineagem.botv3.model.C0744 c0745 = c0744;
            if (i == c0745.m3790() && c0745.m3783() == i2 && c0745.m3787() == i3) {
                return c0745;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.util.List<com.lineagem.botv3.model.C0744> m4863() {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        int size = size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0744 c0744 = get(i);
            i++;
            com.lineagem.botv3.model.C0744 c0745 = c0744;
            if (c0745.m3786()) {
                arrayList.add(c0745);
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public boolean m4864(java.lang.String... strArr) {
        int size = size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0744 c0744 = get(i);
            i++;
            if (p099.C2069.m7451(strArr, c0744.m3797())) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public com.lineagem.botv3.model.C0744 m4865(java.lang.String... strArr) {
        for (java.lang.String str : strArr) {
            com.lineagem.botv3.model.C0744 c0744M4873 = m4873(str);
            if (c0744M4873 != null) {
                return c0744M4873;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public com.lineagem.botv3.model.C0744 m4866(long j, p017.C0977 c0977, p017.C0985 c0985) {
        int size = size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0744 c0744 = get(i);
            i++;
            com.lineagem.botv3.model.C0744 c0745 = c0744;
            if (c0745.m3794() && c0745.m3792() == j && !c0977.m4851(c0745) && !c0985.m4886(c0745.m3802())) {
                return c0745;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public boolean m4867(int i, int i2, int i3) {
        int size = size();
        int i4 = 0;
        while (i4 < size) {
            com.lineagem.botv3.model.C0744 c0744 = get(i4);
            i4++;
            com.lineagem.botv3.model.C0744 c0745 = c0744;
            if (c0745.m3795() == i && c0745.m3783() == i2 && c0745.m3787() == i3) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public com.lineagem.botv3.model.C0744 m4868(p017.C0977 c0977, p017.C0985 c0985) {
        int size = size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0744 c0744 = get(i);
            i++;
            com.lineagem.botv3.model.C0744 c0745 = c0744;
            if (c0745.m3794() && c0745.m3798() && !c0977.m4851(c0745) && !c0985.m4886(c0745.m3802())) {
                return c0745;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public boolean m4869(int... iArr) {
        int size = size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0744 c0744 = get(i);
            i++;
            com.lineagem.botv3.model.C0744 c0745 = c0744;
            if (c0745.m3799() && !c0745.m3784() && !c0745.m3793() && !p099.C2069.m7453(iArr, c0745.m3790())) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public boolean m4870(java.lang.String... strArr) {
        int size = size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0744 c0744 = get(i);
            i++;
            com.lineagem.botv3.model.C0744 c0745 = c0744;
            if (c0745.m3799() && !c0745.m3784() && !c0745.m3793() && !p099.C2069.m7451(strArr, c0745.m3797())) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int m4871(int i, int i2) {
        int size = size();
        int i3 = 0;
        int i4 = 0;
        while (i4 < size) {
            com.lineagem.botv3.model.C0744 c0744 = get(i4);
            i4++;
            com.lineagem.botv3.model.C0744 c0745 = c0744;
            if (c0745.m3799() && !c0745.m3784() && !c0745.m3793() && p086.C1746.m7120(i, i2, c0745.m3783(), c0745.m3787()) <= 2) {
                i3++;
            }
        }
        return i3;
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public boolean m4872() {
        int size = size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0744 c0744 = get(i);
            i++;
            if (c0744.m3801()) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public com.lineagem.botv3.model.C0744 m4873(java.lang.String str) {
        return m4875(str, false);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int m4874() {
        int size = size();
        int i = 0;
        int i2 = 0;
        while (i2 < size) {
            com.lineagem.botv3.model.C0744 c0744 = get(i2);
            i2++;
            com.lineagem.botv3.model.C0744 c0745 = c0744;
            if (c0745.m3799() && !c0745.m3784() && !c0745.m3793() && c0745.m3798()) {
                i++;
            }
        }
        return i;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public com.lineagem.botv3.model.C0744 m4875(java.lang.String str, boolean z) {
        int i = 0;
        if (!z) {
            int size = size();
            while (i < size) {
                com.lineagem.botv3.model.C0744 c0744 = get(i);
                i++;
                com.lineagem.botv3.model.C0744 c0745 = c0744;
                if (str.equals(c0745.m3797())) {
                    return c0745;
                }
            }
            return null;
        }
        int size2 = size();
        while (i < size2) {
            com.lineagem.botv3.model.C0744 c0746 = get(i);
            i++;
            com.lineagem.botv3.model.C0744 c0747 = c0746;
            if (c0747.m3784() && str.equals(c0747.m3797())) {
                return c0747;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public boolean m4876() {
        return m4858(false);
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public com.lineagem.botv3.model.C0744 m4877(long j) {
        if (j == 0) {
            return null;
        }
        int size = size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0744 c0744 = get(i);
            i++;
            com.lineagem.botv3.model.C0744 c0745 = c0744;
            if (j == c0745.m3802()) {
                return c0745;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public com.lineagem.botv3.model.C0744 m4878(int i) {
        int size = size();
        int i2 = 0;
        while (i2 < size) {
            com.lineagem.botv3.model.C0744 c0744 = get(i2);
            i2++;
            com.lineagem.botv3.model.C0744 c0745 = c0744;
            if (i == c0745.m3790()) {
                return c0745;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int m4879(p017.C0977 c0977, p017.C0985 c0985) {
        int size = size();
        int i = 0;
        int i2 = 0;
        while (i2 < size) {
            com.lineagem.botv3.model.C0744 c0744 = get(i2);
            i2++;
            com.lineagem.botv3.model.C0744 c0745 = c0744;
            if (c0745.m3794() && c0745.m3798() && !c0977.m4851(c0745) && !c0985.m4886(c0745.m3802())) {
                i++;
            }
        }
        return i;
    }
}
