package p043;

/* JADX INFO: renamed from: ᘼ.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1240 implements p043.InterfaceC1237 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.util.Set<java.lang.String> f5224 = java.util.Collections.singleton("UTC");

    @Override // p043.InterfaceC1237
    /* JADX INFO: renamed from: ᡋ */
    public java.util.Set<java.lang.String> mo5767() {
        return f5224;
    }

    @Override // p043.InterfaceC1237
    /* JADX INFO: renamed from: Ⲩ */
    public p145.AbstractC2779 mo5769(java.lang.String str) {
        if ("UTC".equalsIgnoreCase(str)) {
            return p145.AbstractC2779.f11846;
        }
        return null;
    }
}
