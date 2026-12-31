package p111;

/* JADX INFO: renamed from: 㪕.㿊, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2270 implements p111.InterfaceC2269, p111.InterfaceC2268 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p111.InterfaceC2268 f10534;

    public C2270(p111.InterfaceC2268 interfaceC2268) {
        this.f10534 = interfaceC2268;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static p111.InterfaceC2269 m8165(p111.InterfaceC2268 interfaceC2268) {
        if (interfaceC2268 instanceof p111.C2265) {
            return ((p111.C2265) interfaceC2268).m8158();
        }
        if (interfaceC2268 instanceof p111.InterfaceC2269) {
            return (p111.InterfaceC2269) interfaceC2268;
        }
        if (interfaceC2268 == null) {
            return null;
        }
        return new p111.C2270(interfaceC2268);
    }

    public boolean equals(java.lang.Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof p111.C2270) {
            return this.f10534.equals(((p111.C2270) obj).f10534);
        }
        return false;
    }

    public int hashCode() {
        return this.f10534.hashCode();
    }

    @Override // p111.InterfaceC2269, p111.InterfaceC2268
    /* JADX INFO: renamed from: ᡋ */
    public int mo8143() {
        return this.f10534.mo8143();
    }

    @Override // p111.InterfaceC2269
    /* JADX INFO: renamed from: ⰼ */
    public int mo8164(p111.C2274 c2274, java.lang.String str, int i) {
        return this.f10534.mo8144(c2274, str, i);
    }

    @Override // p111.InterfaceC2268
    /* JADX INFO: renamed from: ⱍ */
    public int mo8144(p111.C2274 c2274, java.lang.CharSequence charSequence, int i) {
        return this.f10534.mo8144(c2274, charSequence, i);
    }
}
