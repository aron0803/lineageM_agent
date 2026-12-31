package p043;

/* JADX INFO: renamed from: ᘼ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1238 extends p145.AbstractC2779 {

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static final int f5215;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final transient p043.C1238.C1239[] f5216;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final p145.AbstractC2779 f5217;

    /* JADX INFO: renamed from: ᘼ.Ⲩ$Ⲩ, reason: contains not printable characters */
    public static final class C1239 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p145.AbstractC2779 f5218;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p043.C1238.C1239 f5219;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final long f5221;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public java.lang.String f5222;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int f5223 = Integer.MIN_VALUE;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public int f5220 = Integer.MIN_VALUE;

        public C1239(p145.AbstractC2779 abstractC2779, long j) {
            this.f5221 = j;
            this.f5218 = abstractC2779;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int m5806(long j) {
            p043.C1238.C1239 c1239 = this.f5219;
            if (c1239 != null && j >= c1239.f5221) {
                return c1239.m5806(j);
            }
            if (this.f5223 == Integer.MIN_VALUE) {
                this.f5223 = this.f5218.mo5786(this.f5221);
            }
            return this.f5223;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int m5807(long j) {
            p043.C1238.C1239 c1239 = this.f5219;
            if (c1239 != null && j >= c1239.f5221) {
                return c1239.m5807(j);
            }
            if (this.f5220 == Integer.MIN_VALUE) {
                this.f5220 = this.f5218.mo5785(this.f5221);
            }
            return this.f5220;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public java.lang.String m5808(long j) {
            p043.C1238.C1239 c1239 = this.f5219;
            if (c1239 != null && j >= c1239.f5221) {
                return c1239.m5808(j);
            }
            if (this.f5222 == null) {
                this.f5222 = this.f5218.mo5788(this.f5221);
            }
            return this.f5222;
        }
    }

    static {
        java.lang.Integer integer;
        int i;
        try {
            integer = java.lang.Integer.getInteger("org.joda.time.tz.CachedDateTimeZone.size");
        } catch (java.lang.SecurityException unused) {
            integer = null;
        }
        if (integer == null) {
            i = 512;
        } else {
            int i2 = 0;
            for (int iIntValue = integer.intValue() - 1; iIntValue > 0; iIntValue >>= 1) {
                i2++;
            }
            i = 1 << i2;
        }
        f5215 = i - 1;
    }

    public C1238(p145.AbstractC2779 abstractC2779) {
        super(abstractC2779.m9860());
        this.f5216 = new p043.C1238.C1239[f5215 + 1];
        this.f5217 = abstractC2779;
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public static p043.C1238 m5803(p145.AbstractC2779 abstractC2779) {
        return abstractC2779 instanceof p043.C1238 ? (p043.C1238) abstractC2779 : new p043.C1238(abstractC2779);
    }

    @Override // p145.AbstractC2779
    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof p043.C1238) {
            return this.f5217.equals(((p043.C1238) obj).f5217);
        }
        return false;
    }

    @Override // p145.AbstractC2779
    public int hashCode() {
        return this.f5217.hashCode();
    }

    @Override // p145.AbstractC2779
    /* JADX INFO: renamed from: ϖ */
    public long mo5783(long j) {
        return this.f5217.mo5783(j);
    }

    @Override // p145.AbstractC2779
    /* JADX INFO: renamed from: ᐂ */
    public boolean mo5784() {
        return this.f5217.mo5784();
    }

    @Override // p145.AbstractC2779
    /* JADX INFO: renamed from: ⲏ */
    public int mo5785(long j) {
        return m5804(j).m5807(j);
    }

    @Override // p145.AbstractC2779
    /* JADX INFO: renamed from: わ */
    public int mo5786(long j) {
        return m5804(j).m5806(j);
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public final p043.C1238.C1239 m5804(long j) {
        int i = (int) (j >> 32);
        p043.C1238.C1239[] c1239Arr = this.f5216;
        int i2 = f5215 & i;
        p043.C1238.C1239 c1239 = c1239Arr[i2];
        if (c1239 != null && ((int) (c1239.f5221 >> 32)) == i) {
            return c1239;
        }
        p043.C1238.C1239 c1239M5805 = m5805(j);
        c1239Arr[i2] = c1239M5805;
        return c1239M5805;
    }

    @Override // p145.AbstractC2779
    /* JADX INFO: renamed from: 㾾 */
    public long mo5787(long j) {
        return this.f5217.mo5787(j);
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public final p043.C1238.C1239 m5805(long j) {
        long j2 = j & (-4294967296L);
        p043.C1238.C1239 c1239 = new p043.C1238.C1239(this.f5217, j2);
        long j3 = 4294967295L | j2;
        p043.C1238.C1239 c12310 = c1239;
        while (true) {
            long jMo5783 = this.f5217.mo5783(j2);
            if (jMo5783 == j2 || jMo5783 > j3) {
                break;
            }
            p043.C1238.C1239 c12311 = new p043.C1238.C1239(this.f5217, jMo5783);
            c12310.f5219 = c12311;
            c12310 = c12311;
            j2 = jMo5783;
        }
        return c1239;
    }

    @Override // p145.AbstractC2779
    /* JADX INFO: renamed from: 䅗 */
    public java.lang.String mo5788(long j) {
        return m5804(j).m5808(j);
    }
}
