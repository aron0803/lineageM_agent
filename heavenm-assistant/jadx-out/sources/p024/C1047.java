package p024;

/* JADX INFO: renamed from: ᆃ.䅮, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1047 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final java.util.List<p103.C2117> f4698;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p024.C1034 f4699;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p103.InterfaceC2153 f4700;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f4701;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p103.C2126 f4702;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public java.util.List<java.net.InetSocketAddress> f4703;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p103.AbstractC2105 f4704;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.util.List<java.net.Proxy> f4705;

    /* JADX INFO: renamed from: ᆃ.䅮$Ⲩ, reason: contains not printable characters */
    public static final class C1048 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f4706 = 0;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.util.List<p103.C2117> f4707;

        public C1048(java.util.List<p103.C2117> list) {
            this.f4707 = list;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public boolean m5042() {
            return this.f4706 < this.f4707.size();
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p103.C2117 m5043() {
            if (!m5042()) {
                throw new java.util.NoSuchElementException();
            }
            java.util.List<p103.C2117> list = this.f4707;
            int i = this.f4706;
            this.f4706 = i + 1;
            return list.get(i);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public java.util.List<p103.C2117> m5044() {
            return new java.util.ArrayList(this.f4707);
        }
    }

    public C1047(p103.C2126 c2126, p024.C1034 c1034, p103.InterfaceC2153 interfaceC2153, p103.AbstractC2105 abstractC2105) {
        java.util.List list = java.util.Collections.EMPTY_LIST;
        this.f4705 = list;
        this.f4703 = list;
        this.f4698 = new java.util.ArrayList();
        this.f4702 = c2126;
        this.f4699 = c1034;
        this.f4700 = interfaceC2153;
        this.f4704 = abstractC2105;
        m5039(c2126.m7749(), c2126.m7746());
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.String m5035(java.net.InetSocketAddress inetSocketAddress) {
        java.net.InetAddress address = inetSocketAddress.getAddress();
        return address == null ? inetSocketAddress.getHostName() : address.getHostAddress();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean m5036() {
        return m5037() || !this.f4698.isEmpty();
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final boolean m5037() {
        return this.f4701 < this.f4705.size();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final void m5038(java.net.Proxy proxy) throws java.net.SocketException, java.net.UnknownHostException {
        java.lang.String strM7704;
        int iM7693;
        this.f4703 = new java.util.ArrayList();
        if (proxy.type() == java.net.Proxy.Type.DIRECT || proxy.type() == java.net.Proxy.Type.SOCKS) {
            strM7704 = this.f4702.m7749().m7704();
            iM7693 = this.f4702.m7749().m7693();
        } else {
            java.net.SocketAddress socketAddressAddress = proxy.address();
            if (!(socketAddressAddress instanceof java.net.InetSocketAddress)) {
                throw new java.lang.IllegalArgumentException("Proxy.address() is not an InetSocketAddress: " + socketAddressAddress.getClass());
            }
            java.net.InetSocketAddress inetSocketAddress = (java.net.InetSocketAddress) socketAddressAddress;
            strM7704 = m5035(inetSocketAddress);
            iM7693 = inetSocketAddress.getPort();
        }
        if (iM7693 < 1 || iM7693 > 65535) {
            throw new java.net.SocketException("No route to " + strM7704 + ":" + iM7693 + "; port is out of range");
        }
        if (proxy.type() == java.net.Proxy.Type.SOCKS) {
            this.f4703.add(java.net.InetSocketAddress.createUnresolved(strM7704, iM7693));
            return;
        }
        this.f4704.m7635(this.f4700, strM7704);
        java.util.List<java.net.InetAddress> listMo7616 = this.f4702.m7743().mo7616(strM7704);
        if (listMo7616.isEmpty()) {
            throw new java.net.UnknownHostException(this.f4702.m7743() + " returned no addresses for " + strM7704);
        }
        this.f4704.m7638(this.f4700, strM7704, listMo7616);
        int size = listMo7616.size();
        for (int i = 0; i < size; i++) {
            this.f4703.add(new java.net.InetSocketAddress(listMo7616.get(i), iM7693));
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final void m5039(p103.C2118 c2118, java.net.Proxy proxy) {
        if (proxy != null) {
            this.f4705 = java.util.Collections.singletonList(proxy);
        } else {
            java.util.List<java.net.Proxy> listSelect = this.f4702.m7741().select(c2118.m7697());
            this.f4705 = (listSelect == null || listSelect.isEmpty()) ? p011.C0866.m4476(java.net.Proxy.NO_PROXY) : p011.C0866.m4473(listSelect);
        }
        this.f4701 = 0;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p024.C1047.C1048 m5040() throws java.net.SocketException, java.net.UnknownHostException {
        if (!m5036()) {
            throw new java.util.NoSuchElementException();
        }
        java.util.ArrayList arrayList = new java.util.ArrayList();
        while (m5037()) {
            java.net.Proxy proxyM5041 = m5041();
            int size = this.f4703.size();
            for (int i = 0; i < size; i++) {
                p103.C2117 c2117 = new p103.C2117(this.f4702, proxyM5041, this.f4703.get(i));
                if (this.f4699.m4975(c2117)) {
                    this.f4698.add(c2117);
                } else {
                    arrayList.add(c2117);
                }
            }
            if (!arrayList.isEmpty()) {
                break;
            }
        }
        if (arrayList.isEmpty()) {
            arrayList.addAll(this.f4698);
            this.f4698.clear();
        }
        return new p024.C1047.C1048(arrayList);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final java.net.Proxy m5041() throws java.net.SocketException, java.net.UnknownHostException {
        if (m5037()) {
            java.util.List<java.net.Proxy> list = this.f4705;
            int i = this.f4701;
            this.f4701 = i + 1;
            java.net.Proxy proxy = list.get(i);
            m5038(proxy);
            return proxy;
        }
        throw new java.net.SocketException("No route to " + this.f4702.m7749().m7704() + "; exhausted proxy configurations: " + this.f4705);
    }
}
