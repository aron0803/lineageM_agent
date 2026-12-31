package p042;

/* JADX INFO: renamed from: ᕎ.䅗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1225 extends p145.AbstractC2765 implements java.io.Serializable {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.util.HashMap<p145.AbstractC2770, p042.C1225> f5182;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p145.AbstractC2770 f5183;

    public C1225(p145.AbstractC2770 abstractC2770) {
        this.f5183 = abstractC2770;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static synchronized p042.C1225 m5758(p145.AbstractC2770 abstractC2770) {
        p042.C1225 c1225;
        try {
            java.util.HashMap<p145.AbstractC2770, p042.C1225> map = f5182;
            if (map == null) {
                f5182 = new java.util.HashMap<>(7);
                c1225 = null;
            } else {
                c1225 = map.get(abstractC2770);
            }
            if (c1225 == null) {
                c1225 = new p042.C1225(abstractC2770);
                f5182.put(abstractC2770, c1225);
            }
        } catch (java.lang.Throwable th) {
            throw th;
        }
        return c1225;
    }

    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof p042.C1225)) {
            return false;
        }
        p042.C1225 c1225 = (p042.C1225) obj;
        if (c1225.m5761() == null) {
            return m5761() == null;
        }
        return c1225.m5761().equals(m5761());
    }

    public int hashCode() {
        return m5761().hashCode();
    }

    public java.lang.String toString() {
        return "UnsupportedDurationField[" + m5761() + ']';
    }

    @Override // p145.AbstractC2765
    /* JADX INFO: renamed from: Խ */
    public boolean mo5441() {
        return true;
    }

    @Override // p145.AbstractC2765
    /* JADX INFO: renamed from: ᜩ */
    public boolean mo5729() {
        return false;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public final java.lang.UnsupportedOperationException m5759() {
        return new java.lang.UnsupportedOperationException(this.f5183 + " field is unsupported");
    }

    @Override // p145.AbstractC2765
    /* JADX INFO: renamed from: ᡋ */
    public long mo5443(long j, int i) {
        throw m5759();
    }

    @Override // p145.AbstractC2765
    /* JADX INFO: renamed from: ⱍ */
    public final p145.AbstractC2770 mo5730() {
        return this.f5183;
    }

    @Override // p145.AbstractC2765
    /* JADX INFO: renamed from: 㫗 */
    public long mo5444() {
        return 0L;
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public int compareTo(p145.AbstractC2765 abstractC2765) {
        return 0;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public java.lang.String m5761() {
        return this.f5183.m9823();
    }

    @Override // p145.AbstractC2765
    /* JADX INFO: renamed from: 䊌 */
    public long mo5446(long j, long j2) {
        throw m5759();
    }
}
