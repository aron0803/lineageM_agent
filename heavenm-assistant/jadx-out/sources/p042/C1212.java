package p042;

/* JADX INFO: renamed from: ᕎ.ܓ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1212 extends p145.AbstractC2774 implements java.io.Serializable {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.util.HashMap<p145.AbstractC2783, p042.C1212> f5162;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p145.AbstractC2783 f5163;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p145.AbstractC2765 f5164;

    public C1212(p145.AbstractC2783 abstractC2783, p145.AbstractC2765 abstractC2765) {
        if (abstractC2783 == null || abstractC2765 == null) {
            throw new java.lang.IllegalArgumentException();
        }
        this.f5163 = abstractC2783;
        this.f5164 = abstractC2765;
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public static synchronized p042.C1212 m5722(p145.AbstractC2783 abstractC2783, p145.AbstractC2765 abstractC2765) {
        p042.C1212 c1212;
        try {
            java.util.HashMap<p145.AbstractC2783, p042.C1212> map = f5162;
            c1212 = null;
            if (map == null) {
                f5162 = new java.util.HashMap<>(7);
            } else {
                p042.C1212 c1213 = map.get(abstractC2783);
                if (c1213 == null || c1213.mo5447() == abstractC2765) {
                    c1212 = c1213;
                }
            }
            if (c1212 == null) {
                c1212 = new p042.C1212(abstractC2783, abstractC2765);
                f5162.put(abstractC2783, c1212);
            }
        } catch (java.lang.Throwable th) {
            throw th;
        }
        return c1212;
    }

    public java.lang.String toString() {
        return "UnsupportedDateTimeField";
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ϖ */
    public long mo5351(long j, int i) {
        throw m5727();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public java.lang.String mo5723(p145.InterfaceC2786 interfaceC2786, java.util.Locale locale) {
        throw m5727();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: խ */
    public long mo5451(long j) {
        throw m5727();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public p145.AbstractC2783 mo5724() {
        return this.f5163;
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ฝ */
    public boolean mo5353() {
        return false;
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ᐂ */
    public long mo5452(long j) {
        throw m5727();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ᔫ */
    public p145.AbstractC2765 mo5326() {
        return null;
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ᜩ */
    public p145.AbstractC2765 mo5447() {
        return this.f5164;
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public java.lang.String mo5725() {
        return this.f5163.m9895();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ᡋ */
    public int mo5327(long j) {
        throw m5727();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: Ṝ */
    public long mo5328(long j) {
        throw m5727();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ⰼ */
    public java.lang.String mo5358(int i, java.util.Locale locale) {
        throw m5727();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ⱍ */
    public java.lang.String mo5359(int i, java.util.Locale locale) {
        throw m5727();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ⲏ */
    public long mo5453(long j) {
        throw m5727();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: Ⲩ */
    public long mo5352(long j, int i) {
        return mo5447().mo5443(j, i);
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public boolean mo5726() {
        return false;
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public final java.lang.UnsupportedOperationException m5727() {
        return new java.lang.UnsupportedOperationException(this.f5163 + " field is unsupported");
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 㧷 */
    public long mo5330(long j) {
        throw m5727();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 㫗 */
    public java.lang.String mo5449(long j, java.util.Locale locale) {
        throw m5727();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 㬸 */
    public long mo5331(long j) {
        throw m5727();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 㭈 */
    public int mo5360(java.util.Locale locale) {
        throw m5727();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 㷘 */
    public java.lang.String mo5450(long j, java.util.Locale locale) {
        throw m5727();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 㿊 */
    public int mo5333() {
        throw m5727();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 䅗 */
    public boolean mo5355(long j) {
        throw m5727();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 䅮 */
    public p145.AbstractC2765 mo5356() {
        return null;
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 䆛 */
    public int mo5334() {
        throw m5727();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 䇄 */
    public long mo5429(long j, java.lang.String str, java.util.Locale locale) {
        throw m5727();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.lang.String mo5728(p145.InterfaceC2786 interfaceC2786, java.util.Locale locale) {
        throw m5727();
    }
}
