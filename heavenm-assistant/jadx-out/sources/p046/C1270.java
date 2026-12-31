package p046;

/* JADX INFO: renamed from: ᛸ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1270 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p027.C1066 f6130;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final int f6131;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p027.C1066 f6132;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final p027.C1066 f6128 = p027.C1066.m5167(":");

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final p027.C1066 f6129 = p027.C1066.m5167(":status");

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final p027.C1066 f6126 = p027.C1066.m5167(":method");

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static final p027.C1066 f6127 = p027.C1066.m5167(":path");

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static final p027.C1066 f6124 = p027.C1066.m5167(":scheme");

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static final p027.C1066 f6125 = p027.C1066.m5167(":authority");

    public C1270(java.lang.String str, java.lang.String str2) {
        this(p027.C1066.m5167(str), p027.C1066.m5167(str2));
    }

    public boolean equals(java.lang.Object obj) {
        if (obj instanceof p046.C1270) {
            p046.C1270 c1270 = (p046.C1270) obj;
            if (this.f6132.equals(c1270.f6132) && this.f6130.equals(c1270.f6130)) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        return ((527 + this.f6132.hashCode()) * 31) + this.f6130.hashCode();
    }

    public java.lang.String toString() {
        return p011.C0866.m4483("%s: %s", this.f6132.mo5089(), this.f6130.mo5089());
    }

    public C1270(p027.C1066 c1066, java.lang.String str) {
        this(c1066, p027.C1066.m5167(str));
    }

    public C1270(p027.C1066 c1066, p027.C1066 c1067) {
        this.f6132 = c1066;
        this.f6130 = c1067;
        this.f6131 = c1066.size() + 32 + c1067.size();
    }
}
