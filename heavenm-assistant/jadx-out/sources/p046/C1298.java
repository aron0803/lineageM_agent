package p046;

/* JADX INFO: renamed from: ᛸ.䆛, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1298 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final int[] f6246 = new int[10];

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int f6247;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m5989(p046.C1298 c1298) {
        for (int i = 0; i < 10; i++) {
            if (c1298.m5995(i)) {
                m5990(i, c1298.m5991(i));
            }
        }
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public p046.C1298 m5990(int i, int i2) {
        if (i >= 0) {
            int[] iArr = this.f6246;
            if (i < iArr.length) {
                this.f6247 = (1 << i) | this.f6247;
                iArr[i] = i2;
            }
        }
        return this;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int m5991(int i) {
        return this.f6246[i];
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int m5992() {
        if ((this.f6247 & 2) != 0) {
            return this.f6246[1];
        }
        return -1;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int m5993(int i) {
        return (this.f6247 & 32) != 0 ? this.f6246[5] : i;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m5994() {
        this.f6247 = 0;
        java.util.Arrays.fill(this.f6246, 0);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean m5995(int i) {
        return ((1 << i) & this.f6247) != 0;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int m5996() {
        if ((this.f6247 & 128) != 0) {
            return this.f6246[7];
        }
        return 65535;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public int m5997() {
        return java.lang.Integer.bitCount(this.f6247);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int m5998(int i) {
        return (this.f6247 & 16) != 0 ? this.f6246[4] : i;
    }
}
