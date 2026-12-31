package p024;

/* JADX INFO: renamed from: ᆃ.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1049 extends p046.C1271.AbstractC1285 implements p103.InterfaceC2114 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public p046.C1271 f4708;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public p027.InterfaceC1085 f4711;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public int f4712;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p024.C1042 f4713;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p103.C2117 f4714;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p103.C2132 f4715;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public p103.EnumC2152 f4716;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public boolean f4717;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.net.Socket f4718;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public int f4719;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public p027.InterfaceC1077 f4721;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public int f4722;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.net.Socket f4723;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public int f4710 = 1;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final java.util.List<java.lang.ref.Reference<p024.C1043>> f4709 = new java.util.ArrayList();

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public long f4720 = Long.MAX_VALUE;

    public C1049(p024.C1042 c1042, p103.C2117 c2117) {
        this.f4713 = c1042;
        this.f4714 = c2117;
    }

    public java.lang.String toString() {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        sb.append("Connection{");
        sb.append(this.f4714.m7674().m7749().m7704());
        sb.append(":");
        sb.append(this.f4714.m7674().m7749().m7693());
        sb.append(", proxy=");
        sb.append(this.f4714.m7672());
        sb.append(" hostAddress=");
        sb.append(this.f4714.m7675());
        sb.append(" cipherSuite=");
        p103.C2132 c2132 = this.f4715;
        sb.append(c2132 != null ? c2132.m7765() : "none");
        sb.append(" protocol=");
        sb.append(this.f4716);
        sb.append('}');
        return sb.toString();
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final p103.C2108 m5045(int i, int i2, p103.C2108 c2108, p103.C2118 c2118) throws java.io.IOException {
        java.lang.String str = "CONNECT " + p011.C0866.m4470(c2118, true) + " HTTP/1.1";
        while (true) {
            p001.C0816 c0816 = new p001.C0816(null, null, this.f4711, this.f4721);
            java.util.concurrent.TimeUnit timeUnit = java.util.concurrent.TimeUnit.MILLISECONDS;
            this.f4711.mo4333().mo5120(i, timeUnit);
            this.f4721.mo4336().mo5120(i2, timeUnit);
            c0816.m4329(c2108.m7648(), str);
            c0816.mo4320();
            p103.C2146 c2146M7859 = c0816.mo4326(false).m7866(c2108).m7859();
            c0816.m4330(c2146M7859);
            int iM7843 = c2146M7859.m7843();
            if (iM7843 == 200) {
                if (this.f4711.mo5112().mo5109() && this.f4721.mo5127().mo5109()) {
                    return null;
                }
                throw new java.io.IOException("TLS tunnel buffered too many bytes!");
            }
            if (iM7843 != 407) {
                throw new java.io.IOException("Unexpected response code for CONNECT: " + c2146M7859.m7843());
            }
            p103.C2108 c2108Mo7671 = this.f4714.m7674().m7740().mo7671(this.f4714, c2146M7859);
            if (c2108Mo7671 == null) {
                throw new java.io.IOException("Failed to authenticate with proxy");
            }
            if ("close".equalsIgnoreCase(c2146M7859.m7839("Connection"))) {
                return c2108Mo7671;
            }
            c2108 = c2108Mo7671;
        }
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public void m5046() {
        synchronized (this.f4713) {
            this.f4717 = true;
        }
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public final boolean m5047(java.util.List<p103.C2117> list) {
        int size = list.size();
        for (int i = 0; i < size; i++) {
            p103.C2117 c2117 = list.get(i);
            java.net.Proxy.Type type = c2117.m7672().type();
            java.net.Proxy.Type type2 = java.net.Proxy.Type.DIRECT;
            if (type == type2 && this.f4714.m7672().type() == type2 && this.f4714.m7675().equals(c2117.m7675())) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public p122.InterfaceC2525 m5048(p103.C2100 c2100, p103.InterfaceC2124.InterfaceC2125 interfaceC2125) throws java.net.SocketException {
        if (this.f4708 != null) {
            return new p046.C1289(c2100, this, interfaceC2125, this.f4708);
        }
        this.f4723.setSoTimeout(interfaceC2125.mo7735());
        p027.C1074 c1074Mo4333 = this.f4711.mo4333();
        long jMo7735 = interfaceC2125.mo7735();
        java.util.concurrent.TimeUnit timeUnit = java.util.concurrent.TimeUnit.MILLISECONDS;
        c1074Mo4333.mo5120(jMo7735, timeUnit);
        this.f4721.mo4336().mo5120(interfaceC2125.mo7736(), timeUnit);
        return new p001.C0816(c2100, this, this.f4711, this.f4721);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final p103.C2108 m5049() {
        p103.C2108 c2108M7654 = new p103.C2108.C2109().m7650(this.f4714.m7674().m7749()).m7656("CONNECT", null).m7651("Host", p011.C0866.m4470(this.f4714.m7674().m7749(), true)).m7651("Proxy-Connection", "Keep-Alive").m7651("User-Agent", p011.C0863.m4441()).m7654();
        p103.C2108 c2108Mo7671 = this.f4714.m7674().m7740().mo7671(this.f4714, new p103.C2146.C2147().m7866(c2108M7654).m7855(p103.EnumC2152.HTTP_1_1).m7862(407).m7865("Preemptive Authenticate").m7858(p011.C0866.f3765).m7854(-1L).m7853(-1L).m7856("Proxy-Authenticate", "OkHttp-Preemptive").m7859());
        return c2108Mo7671 != null ? c2108Mo7671 : c2108M7654;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean m5050() {
        return this.f4708 != null;
    }

    @Override // p046.C1271.AbstractC1285
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void mo5051(p046.C1264 c1264) {
        c1264.m5882(p046.EnumC1269.REFUSED_STREAM, null);
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public void m5052(@javax.annotation.Nullable java.io.IOException iOException) {
        synchronized (this.f4713) {
            try {
                if (iOException instanceof p046.C1268) {
                    p046.EnumC1269 enumC1269 = ((p046.C1268) iOException).f6110;
                    if (enumC1269 == p046.EnumC1269.REFUSED_STREAM) {
                        int i = this.f4712 + 1;
                        this.f4712 = i;
                        if (i > 1) {
                            this.f4717 = true;
                            this.f4719++;
                        }
                    } else if (enumC1269 != p046.EnumC1269.CANCEL) {
                        this.f4717 = true;
                        this.f4719++;
                    }
                } else if (!m5050() || (iOException instanceof p046.C1288)) {
                    this.f4717 = true;
                    if (this.f4722 == 0) {
                        if (iOException != null) {
                            this.f4713.m5004(this.f4714, iOException);
                        }
                        this.f4719++;
                    }
                }
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m5053() {
        p011.C0866.m4451(this.f4718);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final void m5054(p024.C1036 c1036) throws java.lang.Throwable {
        p103.C2126 c2126M7674 = this.f4714.m7674();
        javax.net.ssl.SSLSocket sSLSocket = null;
        try {
            try {
                javax.net.ssl.SSLSocket sSLSocket2 = (javax.net.ssl.SSLSocket) c2126M7674.m7747().createSocket(this.f4718, c2126M7674.m7749().m7704(), c2126M7674.m7749().m7693(), true);
                try {
                    p103.C2138 c2138M4982 = c1036.m4982(sSLSocket2);
                    if (c2138M4982.m7793()) {
                        p035.C1175.m5557().mo5526(sSLSocket2, c2126M7674.m7749().m7704(), c2126M7674.m7744());
                    }
                    sSLSocket2.startHandshake();
                    javax.net.ssl.SSLSession session = sSLSocket2.getSession();
                    p103.C2132 c2132M7763 = p103.C2132.m7763(session);
                    if (c2126M7674.m7751().verify(c2126M7674.m7749().m7704(), session)) {
                        c2126M7674.m7745().m7732(c2126M7674.m7749().m7704(), c2132M7763.m7766());
                        java.lang.String strMo5524 = c2138M4982.m7793() ? p035.C1175.m5557().mo5524(sSLSocket2) : null;
                        this.f4723 = sSLSocket2;
                        this.f4711 = p027.C1078.m5188(p027.C1078.m5195(sSLSocket2));
                        this.f4721 = p027.C1078.m5191(p027.C1078.m5192(this.f4723));
                        this.f4715 = c2132M7763;
                        this.f4716 = strMo5524 != null ? p103.EnumC2152.m7872(strMo5524) : p103.EnumC2152.HTTP_1_1;
                        p035.C1175.m5557().mo5525(sSLSocket2);
                        return;
                    }
                    java.util.List<java.security.cert.Certificate> listM7766 = c2132M7763.m7766();
                    if (listM7766.isEmpty()) {
                        throw new javax.net.ssl.SSLPeerUnverifiedException("Hostname " + c2126M7674.m7749().m7704() + " not verified (no certificates)");
                    }
                    java.security.cert.X509Certificate x509Certificate = (java.security.cert.X509Certificate) listM7766.get(0);
                    throw new javax.net.ssl.SSLPeerUnverifiedException("Hostname " + c2126M7674.m7749().m7704() + " not verified:\n    certificate: " + p103.C2121.m7727(x509Certificate) + "\n    DN: " + x509Certificate.getSubjectDN().getName() + "\n    subjectAltNames: " + p037.C1192.m5657(x509Certificate));
                } catch (java.lang.AssertionError e) {
                    e = e;
                    if (!p011.C0866.m4486(e)) {
                        throw e;
                    }
                    throw new java.io.IOException(e);
                } catch (java.lang.Throwable th) {
                    th = th;
                    sSLSocket = sSLSocket2;
                    if (sSLSocket != null) {
                        p035.C1175.m5557().mo5525(sSLSocket);
                    }
                    p011.C0866.m4451(sSLSocket);
                    throw th;
                }
            } catch (java.lang.AssertionError e2) {
                e = e2;
            }
        } catch (java.lang.Throwable th2) {
            th = th2;
        }
    }

    @Override // p046.C1271.AbstractC1285
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void mo5055(p046.C1271 c1271) {
        synchronized (this.f4713) {
            this.f4710 = c1271.m5910();
        }
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public java.net.Socket m5056() {
        return this.f4723;
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public final void m5057(int i) throws java.net.SocketException {
        this.f4723.setSoTimeout(0);
        p046.C1271 c1271M5932 = new p046.C1271.C1272(true).m5933(this.f4723, this.f4714.m7674().m7749().m7704(), this.f4711, this.f4721).m5930(this).m5931(i).m5932();
        this.f4708 = c1271M5932;
        c1271M5932.m5922();
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final void m5058(int i, int i2, int i3, p103.InterfaceC2153 interfaceC2153, p103.AbstractC2105 abstractC2105) throws java.io.IOException {
        p103.C2108 c2108M5049 = m5049();
        p103.C2118 c2118M7642 = c2108M5049.m7642();
        for (int i4 = 0; i4 < 21; i4++) {
            m5066(i, i2, interfaceC2153, abstractC2105);
            c2108M5049 = m5045(i2, i3, c2108M5049, c2118M7642);
            if (c2108M5049 == null) {
                return;
            }
            p011.C0866.m4451(this.f4718);
            this.f4718 = null;
            this.f4721 = null;
            this.f4711 = null;
            abstractC2105.m7640(interfaceC2153, this.f4714.m7675(), this.f4714.m7672(), null);
        }
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public boolean m5059(p103.C2118 c2118) {
        if (c2118.m7693() != this.f4714.m7674().m7749().m7693()) {
            return false;
        }
        if (c2118.m7704().equals(this.f4714.m7674().m7749().m7704())) {
            return true;
        }
        return this.f4715 != null && p037.C1192.f5129.m5658(c2118.m7704(), (java.security.cert.X509Certificate) this.f4715.m7766().get(0));
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public p103.C2132 m5060() {
        return this.f4715;
    }

    /* JADX WARN: Code duplicated, block: B:60:0x012d  */
    /* JADX WARN: Code duplicated, block: B:61:0x0133  */
    /* JADX WARN: Code duplicated, block: B:63:0x0138  */
    /* JADX WARN: Code duplicated, block: B:81:0x0140 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:84:0x0140 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:85:? A[LOOP:0: B:71:0x0082->B:85:?, LOOP_END, SYNTHETIC] */
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m5061(int i, int i2, int i3, int i4, boolean z, p103.InterfaceC2153 interfaceC2153, p103.AbstractC2105 abstractC2105) throws java.lang.Throwable {
        p103.InterfaceC2153 interfaceC2154;
        p103.AbstractC2105 abstractC2106;
        java.io.IOException iOException;
        if (this.f4716 != null) {
            throw new java.lang.IllegalStateException("already connected");
        }
        java.util.List<p103.C2138> listM7742 = this.f4714.m7674().m7742();
        p024.C1036 c1036 = new p024.C1036(listM7742);
        if (this.f4714.m7674().m7747() == null) {
            if (!listM7742.contains(p103.C2138.f10189)) {
                throw new p024.C1035(new java.net.UnknownServiceException("CLEARTEXT communication not enabled for client"));
            }
            java.lang.String strM7704 = this.f4714.m7674().m7749().m7704();
            if (!p035.C1175.m5557().mo5540(strM7704)) {
                throw new p024.C1035(new java.net.UnknownServiceException("CLEARTEXT communication to " + strM7704 + " not permitted by network security policy"));
            }
        } else if (this.f4714.m7674().m7744().contains(p103.EnumC2152.H2_PRIOR_KNOWLEDGE)) {
            throw new p024.C1035(new java.net.UnknownServiceException("H2_PRIOR_KNOWLEDGE cannot be used with HTTPS"));
        }
        p024.C1035 c1035 = null;
        while (true) {
            try {
                if (this.f4714.m7673()) {
                    try {
                        m5058(i, i2, i3, interfaceC2153, abstractC2105);
                        interfaceC2154 = interfaceC2153;
                        abstractC2106 = abstractC2105;
                        try {
                            if (this.f4718 != null) {
                                break;
                            } else {
                                break;
                            }
                        } catch (java.io.IOException e) {
                            e = e;
                            iOException = e;
                            p011.C0866.m4451(this.f4723);
                            p011.C0866.m4451(this.f4718);
                            this.f4723 = null;
                            this.f4718 = null;
                            this.f4711 = null;
                            this.f4721 = null;
                            this.f4715 = null;
                            this.f4716 = null;
                            this.f4708 = null;
                            abstractC2106.m7629(interfaceC2154, this.f4714.m7675(), this.f4714.m7672(), null, iOException);
                            if (c1035 == null) {
                                c1035 = new p024.C1035(iOException);
                            } else {
                                c1035.m4979(iOException);
                            }
                            if (z) {
                                throw c1035;
                            }
                            if (c1036.m4980(iOException)) {
                                throw c1035;
                            }
                        }
                    } catch (java.io.IOException e2) {
                        e = e2;
                        interfaceC2154 = interfaceC2153;
                        abstractC2106 = abstractC2105;
                    }
                } else {
                    interfaceC2154 = interfaceC2153;
                    abstractC2106 = abstractC2105;
                    m5066(i, i2, interfaceC2154, abstractC2106);
                }
                try {
                    m5064(c1036, i4, interfaceC2154, abstractC2106);
                    abstractC2106.m7640(interfaceC2154, this.f4714.m7675(), this.f4714.m7672(), this.f4716);
                    break;
                } catch (java.io.IOException e3) {
                    e = e3;
                    iOException = e;
                    p011.C0866.m4451(this.f4723);
                    p011.C0866.m4451(this.f4718);
                    this.f4723 = null;
                    this.f4718 = null;
                    this.f4711 = null;
                    this.f4721 = null;
                    this.f4715 = null;
                    this.f4716 = null;
                    this.f4708 = null;
                    abstractC2106.m7629(interfaceC2154, this.f4714.m7675(), this.f4714.m7672(), null, iOException);
                    if (c1035 == null) {
                        c1035 = new p024.C1035(iOException);
                    } else {
                        c1035.m4979(iOException);
                    }
                    if (z) {
                        throw c1035;
                    }
                    if (c1036.m4980(iOException)) {
                        throw c1035;
                    }
                }
            } catch (java.io.IOException e4) {
                e = e4;
                interfaceC2154 = interfaceC2153;
                abstractC2106 = abstractC2105;
            }
        }
        if (this.f4714.m7673() && this.f4718 == null) {
            throw new p024.C1035(new java.net.ProtocolException("Too many tunnel connections attempted: 21"));
        }
        if (this.f4708 != null) {
            synchronized (this.f4713) {
                this.f4710 = this.f4708.m5910();
            }
        }
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean m5062(p103.C2126 c2126, @javax.annotation.Nullable java.util.List<p103.C2117> list) {
        if (this.f4709.size() >= this.f4710 || this.f4717 || !p011.AbstractC0864.f3754.mo4449(this.f4714.m7674(), c2126)) {
            return false;
        }
        if (c2126.m7749().m7704().equals(m5063().m7674().m7749().m7704())) {
            return true;
        }
        if (this.f4708 == null || list == null || !m5047(list) || c2126.m7751() != p037.C1192.f5129 || !m5059(c2126.m7749())) {
            return false;
        }
        try {
            c2126.m7745().m7732(c2126.m7749().m7704(), m5060().m7766());
            return true;
        } catch (javax.net.ssl.SSLPeerUnverifiedException unused) {
            return false;
        }
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public p103.C2117 m5063() {
        return this.f4714;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final void m5064(p024.C1036 c1036, int i, p103.InterfaceC2153 interfaceC2153, p103.AbstractC2105 abstractC2105) throws java.lang.Throwable {
        if (this.f4714.m7674().m7747() != null) {
            abstractC2105.m7622(interfaceC2153);
            m5054(c1036);
            abstractC2105.m7630(interfaceC2153, this.f4715);
            if (this.f4716 == p103.EnumC2152.HTTP_2) {
                m5057(i);
                return;
            }
            return;
        }
        java.util.List<p103.EnumC2152> listM7744 = this.f4714.m7674().m7744();
        p103.EnumC2152 enumC2152 = p103.EnumC2152.H2_PRIOR_KNOWLEDGE;
        if (!listM7744.contains(enumC2152)) {
            this.f4723 = this.f4718;
            this.f4716 = p103.EnumC2152.HTTP_1_1;
        } else {
            this.f4723 = this.f4718;
            this.f4716 = enumC2152;
            m5057(i);
        }
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public boolean m5065(boolean z) {
        if (this.f4723.isClosed() || this.f4723.isInputShutdown() || this.f4723.isOutputShutdown()) {
            return false;
        }
        p046.C1271 c1271 = this.f4708;
        if (c1271 != null) {
            return c1271.m5917(java.lang.System.nanoTime());
        }
        if (z) {
            try {
                int soTimeout = this.f4723.getSoTimeout();
                try {
                    this.f4723.setSoTimeout(1);
                    if (this.f4711.mo5109()) {
                        this.f4723.setSoTimeout(soTimeout);
                        return false;
                    }
                    this.f4723.setSoTimeout(soTimeout);
                    return true;
                } catch (java.lang.Throwable th) {
                    this.f4723.setSoTimeout(soTimeout);
                    throw th;
                }
            } catch (java.net.SocketTimeoutException unused) {
            } catch (java.io.IOException unused2) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final void m5066(int i, int i2, p103.InterfaceC2153 interfaceC2153, p103.AbstractC2105 abstractC2105) throws java.io.IOException {
        java.net.Proxy proxyM7672 = this.f4714.m7672();
        this.f4718 = (proxyM7672.type() == java.net.Proxy.Type.DIRECT || proxyM7672.type() == java.net.Proxy.Type.HTTP) ? this.f4714.m7674().m7750().createSocket() : new java.net.Socket(proxyM7672);
        abstractC2105.m7633(interfaceC2153, this.f4714.m7675(), proxyM7672);
        this.f4718.setSoTimeout(i2);
        try {
            p035.C1175.m5557().mo5532(this.f4718, this.f4714.m7675(), i);
            try {
                this.f4711 = p027.C1078.m5188(p027.C1078.m5195(this.f4718));
                this.f4721 = p027.C1078.m5191(p027.C1078.m5192(this.f4718));
            } catch (java.lang.NullPointerException e) {
                if ("throw with null exception".equals(e.getMessage())) {
                    throw new java.io.IOException(e);
                }
            }
        } catch (java.net.ConnectException e2) {
            java.net.ConnectException connectException = new java.net.ConnectException("Failed to connect to " + this.f4714.m7675());
            connectException.initCause(e2);
            throw connectException;
        }
    }
}
