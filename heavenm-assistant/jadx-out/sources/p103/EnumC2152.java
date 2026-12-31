package p103;

/* JADX INFO: renamed from: 㝨.䇄, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public enum EnumC2152 {
    HTTP_1_0("http/1.0"),
    HTTP_1_1("http/1.1"),
    SPDY_3("spdy/3.1"),
    HTTP_2("h2"),
    H2_PRIOR_KNOWLEDGE("h2_prior_knowledge"),
    QUIC("quic");


    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.String f10279;

    EnumC2152(java.lang.String str) {
        this.f10279 = str;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p103.EnumC2152 m7872(java.lang.String str) throws java.io.IOException {
        p103.EnumC2152 enumC2152 = HTTP_1_0;
        if (str.equals(enumC2152.f10279)) {
            return enumC2152;
        }
        p103.EnumC2152 enumC2153 = HTTP_1_1;
        if (str.equals(enumC2153.f10279)) {
            return enumC2153;
        }
        p103.EnumC2152 enumC2154 = H2_PRIOR_KNOWLEDGE;
        if (str.equals(enumC2154.f10279)) {
            return enumC2154;
        }
        p103.EnumC2152 enumC2155 = HTTP_2;
        if (str.equals(enumC2155.f10279)) {
            return enumC2155;
        }
        p103.EnumC2152 enumC2156 = SPDY_3;
        if (str.equals(enumC2156.f10279)) {
            return enumC2156;
        }
        p103.EnumC2152 enumC2157 = QUIC;
        if (str.equals(enumC2157.f10279)) {
            return enumC2157;
        }
        throw new java.io.IOException("Unexpected protocol: " + str);
    }

    @Override // java.lang.Enum
    public java.lang.String toString() {
        return this.f10279;
    }
}
