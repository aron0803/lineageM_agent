package p111;

/* JADX INFO: renamed from: 㪕.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2249 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final int f10486;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p111.InterfaceC2268 f10487;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.util.Locale f10488;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final p145.AbstractC2779 f10489;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p111.InterfaceC2273 f10490;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final java.lang.Integer f10491;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final boolean f10492;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p145.AbstractC2778 f10493;

    public C2249(p111.InterfaceC2273 interfaceC2273, p111.InterfaceC2268 interfaceC2268) {
        this.f10490 = interfaceC2273;
        this.f10487 = interfaceC2268;
        this.f10488 = null;
        this.f10492 = false;
        this.f10493 = null;
        this.f10489 = null;
        this.f10491 = null;
        this.f10486 = 2000;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m8073(java.lang.Appendable appendable, p145.InterfaceC2766 interfaceC2766) {
        m8081(appendable, p145.C2775.m9839(interfaceC2766), p145.C2775.m9837(interfaceC2766));
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public p111.C2249 m8074() {
        return m8076(p145.AbstractC2779.f11846);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public void m8075(java.lang.Appendable appendable, p145.InterfaceC2786 interfaceC2786) {
        p111.InterfaceC2273 interfaceC2273M8082 = m8082();
        if (interfaceC2786 == null) {
            throw new java.lang.IllegalArgumentException("The partial must not be null");
        }
        interfaceC2273M8082.mo8066(appendable, interfaceC2786, this.f10488);
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public p111.C2249 m8076(p145.AbstractC2779 abstractC2779) {
        return this.f10489 == abstractC2779 ? this : new p111.C2249(this.f10490, this.f10487, this.f10488, false, this.f10493, abstractC2779, this.f10491, this.f10486);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p111.InterfaceC2268 m8077() {
        return this.f10487;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p111.InterfaceC2273 m8078() {
        return this.f10490;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public java.lang.String m8079(p145.InterfaceC2786 interfaceC2786) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder(m8082().mo8067());
        try {
            m8075(sb, interfaceC2786);
        } catch (java.io.IOException unused) {
        }
        return sb.toString();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p111.InterfaceC2269 m8080() {
        return p111.C2270.m8165(this.f10487);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final void m8081(java.lang.Appendable appendable, long j, p145.AbstractC2778 abstractC2778) {
        long j2 = j;
        p111.InterfaceC2273 interfaceC2273M8082 = m8082();
        p145.AbstractC2778 abstractC2778M8084 = m8084(abstractC2778);
        p145.AbstractC2779 abstractC2779Mo5349 = abstractC2778M8084.mo5349();
        int iMo5786 = abstractC2779Mo5349.mo5786(j2);
        long j3 = iMo5786;
        long j4 = j2 + j3;
        if ((j2 ^ j4) >= 0 || (j3 ^ j2) < 0) {
            j2 = j4;
        } else {
            abstractC2779Mo5349 = p145.AbstractC2779.f11846;
            iMo5786 = 0;
        }
        interfaceC2273M8082.mo8065(appendable, j2, abstractC2778M8084.mo5347(), iMo5786, abstractC2779Mo5349, this.f10488);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final p111.InterfaceC2273 m8082() {
        p111.InterfaceC2273 interfaceC2273 = this.f10490;
        if (interfaceC2273 != null) {
            return interfaceC2273;
        }
        throw new java.lang.UnsupportedOperationException("Printing not supported");
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public long m8083(java.lang.String str) {
        return new p111.C2274(0L, m8084(this.f10493), this.f10488, this.f10491, this.f10486).m8257(m8085(), str);
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final p145.AbstractC2778 m8084(p145.AbstractC2778 abstractC2778) {
        p145.AbstractC2778 abstractC2778M9836 = p145.C2775.m9836(abstractC2778);
        p145.AbstractC2778 abstractC2779 = this.f10493;
        if (abstractC2779 != null) {
            abstractC2778M9836 = abstractC2779;
        }
        p145.AbstractC2779 abstractC27710 = this.f10489;
        return abstractC27710 != null ? abstractC2778M9836.mo5342(abstractC27710) : abstractC2778M9836;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final p111.InterfaceC2268 m8085() {
        p111.InterfaceC2268 interfaceC2268 = this.f10487;
        if (interfaceC2268 != null) {
            return interfaceC2268;
        }
        throw new java.lang.UnsupportedOperationException("Parsing not supported");
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public p111.C2249 m8086(p145.AbstractC2778 abstractC2778) {
        return this.f10493 == abstractC2778 ? this : new p111.C2249(this.f10490, this.f10487, this.f10488, this.f10492, abstractC2778, this.f10489, this.f10491, this.f10486);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.lang.String m8087(p145.InterfaceC2766 interfaceC2766) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder(m8082().mo8067());
        try {
            m8073(sb, interfaceC2766);
        } catch (java.io.IOException unused) {
        }
        return sb.toString();
    }

    public C2249(p111.InterfaceC2273 interfaceC2273, p111.InterfaceC2268 interfaceC2268, java.util.Locale locale, boolean z, p145.AbstractC2778 abstractC2778, p145.AbstractC2779 abstractC2779, java.lang.Integer num, int i) {
        this.f10490 = interfaceC2273;
        this.f10487 = interfaceC2268;
        this.f10488 = locale;
        this.f10492 = z;
        this.f10493 = abstractC2778;
        this.f10489 = abstractC2779;
        this.f10491 = num;
        this.f10486 = i;
    }
}
