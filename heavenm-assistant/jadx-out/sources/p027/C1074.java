package p027;

/* JADX INFO: renamed from: ኵ.㬸, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1074 {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final p027.C1074 f4771 = new p027.C1074.C1075();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public long f4772;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public long f4773;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public boolean f4774;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public long m5183() {
        return this.f4773;
    }

    /* JADX INFO: renamed from: ᡋ */
    public p027.C1074 mo5116() {
        this.f4773 = 0L;
        return this;
    }

    /* JADX INFO: renamed from: ⰼ */
    public long mo5117() {
        if (this.f4774) {
            return this.f4772;
        }
        throw new java.lang.IllegalStateException("No deadline");
    }

    /* JADX INFO: renamed from: ⱍ */
    public void mo5118() throws java.io.InterruptedIOException {
        if (java.lang.Thread.interrupted()) {
            java.lang.Thread.currentThread().interrupt();
            throw new java.io.InterruptedIOException("interrupted");
        }
        if (this.f4774 && this.f4772 - java.lang.System.nanoTime() <= 0) {
            throw new java.io.InterruptedIOException("deadline reached");
        }
    }

    /* JADX INFO: renamed from: Ⲩ */
    public p027.C1074 mo5119() {
        this.f4774 = false;
        return this;
    }

    /* JADX INFO: renamed from: 㫗 */
    public p027.C1074 mo5120(long j, java.util.concurrent.TimeUnit timeUnit) {
        if (j >= 0) {
            if (timeUnit == null) {
                throw new java.lang.IllegalArgumentException("unit == null");
            }
            this.f4773 = timeUnit.toNanos(j);
            return this;
        }
        throw new java.lang.IllegalArgumentException("timeout < 0: " + j);
    }

    /* JADX INFO: renamed from: 㷘 */
    public p027.C1074 mo5121(long j) {
        this.f4774 = true;
        this.f4772 = j;
        return this;
    }

    /* JADX INFO: renamed from: 䊌 */
    public boolean mo5123() {
        return this.f4774;
    }

    /* JADX INFO: renamed from: ኵ.㬸$Ⲩ, reason: contains not printable characters */
    public class C1075 extends p027.C1074 {
        @Override // p027.C1074
        /* JADX INFO: renamed from: ⱍ */
        public void mo5118() {
        }

        @Override // p027.C1074
        /* JADX INFO: renamed from: 㷘 */
        public p027.C1074 mo5121(long j) {
            return this;
        }

        @Override // p027.C1074
        /* JADX INFO: renamed from: 㫗 */
        public p027.C1074 mo5120(long j, java.util.concurrent.TimeUnit timeUnit) {
            return this;
        }
    }
}
