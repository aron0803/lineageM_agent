package p114;

/* JADX INFO: renamed from: 㭈.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2366 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.view.animation.Interpolator f10889;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p116.InterfaceC2462 f10892;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean f10893;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public long f10888 = -1;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final p116.C2396 f10890 = new p114.C2366.C2367();

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.util.ArrayList<p116.C2473> f10891 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: 㭈.Խ$Ⲩ, reason: contains not printable characters */
    public class C2367 extends p116.C2396 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean f10896 = false;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f10894 = 0;

        public C2367() {
        }

        @Override // p116.InterfaceC2462
        /* JADX INFO: renamed from: ᡋ */
        public void mo658(android.view.View view) {
            int i = this.f10894 + 1;
            this.f10894 = i;
            if (i == p114.C2366.this.f10891.size()) {
                p116.InterfaceC2462 interfaceC2462 = p114.C2366.this.f10892;
                if (interfaceC2462 != null) {
                    interfaceC2462.mo658(null);
                }
                m8565();
            }
        }

        @Override // p116.C2396, p116.InterfaceC2462
        /* JADX INFO: renamed from: ⰼ */
        public void mo659(android.view.View view) {
            if (this.f10896) {
                return;
            }
            this.f10896 = true;
            p116.InterfaceC2462 interfaceC2462 = p114.C2366.this.f10892;
            if (interfaceC2462 != null) {
                interfaceC2462.mo659(null);
            }
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public void m8565() {
            this.f10894 = 0;
            this.f10896 = false;
            p114.C2366.this.m8558();
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m8557() {
        if (this.f10893) {
            return;
        }
        java.util.ArrayList<p116.C2473> arrayList = this.f10891;
        int size = arrayList.size();
        int i = 0;
        while (i < size) {
            p116.C2473 c2473 = arrayList.get(i);
            i++;
            p116.C2473 c2474 = c2473;
            long j = this.f10888;
            if (j >= 0) {
                c2474.m8945(j);
            }
            android.view.animation.Interpolator interpolator = this.f10889;
            if (interpolator != null) {
                c2474.m8947(interpolator);
            }
            if (this.f10892 != null) {
                c2474.m8941(this.f10890);
            }
            c2474.m8946();
        }
        this.f10893 = true;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m8558() {
        this.f10893 = false;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p114.C2366 m8559(p116.C2473 c2473) {
        if (!this.f10893) {
            this.f10891.add(c2473);
        }
        return this;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p114.C2366 m8560(android.view.animation.Interpolator interpolator) {
        if (!this.f10893) {
            this.f10889 = interpolator;
        }
        return this;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m8561() {
        if (this.f10893) {
            java.util.ArrayList<p116.C2473> arrayList = this.f10891;
            int size = arrayList.size();
            int i = 0;
            while (i < size) {
                p116.C2473 c2473 = arrayList.get(i);
                i++;
                c2473.m8939();
            }
            this.f10893 = false;
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public p114.C2366 m8562(p116.InterfaceC2462 interfaceC2462) {
        if (!this.f10893) {
            this.f10892 = interfaceC2462;
        }
        return this;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p114.C2366 m8563(p116.C2473 c2473, p116.C2473 c2474) {
        this.f10891.add(c2473);
        c2474.m8937(c2473.m8940());
        this.f10891.add(c2474);
        return this;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public p114.C2366 m8564(long j) {
        if (!this.f10893) {
            this.f10888 = j;
        }
        return this;
    }
}
