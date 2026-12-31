package p028;

/* JADX INFO: renamed from: ጿ.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1091 {

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static p028.C1091 f4801;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p028.C1091.C1093 f4803;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p028.C1091.C1093 f4805;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.Object f4804 = new java.lang.Object();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.os.Handler f4802 = new android.os.Handler(android.os.Looper.getMainLooper(), new p028.C1091.C1094());

    /* JADX INFO: renamed from: ጿ.䊌$ᡋ, reason: contains not printable characters */
    public interface InterfaceC1092 {
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        void m5217(int i);
    }

    /* JADX INFO: renamed from: ጿ.䊌$ⰼ, reason: contains not printable characters */
    public static class C1093 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f4806;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean f4807;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.lang.ref.WeakReference<p028.C1091.InterfaceC1092> f4808;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean m5218(p028.C1091.InterfaceC1092 interfaceC1092) {
            return interfaceC1092 != null && this.f4808.get() == interfaceC1092;
        }
    }

    /* JADX INFO: renamed from: ጿ.䊌$Ⲩ, reason: contains not printable characters */
    public class C1094 implements android.os.Handler.Callback {
        public C1094() {
        }

        @Override // android.os.Handler.Callback
        public boolean handleMessage(android.os.Message message) {
            if (message.what != 0) {
                return false;
            }
            p028.C1091.this.m5211((p028.C1091.C1093) message.obj);
            return true;
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p028.C1091 m5210() {
        if (f4801 == null) {
            f4801 = new p028.C1091();
        }
        return f4801;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m5211(p028.C1091.C1093 c1093) {
        synchronized (this.f4804) {
            try {
                if (this.f4803 == c1093 || this.f4805 == c1093) {
                    m5213(c1093, 2);
                }
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m5212(p028.C1091.InterfaceC1092 interfaceC1092) {
        synchronized (this.f4804) {
            try {
                if (m5215(interfaceC1092)) {
                    p028.C1091.C1093 c1093 = this.f4803;
                    if (c1093.f4807) {
                        c1093.f4807 = false;
                        m5214(c1093);
                    }
                }
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final boolean m5213(p028.C1091.C1093 c1093, int i) {
        p028.C1091.InterfaceC1092 interfaceC1092 = c1093.f4808.get();
        if (interfaceC1092 == null) {
            return false;
        }
        this.f4802.removeCallbacksAndMessages(c1093);
        interfaceC1092.m5217(i);
        return true;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final void m5214(p028.C1091.C1093 c1093) {
        int i = c1093.f4806;
        if (i == -2) {
            return;
        }
        if (i <= 0) {
            i = i == -1 ? 1500 : 2750;
        }
        this.f4802.removeCallbacksAndMessages(c1093);
        android.os.Handler handler = this.f4802;
        handler.sendMessageDelayed(android.os.Message.obtain(handler, 0, c1093), i);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final boolean m5215(p028.C1091.InterfaceC1092 interfaceC1092) {
        p028.C1091.C1093 c1093 = this.f4803;
        return c1093 != null && c1093.m5218(interfaceC1092);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m5216(p028.C1091.InterfaceC1092 interfaceC1092) {
        synchronized (this.f4804) {
            try {
                if (m5215(interfaceC1092)) {
                    p028.C1091.C1093 c1093 = this.f4803;
                    if (!c1093.f4807) {
                        c1093.f4807 = true;
                        this.f4802.removeCallbacksAndMessages(c1093);
                    }
                }
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }
}
