package p001;

/* JADX INFO: renamed from: Ϥ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C0816 implements p122.InterfaceC2525 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p024.C1049 f3656;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p027.InterfaceC1085 f3657;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p103.C2100 f3659;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public p103.C2136 f3660;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p027.InterfaceC1077 f3661;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f3662 = 0;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public long f3658 = 262144;

    /* JADX INFO: renamed from: Ϥ.Ⲩ$ᡋ, reason: contains not printable characters */
    public abstract class AbstractC0817 implements p027.InterfaceC1072 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p027.C1061 f3663;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean f3664;

        public AbstractC0817() {
            this.f3663 = new p027.C1061(p001.C0816.this.f3657.mo4333());
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public final void m4332() {
            if (p001.C0816.this.f3662 == 6) {
                return;
            }
            if (p001.C0816.this.f3662 == 5) {
                p001.C0816.this.m4324(this.f3663);
                p001.C0816.this.f3662 = 6;
            } else {
                throw new java.lang.IllegalStateException("state: " + p001.C0816.this.f3662);
            }
        }

        @Override // p027.InterfaceC1072
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p027.C1074 mo4333() {
            return this.f3663;
        }

        @Override // p027.InterfaceC1072
        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public long mo4334(p027.C1065 c1065, long j) throws java.io.IOException {
            try {
                return p001.C0816.this.f3657.mo4334(c1065, j);
            } catch (java.io.IOException e) {
                p001.C0816.this.f3656.m5046();
                m4332();
                throw e;
            }
        }
    }

    /* JADX INFO: renamed from: Ϥ.Ⲩ$ⰼ, reason: contains not printable characters */
    public final class C0818 implements p027.InterfaceC1071 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p027.C1061 f3666;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean f3667;

        public C0818() {
            this.f3666 = new p027.C1061(p001.C0816.this.f3661.mo4336());
        }

        @Override // p027.InterfaceC1071, java.io.Closeable, java.lang.AutoCloseable
        public synchronized void close() {
            if (this.f3667) {
                return;
            }
            this.f3667 = true;
            p001.C0816.this.f3661.mo5128("0\r\n\r\n");
            p001.C0816.this.m4324(this.f3666);
            p001.C0816.this.f3662 = 3;
        }

        @Override // p027.InterfaceC1071, java.io.Flushable
        public synchronized void flush() {
            if (this.f3667) {
                return;
            }
            p001.C0816.this.f3661.flush();
        }

        @Override // p027.InterfaceC1071
        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public void mo4335(p027.C1065 c1065, long j) {
            if (this.f3667) {
                throw new java.lang.IllegalStateException("closed");
            }
            if (j == 0) {
                return;
            }
            p001.C0816.this.f3661.mo5126(j);
            p001.C0816.this.f3661.mo5128("\r\n");
            p001.C0816.this.f3661.mo4335(c1065, j);
            p001.C0816.this.f3661.mo5128("\r\n");
        }

        @Override // p027.InterfaceC1071
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p027.C1074 mo4336() {
            return this.f3666;
        }
    }

    /* JADX INFO: renamed from: Ϥ.Ⲩ$ⱍ, reason: contains not printable characters */
    public final class C0819 implements p027.InterfaceC1071 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p027.C1061 f3669;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean f3670;

        public C0819() {
            this.f3669 = new p027.C1061(p001.C0816.this.f3661.mo4336());
        }

        @Override // p027.InterfaceC1071, java.io.Closeable, java.lang.AutoCloseable
        public void close() {
            if (this.f3670) {
                return;
            }
            this.f3670 = true;
            p001.C0816.this.m4324(this.f3669);
            p001.C0816.this.f3662 = 3;
        }

        @Override // p027.InterfaceC1071, java.io.Flushable
        public void flush() {
            if (this.f3670) {
                return;
            }
            p001.C0816.this.f3661.flush();
        }

        @Override // p027.InterfaceC1071
        /* JADX INFO: renamed from: ᔫ */
        public void mo4335(p027.C1065 c1065, long j) {
            if (this.f3670) {
                throw new java.lang.IllegalStateException("closed");
            }
            p011.C0866.m4467(c1065.size(), 0L, j);
            p001.C0816.this.f3661.mo4335(c1065, j);
        }

        @Override // p027.InterfaceC1071
        /* JADX INFO: renamed from: ᡋ */
        public p027.C1074 mo4336() {
            return this.f3669;
        }
    }

    /* JADX INFO: renamed from: Ϥ.Ⲩ$㫗, reason: contains not printable characters */
    public class C0821 extends p001.C0816.AbstractC0817 {

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public boolean f3673;

        public C0821() {
            super();
        }

        @Override // p027.InterfaceC1072, java.io.Closeable, java.lang.AutoCloseable
        public void close() {
            if (this.f3664) {
                return;
            }
            if (!this.f3673) {
                m4332();
            }
            this.f3664 = true;
        }

        @Override // p001.C0816.AbstractC0817, p027.InterfaceC1072
        /* JADX INFO: renamed from: 㷘 */
        public long mo4334(p027.C1065 c1065, long j) throws java.io.IOException {
            if (j < 0) {
                throw new java.lang.IllegalArgumentException("byteCount < 0: " + j);
            }
            if (this.f3664) {
                throw new java.lang.IllegalStateException("closed");
            }
            if (this.f3673) {
                return -1L;
            }
            long jMo4334 = super.mo4334(c1065, j);
            if (jMo4334 != -1) {
                return jMo4334;
            }
            this.f3673 = true;
            m4332();
            return -1L;
        }
    }

    /* JADX INFO: renamed from: Ϥ.Ⲩ$㷘, reason: contains not printable characters */
    public class C0822 extends p001.C0816.AbstractC0817 {

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public long f3675;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public boolean f3676;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final p103.C2118 f3677;

        public C0822(p103.C2118 c2118) {
            super();
            this.f3675 = -1L;
            this.f3676 = true;
            this.f3677 = c2118;
        }

        @Override // p027.InterfaceC1072, java.io.Closeable, java.lang.AutoCloseable
        public void close() {
            if (this.f3664) {
                return;
            }
            if (this.f3676 && !p011.C0866.m4453(this, 100, java.util.concurrent.TimeUnit.MILLISECONDS)) {
                p001.C0816.this.f3656.m5046();
                m4332();
            }
            this.f3664 = true;
        }

        /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
        public final void m4337() throws java.net.ProtocolException {
            if (this.f3675 != -1) {
                p001.C0816.this.f3657.mo5103();
            }
            try {
                this.f3675 = p001.C0816.this.f3657.mo5108();
                java.lang.String strTrim = p001.C0816.this.f3657.mo5103().trim();
                if (this.f3675 < 0 || !(strTrim.isEmpty() || strTrim.startsWith(";"))) {
                    throw new java.net.ProtocolException("expected chunk size and optional extensions but was \"" + this.f3675 + strTrim + "\"");
                }
                if (this.f3675 == 0) {
                    this.f3676 = false;
                    p001.C0816 c0816 = p001.C0816.this;
                    c0816.f3660 = c0816.m4314();
                    p122.C2533.m9076(p001.C0816.this.f3659.m7594(), this.f3677, p001.C0816.this.f3660);
                    m4332();
                }
            } catch (java.lang.NumberFormatException e) {
                throw new java.net.ProtocolException(e.getMessage());
            }
        }

        @Override // p001.C0816.AbstractC0817, p027.InterfaceC1072
        /* JADX INFO: renamed from: 㷘 */
        public long mo4334(p027.C1065 c1065, long j) throws java.io.IOException {
            if (j < 0) {
                throw new java.lang.IllegalArgumentException("byteCount < 0: " + j);
            }
            if (this.f3664) {
                throw new java.lang.IllegalStateException("closed");
            }
            if (!this.f3676) {
                return -1L;
            }
            long j2 = this.f3675;
            if (j2 == 0 || j2 == -1) {
                m4337();
                if (!this.f3676) {
                    return -1L;
                }
            }
            long jMo4334 = super.mo4334(c1065, java.lang.Math.min(j, this.f3675));
            if (jMo4334 != -1) {
                this.f3675 -= jMo4334;
                return jMo4334;
            }
            p001.C0816.this.f3656.m5046();
            java.net.ProtocolException protocolException = new java.net.ProtocolException("unexpected end of stream");
            m4332();
            throw protocolException;
        }
    }

    /* JADX INFO: renamed from: Ϥ.Ⲩ$䊌, reason: contains not printable characters */
    public class C0823 extends p001.C0816.AbstractC0817 {

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public long f3679;

        public C0823(long j) {
            super();
            this.f3679 = j;
            if (j == 0) {
                m4332();
            }
        }

        @Override // p027.InterfaceC1072, java.io.Closeable, java.lang.AutoCloseable
        public void close() {
            if (this.f3664) {
                return;
            }
            if (this.f3679 != 0 && !p011.C0866.m4453(this, 100, java.util.concurrent.TimeUnit.MILLISECONDS)) {
                p001.C0816.this.f3656.m5046();
                m4332();
            }
            this.f3664 = true;
        }

        @Override // p001.C0816.AbstractC0817, p027.InterfaceC1072
        /* JADX INFO: renamed from: 㷘 */
        public long mo4334(p027.C1065 c1065, long j) throws java.io.IOException {
            if (j < 0) {
                throw new java.lang.IllegalArgumentException("byteCount < 0: " + j);
            }
            if (this.f3664) {
                throw new java.lang.IllegalStateException("closed");
            }
            long j2 = this.f3679;
            if (j2 == 0) {
                return -1L;
            }
            long jMo4334 = super.mo4334(c1065, java.lang.Math.min(j2, j));
            if (jMo4334 == -1) {
                p001.C0816.this.f3656.m5046();
                java.net.ProtocolException protocolException = new java.net.ProtocolException("unexpected end of stream");
                m4332();
                throw protocolException;
            }
            long j3 = this.f3679 - jMo4334;
            this.f3679 = j3;
            if (j3 == 0) {
                m4332();
            }
            return jMo4334;
        }
    }

    public C0816(p103.C2100 c2100, p024.C1049 c1049, p027.InterfaceC1085 interfaceC1085, p027.InterfaceC1077 interfaceC1077) {
        this.f3659 = c2100;
        this.f3656 = c1049;
        this.f3657 = interfaceC1085;
        this.f3661 = interfaceC1077;
    }

    @Override // p122.InterfaceC2525
    public void cancel() {
        p024.C1049 c1049 = this.f3656;
        if (c1049 != null) {
            c1049.m5053();
        }
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final p103.C2136 m4314() {
        p103.C2136.C2137 c2137 = new p103.C2136.C2137();
        while (true) {
            java.lang.String strM4316 = m4316();
            if (strM4316.length() == 0) {
                return c2137.m7789();
            }
            p011.AbstractC0864.f3754.mo4446(c2137, strM4316);
        }
    }

    @Override // p122.InterfaceC2525
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public p024.C1049 mo4315() {
        return this.f3656;
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final java.lang.String m4316() {
        java.lang.String strMo5100 = this.f3657.mo5100(this.f3658);
        this.f3658 -= (long) strMo5100.length();
        return strMo5100;
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public final p027.InterfaceC1072 m4317() {
        if (this.f3662 == 4) {
            this.f3662 = 5;
            this.f3656.m5046();
            return new p001.C0816.C0821();
        }
        throw new java.lang.IllegalStateException("state: " + this.f3662);
    }

    @Override // p122.InterfaceC2525
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p027.InterfaceC1071 mo4318(p103.C2108 c2108, long j) throws java.net.ProtocolException {
        if (c2108.m7646() != null && c2108.m7646().m7761()) {
            throw new java.net.ProtocolException("Duplex connections are not supported for HTTP/1");
        }
        if ("chunked".equalsIgnoreCase(c2108.m7644("Transfer-Encoding"))) {
            return m4325();
        }
        if (j != -1) {
            return m4322();
        }
        throw new java.lang.IllegalStateException("Cannot stream a request body without chunked encoding or a known content length!");
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public final p027.InterfaceC1072 m4319(long j) {
        if (this.f3662 == 4) {
            this.f3662 = 5;
            return new p001.C0816.C0823(j);
        }
        throw new java.lang.IllegalStateException("state: " + this.f3662);
    }

    @Override // p122.InterfaceC2525
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void mo4320() {
        this.f3661.flush();
    }

    @Override // p122.InterfaceC2525
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void mo4321(p103.C2108 c2108) {
        m4329(c2108.m7648(), p122.C2523.m9051(c2108, this.f3656.m5063().m7672().type()));
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public final p027.InterfaceC1071 m4322() {
        if (this.f3662 == 1) {
            this.f3662 = 2;
            return new p001.C0816.C0819();
        }
        throw new java.lang.IllegalStateException("state: " + this.f3662);
    }

    @Override // p122.InterfaceC2525
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p027.InterfaceC1072 mo4323(p103.C2146 c2146) {
        if (!p122.C2533.m9071(c2146)) {
            return m4319(0L);
        }
        if ("chunked".equalsIgnoreCase(c2146.m7839("Transfer-Encoding"))) {
            return m4327(c2146.m7847().m7642());
        }
        long jM9070 = p122.C2533.m9070(c2146);
        return jM9070 != -1 ? m4319(jM9070) : m4317();
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public final void m4324(p027.C1061 c1061) {
        p027.C1074 c1074M5115 = c1061.m5115();
        c1061.m5122(p027.C1074.f4771);
        c1074M5115.mo5119();
        c1074M5115.mo5116();
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public final p027.InterfaceC1071 m4325() {
        if (this.f3662 == 1) {
            this.f3662 = 2;
            return new p001.C0816.C0818();
        }
        throw new java.lang.IllegalStateException("state: " + this.f3662);
    }

    @Override // p122.InterfaceC2525
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public p103.C2146.C2147 mo4326(boolean z) throws java.io.IOException {
        int i = this.f3662;
        if (i != 1 && i != 3) {
            throw new java.lang.IllegalStateException("state: " + this.f3662);
        }
        try {
            p122.C2529 c2529M9060 = p122.C2529.m9060(m4316());
            p103.C2146.C2147 c2147M7867 = new p103.C2146.C2147().m7855(c2529M9060.f11088).m7862(c2529M9060.f11086).m7865(c2529M9060.f11087).m7867(m4314());
            if (z && c2529M9060.f11086 == 100) {
                return null;
            }
            if (c2529M9060.f11086 == 100) {
                this.f3662 = 3;
                return c2147M7867;
            }
            this.f3662 = 4;
            return c2147M7867;
        } catch (java.io.EOFException e) {
            p024.C1049 c1049 = this.f3656;
            throw new java.io.IOException("unexpected end of stream on " + (c1049 != null ? c1049.m5063().m7674().m7749().m7705() : "unknown"), e);
        }
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public final p027.InterfaceC1072 m4327(p103.C2118 c2118) {
        if (this.f3662 == 4) {
            this.f3662 = 5;
            return new p001.C0816.C0822(c2118);
        }
        throw new java.lang.IllegalStateException("state: " + this.f3662);
    }

    @Override // p122.InterfaceC2525
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void mo4328() {
        this.f3661.flush();
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public void m4329(p103.C2136 c2136, java.lang.String str) {
        if (this.f3662 != 0) {
            throw new java.lang.IllegalStateException("state: " + this.f3662);
        }
        this.f3661.mo5128(str).mo5128("\r\n");
        int iM7779 = c2136.m7779();
        for (int i = 0; i < iM7779; i++) {
            this.f3661.mo5128(c2136.m7784(i)).mo5128(": ").mo5128(c2136.m7780(i)).mo5128("\r\n");
        }
        this.f3661.mo5128("\r\n");
        this.f3662 = 1;
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public void m4330(p103.C2146 c2146) {
        long jM9070 = p122.C2533.m9070(c2146);
        if (jM9070 == -1) {
            return;
        }
        p027.InterfaceC1072 interfaceC1072M4319 = m4319(jM9070);
        p011.C0866.m4482(interfaceC1072M4319, Integer.MAX_VALUE, java.util.concurrent.TimeUnit.MILLISECONDS);
        interfaceC1072M4319.close();
    }

    @Override // p122.InterfaceC2525
    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public long mo4331(p103.C2146 c2146) {
        if (!p122.C2533.m9071(c2146)) {
            return 0L;
        }
        if ("chunked".equalsIgnoreCase(c2146.m7839("Transfer-Encoding"))) {
            return -1L;
        }
        return p122.C2533.m9070(c2146);
    }
}
