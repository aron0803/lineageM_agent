package p043;

/* JADX INFO: renamed from: ᘼ.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1241 extends p145.AbstractC2779 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final int f5225;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final int f5226;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final java.lang.String f5227;

    public C1241(java.lang.String str, java.lang.String str2, int i, int i2) {
        super(str);
        this.f5227 = str2;
        this.f5225 = i;
        this.f5226 = i2;
    }

    @Override // p145.AbstractC2779
    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof p043.C1241) {
            p043.C1241 c1241 = (p043.C1241) obj;
            if (m9860().equals(c1241.m9860()) && this.f5226 == c1241.f5226 && this.f5225 == c1241.f5225) {
                return true;
            }
        }
        return false;
    }

    @Override // p145.AbstractC2779
    public int hashCode() {
        return m9860().hashCode() + (this.f5226 * 37) + (this.f5225 * 31);
    }

    @Override // p145.AbstractC2779
    /* JADX INFO: renamed from: ᐂ */
    public boolean mo5784() {
        return true;
    }

    @Override // p145.AbstractC2779
    /* JADX INFO: renamed from: ⲏ */
    public int mo5785(long j) {
        return this.f5226;
    }

    @Override // p145.AbstractC2779
    /* JADX INFO: renamed from: わ */
    public int mo5786(long j) {
        return this.f5225;
    }

    @Override // p145.AbstractC2779
    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public int mo5809(long j) {
        return this.f5225;
    }

    @Override // p145.AbstractC2779
    /* JADX INFO: renamed from: 䅗 */
    public java.lang.String mo5788(long j) {
        return this.f5227;
    }

    @Override // p145.AbstractC2779
    /* JADX INFO: renamed from: ϖ */
    public long mo5783(long j) {
        return j;
    }

    @Override // p145.AbstractC2779
    /* JADX INFO: renamed from: 㾾 */
    public long mo5787(long j) {
        return j;
    }
}
