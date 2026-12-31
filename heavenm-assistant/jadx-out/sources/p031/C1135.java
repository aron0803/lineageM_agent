package p031;

/* JADX INFO: renamed from: ᐫ.ܓ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1135 extends p031.AbstractC1144 {

    /* JADX INFO: renamed from: 䈻, reason: contains not printable characters */
    public static final java.util.concurrent.ConcurrentHashMap<p145.AbstractC2779, p031.C1135[]> f4882 = new java.util.concurrent.ConcurrentHashMap<>();

    /* JADX INFO: renamed from: ᱼ, reason: contains not printable characters */
    public static final p031.C1135 f4881 = m5337(p145.AbstractC2779.f11846);

    public C1135(p145.AbstractC2778 abstractC2778, java.lang.Object obj, int i) {
        super(abstractC2778, obj, i);
    }

    /* JADX INFO: renamed from: Ჯ, reason: contains not printable characters */
    public static p031.C1135 m5335() {
        return f4881;
    }

    /* JADX INFO: renamed from: 㽙, reason: contains not printable characters */
    public static p031.C1135 m5336(p145.AbstractC2779 abstractC2779, int i) {
        p031.C1135 c1135;
        p031.C1135[] c1135ArrPutIfAbsent;
        if (abstractC2779 == null) {
            abstractC2779 = p145.AbstractC2779.m9851();
        }
        java.util.concurrent.ConcurrentHashMap<p145.AbstractC2779, p031.C1135[]> concurrentHashMap = f4882;
        p031.C1135[] c1135Arr = concurrentHashMap.get(abstractC2779);
        if (c1135Arr == null && (c1135ArrPutIfAbsent = concurrentHashMap.putIfAbsent(abstractC2779, (c1135Arr = new p031.C1135[7]))) != null) {
            c1135Arr = c1135ArrPutIfAbsent;
        }
        int i2 = i - 1;
        try {
            p031.C1135 c1136 = c1135Arr[i2];
            if (c1136 != null) {
                return c1136;
            }
            synchronized (c1135Arr) {
                try {
                    c1135 = c1135Arr[i2];
                    if (c1135 == null) {
                        p145.AbstractC2779 abstractC27710 = p145.AbstractC2779.f11846;
                        c1135 = abstractC2779 == abstractC27710 ? new p031.C1135(null, null, i) : new p031.C1135(p031.C1147.m5436(m5336(abstractC27710, i), abstractC2779), null, i);
                        c1135Arr[i2] = c1135;
                    }
                } catch (java.lang.Throwable th) {
                    throw th;
                }
            }
            return c1135;
        } catch (java.lang.ArrayIndexOutOfBoundsException unused) {
            throw new java.lang.IllegalArgumentException("Invalid min days in first week: " + i);
        }
    }

    /* JADX INFO: renamed from: 㾙, reason: contains not printable characters */
    public static p031.C1135 m5337(p145.AbstractC2779 abstractC2779) {
        return m5336(abstractC2779, 4);
    }

    @Override // p031.AbstractC1141
    public /* bridge */ /* synthetic */ boolean equals(java.lang.Object obj) {
        return super.equals(obj);
    }

    @Override // p031.AbstractC1141
    public /* bridge */ /* synthetic */ int hashCode() {
        return super.hashCode();
    }

    @Override // p031.AbstractC1141
    public /* bridge */ /* synthetic */ java.lang.String toString() {
        return super.toString();
    }

    @Override // p031.AbstractC1141
    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public long mo5338(int i) {
        int i2;
        int i3 = i / 100;
        if (i < 0) {
            i2 = ((((i + 3) >> 2) - i3) + ((i3 + 3) >> 2)) - 1;
        } else {
            i2 = ((i >> 2) - i3) + (i3 >> 2);
            if (mo5348(i)) {
                i2--;
            }
        }
        return ((((long) i) * 365) + ((long) (i2 - 719527))) * 86400000;
    }

    @Override // p031.AbstractC1141, p031.AbstractC1145
    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public void mo5339(p031.AbstractC1145.C1146 c1146) {
        if (m5432() == null) {
            super.mo5339(c1146);
        }
    }

    @Override // p031.AbstractC1141
    /* JADX INFO: renamed from: ឡ, reason: contains not printable characters */
    public long mo5340() {
        return 15778476000L;
    }

    @Override // p031.AbstractC1141
    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public long mo5341() {
        return 31083597720000L;
    }

    @Override // p145.AbstractC2778
    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public p145.AbstractC2778 mo5342(p145.AbstractC2779 abstractC2779) {
        if (abstractC2779 == null) {
            abstractC2779 = p145.AbstractC2779.m9851();
        }
        return abstractC2779 == mo5349() ? this : m5337(abstractC2779);
    }

    @Override // p031.AbstractC1141
    /* JADX INFO: renamed from: Ὗ, reason: contains not printable characters */
    public long mo5343() {
        return 31556952000L;
    }

    @Override // p031.AbstractC1141
    /* JADX INFO: renamed from: ⷞ, reason: contains not printable characters */
    public int mo5344() {
        return -292275054;
    }

    @Override // p031.AbstractC1141
    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public long mo5345() {
        return 2629746000L;
    }

    @Override // p031.AbstractC1141
    /* JADX INFO: renamed from: 㝬, reason: contains not printable characters */
    public /* bridge */ /* synthetic */ int mo5346() {
        return super.mo5346();
    }

    @Override // p145.AbstractC2778
    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public p145.AbstractC2778 mo5347() {
        return f4881;
    }

    @Override // p031.AbstractC1141
    /* JADX INFO: renamed from: 㿆, reason: contains not printable characters */
    public boolean mo5348(int i) {
        if ((i & 3) == 0) {
            return i % 100 != 0 || i % 400 == 0;
        }
        return false;
    }

    @Override // p031.AbstractC1141, p031.AbstractC1145, p145.AbstractC2778
    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public /* bridge */ /* synthetic */ p145.AbstractC2779 mo5349() {
        return super.mo5349();
    }

    @Override // p031.AbstractC1141
    /* JADX INFO: renamed from: 䄒, reason: contains not printable characters */
    public int mo5350() {
        return 292278993;
    }
}
