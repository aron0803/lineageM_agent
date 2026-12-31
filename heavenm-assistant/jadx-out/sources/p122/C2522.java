package p122;

/* JADX INFO: renamed from: 㶮.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2522 extends p103.AbstractC2133 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    @javax.annotation.Nullable
    public final java.lang.String f11071;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final long f11072;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p027.InterfaceC1085 f11073;

    public C2522(@javax.annotation.Nullable java.lang.String str, long j, p027.InterfaceC1085 interfaceC1085) {
        this.f11071 = str;
        this.f11072 = j;
        this.f11073 = interfaceC1085;
    }

    @Override // p103.AbstractC2133
    /* JADX INFO: renamed from: խ */
    public p103.C2111 mo7770() {
        java.lang.String str = this.f11071;
        if (str != null) {
            return p103.C2111.m7661(str);
        }
        return null;
    }

    @Override // p103.AbstractC2133
    /* JADX INFO: renamed from: ᐂ */
    public long mo7772() {
        return this.f11072;
    }

    @Override // p103.AbstractC2133
    /* JADX INFO: renamed from: 㾾 */
    public p027.InterfaceC1085 mo7774() {
        return this.f11073;
    }
}
