package p024;

/* JADX INFO: renamed from: ᆃ.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1046 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public p024.C1049 f4688;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean f4689;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p103.C2126 f4690;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p024.C1042 f4691;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p024.C1047.C1048 f4692;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p024.C1043 f4693;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final p024.C1047 f4694;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p103.InterfaceC2153 f4695;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public p103.C2117 f4696;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p103.AbstractC2105 f4697;

    public C1046(p024.C1043 c1043, p024.C1042 c1042, p103.C2126 c2126, p103.InterfaceC2153 interfaceC2153, p103.AbstractC2105 abstractC2105) {
        this.f4693 = c1043;
        this.f4691 = c1042;
        this.f4690 = c2126;
        this.f4695 = interfaceC2153;
        this.f4697 = abstractC2105;
        this.f4694 = new p024.C1047(c2126, c1042.f4670, interfaceC2153, abstractC2105);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m5027() {
        synchronized (this.f4691) {
            this.f4689 = true;
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p122.InterfaceC2525 m5028(p103.C2100 c2100, p103.InterfaceC2124.InterfaceC2125 interfaceC2125, boolean z) {
        try {
            return m5033(interfaceC2125.mo7737(), interfaceC2125.mo7735(), interfaceC2125.mo7736(), c2100.m7593(), c2100.m7578(), z).m5048(c2100, interfaceC2125);
        } catch (java.io.IOException e) {
            m5027();
            throw new p024.C1035(e);
        } catch (p024.C1035 e2) {
            m5027();
            throw e2;
        }
    }

    /* JADX WARN: Code duplicated, block: B:30:0x0058  */
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p024.C1049 m5029(int i, int i2, int i3, int i4, boolean z) throws java.lang.Throwable {
        p024.C1049 c1049;
        java.net.Socket socketM5056;
        java.net.Socket socketM5013;
        p024.C1049 c10410;
        boolean z2;
        p103.C2117 c2117M5043;
        boolean z3;
        java.util.List<p103.C2117> listM5044;
        p024.C1049 c10411;
        p024.C1047.C1048 c1048;
        synchronized (this.f4691) {
            try {
                if (this.f4693.m5012()) {
                    throw new java.io.IOException("Canceled");
                }
                this.f4689 = false;
                p024.C1043 c1043 = this.f4693;
                c1049 = c1043.f4673;
                socketM5056 = null;
                socketM5013 = (c1049 == null || !c1049.f4717) ? null : c1043.m5013();
                p024.C1043 c1044 = this.f4693;
                c10410 = c1044.f4673;
                if (c10410 != null) {
                    c1049 = null;
                } else {
                    c10410 = null;
                }
                if (c10410 != null) {
                    z2 = false;
                    c2117M5043 = null;
                } else if (this.f4691.m5006(this.f4690, c1044, null, false)) {
                    c10410 = this.f4693.f4673;
                    c2117M5043 = null;
                    z2 = true;
                } else {
                    c2117M5043 = this.f4696;
                    if (c2117M5043 != null) {
                        this.f4696 = null;
                    } else if (m5032()) {
                        c2117M5043 = this.f4693.f4673.m5063();
                    } else {
                        z2 = false;
                        c2117M5043 = null;
                    }
                    z2 = false;
                }
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
        p011.C0866.m4451(socketM5013);
        if (c1049 != null) {
            this.f4697.m7624(this.f4695, c1049);
        }
        if (z2) {
            this.f4697.m7619(this.f4695, c10410);
        }
        if (c10410 != null) {
            return c10410;
        }
        if (c2117M5043 != null || ((c1048 = this.f4692) != null && c1048.m5042())) {
            z3 = false;
        } else {
            this.f4692 = this.f4694.m5040();
            z3 = true;
        }
        synchronized (this.f4691) {
            try {
                if (this.f4693.m5012()) {
                    throw new java.io.IOException("Canceled");
                }
                if (z3) {
                    listM5044 = this.f4692.m5044();
                    if (this.f4691.m5006(this.f4690, this.f4693, listM5044, false)) {
                        c10410 = this.f4693.f4673;
                        z2 = true;
                    }
                } else {
                    listM5044 = null;
                }
                if (!z2) {
                    if (c2117M5043 == null) {
                        c2117M5043 = this.f4692.m5043();
                    }
                    c10410 = new p024.C1049(this.f4691, c2117M5043);
                    this.f4688 = c10410;
                }
                c10411 = c10410;
            } catch (java.lang.Throwable th2) {
                throw th2;
            }
        }
        if (z2) {
            this.f4697.m7619(this.f4695, c10411);
            return c10411;
        }
        c10411.m5061(i, i2, i3, i4, z, this.f4695, this.f4697);
        this.f4691.f4670.m4976(c10411.m5063());
        synchronized (this.f4691) {
            try {
                this.f4688 = null;
                if (this.f4691.m5006(this.f4690, this.f4693, listM5044, true)) {
                    c10411.f4717 = true;
                    socketM5056 = c10411.m5056();
                    c10411 = this.f4693.f4673;
                    this.f4696 = c2117M5043;
                } else {
                    this.f4691.m5005(c10411);
                    this.f4693.m5017(c10411);
                }
            } catch (java.lang.Throwable th3) {
                throw th3;
            }
        }
        p011.C0866.m4451(socketM5056);
        this.f4697.m7619(this.f4695, c10411);
        return c10411;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean m5030() {
        boolean z;
        synchronized (this.f4691) {
            z = this.f4689;
        }
        return z;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p024.C1049 m5031() {
        return this.f4688;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final boolean m5032() {
        p024.C1049 c1049 = this.f4693.f4673;
        return c1049 != null && c1049.f4719 == 0 && p011.C0866.m4471(c1049.m5063().m7674().m7749(), this.f4690.m7749());
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p024.C1049 m5033(int i, int i2, int i3, int i4, boolean z, boolean z2) throws java.lang.Throwable {
        while (true) {
            p024.C1049 c1049M5029 = m5029(i, i2, i3, i4, z);
            boolean z3 = z;
            int i5 = i4;
            int i6 = i3;
            int i7 = i2;
            int i8 = i;
            synchronized (this.f4691) {
                try {
                    if (c1049M5029.f4722 == 0 && !c1049M5029.m5050()) {
                        return c1049M5029;
                    }
                    if (c1049M5029.m5065(z2)) {
                        return c1049M5029;
                    }
                    c1049M5029.m5046();
                    i = i8;
                    i2 = i7;
                    i3 = i6;
                    i4 = i5;
                    z = z3;
                } catch (java.lang.Throwable th) {
                    throw th;
                }
            }
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean m5034() {
        synchronized (this.f4691) {
            try {
                boolean z = true;
                if (this.f4696 != null) {
                    return true;
                }
                if (m5032()) {
                    this.f4696 = this.f4693.f4673.m5063();
                    return true;
                }
                p024.C1047.C1048 c1048 = this.f4692;
                if ((c1048 == null || !c1048.m5042()) && !this.f4694.m5036()) {
                    z = false;
                }
                return z;
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }
}
