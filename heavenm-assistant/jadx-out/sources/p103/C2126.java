package p103;

/* JADX INFO: renamed from: 㝨.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2126 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    @javax.annotation.Nullable
    public final java.net.Proxy f10155;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    @javax.annotation.Nullable
    public final javax.net.ssl.SSLSocketFactory f10156;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p103.InterfaceC2104 f10157;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final javax.net.SocketFactory f10158;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final java.util.List<p103.C2138> f10159;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p103.C2118 f10160;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final java.net.ProxySelector f10161;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    @javax.annotation.Nullable
    public final p103.C2121 f10162;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p103.InterfaceC2120 f10163;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    @javax.annotation.Nullable
    public final javax.net.ssl.HostnameVerifier f10164;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final java.util.List<p103.EnumC2152> f10165;

    public C2126(java.lang.String str, int i, p103.InterfaceC2104 interfaceC2104, javax.net.SocketFactory socketFactory, @javax.annotation.Nullable javax.net.ssl.SSLSocketFactory sSLSocketFactory, @javax.annotation.Nullable javax.net.ssl.HostnameVerifier hostnameVerifier, @javax.annotation.Nullable p103.C2121 c2121, p103.InterfaceC2120 interfaceC2120, @javax.annotation.Nullable java.net.Proxy proxy, java.util.List<p103.EnumC2152> list, java.util.List<p103.C2138> list2, java.net.ProxySelector proxySelector) {
        this.f10160 = new p103.C2118.C2119().m7723(sSLSocketFactory != null ? "https" : "http").m7725(str).m7722(i).m7717();
        if (interfaceC2104 == null) {
            throw new java.lang.NullPointerException("dns == null");
        }
        this.f10157 = interfaceC2104;
        if (socketFactory == null) {
            throw new java.lang.NullPointerException("socketFactory == null");
        }
        this.f10158 = socketFactory;
        if (interfaceC2120 == null) {
            throw new java.lang.NullPointerException("proxyAuthenticator == null");
        }
        this.f10163 = interfaceC2120;
        if (list == null) {
            throw new java.lang.NullPointerException("protocols == null");
        }
        this.f10165 = p011.C0866.m4473(list);
        if (list2 == null) {
            throw new java.lang.NullPointerException("connectionSpecs == null");
        }
        this.f10159 = p011.C0866.m4473(list2);
        if (proxySelector == null) {
            throw new java.lang.NullPointerException("proxySelector == null");
        }
        this.f10161 = proxySelector;
        this.f10155 = proxy;
        this.f10156 = sSLSocketFactory;
        this.f10164 = hostnameVerifier;
        this.f10162 = c2121;
    }

    public boolean equals(@javax.annotation.Nullable java.lang.Object obj) {
        if (!(obj instanceof p103.C2126)) {
            return false;
        }
        p103.C2126 c2126 = (p103.C2126) obj;
        return this.f10160.equals(c2126.f10160) && m7748(c2126);
    }

    public int hashCode() {
        return ((((((((((((((((((527 + this.f10160.hashCode()) * 31) + this.f10157.hashCode()) * 31) + this.f10163.hashCode()) * 31) + this.f10165.hashCode()) * 31) + this.f10159.hashCode()) * 31) + this.f10161.hashCode()) * 31) + java.util.Objects.hashCode(this.f10155)) * 31) + java.util.Objects.hashCode(this.f10156)) * 31) + java.util.Objects.hashCode(this.f10164)) * 31) + java.util.Objects.hashCode(this.f10162);
    }

    public java.lang.String toString() {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        sb.append("Address{");
        sb.append(this.f10160.m7704());
        sb.append(":");
        sb.append(this.f10160.m7693());
        if (this.f10155 != null) {
            sb.append(", proxy=");
            sb.append(this.f10155);
        } else {
            sb.append(", proxySelector=");
            sb.append(this.f10161);
        }
        sb.append("}");
        return sb.toString();
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public p103.InterfaceC2120 m7740() {
        return this.f10163;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public java.net.ProxySelector m7741() {
        return this.f10161;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.util.List<p103.C2138> m7742() {
        return this.f10159;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p103.InterfaceC2104 m7743() {
        return this.f10157;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public java.util.List<p103.EnumC2152> m7744() {
        return this.f10165;
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p103.C2121 m7745() {
        return this.f10162;
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public java.net.Proxy m7746() {
        return this.f10155;
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public javax.net.ssl.SSLSocketFactory m7747() {
        return this.f10156;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean m7748(p103.C2126 c2126) {
        return this.f10157.equals(c2126.f10157) && this.f10163.equals(c2126.f10163) && this.f10165.equals(c2126.f10165) && this.f10159.equals(c2126.f10159) && this.f10161.equals(c2126.f10161) && java.util.Objects.equals(this.f10155, c2126.f10155) && java.util.Objects.equals(this.f10156, c2126.f10156) && java.util.Objects.equals(this.f10164, c2126.f10164) && java.util.Objects.equals(this.f10162, c2126.f10162) && m7749().m7693() == c2126.m7749().m7693();
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public p103.C2118 m7749() {
        return this.f10160;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public javax.net.SocketFactory m7750() {
        return this.f10158;
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public javax.net.ssl.HostnameVerifier m7751() {
        return this.f10164;
    }
}
