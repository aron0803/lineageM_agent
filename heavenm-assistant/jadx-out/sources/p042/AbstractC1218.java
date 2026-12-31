package p042;

/* JADX INFO: renamed from: ᕎ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC1218 extends p145.AbstractC2765 implements java.io.Serializable {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p145.AbstractC2770 f5171;

    public AbstractC1218(p145.AbstractC2770 abstractC2770) {
        if (abstractC2770 == null) {
            throw new java.lang.IllegalArgumentException("The type must not be null");
        }
        this.f5171 = abstractC2770;
    }

    public java.lang.String toString() {
        return "DurationField[" + m5735() + ']';
    }

    @Override // p145.AbstractC2765
    /* JADX INFO: renamed from: ᜩ */
    public final boolean mo5729() {
        return true;
    }

    @Override // p145.AbstractC2765
    /* JADX INFO: renamed from: ⱍ */
    public final p145.AbstractC2770 mo5730() {
        return this.f5171;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final java.lang.String m5735() {
        return this.f5171.m9823();
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public int compareTo(p145.AbstractC2765 abstractC2765) {
        long jMo5444 = abstractC2765.mo5444();
        long jMo5445 = mo5444();
        if (jMo5445 == jMo5444) {
            return 0;
        }
        return jMo5445 < jMo5444 ? -1 : 1;
    }
}
