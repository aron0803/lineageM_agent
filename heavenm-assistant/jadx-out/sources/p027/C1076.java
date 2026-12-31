package p027;

/* JADX INFO: renamed from: ኵ.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1076 implements p027.InterfaceC1072 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p027.InterfaceC1085 f4775;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.util.zip.Inflater f4776;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f4777;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean f4778;

    public C1076(p027.InterfaceC1085 interfaceC1085, java.util.zip.Inflater inflater) {
        if (interfaceC1085 == null) {
            throw new java.lang.IllegalArgumentException("source == null");
        }
        if (inflater == null) {
            throw new java.lang.IllegalArgumentException("inflater == null");
        }
        this.f4775 = interfaceC1085;
        this.f4776 = inflater;
    }

    @Override // p027.InterfaceC1072, java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        if (this.f4778) {
            return;
        }
        this.f4776.end();
        this.f4778 = true;
        this.f4775.close();
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final boolean m5184() {
        if (!this.f4776.needsInput()) {
            return false;
        }
        m5185();
        if (this.f4776.getRemaining() != 0) {
            throw new java.lang.IllegalStateException("?");
        }
        if (this.f4775.mo5109()) {
            return true;
        }
        p027.C1058 c1058 = this.f4775.mo5105().f4753;
        int i = c1058.f4734;
        int i2 = c1058.f4733;
        int i3 = i - i2;
        this.f4777 = i3;
        this.f4776.setInput(c1058.f4736, i2, i3);
        return false;
    }

    @Override // p027.InterfaceC1072
    /* JADX INFO: renamed from: ᡋ */
    public p027.C1074 mo4333() {
        return this.f4775.mo4333();
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public final void m5185() {
        int i = this.f4777;
        if (i == 0) {
            return;
        }
        int remaining = i - this.f4776.getRemaining();
        this.f4777 -= remaining;
        this.f4775.skip(remaining);
    }

    @Override // p027.InterfaceC1072
    /* JADX INFO: renamed from: 㷘 */
    public long mo4334(p027.C1065 c1065, long j) throws java.io.IOException {
        boolean zM5184;
        if (j < 0) {
            throw new java.lang.IllegalArgumentException("byteCount < 0: " + j);
        }
        if (this.f4778) {
            throw new java.lang.IllegalStateException("closed");
        }
        if (j == 0) {
            return 0L;
        }
        do {
            zM5184 = m5184();
            try {
                p027.C1058 c1058M5145 = c1065.m5145(1);
                int iInflate = this.f4776.inflate(c1058M5145.f4736, c1058M5145.f4734, (int) java.lang.Math.min(j, 8192 - c1058M5145.f4734));
                if (iInflate > 0) {
                    c1058M5145.f4734 += iInflate;
                    long j2 = iInflate;
                    c1065.f4754 += j2;
                    return j2;
                }
                if (!this.f4776.finished() && !this.f4776.needsDictionary()) {
                }
                m5185();
                if (c1058M5145.f4733 != c1058M5145.f4734) {
                    return -1L;
                }
                c1065.f4753 = c1058M5145.m5079();
                p027.C1082.m5198(c1058M5145);
                return -1L;
            } catch (java.util.zip.DataFormatException e) {
                throw new java.io.IOException(e);
            }
        } while (!zM5184);
        throw new java.io.EOFException("source exhausted prematurely");
    }
}
