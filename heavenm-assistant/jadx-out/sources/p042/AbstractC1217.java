package p042;

/* JADX INFO: renamed from: ᕎ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC1217 extends p145.AbstractC2774 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p145.AbstractC2783 f5170;

    public AbstractC1217(p145.AbstractC2783 abstractC2783) {
        if (abstractC2783 == null) {
            throw new java.lang.IllegalArgumentException("The type must not be null");
        }
        this.f5170 = abstractC2783;
    }

    public java.lang.String toString() {
        return "DateTimeField[" + mo5725() + ']';
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ϖ */
    public abstract long mo5351(long j, int i);

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: Խ */
    public final java.lang.String mo5723(p145.InterfaceC2786 interfaceC2786, java.util.Locale locale) {
        return m5734(interfaceC2786, interfaceC2786.mo9828(mo5724()), locale);
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: խ */
    public long mo5451(long j) {
        long jMo5328 = mo5328(j);
        long jMo5331 = mo5331(j);
        return j - jMo5328 <= jMo5331 - j ? jMo5328 : jMo5331;
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ܓ */
    public final p145.AbstractC2783 mo5724() {
        return this.f5170;
    }

    /* JADX INFO: renamed from: ཝ */
    public int mo5357(java.lang.String str, java.util.Locale locale) {
        try {
            return java.lang.Integer.parseInt(str);
        } catch (java.lang.NumberFormatException unused) {
            throw new p145.C2787(mo5724(), str);
        }
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ᐂ */
    public long mo5452(long j) {
        long jMo5328 = mo5328(j);
        long jMo5331 = mo5331(j);
        long j2 = j - jMo5328;
        long j3 = jMo5331 - j;
        return (j2 >= j3 && (j3 < j2 || (mo5327(jMo5331) & 1) == 0)) ? jMo5331 : jMo5328;
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ᜩ */
    public abstract p145.AbstractC2765 mo5447();

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ᠰ */
    public final java.lang.String mo5725() {
        return this.f5170.m9895();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ᡋ */
    public abstract int mo5327(long j);

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: Ṝ */
    public abstract long mo5328(long j);

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ⰼ */
    public java.lang.String mo5358(int i, java.util.Locale locale) {
        return mo5359(i, locale);
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ⱍ */
    public java.lang.String mo5359(int i, java.util.Locale locale) {
        return java.lang.Integer.toString(i);
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: ⲏ */
    public long mo5453(long j) {
        long jMo5328 = mo5328(j);
        long jMo5331 = mo5331(j);
        return jMo5331 - j <= j - jMo5328 ? jMo5331 : jMo5328;
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: Ⲩ */
    public long mo5352(long j, int i) {
        return mo5447().mo5443(j, i);
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: わ */
    public final boolean mo5726() {
        return true;
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public java.lang.String m5733(p145.InterfaceC2786 interfaceC2786, int i, java.util.Locale locale) {
        return mo5358(i, locale);
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 㧷 */
    public long mo5330(long j) {
        return j - mo5328(j);
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 㫗 */
    public java.lang.String mo5449(long j, java.util.Locale locale) {
        return mo5359(mo5327(j), locale);
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 㬸 */
    public long mo5331(long j) {
        long jMo5328 = mo5328(j);
        return jMo5328 != j ? mo5352(jMo5328, 1) : j;
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 㭈 */
    public int mo5360(java.util.Locale locale) {
        int iMo5333 = mo5333();
        if (iMo5333 >= 0) {
            if (iMo5333 < 10) {
                return 1;
            }
            if (iMo5333 < 100) {
                return 2;
            }
            if (iMo5333 < 1000) {
                return 3;
            }
        }
        return java.lang.Integer.toString(iMo5333).length();
    }

    /* JADX INFO: renamed from: 㳪 */
    public int mo5332(long j) {
        return mo5333();
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 㷘 */
    public java.lang.String mo5450(long j, java.util.Locale locale) {
        return mo5358(mo5327(j), locale);
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 㿊 */
    public abstract int mo5333();

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public java.lang.String m5734(p145.InterfaceC2786 interfaceC2786, int i, java.util.Locale locale) {
        return mo5359(i, locale);
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 䅗 */
    public boolean mo5355(long j) {
        return false;
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 䅮 */
    public p145.AbstractC2765 mo5356() {
        return null;
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 䇄 */
    public long mo5429(long j, java.lang.String str, java.util.Locale locale) {
        return mo5351(j, mo5357(str, locale));
    }

    @Override // p145.AbstractC2774
    /* JADX INFO: renamed from: 䊌 */
    public final java.lang.String mo5728(p145.InterfaceC2786 interfaceC2786, java.util.Locale locale) {
        return m5733(interfaceC2786, interfaceC2786.mo9828(mo5724()), locale);
    }
}
