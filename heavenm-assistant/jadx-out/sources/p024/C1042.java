package p024;

/* JADX INFO: renamed from: ᆃ.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1042 {

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static final java.util.concurrent.Executor f4664 = new java.util.concurrent.ThreadPoolExecutor(0, Integer.MAX_VALUE, 60, java.util.concurrent.TimeUnit.SECONDS, new java.util.concurrent.SynchronousQueue(), p011.C0866.m4460("OkHttp ConnectionPool", true));

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final long f4665;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean f4667;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final int f4668;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.lang.Runnable f4666 = new java.lang.Runnable() { // from class: ᆃ.ⱍ
        @Override // java.lang.Runnable
        public final void run() {
            p024.C1042.m5002(this.f4662);
        }
    };

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final java.util.Deque<p024.C1049> f4669 = new java.util.ArrayDeque();

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p024.C1034 f4670 = new p024.C1034();

    public C1042(int i, long j, java.util.concurrent.TimeUnit timeUnit) {
        this.f4668 = i;
        this.f4665 = timeUnit.toNanos(j);
        if (j > 0) {
            return;
        }
        throw new java.lang.IllegalArgumentException("keepAliveDuration <= 0: " + j);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static /* synthetic */ void m5002(p024.C1042 c1042) {
        c1042.getClass();
        while (true) {
            long jM5003 = c1042.m5003(java.lang.System.nanoTime());
            if (jM5003 == -1) {
                return;
            }
            if (jM5003 > 0) {
                long j = jM5003 / 1000000;
                long j2 = jM5003 - (1000000 * j);
                synchronized (c1042) {
                    try {
                        c1042.wait(j, (int) j2);
                    } catch (java.lang.InterruptedException unused) {
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public long m5003(long j) {
        synchronized (this) {
            try {
                p024.C1049 c1049 = null;
                long j2 = Long.MIN_VALUE;
                int i = 0;
                int i2 = 0;
                for (p024.C1049 c10410 : this.f4669) {
                    if (m5008(c10410, j) > 0) {
                        i2++;
                    } else {
                        i++;
                        long j3 = j - c10410.f4720;
                        if (j3 > j2) {
                            c1049 = c10410;
                            j2 = j3;
                        }
                    }
                }
                long j4 = this.f4665;
                if (j2 < j4 && i <= this.f4668) {
                    if (i > 0) {
                        return j4 - j2;
                    }
                    if (i2 > 0) {
                        return j4;
                    }
                    this.f4667 = false;
                    return -1L;
                }
                this.f4669.remove(c1049);
                p011.C0866.m4451(c1049.m5056());
                return 0L;
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m5004(p103.C2117 c2117, java.io.IOException iOException) {
        if (c2117.m7672().type() != java.net.Proxy.Type.DIRECT) {
            p103.C2126 c2126M7674 = c2117.m7674();
            c2126M7674.m7741().connectFailed(c2126M7674.m7749().m7697(), c2117.m7672().address(), iOException);
        }
        this.f4670.m4974(c2117);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m5005(p024.C1049 c1049) {
        if (!this.f4667) {
            this.f4667 = true;
            f4664.execute(this.f4666);
        }
        this.f4669.add(c1049);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean m5006(p103.C2126 c2126, p024.C1043 c1043, @javax.annotation.Nullable java.util.List<p103.C2117> list, boolean z) {
        for (p024.C1049 c1049 : this.f4669) {
            if (!z || c1049.m5050()) {
                if (c1049.m5062(c2126, list)) {
                    c1043.m5017(c1049);
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean m5007(p024.C1049 c1049) {
        if (c1049.f4717 || this.f4668 == 0) {
            this.f4669.remove(c1049);
            return true;
        }
        notifyAll();
        return false;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final int m5008(p024.C1049 c1049, long j) {
        java.util.List<java.lang.ref.Reference<p024.C1043>> list = c1049.f4709;
        int i = 0;
        while (i < list.size()) {
            java.lang.ref.Reference<p024.C1043> reference = list.get(i);
            if (reference.get() != null) {
                i++;
            } else {
                p035.C1175.m5557().mo5537("A connection to " + c1049.m5063().m7674().m7749() + " was leaked. Did you forget to close a response body?", ((p024.C1043.C1044) reference).f4686);
                list.remove(i);
                c1049.f4717 = true;
                if (list.isEmpty()) {
                    c1049.f4720 = j - this.f4665;
                    return 0;
                }
            }
        }
        return list.size();
    }
}
