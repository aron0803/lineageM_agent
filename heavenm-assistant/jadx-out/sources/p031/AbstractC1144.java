package p031;

/* JADX INFO: renamed from: ᐫ.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC1144 extends p031.AbstractC1141 {

    /* JADX INFO: renamed from: ᑯ, reason: contains not printable characters */
    public static final int[] f4909 = {31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31};

    /* JADX INFO: renamed from: 㡅, reason: contains not printable characters */
    public static final int[] f4910 = {31, 29, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31};

    /* JADX INFO: renamed from: ڙ, reason: contains not printable characters */
    public static final long[] f4908 = new long[12];

    /* JADX INFO: renamed from: 㵑, reason: contains not printable characters */
    public static final long[] f4911 = new long[12];

    static {
        long j = 0;
        int i = 0;
        long j2 = 0;
        while (i < 11) {
            j += ((long) f4909[i]) * 86400000;
            int i2 = i + 1;
            f4908[i2] = j;
            j2 += ((long) f4910[i]) * 86400000;
            f4911[i2] = j2;
            i = i2;
        }
    }

    public AbstractC1144(p145.AbstractC2778 abstractC2778, java.lang.Object obj, int i) {
        super(abstractC2778, obj, i);
    }

    @Override // p031.AbstractC1141
    /* JADX INFO: renamed from: ވ */
    public long mo5403(int i, int i2) {
        return mo5348(i) ? f4911[i2 - 1] : f4908[i2 - 1];
    }

    @Override // p031.AbstractC1141
    /* JADX INFO: renamed from: ᑯ */
    public int mo5408(long j, int i) {
        if (i > 28 || i < 1) {
            return m5426(j);
        }
        return 28;
    }

    @Override // p031.AbstractC1141
    /* JADX INFO: renamed from: ỽ */
    public int mo5416(long j, int i) {
        int iM5417 = (int) ((j - m5417(i)) >> 10);
        if (mo5348(i)) {
            if (iM5417 < 15356250) {
                if (iM5417 < 7678125) {
                    if (iM5417 < 2615625) {
                        return 1;
                    }
                    return iM5417 < 5062500 ? 2 : 3;
                }
                if (iM5417 < 10209375) {
                    return 4;
                }
                return iM5417 < 12825000 ? 5 : 6;
            }
            if (iM5417 < 23118750) {
                if (iM5417 < 17971875) {
                    return 7;
                }
                return iM5417 < 20587500 ? 8 : 9;
            }
            if (iM5417 < 25734375) {
                return 10;
            }
            return iM5417 < 28265625 ? 11 : 12;
        }
        if (iM5417 < 15271875) {
            if (iM5417 < 7593750) {
                if (iM5417 < 2615625) {
                    return 1;
                }
                return iM5417 < 4978125 ? 2 : 3;
            }
            if (iM5417 < 10125000) {
                return 4;
            }
            return iM5417 < 12740625 ? 5 : 6;
        }
        if (iM5417 < 23034375) {
            if (iM5417 < 17887500) {
                return 7;
            }
            return iM5417 < 20503125 ? 8 : 9;
        }
        if (iM5417 < 25650000) {
            return 10;
        }
        return iM5417 < 28181250 ? 11 : 12;
    }

    @Override // p031.AbstractC1141
    /* JADX INFO: renamed from: 㚽 */
    public boolean mo5421(long j) {
        return mo5397().mo5327(j) == 29 && mo5368().mo5355(j);
    }

    @Override // p031.AbstractC1141
    /* JADX INFO: renamed from: 㵑 */
    public int mo5424(int i, int i2) {
        return mo5348(i) ? f4910[i2 - 1] : f4909[i2 - 1];
    }

    @Override // p031.AbstractC1141
    /* JADX INFO: renamed from: 䌁 */
    public long mo5428(long j, int i) {
        int iM5411 = m5411(j);
        int iM5404 = m5404(j, iM5411);
        int iM5418 = m5418(j);
        if (iM5404 > 59) {
            if (mo5348(iM5411)) {
                if (!mo5348(i)) {
                    iM5404--;
                }
            } else if (mo5348(i)) {
                iM5404++;
            }
        }
        return m5414(i, 1, iM5404) + ((long) iM5418);
    }
}
