package p103;

/* JADX INFO: renamed from: 㝨.わ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2127 extends p103.AbstractC2129 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final p103.C2111 f10166 = p103.C2111.m7660("application/x-www-form-urlencoded");

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.util.List<java.lang.String> f10167;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.util.List<java.lang.String> f10168;

    /* JADX INFO: renamed from: 㝨.わ$Ⲩ, reason: contains not printable characters */
    public static final class C2128 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.util.List<java.lang.String> f10169;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        @javax.annotation.Nullable
        public final java.nio.charset.Charset f10170;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.util.List<java.lang.String> f10171;

        public C2128() {
            this(null);
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p103.C2127 m7756() {
            return new p103.C2127(this.f10171, this.f10169);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public p103.C2127.C2128 m7757(java.lang.String str, java.lang.String str2) {
            if (str == null) {
                throw new java.lang.NullPointerException("name == null");
            }
            if (str2 == null) {
                throw new java.lang.NullPointerException("value == null");
            }
            this.f10171.add(p103.C2118.m7681(str, " \"':;<=>@[]^`{}|/\\?#&!$(),~", false, false, true, true, this.f10170));
            this.f10169.add(p103.C2118.m7681(str2, " \"':;<=>@[]^`{}|/\\?#&!$(),~", false, false, true, true, this.f10170));
            return this;
        }

        public C2128(@javax.annotation.Nullable java.nio.charset.Charset charset) {
            this.f10171 = new java.util.ArrayList();
            this.f10169 = new java.util.ArrayList();
            this.f10170 = charset;
        }
    }

    public C2127(java.util.List<java.lang.String> list, java.util.List<java.lang.String> list2) {
        this.f10168 = p011.C0866.m4473(list);
        this.f10167 = p011.C0866.m4473(list2);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final long m7752(@javax.annotation.Nullable p027.InterfaceC1077 interfaceC1077, boolean z) {
        p027.C1065 c1065 = z ? new p027.C1065() : interfaceC1077.mo5127();
        int size = this.f10168.size();
        for (int i = 0; i < size; i++) {
            if (i > 0) {
                c1065.writeByte(38);
            }
            c1065.mo5128(this.f10168.get(i));
            c1065.writeByte(61);
            c1065.mo5128(this.f10167.get(i));
        }
        if (!z) {
            return 0L;
        }
        long size2 = c1065.size();
        c1065.m5151();
        return size2;
    }

    @Override // p103.AbstractC2129
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p103.C2111 mo7753() {
        return f10166;
    }

    @Override // p103.AbstractC2129
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public long mo7754() {
        return m7752(null, true);
    }

    @Override // p103.AbstractC2129
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void mo7755(p027.InterfaceC1077 interfaceC1077) {
        m7752(interfaceC1077, false);
    }
}
