package p075;

/* JADX INFO: renamed from: ⰱ.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1656 extends p054.C1324 {

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public static final java.io.Writer f8377 = new p075.C1656.C1657();

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public static final p105.C2165 f8378 = new p105.C2165("closed");

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final java.util.List<p105.AbstractC2201> f8379;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public p105.AbstractC2201 f8380;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public java.lang.String f8381;

    /* JADX INFO: renamed from: ⰱ.ⱍ$Ⲩ, reason: contains not printable characters */
    public class C1657 extends java.io.Writer {
        @Override // java.io.Writer, java.io.Closeable, java.lang.AutoCloseable
        public void close() {
            throw new java.lang.AssertionError();
        }

        @Override // java.io.Writer, java.io.Flushable
        public void flush() {
            throw new java.lang.AssertionError();
        }

        @Override // java.io.Writer
        public void write(char[] cArr, int i, int i2) {
            throw new java.lang.AssertionError();
        }
    }

    public C1656() {
        super(f8377);
        this.f8379 = new java.util.ArrayList();
        this.f8380 = p105.C2206.f10361;
    }

    @Override // p054.C1324, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws java.io.IOException {
        if (!this.f8379.isEmpty()) {
            throw new java.io.IOException("Incomplete document");
        }
        this.f8379.add(f8378);
    }

    @Override // p054.C1324
    /* JADX INFO: renamed from: խ */
    public p054.C1324 mo6055() {
        p105.C2170 c2170 = new p105.C2170();
        m6863(c2170);
        this.f8379.add(c2170);
        return this;
    }

    @Override // p054.C1324
    /* JADX INFO: renamed from: ٵ */
    public p054.C1324 mo6056(long j) {
        m6863(new p105.C2165(java.lang.Long.valueOf(j)));
        return this;
    }

    @Override // p054.C1324
    /* JADX INFO: renamed from: ᐂ */
    public p054.C1324 mo6061() {
        p105.C2164 c2164 = new p105.C2164();
        m6863(c2164);
        this.f8379.add(c2164);
        return this;
    }

    @Override // p054.C1324
    /* JADX INFO: renamed from: ᚑ */
    public p054.C1324 mo6064(java.lang.String str) {
        java.util.Objects.requireNonNull(str, "name == null");
        if (this.f8379.isEmpty() || this.f8381 != null) {
            throw new java.lang.IllegalStateException("Did not expect a name");
        }
        if (!(m6864() instanceof p105.C2170)) {
            throw new java.lang.IllegalStateException("Please begin an object before writing a name.");
        }
        this.f8381 = str;
        return this;
    }

    @Override // p054.C1324
    /* JADX INFO: renamed from: ឡ */
    public p054.C1324 mo6065(boolean z) {
        m6863(new p105.C2165(java.lang.Boolean.valueOf(z)));
        return this;
    }

    @Override // p054.C1324
    /* JADX INFO: renamed from: ᤖ */
    public p054.C1324 mo6066(java.lang.Boolean bool) {
        if (bool == null) {
            return mo6068();
        }
        m6863(new p105.C2165(bool));
        return this;
    }

    @Override // p054.C1324
    /* JADX INFO: renamed from: ᯤ */
    public p054.C1324 mo6068() {
        m6863(p105.C2206.f10361);
        return this;
    }

    /* JADX INFO: renamed from: Ḙ, reason: contains not printable characters */
    public p105.AbstractC2201 m6862() {
        if (this.f8379.isEmpty()) {
            return this.f8380;
        }
        throw new java.lang.IllegalStateException("Expected one JSON element but was " + this.f8379);
    }

    @Override // p054.C1324
    /* JADX INFO: renamed from: Ὗ */
    public p054.C1324 mo6069(java.lang.String str) {
        if (str == null) {
            return mo6068();
        }
        m6863(new p105.C2165(str));
        return this;
    }

    /* JADX INFO: renamed from: ⲻ, reason: contains not printable characters */
    public final void m6863(p105.AbstractC2201 abstractC2201) {
        if (this.f8381 != null) {
            if (!abstractC2201.m7947() || m6059()) {
                ((p105.C2170) m6864()).m7893(this.f8381, abstractC2201);
            }
            this.f8381 = null;
            return;
        }
        if (this.f8379.isEmpty()) {
            this.f8380 = abstractC2201;
            return;
        }
        p105.AbstractC2201 abstractC2201M6864 = m6864();
        if (!(abstractC2201M6864 instanceof p105.C2164)) {
            throw new java.lang.IllegalStateException();
        }
        ((p105.C2164) abstractC2201M6864).m7880(abstractC2201);
    }

    @Override // p054.C1324
    /* JADX INFO: renamed from: 㖝 */
    public p054.C1324 mo6073(java.lang.Number number) {
        if (number == null) {
            return mo6068();
        }
        if (!m6076()) {
            double dDoubleValue = number.doubleValue();
            if (java.lang.Double.isNaN(dDoubleValue) || java.lang.Double.isInfinite(dDoubleValue)) {
                throw new java.lang.IllegalArgumentException("JSON forbids NaN and infinities: " + number);
            }
        }
        m6863(new p105.C2165(number));
        return this;
    }

    /* JADX INFO: renamed from: 㜿, reason: contains not printable characters */
    public final p105.AbstractC2201 m6864() {
        java.util.List<p105.AbstractC2201> list = this.f8379;
        return list.get(list.size() - 1);
    }

    @Override // p054.C1324
    /* JADX INFO: renamed from: 㻷 */
    public p054.C1324 mo6077(double d) {
        if (m6076() || !(java.lang.Double.isNaN(d) || java.lang.Double.isInfinite(d))) {
            m6863(new p105.C2165(java.lang.Double.valueOf(d)));
            return this;
        }
        throw new java.lang.IllegalArgumentException("JSON forbids NaN and infinities: " + d);
    }

    @Override // p054.C1324
    /* JADX INFO: renamed from: 㾾 */
    public p054.C1324 mo6078() {
        if (this.f8379.isEmpty() || this.f8381 != null) {
            throw new java.lang.IllegalStateException();
        }
        if (!(m6864() instanceof p105.C2170)) {
            throw new java.lang.IllegalStateException();
        }
        java.util.List<p105.AbstractC2201> list = this.f8379;
        list.remove(list.size() - 1);
        return this;
    }

    @Override // p054.C1324
    /* JADX INFO: renamed from: 䇄 */
    public p054.C1324 mo6082() {
        if (this.f8379.isEmpty() || this.f8381 != null) {
            throw new java.lang.IllegalStateException();
        }
        if (!(m6864() instanceof p105.C2164)) {
            throw new java.lang.IllegalStateException();
        }
        java.util.List<p105.AbstractC2201> list = this.f8379;
        list.remove(list.size() - 1);
        return this;
    }

    @Override // p054.C1324, java.io.Flushable
    public void flush() {
    }
}
