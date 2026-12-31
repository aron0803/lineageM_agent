package p027;

/* JADX INFO: renamed from: ኵ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1067 extends p027.C1074 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static final long f4760;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static final long f4761;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    @javax.annotation.Nullable
    public static p027.C1067 f4762;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    @javax.annotation.Nullable
    public p027.C1067 f4763;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public long f4764;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean f4765;

    /* JADX INFO: renamed from: ኵ.Ⲩ$ᡋ, reason: contains not printable characters */
    public class C1068 implements p027.InterfaceC1072 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ p027.InterfaceC1072 f4766;

        public C1068(p027.InterfaceC1072 interfaceC1072) {
            this.f4766 = interfaceC1072;
        }

        @Override // p027.InterfaceC1072, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws java.io.IOException {
            p027.C1067.this.m5180();
            try {
                try {
                    this.f4766.close();
                    p027.C1067.this.m5182(true);
                } catch (java.io.IOException e) {
                    throw p027.C1067.this.m5181(e);
                }
            } catch (java.lang.Throwable th) {
                p027.C1067.this.m5182(false);
                throw th;
            }
        }

        public java.lang.String toString() {
            return "AsyncTimeout.source(" + this.f4766 + ")";
        }

        @Override // p027.InterfaceC1072
        /* JADX INFO: renamed from: ᡋ */
        public p027.C1074 mo4333() {
            return p027.C1067.this;
        }

        @Override // p027.InterfaceC1072
        /* JADX INFO: renamed from: 㷘 */
        public long mo4334(p027.C1065 c1065, long j) throws java.io.IOException {
            p027.C1067.this.m5180();
            try {
                try {
                    long jMo4334 = this.f4766.mo4334(c1065, j);
                    p027.C1067.this.m5182(true);
                    return jMo4334;
                } catch (java.io.IOException e) {
                    throw p027.C1067.this.m5181(e);
                }
            } catch (java.lang.Throwable th) {
                p027.C1067.this.m5182(false);
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: ኵ.Ⲩ$ⰼ, reason: contains not printable characters */
    public static final class C1069 extends java.lang.Thread {
        public C1069() {
            super("Okio Watchdog");
            setDaemon(true);
        }

        /* JADX WARN: Code restructure failed: missing block: B:16:0x0017, code lost:
        
            r1.mo5026();
         */
        @Override // java.lang.Thread, java.lang.Runnable
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public void run() {
            /*
                r3 = this;
            L0:
                java.lang.Class<ኵ.Ⲩ> r0 = p027.C1067.class
                monitor-enter(r0)     // Catch: java.lang.InterruptedException -> L0
                ኵ.Ⲩ r1 = p027.C1067.m5172()     // Catch: java.lang.Throwable -> Lb
                if (r1 != 0) goto Ld
                monitor-exit(r0)     // Catch: java.lang.Throwable -> Lb
                goto L0
            Lb:
                r1 = move-exception
                goto L1b
            Ld:
                ኵ.Ⲩ r2 = p027.C1067.f4762     // Catch: java.lang.Throwable -> Lb
                if (r1 != r2) goto L16
                r1 = 0
                p027.C1067.f4762 = r1     // Catch: java.lang.Throwable -> Lb
                monitor-exit(r0)     // Catch: java.lang.Throwable -> Lb
                return
            L16:
                monitor-exit(r0)     // Catch: java.lang.Throwable -> Lb
                r1.mo5026()     // Catch: java.lang.InterruptedException -> L0
                goto L0
            L1b:
                monitor-exit(r0)     // Catch: java.lang.Throwable -> Lb
                throw r1     // Catch: java.lang.InterruptedException -> L0
            */
            throw new UnsupportedOperationException("Method not decompiled: p027.C1067.C1069.run():void");
        }
    }

    /* JADX INFO: renamed from: ኵ.Ⲩ$Ⲩ, reason: contains not printable characters */
    public class C1070 implements p027.InterfaceC1071 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ p027.InterfaceC1071 f4768;

        public C1070(p027.InterfaceC1071 interfaceC1071) {
            this.f4768 = interfaceC1071;
        }

        @Override // p027.InterfaceC1071, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws java.io.IOException {
            p027.C1067.this.m5180();
            try {
                try {
                    this.f4768.close();
                    p027.C1067.this.m5182(true);
                } catch (java.io.IOException e) {
                    throw p027.C1067.this.m5181(e);
                }
            } catch (java.lang.Throwable th) {
                p027.C1067.this.m5182(false);
                throw th;
            }
        }

        @Override // p027.InterfaceC1071, java.io.Flushable
        public void flush() throws java.io.IOException {
            p027.C1067.this.m5180();
            try {
                try {
                    this.f4768.flush();
                    p027.C1067.this.m5182(true);
                } catch (java.io.IOException e) {
                    throw p027.C1067.this.m5181(e);
                }
            } catch (java.lang.Throwable th) {
                p027.C1067.this.m5182(false);
                throw th;
            }
        }

        public java.lang.String toString() {
            return "AsyncTimeout.sink(" + this.f4768 + ")";
        }

        @Override // p027.InterfaceC1071
        /* JADX INFO: renamed from: ᔫ */
        public void mo4335(p027.C1065 c1065, long j) throws java.io.IOException {
            p027.C1064.m5131(c1065.f4754, 0L, j);
            while (true) {
                long j2 = 0;
                if (j <= 0) {
                    return;
                }
                p027.C1058 c1058 = c1065.f4753;
                while (j2 < 65536) {
                    j2 += (long) (c1058.f4734 - c1058.f4733);
                    if (j2 >= j) {
                        j2 = j;
                        break;
                    }
                    c1058 = c1058.f4735;
                }
                p027.C1067.this.m5180();
                try {
                    try {
                        this.f4768.mo4335(c1065, j2);
                        j -= j2;
                        p027.C1067.this.m5182(true);
                    } catch (java.io.IOException e) {
                        throw p027.C1067.this.m5181(e);
                    }
                } catch (java.lang.Throwable th) {
                    p027.C1067.this.m5182(false);
                    throw th;
                }
            }
        }

        @Override // p027.InterfaceC1071
        /* JADX INFO: renamed from: ᡋ */
        public p027.C1074 mo4336() {
            return p027.C1067.this;
        }
    }

    static {
        long millis = java.util.concurrent.TimeUnit.SECONDS.toMillis(60L);
        f4760 = millis;
        f4761 = java.util.concurrent.TimeUnit.MILLISECONDS.toNanos(millis);
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static p027.C1067 m5172() throws java.lang.InterruptedException {
        p027.C1067 c1067 = f4762.f4763;
        if (c1067 == null) {
            long jNanoTime = java.lang.System.nanoTime();
            p027.C1067.class.wait(f4760);
            if (f4762.f4763 != null || java.lang.System.nanoTime() - jNanoTime < f4761) {
                return null;
            }
            return f4762;
        }
        long jM5175 = c1067.m5175(java.lang.System.nanoTime());
        if (jM5175 > 0) {
            long j = jM5175 / 1000000;
            p027.C1067.class.wait(j, (int) (jM5175 - (1000000 * j)));
            return null;
        }
        f4762.f4763 = c1067.f4763;
        c1067.f4763 = null;
        return c1067;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public static synchronized void m5173(p027.C1067 c1067, long j, boolean z) {
        try {
            if (f4762 == null) {
                f4762 = new p027.C1067();
                new p027.C1067.C1069().start();
            }
            long jNanoTime = java.lang.System.nanoTime();
            if (j != 0 && z) {
                c1067.f4764 = java.lang.Math.min(j, c1067.mo5117() - jNanoTime) + jNanoTime;
            } else if (j != 0) {
                c1067.f4764 = j + jNanoTime;
            } else {
                if (!z) {
                    throw new java.lang.AssertionError();
                }
                c1067.f4764 = c1067.mo5117();
            }
            long jM5175 = c1067.m5175(jNanoTime);
            p027.C1067 c1068 = f4762;
            while (true) {
                p027.C1067 c1069 = c1068.f4763;
                if (c1069 == null || jM5175 < c1069.m5175(jNanoTime)) {
                    break;
                    break;
                }
                c1068 = c1068.f4763;
            }
            c1067.f4763 = c1068.f4763;
            c1068.f4763 = c1067;
            if (c1068 == f4762) {
                p027.C1067.class.notify();
            }
        } catch (java.lang.Throwable th) {
            throw th;
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static synchronized boolean m5174(p027.C1067 c1067) {
        p027.C1067 c1068 = f4762;
        while (c1068 != null) {
            p027.C1067 c1069 = c1068.f4763;
            if (c1069 == c1067) {
                c1068.f4763 = c1067.f4763;
                c1067.f4763 = null;
                return false;
            }
            c1068 = c1069;
        }
        return true;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final long m5175(long j) {
        return this.f4764 - j;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public final p027.InterfaceC1071 m5176(p027.InterfaceC1071 interfaceC1071) {
        return new p027.C1067.C1070(interfaceC1071);
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public java.io.IOException mo5177(@javax.annotation.Nullable java.io.IOException iOException) {
        java.io.InterruptedIOException interruptedIOException = new java.io.InterruptedIOException("timeout");
        if (iOException != null) {
            interruptedIOException.initCause(iOException);
        }
        return interruptedIOException;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public final boolean m5178() {
        if (!this.f4765) {
            return false;
        }
        this.f4765 = false;
        return m5174(this);
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public final p027.InterfaceC1072 m5179(p027.InterfaceC1072 interfaceC1072) {
        return new p027.C1067.C1068(interfaceC1072);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final void m5180() {
        if (this.f4765) {
            throw new java.lang.IllegalStateException("Unbalanced enter/exit");
        }
        long jM5183 = m5183();
        boolean zMo5123 = mo5123();
        if (jM5183 != 0 || zMo5123) {
            this.f4765 = true;
            m5173(this, jM5183, zMo5123);
        }
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final java.io.IOException m5181(java.io.IOException iOException) {
        return !m5178() ? iOException : mo5177(iOException);
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final void m5182(boolean z) throws java.io.IOException {
        if (m5178() && z) {
            throw mo5177(null);
        }
    }

    /* JADX INFO: renamed from: 㧷 */
    public void mo5026() {
    }
}
