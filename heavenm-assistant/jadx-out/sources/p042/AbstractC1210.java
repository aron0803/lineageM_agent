package p042;

/* JADX INFO: renamed from: ᕎ.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC1210 extends p042.AbstractC1217 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final long f5159;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p145.AbstractC2765 f5160;

    /* JADX INFO: renamed from: ᕎ.Խ$Ⲩ, reason: contains not printable characters */
    public final class C1211 extends p042.AbstractC1218 {
        public C1211(p145.AbstractC2770 abstractC2770) {
            super(abstractC2770);
        }

        @Override // p145.AbstractC2765
        /* JADX INFO: renamed from: Խ */
        public boolean mo5441() {
            return false;
        }

        @Override // p145.AbstractC2765
        /* JADX INFO: renamed from: ᡋ */
        public long mo5443(long j, int i) {
            return p042.AbstractC1210.this.mo5352(j, i);
        }

        @Override // p145.AbstractC2765
        /* JADX INFO: renamed from: 㫗 */
        public long mo5444() {
            return p042.AbstractC1210.this.f5159;
        }

        @Override // p145.AbstractC2765
        /* JADX INFO: renamed from: 䊌 */
        public long mo5446(long j, long j2) {
            return p042.AbstractC1210.this.mo5354(j, j2);
        }
    }

    public AbstractC1210(p145.AbstractC2783 abstractC2783, long j) {
        super(abstractC2783);
        this.f5159 = j;
        this.f5160 = new p042.AbstractC1210.C1211(abstractC2783.mo9892());
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ᜩ */
    public final p145.AbstractC2765 mo5447() {
        return this.f5160;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: Ⲩ */
    public abstract long mo5352(long j, int i);

    /* JADX INFO: renamed from: 㙼 */
    public abstract long mo5354(long j, long j2);
}
