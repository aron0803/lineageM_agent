package androidx.recyclerview.widget;

/* JADX INFO: renamed from: androidx.recyclerview.widget.わ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0476 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public androidx.recyclerview.widget.C0476.C0478 f1903 = new androidx.recyclerview.widget.C0476.C0478();

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final androidx.recyclerview.widget.C0476.InterfaceC0477 f1904;

    /* JADX INFO: renamed from: androidx.recyclerview.widget.わ$ᡋ, reason: contains not printable characters */
    public interface InterfaceC0477 {
        /* JADX INFO: renamed from: ᡋ */
        int mo1862();

        /* JADX INFO: renamed from: ⰼ */
        int mo1863(android.view.View view);

        /* JADX INFO: renamed from: Ⲩ */
        android.view.View mo1864(int i);

        /* JADX INFO: renamed from: 㷘 */
        int mo1865();

        /* JADX INFO: renamed from: 䊌 */
        int mo1866(android.view.View view);
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.わ$Ⲩ, reason: contains not printable characters */
    public static class C0478 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f1905;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f1906;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int f1907 = 0;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f1908;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int f1909;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public boolean m2320() {
            int i = this.f1907;
            if ((i & 7) != 0 && (i & m2321(this.f1908, this.f1905)) == 0) {
                return false;
            }
            int i2 = this.f1907;
            if ((i2 & 112) != 0 && (i2 & (m2321(this.f1908, this.f1906) << 4)) == 0) {
                return false;
            }
            int i3 = this.f1907;
            if ((i3 & 1792) != 0 && (i3 & (m2321(this.f1909, this.f1905) << 8)) == 0) {
                return false;
            }
            int i4 = this.f1907;
            return (i4 & 28672) == 0 || (i4 & (m2321(this.f1909, this.f1906) << 12)) != 0;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int m2321(int i, int i2) {
            if (i > i2) {
                return 1;
            }
            return i == i2 ? 2 : 4;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m2322(int i) {
            this.f1907 = i | this.f1907;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public void m2323() {
            this.f1907 = 0;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public void m2324(int i, int i2, int i3, int i4) {
            this.f1905 = i;
            this.f1906 = i2;
            this.f1908 = i3;
            this.f1909 = i4;
        }
    }

    public C0476(androidx.recyclerview.widget.C0476.InterfaceC0477 interfaceC0477) {
        this.f1904 = interfaceC0477;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean m2318(android.view.View view, int i) {
        this.f1903.m2324(this.f1904.mo1865(), this.f1904.mo1862(), this.f1904.mo1863(view), this.f1904.mo1866(view));
        if (i == 0) {
            return false;
        }
        this.f1903.m2323();
        this.f1903.m2322(i);
        return this.f1903.m2320();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.view.View m2319(int i, int i2, int i3, int i4) {
        int iMo1865 = this.f1904.mo1865();
        int iMo1862 = this.f1904.mo1862();
        int i5 = i2 > i ? 1 : -1;
        android.view.View view = null;
        while (i != i2) {
            android.view.View viewMo1864 = this.f1904.mo1864(i);
            this.f1903.m2324(iMo1865, iMo1862, this.f1904.mo1863(viewMo1864), this.f1904.mo1866(viewMo1864));
            if (i3 != 0) {
                this.f1903.m2323();
                this.f1903.m2322(i3);
                if (this.f1903.m2320()) {
                    return viewMo1864;
                }
            }
            if (i4 != 0) {
                this.f1903.m2323();
                this.f1903.m2322(i4);
                if (this.f1903.m2320()) {
                    view = viewMo1864;
                }
            }
            i += i5;
        }
        return view;
    }
}
