package p031;

/* JADX INFO: renamed from: ᐫ.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1150 extends p042.AbstractC1210 {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final int f4994;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final int f4995;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p031.AbstractC1141 f4996;

    public C1150(p031.AbstractC1141 abstractC1141, int i) {
        super(p145.AbstractC2783.m9882(), abstractC1141.mo5345());
        this.f4996 = abstractC1141;
        this.f4994 = abstractC1141.m5427();
        this.f4995 = i;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ϖ */
    public long mo5351(long j, int i) {
        p042.C1221.m5753(this, i, 1, this.f4994);
        int iM5411 = this.f4996.m5411(j);
        int iM5415 = this.f4996.m5415(j, iM5411);
        int iMo5424 = this.f4996.mo5424(iM5411, i);
        if (iM5415 > iMo5424) {
            iM5415 = iMo5424;
        }
        return this.f4996.m5414(iM5411, i, iM5415) + ((long) this.f4996.m5418(j));
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ฝ */
    public boolean mo5353() {
        return false;
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ᔫ */
    public p145.AbstractC2765 mo5326() {
        return this.f4996.mo5376();
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: ᡋ */
    public int mo5327(long j) {
        return this.f4996.m5400(j);
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: Ṝ */
    public long mo5328(long j) {
        int iM5411 = this.f4996.m5411(j);
        return this.f4996.m5409(iM5411, this.f4996.mo5416(j, iM5411));
    }

    @Override // p042.AbstractC1210, p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: Ⲩ */
    public long mo5352(long j, int i) {
        int i2;
        int i3;
        int i4;
        int i5;
        int i6;
        if (i == 0) {
            return j;
        }
        long jM5418 = this.f4996.m5418(j);
        int iM5411 = this.f4996.m5411(j);
        int iMo5416 = this.f4996.mo5416(j, iM5411);
        int i7 = iMo5416 - 1;
        int i8 = i7 + i;
        if (iMo5416 <= 0 || i8 >= 0) {
            i2 = iM5411;
        } else {
            if (java.lang.Math.signum(this.f4994 + i) == java.lang.Math.signum(i)) {
                i5 = iM5411 - 1;
                i6 = i + this.f4994;
            } else {
                i5 = iM5411 + 1;
                i6 = i - this.f4994;
            }
            int i9 = i5;
            i8 = i6 + i7;
            i2 = i9;
        }
        if (i8 >= 0) {
            int i10 = this.f4994;
            i3 = i2 + (i8 / i10);
            i4 = (i8 % i10) + 1;
        } else {
            i3 = i2 + (i8 / this.f4994);
            int i11 = i3 - 1;
            int iAbs = java.lang.Math.abs(i8);
            int i12 = this.f4994;
            int i13 = iAbs % i12;
            if (i13 == 0) {
                i13 = i12;
            }
            i4 = (i12 - i13) + 1;
            if (i4 != 1) {
                i3 = i11;
            }
        }
        int iM5422 = this.f4996.m5422(j, iM5411, iMo5416);
        int iMo5424 = this.f4996.mo5424(i3, i4);
        if (iM5422 > iMo5424) {
            iM5422 = iMo5424;
        }
        return this.f4996.m5414(i3, i4, iM5422) + jM5418;
    }

    @Override // p042.AbstractC1210
    /* JADX INFO: renamed from: 㙼 */
    public long mo5354(long j, long j2) {
        long j3;
        long j4;
        long j5;
        int i = (int) j2;
        if (i == j2) {
            return mo5352(j, i);
        }
        long jM5418 = this.f4996.m5418(j);
        int iM5411 = this.f4996.m5411(j);
        int iMo5416 = this.f4996.mo5416(j, iM5411);
        long j6 = ((long) (iMo5416 - 1)) + j2;
        if (j6 >= 0) {
            int i2 = this.f4994;
            j3 = ((long) iM5411) + (j6 / ((long) i2));
            j5 = (j6 % ((long) i2)) + 1;
            j4 = jM5418;
        } else {
            j3 = ((long) iM5411) + (j6 / ((long) this.f4994));
            long j7 = j3 - 1;
            long jAbs = java.lang.Math.abs(j6);
            int i3 = this.f4994;
            j4 = jM5418;
            int i4 = (int) (jAbs % ((long) i3));
            if (i4 == 0) {
                i4 = i3;
            }
            j5 = (i3 - i4) + 1;
            if (j5 != 1) {
                j3 = j7;
            }
        }
        if (j3 < this.f4996.mo5344() || j3 > this.f4996.mo5350()) {
            throw new java.lang.IllegalArgumentException("Magnitude of add amount is too large: " + j2);
        }
        int i5 = (int) j3;
        int i6 = (int) j5;
        int iM5422 = this.f4996.m5422(j, iM5411, iMo5416);
        int iMo5424 = this.f4996.mo5424(i5, i6);
        if (iM5422 > iMo5424) {
            iM5422 = iMo5424;
        }
        return this.f4996.m5414(i5, i6, iM5422) + j4;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 㧷 */
    public long mo5330(long j) {
        return j - mo5328(j);
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 㿊 */
    public int mo5333() {
        return this.f4994;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 䅗 */
    public boolean mo5355(long j) {
        int iM5411 = this.f4996.m5411(j);
        return this.f4996.mo5348(iM5411) && this.f4996.mo5416(j, iM5411) == this.f4995;
    }

    @Override // p042.AbstractC1217, p145.AbstractC2774
    /* JADX INFO: renamed from: 䅮 */
    public p145.AbstractC2765 mo5356() {
        return this.f4996.mo5362();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 䆛 */
    public int mo5334() {
        return 1;
    }
}
