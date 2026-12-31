package p042;

/* JADX INFO: renamed from: ᕎ.ᜩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1215 extends p145.AbstractC2765 implements java.io.Serializable {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final p145.AbstractC2765 f5166 = new p042.C1215();

    public boolean equals(java.lang.Object obj) {
        return (obj instanceof p042.C1215) && mo5444() == ((p042.C1215) obj).mo5444();
    }

    public int hashCode() {
        return (int) mo5444();
    }

    public java.lang.String toString() {
        return "DurationField[millis]";
    }

    @Override // p145.AbstractC2765
    /* JADX INFO: renamed from: Խ */
    public final boolean mo5441() {
        return true;
    }

    @Override // p145.AbstractC2765
    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean mo5729() {
        return true;
    }

    @Override // p145.AbstractC2765
    /* JADX INFO: renamed from: ᡋ */
    public long mo5443(long j, int i) {
        return p042.C1221.m5750(j, i);
    }

    @Override // p145.AbstractC2765
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p145.AbstractC2770 mo5730() {
        return p145.AbstractC2770.m9810();
    }

    @Override // p145.AbstractC2765
    /* JADX INFO: renamed from: 㫗 */
    public final long mo5444() {
        return 1L;
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public int compareTo(p145.AbstractC2765 abstractC2765) {
        long jMo5444 = abstractC2765.mo5444();
        long jMo5445 = mo5444();
        if (jMo5445 == jMo5444) {
            return 0;
        }
        return jMo5445 < jMo5444 ? -1 : 1;
    }

    @Override // p145.AbstractC2765
    /* JADX INFO: renamed from: 䊌 */
    public long mo5446(long j, long j2) {
        return p042.C1221.m5750(j, j2);
    }
}
