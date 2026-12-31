package p103;

/* JADX INFO: renamed from: 㝨.㾾, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2143 implements p103.InterfaceC2153 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p103.C2100 f10222;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p024.C1043 f10223;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean f10224;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p103.C2108 f10225;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final boolean f10226;

    /* JADX INFO: renamed from: 㝨.㾾$Ⲩ, reason: contains not printable characters */
    public final class C2144 extends p011.AbstractRunnableC0861 {

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public volatile java.util.concurrent.atomic.AtomicInteger f10227;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ p103.C2143 f10228;

        /* JADX WARN: Code restructure failed: missing block: B:23:?, code lost:
        
            throw null;
         */
        @Override // p011.AbstractRunnableC0861
        /* JADX INFO: renamed from: 㭈 */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public void mo4440() {
            /*
                r6 = this;
                㝨.㾾 r0 = r6.f10228
                ᆃ.㭈 r0 = p103.C2143.m7820(r0)
                r0.m5010()
                r0 = 0
                r1 = 0
                㝨.㾾 r2 = r6.f10228     // Catch: java.lang.Throwable -> L14 java.io.IOException -> L3c
                r2.m7825()     // Catch: java.lang.Throwable -> L14 java.io.IOException -> L3c
                throw r0     // Catch: java.lang.Throwable -> L11
            L11:
                r1 = move-exception
                r2 = 1
                goto L18
            L14:
                r2 = move-exception
                r5 = r2
                r2 = r1
                r1 = r5
            L18:
                㝨.㾾 r3 = r6.f10228     // Catch: java.lang.Throwable -> L39
                r3.m7823()     // Catch: java.lang.Throwable -> L39
                if (r2 != 0) goto L3b
                java.io.IOException r2 = new java.io.IOException     // Catch: java.lang.Throwable -> L39
                java.lang.StringBuilder r3 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L39
                r3.<init>()     // Catch: java.lang.Throwable -> L39
                java.lang.String r4 = "canceled due to "
                r3.append(r4)     // Catch: java.lang.Throwable -> L39
                r3.append(r1)     // Catch: java.lang.Throwable -> L39
                java.lang.String r3 = r3.toString()     // Catch: java.lang.Throwable -> L39
                r2.<init>(r3)     // Catch: java.lang.Throwable -> L39
                r2.addSuppressed(r1)     // Catch: java.lang.Throwable -> L39
                throw r0     // Catch: java.lang.Throwable -> L39
            L39:
                r0 = move-exception
                goto L3d
            L3b:
                throw r1     // Catch: java.lang.Throwable -> L39
            L3c:
                throw r0     // Catch: java.lang.Throwable -> L39
            L3d:
                㝨.㾾 r1 = r6.f10228
                㝨.ϖ r1 = r1.f10222
                㝨.ᠰ r1 = r1.m7585()
                r1.m7669(r6)
                throw r0
            */
            throw new UnsupportedOperationException("Method not decompiled: p103.C2143.C2144.mo4440():void");
        }

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public java.util.concurrent.atomic.AtomicInteger m7826() {
            return this.f10227;
        }

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public void m7827(java.util.concurrent.ExecutorService executorService) {
            try {
                try {
                    executorService.execute(this);
                } catch (java.util.concurrent.RejectedExecutionException e) {
                    java.io.InterruptedIOException interruptedIOException = new java.io.InterruptedIOException("executor rejected");
                    interruptedIOException.initCause(e);
                    this.f10228.f10223.m5021(interruptedIOException);
                    throw null;
                }
            } catch (java.lang.Throwable th) {
                this.f10228.f10222.m7585().m7669(this);
                throw th;
            }
        }
    }

    public C2143(p103.C2100 c2100, p103.C2108 c2108, boolean z) {
        this.f10222 = c2100;
        this.f10225 = c2108;
        this.f10226 = z;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static p103.C2143 m7821(p103.C2100 c2100, p103.C2108 c2108, boolean z) {
        p103.C2143 c2143 = new p103.C2143(c2100, c2108, z);
        c2143.f10223 = new p024.C1043(c2100, c2143);
        return c2143;
    }

    @Override // p103.InterfaceC2153
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public p103.C2146 mo7822() {
        synchronized (this) {
            if (this.f10224) {
                throw new java.lang.IllegalStateException("Already Executed");
            }
            this.f10224 = true;
        }
        this.f10223.m5010();
        this.f10223.m5014();
        try {
            this.f10222.m7585().m7667(this);
            return m7825();
        } finally {
            this.f10222.m7585().m7670(this);
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m7823() {
        this.f10223.m5020();
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p103.C2143 clone() {
        return m7821(this.f10222, this.f10225, this.f10226);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p103.C2146 m7825() {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        arrayList.addAll(this.f10222.m7584());
        arrayList.add(new p122.C2532(this.f10222));
        arrayList.add(new p122.C2527(this.f10222.m7594()));
        this.f10222.m7580();
        arrayList.add(new p085.C1740(null));
        arrayList.add(new p024.C1041(this.f10222));
        if (!this.f10226) {
            arrayList.addAll(this.f10222.m7600());
        }
        arrayList.add(new p122.C2524(this.f10226));
        try {
            try {
                p103.C2146 c2146Mo7739 = new p122.C2528(arrayList, this.f10223, null, 0, this.f10225, this, this.f10222.m7597(), this.f10222.m7579(), this.f10222.m7582()).mo7739(this.f10225);
                if (this.f10223.m5012()) {
                    p011.C0866.m4475(c2146Mo7739);
                    throw new java.io.IOException("Canceled");
                }
                this.f10223.m5021(null);
                return c2146Mo7739;
            } catch (java.io.IOException e) {
                throw this.f10223.m5021(e);
            }
        } catch (java.lang.Throwable th) {
            if (0 == 0) {
                this.f10223.m5021(null);
            }
            throw th;
        }
    }
}
