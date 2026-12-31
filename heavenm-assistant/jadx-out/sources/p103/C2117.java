package p103;

/* JADX INFO: renamed from: 㝨.ᯤ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2117 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.net.Proxy f10125;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.net.InetSocketAddress f10126;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p103.C2126 f10127;

    public C2117(p103.C2126 c2126, java.net.Proxy proxy, java.net.InetSocketAddress inetSocketAddress) {
        if (c2126 == null) {
            throw new java.lang.NullPointerException("address == null");
        }
        if (proxy == null) {
            throw new java.lang.NullPointerException("proxy == null");
        }
        if (inetSocketAddress == null) {
            throw new java.lang.NullPointerException("inetSocketAddress == null");
        }
        this.f10127 = c2126;
        this.f10125 = proxy;
        this.f10126 = inetSocketAddress;
    }

    public boolean equals(@javax.annotation.Nullable java.lang.Object obj) {
        if (!(obj instanceof p103.C2117)) {
            return false;
        }
        p103.C2117 c2117 = (p103.C2117) obj;
        return c2117.f10127.equals(this.f10127) && c2117.f10125.equals(this.f10125) && c2117.f10126.equals(this.f10126);
    }

    public int hashCode() {
        return ((((527 + this.f10127.hashCode()) * 31) + this.f10125.hashCode()) * 31) + this.f10126.hashCode();
    }

    public java.lang.String toString() {
        return "Route{" + this.f10126 + "}";
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.net.Proxy m7672() {
        return this.f10125;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean m7673() {
        return this.f10127.f10156 != null && this.f10125.type() == java.net.Proxy.Type.HTTP;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p103.C2126 m7674() {
        return this.f10127;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.net.InetSocketAddress m7675() {
        return this.f10126;
    }
}
