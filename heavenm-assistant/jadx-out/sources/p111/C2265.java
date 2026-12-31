package p111;

/* JADX INFO: renamed from: 㪕.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2265 implements p111.InterfaceC2268 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p111.InterfaceC2269 f10531;

    public C2265(p111.InterfaceC2269 interfaceC2269) {
        this.f10531 = interfaceC2269;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static p111.InterfaceC2268 m8157(p111.InterfaceC2269 interfaceC2269) {
        if (interfaceC2269 instanceof p111.C2270) {
            return (p111.InterfaceC2268) interfaceC2269;
        }
        if (interfaceC2269 == null) {
            return null;
        }
        return new p111.C2265(interfaceC2269);
    }

    @Override // p111.InterfaceC2268
    /* JADX INFO: renamed from: ᡋ */
    public int mo8143() {
        return this.f10531.mo8143();
    }

    @Override // p111.InterfaceC2268
    /* JADX INFO: renamed from: ⱍ */
    public int mo8144(p111.C2274 c2274, java.lang.CharSequence charSequence, int i) {
        return this.f10531.mo8164(c2274, charSequence.toString(), i);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p111.InterfaceC2269 m8158() {
        return this.f10531;
    }
}
