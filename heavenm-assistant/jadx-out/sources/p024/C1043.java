package p024;

/* JADX INFO: renamed from: ᆃ.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1043 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public p024.C1046 f4671;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean f4672;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public p024.C1049 f4673;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean f4674;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p024.C1042 f4675;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p103.InterfaceC2153 f4676;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    @javax.annotation.Nullable
    public java.lang.Object f4677;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p103.C2100 f4678;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public p103.C2108 f4679;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public boolean f4680;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p103.AbstractC2105 f4681;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean f4682;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    @javax.annotation.Nullable
    public p024.C1037 f4683;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public boolean f4684;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p027.C1067 f4685;

    /* JADX INFO: renamed from: ᆃ.㭈$ᡋ, reason: contains not printable characters */
    public static final class C1044 extends java.lang.ref.WeakReference<p024.C1043> {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.lang.Object f4686;

        public C1044(p024.C1043 c1043, java.lang.Object obj) {
            super(c1043);
            this.f4686 = obj;
        }
    }

    /* JADX INFO: renamed from: ᆃ.㭈$Ⲩ, reason: contains not printable characters */
    public class C1045 extends p027.C1067 {
        public C1045() {
        }

        @Override // p027.C1067
        /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
        public void mo5026() {
            p024.C1043.this.m5020();
        }
    }

    public C1043(p103.C2100 c2100, p103.InterfaceC2153 interfaceC2153) {
        p024.C1043.C1045 c1045 = new p024.C1043.C1045();
        this.f4685 = c1045;
        this.f4678 = c2100;
        this.f4675 = p011.AbstractC0864.f3754.mo4442(c2100.m7604());
        this.f4676 = interfaceC2153;
        this.f4681 = c2100.m7596().mo7641(interfaceC2153);
        c1045.mo5120(c2100.m7587(), java.util.concurrent.TimeUnit.MILLISECONDS);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean m5009() {
        boolean z;
        synchronized (this.f4675) {
            z = this.f4683 != null;
        }
        return z;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public void m5010() {
        this.f4685.m5180();
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public void m5011() {
        if (this.f4674) {
            throw new java.lang.IllegalStateException();
        }
        this.f4674 = true;
        this.f4685.m5178();
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean m5012() {
        boolean z;
        synchronized (this.f4675) {
            z = this.f4684;
        }
        return z;
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public java.net.Socket m5013() {
        int size = this.f4673.f4709.size();
        int i = 0;
        while (true) {
            if (i >= size) {
                i = -1;
                break;
            }
            if (this.f4673.f4709.get(i).get() == this) {
                break;
            }
            i++;
        }
        if (i == -1) {
            throw new java.lang.IllegalStateException();
        }
        p024.C1049 c1049 = this.f4673;
        c1049.f4709.remove(i);
        this.f4673 = null;
        if (c1049.f4709.isEmpty()) {
            c1049.f4720 = java.lang.System.nanoTime();
            if (this.f4675.m5007(c1049)) {
                return c1049.m5056();
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m5014() {
        this.f4677 = p035.C1175.m5557().mo5533("response.body().close()");
        this.f4681.m7636(this.f4676);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean m5015() {
        return this.f4671.m5030() && this.f4671.m5034();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m5016() {
        synchronized (this.f4675) {
            try {
                if (this.f4672) {
                    throw new java.lang.IllegalStateException();
                }
                this.f4683 = null;
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m5017(p024.C1049 c1049) {
        if (this.f4673 != null) {
            throw new java.lang.IllegalStateException();
        }
        this.f4673 = c1049;
        c1049.f4709.add(new p024.C1043.C1044(this, this.f4677));
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public java.io.IOException m5018(p024.C1037 c1037, boolean z, boolean z2, @javax.annotation.Nullable java.io.IOException iOException) {
        boolean z3;
        synchronized (this.f4675) {
            try {
                p024.C1037 c1038 = this.f4683;
                if (c1037 != c1038) {
                    return iOException;
                }
                boolean z4 = true;
                if (z) {
                    z3 = !this.f4680;
                    this.f4680 = true;
                } else {
                    z3 = false;
                }
                if (z2) {
                    if (!this.f4682) {
                        z3 = true;
                    }
                    this.f4682 = true;
                }
                if (this.f4680 && this.f4682 && z3) {
                    c1038.m4989().f4722++;
                    this.f4683 = null;
                } else {
                    z4 = false;
                }
                return z4 ? m5023(iOException, false) : iOException;
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public p024.C1037 m5019(p103.InterfaceC2124.InterfaceC2125 interfaceC2125, boolean z) throws java.lang.Throwable {
        synchronized (this.f4675) {
            try {
                try {
                    if (this.f4672) {
                        throw new java.lang.IllegalStateException("released");
                    }
                    if (this.f4683 != null) {
                        throw new java.lang.IllegalStateException("cannot make a new request because the previous response is still open: please call response.close()");
                    }
                    p024.C1037 c1037 = new p024.C1037(this, this.f4676, this.f4681, this.f4671, this.f4671.m5028(this.f4678, interfaceC2125, z));
                    synchronized (this.f4675) {
                        this.f4683 = c1037;
                        this.f4680 = false;
                        this.f4682 = false;
                    }
                    return c1037;
                } catch (java.lang.Throwable th) {
                    th = th;
                    throw th;
                }
            } catch (java.lang.Throwable th2) {
                th = th2;
            }
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m5020() {
        p024.C1037 c1037;
        p024.C1049 c1049M5031;
        synchronized (this.f4675) {
            try {
                this.f4684 = true;
                c1037 = this.f4683;
                p024.C1046 c1046 = this.f4671;
                c1049M5031 = (c1046 == null || c1046.m5031() == null) ? this.f4673 : this.f4671.m5031();
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
        if (c1037 != null) {
            c1037.m4988();
        } else if (c1049M5031 != null) {
            c1049M5031.m5053();
        }
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public java.io.IOException m5021(@javax.annotation.Nullable java.io.IOException iOException) {
        synchronized (this.f4675) {
            this.f4672 = true;
        }
        return m5023(iOException, false);
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public final java.io.IOException m5022(@javax.annotation.Nullable java.io.IOException iOException) {
        if (this.f4674 || !this.f4685.m5178()) {
            return iOException;
        }
        java.io.InterruptedIOException interruptedIOException = new java.io.InterruptedIOException("timeout");
        if (iOException != null) {
            interruptedIOException.initCause(iOException);
        }
        return interruptedIOException;
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final java.io.IOException m5023(@javax.annotation.Nullable java.io.IOException iOException, boolean z) {
        p024.C1049 c1049;
        java.net.Socket socketM5013;
        boolean z2;
        synchronized (this.f4675) {
            if (z) {
                try {
                    if (this.f4683 != null) {
                        throw new java.lang.IllegalStateException("cannot release connection while it is in use");
                    }
                } catch (java.lang.Throwable th) {
                    throw th;
                }
            }
            c1049 = this.f4673;
            socketM5013 = (c1049 != null && this.f4683 == null && (z || this.f4672)) ? m5013() : null;
            if (this.f4673 != null) {
                c1049 = null;
            }
            z2 = this.f4672 && this.f4683 == null;
        }
        p011.C0866.m4451(socketM5013);
        if (c1049 != null) {
            this.f4681.m7624(this.f4676, c1049);
        }
        if (z2) {
            boolean z3 = iOException != null;
            iOException = m5022(iOException);
            if (z3) {
                this.f4681.m7628(this.f4676, iOException);
                return iOException;
            }
            this.f4681.m7626(this.f4676);
        }
        return iOException;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public void m5024(p103.C2108 c2108) {
        p103.C2108 c2109 = this.f4679;
        if (c2109 != null) {
            if (p011.C0866.m4471(c2109.m7642(), c2108.m7642()) && this.f4671.m5034()) {
                return;
            }
            if (this.f4683 != null) {
                throw new java.lang.IllegalStateException();
            }
            if (this.f4671 != null) {
                m5023(null, true);
                this.f4671 = null;
            }
        }
        this.f4679 = c2108;
        this.f4671 = new p024.C1046(this, this.f4675, m5025(c2108.m7642()), this.f4676, this.f4681);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p103.C2126 m5025(p103.C2118 c2118) {
        javax.net.ssl.SSLSocketFactory sSLSocketFactoryM7598;
        javax.net.ssl.HostnameVerifier hostnameVerifierM7586;
        p103.C2121 c2121M7589;
        if (c2118.m7695()) {
            sSLSocketFactoryM7598 = this.f4678.m7598();
            hostnameVerifierM7586 = this.f4678.m7586();
            c2121M7589 = this.f4678.m7589();
        } else {
            sSLSocketFactoryM7598 = null;
            hostnameVerifierM7586 = null;
            c2121M7589 = null;
        }
        return new p103.C2126(c2118.m7704(), c2118.m7693(), this.f4678.m7601(), this.f4678.m7603(), sSLSocketFactoryM7598, hostnameVerifierM7586, c2121M7589, this.f4678.m7591(), this.f4678.m7588(), this.f4678.m7595(), this.f4678.m7590(), this.f4678.m7583());
    }
}
