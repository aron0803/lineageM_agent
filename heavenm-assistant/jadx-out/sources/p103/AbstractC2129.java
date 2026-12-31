package p103;

/* JADX INFO: renamed from: 㝨.㔋, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC2129 {

    /* JADX INFO: renamed from: 㝨.㔋$Ⲩ, reason: contains not printable characters */
    public class C2130 extends p103.AbstractC2129 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ int f10172;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ byte[] f10173;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ p103.C2111 f10174;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ int f10175;

        public C2130(p103.C2111 c2111, int i, byte[] bArr, int i2) {
            this.f10174 = c2111;
            this.f10172 = i;
            this.f10173 = bArr;
            this.f10175 = i2;
        }

        @Override // p103.AbstractC2129
        @javax.annotation.Nullable
        /* JADX INFO: renamed from: ᡋ */
        public p103.C2111 mo7753() {
            return this.f10174;
        }

        @Override // p103.AbstractC2129
        /* JADX INFO: renamed from: Ⲩ */
        public long mo7754() {
            return this.f10172;
        }

        @Override // p103.AbstractC2129
        /* JADX INFO: renamed from: 㫗 */
        public void mo7755(p027.InterfaceC1077 interfaceC1077) {
            interfaceC1077.write(this.f10173, this.f10175, this.f10172);
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static p103.AbstractC2129 m7758(@javax.annotation.Nullable p103.C2111 c2111, byte[] bArr) {
        return m7759(c2111, bArr, 0, bArr.length);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static p103.AbstractC2129 m7759(@javax.annotation.Nullable p103.C2111 c2111, byte[] bArr, int i, int i2) {
        if (bArr == null) {
            throw new java.lang.NullPointerException("content == null");
        }
        p011.C0866.m4467(bArr.length, i, i2);
        return new p103.AbstractC2129.C2130(c2111, i2, bArr, i);
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: ᡋ */
    public abstract p103.C2111 mo7753();

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean m7760() {
        return false;
    }

    /* JADX INFO: renamed from: Ⲩ */
    public abstract long mo7754();

    /* JADX INFO: renamed from: 㫗 */
    public abstract void mo7755(p027.InterfaceC1077 interfaceC1077);

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean m7761() {
        return false;
    }
}
