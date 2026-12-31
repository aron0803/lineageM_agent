package p145;

/* JADX INFO: renamed from: 䊋.ᔫ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2768 extends p108.AbstractC2219 implements p145.InterfaceC2766, java.lang.Cloneable, java.io.Serializable {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p145.AbstractC2774 f11821;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f11822;

    /* JADX INFO: renamed from: 䊋.ᔫ$Ⲩ, reason: contains not printable characters */
    public static final class C2769 extends p042.AbstractC1220 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p145.C2768 f11823;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p145.AbstractC2774 f11824;

        public C2769(p145.C2768 c2768, p145.AbstractC2774 abstractC2774) {
            this.f11823 = c2768;
            this.f11824 = abstractC2774;
        }

        @Override // p042.AbstractC1220
        /* JADX INFO: renamed from: ᜩ */
        public long mo5739() {
            return this.f11823.mo7964();
        }

        @Override // p042.AbstractC1220
        /* JADX INFO: renamed from: 㷘 */
        public p145.AbstractC2778 mo5746() {
            return this.f11823.getChronology();
        }

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public p145.C2768 m9809(int i) {
            this.f11823.mo7963(mo5748().mo5351(this.f11823.mo7964(), i));
            return this.f11823;
        }

        @Override // p042.AbstractC1220
        /* JADX INFO: renamed from: 䊌 */
        public p145.AbstractC2774 mo5748() {
            return this.f11824;
        }
    }

    public C2768(long j, p145.AbstractC2779 abstractC2779) {
        super(j, abstractC2779);
    }

    public java.lang.Object clone() {
        try {
            return super.clone();
        } catch (java.lang.CloneNotSupportedException unused) {
            throw new java.lang.InternalError("Clone error");
        }
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public p145.C2768.C2769 m9808(p145.AbstractC2783 abstractC2783) {
        if (abstractC2783 == null) {
            throw new java.lang.IllegalArgumentException("The DateTimeFieldType must not be null");
        }
        p145.AbstractC2774 abstractC2774Mo9893 = abstractC2783.mo9893(getChronology());
        if (abstractC2774Mo9893.mo5726()) {
            return new p145.C2768.C2769(this, abstractC2774Mo9893);
        }
        throw new java.lang.IllegalArgumentException("Field '" + abstractC2783 + "' is not supported");
    }

    @Override // p108.AbstractC2219
    /* JADX INFO: renamed from: ᠰ */
    public void mo7963(long j) {
        int i = this.f11822;
        if (i == 1) {
            j = this.f11821.mo5328(j);
        } else if (i == 2) {
            j = this.f11821.mo5331(j);
        } else if (i == 3) {
            j = this.f11821.mo5451(j);
        } else if (i == 4) {
            j = this.f11821.mo5453(j);
        } else if (i == 5) {
            j = this.f11821.mo5452(j);
        }
        super.mo7963(j);
    }
}
