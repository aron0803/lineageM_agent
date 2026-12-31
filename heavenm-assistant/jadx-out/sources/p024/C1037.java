package p024;

/* JADX INFO: renamed from: ᆃ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1037 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p103.InterfaceC2153 f4646;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p103.AbstractC2105 f4647;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean f4648;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p024.C1043 f4649;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p024.C1046 f4650;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p122.InterfaceC2525 f4651;

    /* JADX INFO: renamed from: ᆃ.ⰼ$ᡋ, reason: contains not printable characters */
    public final class C1038 extends p027.AbstractC1057 {

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final long f4652;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public boolean f4653;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public long f4655;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public boolean f4656;

        public C1038(p027.InterfaceC1072 interfaceC1072, long j) {
            super(interfaceC1072);
            this.f4652 = j;
            if (j == 0) {
                m4999(null);
            }
        }

        @Override // p027.AbstractC1057, p027.InterfaceC1072, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws java.io.IOException {
            if (this.f4653) {
                return;
            }
            this.f4653 = true;
            try {
                super.close();
                m4999(null);
            } catch (java.io.IOException e) {
                throw m4999(e);
            }
        }

        @javax.annotation.Nullable
        /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
        public java.io.IOException m4999(@javax.annotation.Nullable java.io.IOException iOException) {
            if (this.f4656) {
                return iOException;
            }
            this.f4656 = true;
            return p024.C1037.this.m4991(this.f4655, true, false, iOException);
        }

        @Override // p027.InterfaceC1072
        /* JADX INFO: renamed from: 㷘 */
        public long mo4334(p027.C1065 c1065, long j) throws java.io.IOException {
            if (this.f4653) {
                throw new java.lang.IllegalStateException("closed");
            }
            try {
                long jMo4334 = m5078().mo4334(c1065, j);
                if (jMo4334 == -1) {
                    m4999(null);
                    return -1L;
                }
                long j2 = this.f4655 + jMo4334;
                long j3 = this.f4652;
                if (j3 != -1 && j2 > j3) {
                    throw new java.net.ProtocolException("expected " + this.f4652 + " bytes but received " + j2);
                }
                this.f4655 = j2;
                if (j2 == j3) {
                    m4999(null);
                }
                return jMo4334;
            } catch (java.io.IOException e) {
                throw m4999(e);
            }
        }
    }

    /* JADX INFO: renamed from: ᆃ.ⰼ$Ⲩ, reason: contains not printable characters */
    public final class C1039 extends p027.AbstractC1073 {

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean f4657;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public boolean f4658;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public long f4660;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public long f4661;

        public C1039(p027.InterfaceC1071 interfaceC1071, long j) {
            super(interfaceC1071);
            this.f4660 = j;
        }

        @javax.annotation.Nullable
        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        private java.io.IOException m5000(@javax.annotation.Nullable java.io.IOException iOException) {
            if (this.f4657) {
                return iOException;
            }
            this.f4657 = true;
            return p024.C1037.this.m4991(this.f4661, false, true, iOException);
        }

        @Override // p027.AbstractC1073, p027.InterfaceC1071, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws java.io.IOException {
            if (this.f4658) {
                return;
            }
            this.f4658 = true;
            long j = this.f4660;
            if (j != -1 && this.f4661 != j) {
                throw new java.net.ProtocolException("unexpected end of stream");
            }
            try {
                super.close();
                m5000(null);
            } catch (java.io.IOException e) {
                throw m5000(e);
            }
        }

        @Override // p027.AbstractC1073, p027.InterfaceC1071, java.io.Flushable
        public void flush() throws java.io.IOException {
            try {
                super.flush();
            } catch (java.io.IOException e) {
                throw m5000(e);
            }
        }

        @Override // p027.AbstractC1073, p027.InterfaceC1071
        /* JADX INFO: renamed from: ᔫ */
        public void mo4335(p027.C1065 c1065, long j) throws java.io.IOException {
            if (this.f4658) {
                throw new java.lang.IllegalStateException("closed");
            }
            long j2 = this.f4660;
            if (j2 == -1 || this.f4661 + j <= j2) {
                try {
                    super.mo4335(c1065, j);
                    this.f4661 += j;
                    return;
                } catch (java.io.IOException e) {
                    throw m5000(e);
                }
            }
            throw new java.net.ProtocolException("expected " + this.f4660 + " bytes but received " + (this.f4661 + j));
        }
    }

    public C1037(p024.C1043 c1043, p103.InterfaceC2153 interfaceC2153, p103.AbstractC2105 abstractC2105, p024.C1046 c1046, p122.InterfaceC2525 interfaceC2525) {
        this.f4649 = c1043;
        this.f4646 = interfaceC2153;
        this.f4647 = abstractC2105;
        this.f4650 = c1046;
        this.f4651 = interfaceC2525;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean m4983() {
        return this.f4648;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public void m4984(p103.C2108 c2108) throws java.io.IOException {
        try {
            this.f4647.m7637(this.f4646);
            this.f4651.mo4321(c2108);
            this.f4647.m7620(this.f4646, c2108);
        } catch (java.io.IOException e) {
            this.f4647.m7623(this.f4646, e);
            m4985(e);
            throw e;
        }
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public void m4985(java.io.IOException iOException) {
        this.f4650.m5027();
        this.f4651.mo4315().m5052(iOException);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public void m4986() {
        this.f4651.mo4315().m5046();
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public void m4987() {
        this.f4647.m7627(this.f4646);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m4988() {
        this.f4651.cancel();
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p024.C1049 m4989() {
        return this.f4651.mo4315();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m4990() throws java.io.IOException {
        try {
            this.f4651.mo4320();
        } catch (java.io.IOException e) {
            this.f4647.m7623(this.f4646, e);
            m4985(e);
            throw e;
        }
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.io.IOException m4991(long j, boolean z, boolean z2, @javax.annotation.Nullable java.io.IOException iOException) {
        if (iOException != null) {
            m4985(iOException);
        }
        if (z2) {
            if (iOException != null) {
                this.f4647.m7623(this.f4646, iOException);
            } else {
                this.f4647.m7639(this.f4646, j);
            }
        }
        if (z) {
            if (iOException != null) {
                this.f4647.m7632(this.f4646, iOException);
            } else {
                this.f4647.m7621(this.f4646, j);
            }
        }
        return this.f4649.m5018(this, z2, z, iOException);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m4992() throws java.io.IOException {
        try {
            this.f4651.mo4328();
        } catch (java.io.IOException e) {
            this.f4647.m7623(this.f4646, e);
            m4985(e);
            throw e;
        }
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public p103.AbstractC2133 m4993(p103.C2146 c2146) throws java.io.IOException {
        try {
            this.f4647.m7631(this.f4646);
            java.lang.String strM7839 = c2146.m7839("Content-Type");
            long jMo4331 = this.f4651.mo4331(c2146);
            return new p122.C2522(strM7839, jMo4331, p027.C1078.m5188(new p024.C1037.C1038(this.f4651.mo4323(c2146), jMo4331)));
        } catch (java.io.IOException e) {
            this.f4647.m7632(this.f4646, e);
            m4985(e);
            throw e;
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p027.InterfaceC1071 m4994(p103.C2108 c2108, boolean z) {
        this.f4648 = z;
        long jMo7754 = c2108.m7646().mo7754();
        this.f4647.m7625(this.f4646);
        return new p024.C1037.C1039(this.f4651.mo4318(c2108, jMo7754), jMo7754);
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public p103.C2146.C2147 m4995(boolean z) throws java.io.IOException {
        try {
            p103.C2146.C2147 c2147Mo4326 = this.f4651.mo4326(z);
            if (c2147Mo4326 == null) {
                return c2147Mo4326;
            }
            p011.AbstractC0864.f3754.mo4447(c2147Mo4326, this);
            return c2147Mo4326;
        } catch (java.io.IOException e) {
            this.f4647.m7632(this.f4646, e);
            m4985(e);
            throw e;
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m4996() {
        this.f4649.m5018(this, true, false, null);
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public void m4997(p103.C2146 c2146) {
        this.f4647.m7634(this.f4646, c2146);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m4998() {
        this.f4651.cancel();
        this.f4649.m5018(this, true, true, null);
    }
}
