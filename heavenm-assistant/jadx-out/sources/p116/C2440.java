package p116;

/* JADX INFO: renamed from: 㳪.ᯤ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2440 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.view.ViewParent f10992;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.view.View f10993;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.view.ViewParent f10994;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean f10995;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int[] f10996;

    public C2440(android.view.View view) {
        this.f10993 = view;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final android.view.ViewParent m8866(int i) {
        if (i == 0) {
            return this.f10994;
        }
        if (i != 1) {
            return null;
        }
        return this.f10992;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public boolean m8867(int i, int i2) {
        if (m8877(i2)) {
            return true;
        }
        if (!m8879()) {
            return false;
        }
        android.view.View view = this.f10993;
        for (android.view.ViewParent parent = this.f10993.getParent(); parent != null; parent = parent.getParent()) {
            if (p116.C2443.m8889(parent, view, this.f10993, i, i2)) {
                m8871(i2, parent);
                p116.C2443.m8893(parent, view, this.f10993, i, i2);
                return true;
            }
            if (parent instanceof android.view.View) {
                view = (android.view.View) parent;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public void m8868(int i) {
        android.view.ViewParent viewParentM8866 = m8866(i);
        if (viewParentM8866 != null) {
            p116.C2443.m8891(viewParentM8866, this.f10993, i);
            m8871(i, null);
        }
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean m8869(int i) {
        return m8867(i, 0);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final int[] m8870() {
        if (this.f10996 == null) {
            this.f10996 = new int[2];
        }
        return this.f10996;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public final void m8871(int i, android.view.ViewParent viewParent) {
        if (i == 0) {
            this.f10994 = viewParent;
        } else {
            if (i != 1) {
                return;
            }
            this.f10992 = viewParent;
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean m8872(float f, float f2) {
        android.view.ViewParent viewParentM8866;
        if (!m8879() || (viewParentM8866 = m8866(0)) == null) {
            return false;
        }
        return p116.C2443.m8887(viewParentM8866, this.f10993, f, f2);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean m8873(int i, int i2, int[] iArr, int[] iArr2) {
        return m8878(i, i2, iArr, iArr2, 0);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean m8874(int i, int i2, int i3, int i4, int[] iArr) {
        return m8876(i, i2, i3, i4, iArr, 0, null);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public boolean m8875(float f, float f2, boolean z) {
        android.view.ViewParent viewParentM8866;
        if (!m8879() || (viewParentM8866 = m8866(0)) == null) {
            return false;
        }
        return p116.C2443.m8890(viewParentM8866, this.f10993, f, f2, z);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final boolean m8876(int i, int i2, int i3, int i4, int[] iArr, int i5, int[] iArr2) {
        android.view.ViewParent viewParentM8866;
        int i6;
        int i7;
        int[] iArr3;
        if (!m8879() || (viewParentM8866 = m8866(i5)) == null) {
            return false;
        }
        if (i == 0 && i2 == 0 && i3 == 0 && i4 == 0) {
            if (iArr != null) {
                iArr[0] = 0;
                iArr[1] = 0;
            }
            return false;
        }
        if (iArr != null) {
            this.f10993.getLocationInWindow(iArr);
            i6 = iArr[0];
            i7 = iArr[1];
        } else {
            i6 = 0;
            i7 = 0;
        }
        if (iArr2 == null) {
            int[] iArrM8870 = m8870();
            iArrM8870[0] = 0;
            iArrM8870[1] = 0;
            iArr3 = iArrM8870;
        } else {
            iArr3 = iArr2;
        }
        p116.C2443.m8892(viewParentM8866, this.f10993, i, i2, i3, i4, i5, iArr3);
        if (iArr != null) {
            this.f10993.getLocationInWindow(iArr);
            iArr[0] = iArr[0] - i6;
            iArr[1] = iArr[1] - i7;
        }
        return true;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public boolean m8877(int i) {
        return m8866(i) != null;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean m8878(int i, int i2, int[] iArr, int[] iArr2, int i3) {
        android.view.ViewParent viewParentM8866;
        int i4;
        int i5;
        if (!m8879() || (viewParentM8866 = m8866(i3)) == null) {
            return false;
        }
        if (i == 0 && i2 == 0) {
            if (iArr2 != null) {
                iArr2[0] = 0;
                iArr2[1] = 0;
            }
            return false;
        }
        if (iArr2 != null) {
            this.f10993.getLocationInWindow(iArr2);
            i4 = iArr2[0];
            i5 = iArr2[1];
        } else {
            i4 = 0;
            i5 = 0;
        }
        if (iArr == null) {
            iArr = m8870();
        }
        int[] iArr3 = iArr;
        iArr3[0] = 0;
        iArr3[1] = 0;
        p116.C2443.m8888(viewParentM8866, this.f10993, i, i2, iArr3, i3);
        if (iArr2 != null) {
            this.f10993.getLocationInWindow(iArr2);
            iArr2[0] = iArr2[0] - i4;
            iArr2[1] = iArr2[1] - i5;
        }
        return (iArr3[0] == 0 && iArr3[1] == 0) ? false : true;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean m8879() {
        return this.f10995;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public void m8880() {
        m8868(0);
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean m8881() {
        return m8877(0);
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public void m8882(boolean z) {
        if (this.f10995) {
            p116.C2415.m8666(this.f10993);
        }
        this.f10995 = z;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m8883(int i, int i2, int i3, int i4, int[] iArr, int i5, int[] iArr2) {
        m8876(i, i2, i3, i4, iArr, i5, iArr2);
    }
}
