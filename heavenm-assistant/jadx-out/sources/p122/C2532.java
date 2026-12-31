package p122;

/* JADX INFO: renamed from: 㶮.䅮, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2532 implements p103.InterfaceC2124 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p103.C2100 f11092;

    public C2532(p103.C2100 c2100) {
        this.f11092 = c2100;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p103.C2108 m9064(p103.C2146 c2146, @javax.annotation.Nullable p103.C2117 c2117) throws java.net.ProtocolException {
        java.lang.String strM7839;
        p103.C2118 c2118M7701;
        if (c2146 == null) {
            throw new java.lang.IllegalStateException();
        }
        int iM7843 = c2146.m7843();
        java.lang.String strM7645 = c2146.m7847().m7645();
        if (iM7843 == 307 || iM7843 == 308) {
            if (!strM7645.equals("GET") && !strM7645.equals("HEAD")) {
                return null;
            }
        } else {
            if (iM7843 == 401) {
                return this.f11092.m7592().mo7671(c2117, c2146);
            }
            if (iM7843 == 503) {
                if ((c2146.m7850() == null || c2146.m7850().m7843() != 503) && m9066(c2146, Integer.MAX_VALUE) == 0) {
                    return c2146.m7847();
                }
                return null;
            }
            if (iM7843 == 407) {
                if ((c2117 != null ? c2117.m7672() : this.f11092.m7588()).type() == java.net.Proxy.Type.HTTP) {
                    return this.f11092.m7591().mo7671(c2117, c2146);
                }
                throw new java.net.ProtocolException("Received HTTP_PROXY_AUTH (407) code while not using proxy");
            }
            if (iM7843 == 408) {
                if (!this.f11092.m7578()) {
                    return null;
                }
                p103.AbstractC2129 abstractC2129M7646 = c2146.m7847().m7646();
                if (abstractC2129M7646 != null && abstractC2129M7646.m7760()) {
                    return null;
                }
                if ((c2146.m7850() == null || c2146.m7850().m7843() != 408) && m9066(c2146, 0) <= 0) {
                    return c2146.m7847();
                }
                return null;
            }
            switch (iM7843) {
                case 300:
                case 301:
                case 302:
                case 303:
                    break;
                default:
                    return null;
            }
        }
        if (!this.f11092.m7599() || (strM7839 = c2146.m7839("Location")) == null || (c2118M7701 = c2146.m7847().m7642().m7701(strM7839)) == null) {
            return null;
        }
        if (!c2118M7701.m7692().equals(c2146.m7847().m7642().m7692()) && !this.f11092.m7602()) {
            return null;
        }
        p103.C2108.C2109 c2109M7647 = c2146.m7847().m7647();
        if (p122.C2526.m9054(strM7645)) {
            boolean zM9053 = p122.C2526.m9053(strM7645);
            if (p122.C2526.m9052(strM7645)) {
                c2109M7647.m7656("GET", null);
            } else {
                c2109M7647.m7656(strM7645, zM9053 ? c2146.m7847().m7646() : null);
            }
            if (!zM9053) {
                c2109M7647.m7653("Transfer-Encoding");
                c2109M7647.m7653("Content-Length");
                c2109M7647.m7653("Content-Type");
            }
        }
        if (!p011.C0866.m4471(c2146.m7847().m7642(), c2118M7701)) {
            c2109M7647.m7653("Authorization");
        }
        return c2109M7647.m7650(c2118M7701).m7654();
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final boolean m9065(java.io.IOException iOException, boolean z) {
        if (iOException instanceof java.net.ProtocolException) {
            return false;
        }
        if (iOException instanceof java.io.InterruptedIOException) {
            return (iOException instanceof java.net.SocketTimeoutException) && !z;
        }
        return (((iOException instanceof javax.net.ssl.SSLHandshakeException) && (iOException.getCause() instanceof java.security.cert.CertificateException)) || (iOException instanceof javax.net.ssl.SSLPeerUnverifiedException)) ? false : true;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final int m9066(p103.C2146 c2146, int i) {
        java.lang.String strM7839 = c2146.m7839("Retry-After");
        if (strM7839 == null) {
            return i;
        }
        if (strM7839.matches("\\d+")) {
            return java.lang.Integer.valueOf(strM7839).intValue();
        }
        return Integer.MAX_VALUE;
    }

    @Override // p103.InterfaceC2124
    /* JADX INFO: renamed from: Ⲩ */
    public p103.C2146 mo5001(p103.InterfaceC2124.InterfaceC2125 interfaceC2125) throws java.io.IOException {
        p103.C2108 c2108Mo7738 = interfaceC2125.mo7738();
        p122.C2528 c2528 = (p122.C2528) interfaceC2125;
        p024.C1043 c1043M9057 = c2528.m9057();
        int i = 0;
        p103.C2146 c2146 = null;
        while (true) {
            c1043M9057.m5024(c2108Mo7738);
            if (c1043M9057.m5012()) {
                throw new java.io.IOException("Canceled");
            }
            try {
                try {
                    p103.C2146 c2146M9059 = c2528.m9059(c2108Mo7738, c1043M9057, null);
                    if (c2146 != null) {
                        c2146M9059 = c2146M9059.m7846().m7857(c2146.m7846().m7858(null).m7859()).m7859();
                    }
                    c2146 = c2146M9059;
                    p024.C1037 c1037Mo4445 = p011.AbstractC0864.f3754.mo4445(c2146);
                    p103.C2108 c2108M9064 = m9064(c2146, c1037Mo4445 != null ? c1037Mo4445.m4989().m5063() : null);
                    if (c2108M9064 != null) {
                        p103.AbstractC2129 abstractC2129M7646 = c2108M9064.m7646();
                        if (abstractC2129M7646 == null || !abstractC2129M7646.m7760()) {
                            p011.C0866.m4475(c2146.m7840());
                            if (c1043M9057.m5009()) {
                                c1037Mo4445.m4998();
                            }
                            i++;
                            if (i > 20) {
                                throw new java.net.ProtocolException("Too many follow-up requests: " + i);
                            }
                            c2108Mo7738 = c2108M9064;
                        }
                    } else if (c1037Mo4445 != null && c1037Mo4445.m4983()) {
                        c1043M9057.m5011();
                    }
                    return c2146;
                } catch (java.io.IOException e) {
                    if (!m9067(e, c1043M9057, !(e instanceof p046.C1288), c2108Mo7738)) {
                        throw e;
                    }
                    c1043M9057.m5016();
                } catch (p024.C1035 e2) {
                    if (!m9067(e2.m4978(), c1043M9057, false, c2108Mo7738)) {
                        throw e2.m4977();
                    }
                    c1043M9057.m5016();
                }
            } catch (java.lang.Throwable th) {
                c1043M9057.m5016();
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final boolean m9067(java.io.IOException iOException, p024.C1043 c1043, boolean z, p103.C2108 c2108) {
        if (this.f11092.m7578()) {
            return !(z && m9068(iOException, c2108)) && m9065(iOException, z) && c1043.m5015();
        }
        return false;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final boolean m9068(java.io.IOException iOException, p103.C2108 c2108) {
        p103.AbstractC2129 abstractC2129M7646 = c2108.m7646();
        return (abstractC2129M7646 != null && abstractC2129M7646.m7760()) || (iOException instanceof java.io.FileNotFoundException);
    }
}
