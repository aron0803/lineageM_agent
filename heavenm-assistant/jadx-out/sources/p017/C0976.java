package p017;

/* JADX INFO: renamed from: எ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0976 extends java.util.ArrayList<com.lineagem.botv3.model.C0732> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean f4537 = false;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public void m4835(boolean z) {
        this.f4537 = z;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean m4836() {
        return this.f4537;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public long m4837(java.lang.String str, boolean z) {
        int size = size();
        long jM3712 = 0;
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0732 c0732 = get(i);
            i++;
            com.lineagem.botv3.model.C0732 c0733 = c0732;
            if (z || !c0733.m3717()) {
                if (str.equals(c0733.m3714())) {
                    jM3712 += c0733.m3712();
                }
            }
        }
        return jM3712;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean m4838(java.lang.String... strArr) {
        return m4849(false, strArr);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public com.lineagem.botv3.model.C0732 m4839(java.lang.String... strArr) {
        return m4842(false, strArr);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public long m4840() {
        int size = size();
        long jM3712 = 0;
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0732 c0732 = get(i);
            i++;
            com.lineagem.botv3.model.C0732 c0733 = c0732;
            if (c0733.m3718() == p062.C1444.f6736.m6383()) {
                jM3712 += c0733.m3712();
            }
        }
        return jM3712;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public long m4841(int i, boolean z) {
        int size = size();
        long jM3712 = 0;
        int i2 = 0;
        while (i2 < size) {
            com.lineagem.botv3.model.C0732 c0732 = get(i2);
            i2++;
            com.lineagem.botv3.model.C0732 c0733 = c0732;
            if (z || !c0733.m3717()) {
                if (i == c0733.m3718()) {
                    jM3712 += c0733.m3712();
                }
            }
        }
        return jM3712;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public com.lineagem.botv3.model.C0732 m4842(boolean z, java.lang.String... strArr) {
        for (java.lang.String str : strArr) {
            com.lineagem.botv3.model.C0732 c0732M4850 = m4850(str, z);
            if (c0732M4850 != null) {
                return c0732M4850;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public long m4843(java.lang.String str) {
        return m4837(str, false);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public long m4844(p062.C1444.C1445 c1445, boolean z) {
        return m4841(c1445.m6383(), z);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public com.lineagem.botv3.model.C0732 m4845(java.lang.String str) {
        return m4850(str, true);
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean m4846(boolean z, boolean z2, java.lang.String... strArr) {
        int size = size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0732 c0732 = get(i);
            i++;
            com.lineagem.botv3.model.C0732 c0733 = c0732;
            if (z || !c0733.m3717()) {
                if (z2 || java.lang.System.currentTimeMillis() >= ((long) c0733.m3715()) * 1000) {
                    if (p099.C2069.m7451(strArr, c0733.m3714())) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public void m4847(java.lang.String str, long j) {
        if (j == 0) {
            return;
        }
        int size = size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0732 c0732 = get(i);
            i++;
            com.lineagem.botv3.model.C0732 c0733 = c0732;
            if (str.equals(c0733.m3714())) {
                if (j <= c0733.m3712()) {
                    com.lineagem.botv3.plugin.C0755.m3883(c0733.m3722(), j);
                    return;
                } else {
                    com.lineagem.botv3.plugin.C0755.m3883(c0733.m3722(), c0733.m3712());
                    j -= c0733.m3712();
                }
            }
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public long m4848(p062.C1444.C1445 c1445) {
        return m4844(c1445, false);
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public boolean m4849(boolean z, java.lang.String... strArr) {
        int size = size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0732 c0732 = get(i);
            i++;
            com.lineagem.botv3.model.C0732 c0733 = c0732;
            if (z || !c0733.m3717()) {
                if (p099.C2069.m7451(strArr, c0733.m3714())) {
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public com.lineagem.botv3.model.C0732 m4850(java.lang.String str, boolean z) {
        int size = size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0732 c0732 = get(i);
            i++;
            com.lineagem.botv3.model.C0732 c0733 = c0732;
            if (z || !c0733.m3717()) {
                if (str.trim().equals(c0733.m3714().trim())) {
                    return c0733;
                }
            }
        }
        return null;
    }
}
