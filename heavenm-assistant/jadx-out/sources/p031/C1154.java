package p031;

/* JADX INFO: renamed from: ᐫ.䅗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1154 extends p031.AbstractC1145 {

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public static final java.util.concurrent.ConcurrentHashMap<p145.AbstractC2779, p031.C1154> f5000;

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public static final p031.C1154 f5001;

    static {
        java.util.concurrent.ConcurrentHashMap<p145.AbstractC2779, p031.C1154> concurrentHashMap = new java.util.concurrent.ConcurrentHashMap<>();
        f5000 = concurrentHashMap;
        p031.C1154 c1154 = new p031.C1154(p031.C1135.m5335());
        f5001 = c1154;
        concurrentHashMap.put(p145.AbstractC2779.f11846, c1154);
    }

    public C1154(p145.AbstractC2778 abstractC2778) {
        super(abstractC2778, null);
    }

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public static p031.C1154 m5454() {
        return f5001;
    }

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public static p031.C1154 m5455() {
        return m5456(p145.AbstractC2779.m9851());
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public static p031.C1154 m5456(p145.AbstractC2779 abstractC2779) {
        p031.C1154 c1154PutIfAbsent;
        if (abstractC2779 == null) {
            abstractC2779 = p145.AbstractC2779.m9851();
        }
        java.util.concurrent.ConcurrentHashMap<p145.AbstractC2779, p031.C1154> concurrentHashMap = f5000;
        p031.C1154 c1154 = concurrentHashMap.get(abstractC2779);
        return (c1154 != null || (c1154PutIfAbsent = concurrentHashMap.putIfAbsent(abstractC2779, (c1154 = new p031.C1154(p031.C1147.m5436(f5001, abstractC2779))))) == null) ? c1154 : c1154PutIfAbsent;
    }

    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof p031.C1154) {
            return mo5349().equals(((p031.C1154) obj).mo5349());
        }
        return false;
    }

    public int hashCode() {
        return 800855 + mo5349().hashCode();
    }

    public java.lang.String toString() {
        p145.AbstractC2779 abstractC2779Mo5349 = mo5349();
        if (abstractC2779Mo5349 == null) {
            return "ISOChronology";
        }
        return "ISOChronology[" + abstractC2779Mo5349.m9860() + ']';
    }

    @Override // p031.AbstractC1145
    /* JADX INFO: renamed from: ࡗ */
    public void mo5339(p031.AbstractC1145.C1146 c1146) {
        if (m5432().mo5349() == p145.AbstractC2779.f11846) {
            p042.C1219 c1219 = new p042.C1219(p031.C1136.f4883, p145.AbstractC2783.m9881(), 100);
            c1146.f4958 = c1219;
            c1146.f4974 = c1219.mo5447();
            c1146.f4969 = new p042.C1216((p042.C1219) c1146.f4958, p145.AbstractC2783.m9869());
            c1146.f4955 = new p042.C1216((p042.C1219) c1146.f4958, c1146.f4951, p145.AbstractC2783.m9873());
        }
    }

    @Override // p145.AbstractC2778
    /* JADX INFO: renamed from: ᯤ */
    public p145.AbstractC2778 mo5342(p145.AbstractC2779 abstractC2779) {
        if (abstractC2779 == null) {
            abstractC2779 = p145.AbstractC2779.m9851();
        }
        return abstractC2779 == mo5349() ? this : m5456(abstractC2779);
    }

    @Override // p145.AbstractC2778
    /* JADX INFO: renamed from: 㨒 */
    public p145.AbstractC2778 mo5347() {
        return f5001;
    }
}
