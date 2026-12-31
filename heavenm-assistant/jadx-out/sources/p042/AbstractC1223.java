package p042;

/* JADX INFO: renamed from: ᕎ.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC1223 extends p042.AbstractC1217 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p145.AbstractC2774 f5179;

    public AbstractC1223(p145.AbstractC2774 abstractC2774, p145.AbstractC2783 abstractC2783) {
        super(abstractC2783);
        if (abstractC2774 == null) {
            throw new java.lang.IllegalArgumentException("The field must not be null");
        }
        if (!abstractC2774.mo5726()) {
            throw new java.lang.IllegalArgumentException("The field must be supported");
        }
        this.f5179 = abstractC2774;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ϖ */
    public long mo5351(long j, int i) {
        return this.f5179.mo5351(j, i);
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ฝ */
    public boolean mo5353() {
        return this.f5179.mo5353();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ᔫ */
    public p145.AbstractC2765 mo5326() {
        return this.f5179.mo5326();
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ᜩ */
    public p145.AbstractC2765 mo5447() {
        return this.f5179.mo5447();
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ᡋ */
    public int mo5327(long j) {
        return this.f5179.mo5327(j);
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public final p145.AbstractC2774 m5756() {
        return this.f5179;
    }
}
