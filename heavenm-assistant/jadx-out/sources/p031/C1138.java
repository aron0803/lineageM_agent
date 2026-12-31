package p031;

/* JADX INFO: renamed from: ᐫ.ᜩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1138 extends p042.AbstractC1210 {

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p031.AbstractC1141 f4885;

    public C1138(p031.AbstractC1141 abstractC1141) {
        super(p145.AbstractC2783.m9880(), abstractC1141.mo5343());
        this.f4885 = abstractC1141;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ϖ */
    public long mo5351(long j, int i) {
        p042.C1221.m5753(this, java.lang.Math.abs(i), this.f4885.mo5344(), this.f4885.mo5350());
        int iMo5327 = mo5327(j);
        if (iMo5327 == i) {
            return j;
        }
        int iM5419 = this.f4885.m5419(j);
        int iM5420 = this.f4885.m5420(iMo5327);
        int iM5421 = this.f4885.m5420(i);
        if (iM5421 < iM5420) {
            iM5420 = iM5421;
        }
        int iM5405 = this.f4885.m5405(j);
        if (iM5405 <= iM5420) {
            iM5420 = iM5405;
        }
        long jMo5428 = this.f4885.mo5428(j, i);
        int iMo5328 = mo5327(jMo5428);
        if (iMo5328 < i) {
            jMo5428 += 604800000;
        } else if (iMo5328 > i) {
            jMo5428 -= 604800000;
        }
        return this.f4885.mo5378().mo5351(jMo5428 + (((long) (iM5420 - this.f4885.m5405(jMo5428))) * 604800000), iM5419);
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public boolean mo5353() {
        return false;
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ᔫ */
    public p145.AbstractC2765 mo5326() {
        return null;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ᡋ */
    public int mo5327(long j) {
        return this.f4885.m5407(j);
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: Ṝ */
    public long mo5328(long j) {
        long jMo5328 = this.f4885.mo5382().mo5328(j);
        int iM5405 = this.f4885.m5405(jMo5328);
        return iM5405 > 1 ? jMo5328 - (((long) (iM5405 - 1)) * 604800000) : jMo5328;
    }

    @Override // p042.AbstractC1210, p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: Ⲩ */
    public long mo5352(long j, int i) {
        return i == 0 ? j : mo5351(j, mo5327(j) + i);
    }

    @Override // p042.AbstractC1210
    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public long mo5354(long j, long j2) {
        return mo5352(j, p042.C1221.m5751(j2));
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 㧷 */
    public long mo5330(long j) {
        return j - mo5328(j);
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 㿊 */
    public int mo5333() {
        return this.f4885.mo5350();
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public boolean mo5355(long j) {
        p031.AbstractC1141 abstractC1141 = this.f4885;
        return abstractC1141.m5420(abstractC1141.m5407(j)) > 52;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public p145.AbstractC2765 mo5356() {
        return this.f4885.mo5392();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 䆛 */
    public int mo5334() {
        return this.f4885.mo5344();
    }
}
