package p046;

/* JADX INFO: renamed from: ᛸ.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1271 implements java.io.Closeable {

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public static final java.util.concurrent.ExecutorService f6133 = new java.util.concurrent.ThreadPoolExecutor(0, Integer.MAX_VALUE, 60, java.util.concurrent.TimeUnit.SECONDS, new java.util.concurrent.SynchronousQueue(), p011.C0866.m4460("OkHttp Http2Connection", true));

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final java.util.Set<java.lang.Integer> f6134;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean f6135;

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final p046.C1271.C1281 f6136;

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public final p046.C1297 f6139;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final java.util.concurrent.ScheduledExecutorService f6141;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final boolean f6143;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public final p046.C1298 f6144;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p046.C1271.AbstractC1285 f6145;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f6146;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public final java.net.Socket f6147;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public long f6149;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f6150;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final p046.InterfaceC1295 f6152;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final java.util.concurrent.ExecutorService f6156;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final java.lang.String f6158;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final java.util.Map<java.lang.Integer, p046.C1264> f6153 = new java.util.LinkedHashMap();

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public long f6154 = 0;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public long f6157 = 0;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public long f6142 = 0;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public long f6140 = 0;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public long f6137 = 0;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public long f6155 = 0;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public long f6138 = 0;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public long f6148 = 0;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public p046.C1298 f6151 = new p046.C1298();

    /* JADX INFO: renamed from: ᛸ.ⱍ$Խ, reason: contains not printable characters */
    public static class C1272 {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public int f6159;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public java.lang.String f6160;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p027.InterfaceC1085 f6161;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public java.net.Socket f6163;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public boolean f6164;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public p027.InterfaceC1077 f6165;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public p046.C1271.AbstractC1285 f6166 = p046.C1271.AbstractC1285.f6198;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public p046.InterfaceC1295 f6162 = p046.InterfaceC1295.f6238;

        public C1272(boolean z) {
            this.f6164 = z;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p046.C1271.C1272 m5930(p046.C1271.AbstractC1285 abstractC1285) {
            this.f6166 = abstractC1285;
            return this;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p046.C1271.C1272 m5931(int i) {
            this.f6159 = i;
            return this;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public p046.C1271 m5932() {
            return new p046.C1271(this);
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public p046.C1271.C1272 m5933(java.net.Socket socket, java.lang.String str, p027.InterfaceC1085 interfaceC1085, p027.InterfaceC1077 interfaceC1077) {
            this.f6163 = socket;
            this.f6160 = str;
            this.f6161 = interfaceC1085;
            this.f6165 = interfaceC1077;
            return this;
        }
    }

    /* JADX INFO: renamed from: ᛸ.ⱍ$ᜩ, reason: contains not printable characters */
    public final class C1273 extends p011.AbstractRunnableC0861 {
        public C1273() {
            super("OkHttp %s ping", p046.C1271.this.f6158);
        }

        @Override // p011.AbstractRunnableC0861
        /* JADX INFO: renamed from: 㭈 */
        public void mo4440() {
            boolean z;
            synchronized (p046.C1271.this) {
                if (p046.C1271.this.f6157 < p046.C1271.this.f6154) {
                    z = true;
                } else {
                    p046.C1271.m5894(p046.C1271.this);
                    z = false;
                }
            }
            if (z) {
                p046.C1271.this.m5913(null);
            } else {
                p046.C1271.this.m5925(false, 1, 0);
            }
        }
    }

    /* JADX INFO: renamed from: ᛸ.ⱍ$ᡋ, reason: contains not printable characters */
    public class C1274 extends p011.AbstractRunnableC0861 {

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ int f6168;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ long f6169;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C1274(java.lang.String str, java.lang.Object[] objArr, int i, long j) {
            super(str, objArr);
            this.f6168 = i;
            this.f6169 = j;
        }

        @Override // p011.AbstractRunnableC0861
        /* JADX INFO: renamed from: 㭈 */
        public void mo4440() {
            try {
                p046.C1271.this.f6139.m5980(this.f6168, this.f6169);
            } catch (java.io.IOException e) {
                p046.C1271.this.m5913(e);
            }
        }
    }

    /* JADX INFO: renamed from: ᛸ.ⱍ$ⰼ, reason: contains not printable characters */
    public class C1275 extends p011.AbstractRunnableC0861 {
        public C1275(java.lang.String str, java.lang.Object... objArr) {
            super(str, objArr);
        }

        @Override // p011.AbstractRunnableC0861
        /* JADX INFO: renamed from: 㭈 */
        public void mo4440() {
            p046.C1271.this.m5925(false, 2, 0);
        }
    }

    /* JADX INFO: renamed from: ᛸ.ⱍ$ⱍ, reason: contains not printable characters */
    public class C1276 extends p011.AbstractRunnableC0861 {

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ int f6172;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final /* synthetic */ boolean f6173;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ p027.C1065 f6175;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final /* synthetic */ int f6176;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C1276(java.lang.String str, java.lang.Object[] objArr, int i, p027.C1065 c1065, int i2, boolean z) {
            super(str, objArr);
            this.f6172 = i;
            this.f6175 = c1065;
            this.f6176 = i2;
            this.f6173 = z;
        }

        @Override // p011.AbstractRunnableC0861
        /* JADX INFO: renamed from: 㭈 */
        public void mo4440() {
            try {
                boolean zMo5973 = p046.C1271.this.f6152.mo5973(this.f6172, this.f6175, this.f6176, this.f6173);
                if (zMo5973) {
                    p046.C1271.this.f6139.m5985(this.f6172, p046.EnumC1269.CANCEL);
                }
                if (zMo5973 || this.f6173) {
                    synchronized (p046.C1271.this) {
                        p046.C1271.this.f6134.remove(java.lang.Integer.valueOf(this.f6172));
                    }
                }
            } catch (java.io.IOException unused) {
            }
        }
    }

    /* JADX INFO: renamed from: ᛸ.ⱍ$Ⲩ, reason: contains not printable characters */
    public class C1277 extends p011.AbstractRunnableC0861 {

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ int f6177;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ p046.EnumC1269 f6178;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C1277(java.lang.String str, java.lang.Object[] objArr, int i, p046.EnumC1269 enumC1269) {
            super(str, objArr);
            this.f6177 = i;
            this.f6178 = enumC1269;
        }

        @Override // p011.AbstractRunnableC0861
        /* JADX INFO: renamed from: 㭈 */
        public void mo4440() {
            try {
                p046.C1271.this.m5921(this.f6177, this.f6178);
            } catch (java.io.IOException e) {
                p046.C1271.this.m5913(e);
            }
        }
    }

    /* JADX INFO: renamed from: ᛸ.ⱍ$㫗, reason: contains not printable characters */
    public class C1278 extends p011.AbstractRunnableC0861 {

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ int f6180;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ p046.EnumC1269 f6181;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C1278(java.lang.String str, java.lang.Object[] objArr, int i, p046.EnumC1269 enumC1269) {
            super(str, objArr);
            this.f6180 = i;
            this.f6181 = enumC1269;
        }

        @Override // p011.AbstractRunnableC0861
        /* JADX INFO: renamed from: 㭈 */
        public void mo4440() {
            p046.C1271.this.f6152.mo5971(this.f6180, this.f6181);
            synchronized (p046.C1271.this) {
                p046.C1271.this.f6134.remove(java.lang.Integer.valueOf(this.f6180));
            }
        }
    }

    /* JADX INFO: renamed from: ᛸ.ⱍ$㭈, reason: contains not printable characters */
    public final class C1279 extends p011.AbstractRunnableC0861 {

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final boolean f6183;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final int f6185;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final int f6186;

        public C1279(boolean z, int i, int i2) {
            super("OkHttp %s ping %08x%08x", p046.C1271.this.f6158, java.lang.Integer.valueOf(i), java.lang.Integer.valueOf(i2));
            this.f6183 = z;
            this.f6185 = i;
            this.f6186 = i2;
        }

        @Override // p011.AbstractRunnableC0861
        /* JADX INFO: renamed from: 㭈 */
        public void mo4440() {
            p046.C1271.this.m5925(this.f6183, this.f6185, this.f6186);
        }
    }

    /* JADX INFO: renamed from: ᛸ.ⱍ$㷘, reason: contains not printable characters */
    public class C1280 extends p011.AbstractRunnableC0861 {

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ int f6187;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ java.util.List f6188;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C1280(java.lang.String str, java.lang.Object[] objArr, int i, java.util.List list) {
            super(str, objArr);
            this.f6187 = i;
            this.f6188 = list;
        }

        @Override // p011.AbstractRunnableC0861
        /* JADX INFO: renamed from: 㭈 */
        public void mo4440() {
            if (p046.C1271.this.f6152.mo5972(this.f6187, this.f6188)) {
                try {
                    p046.C1271.this.f6139.m5985(this.f6187, p046.EnumC1269.CANCEL);
                    synchronized (p046.C1271.this) {
                        try {
                            p046.C1271.this.f6134.remove(java.lang.Integer.valueOf(this.f6187));
                        } catch (java.lang.Throwable th) {
                            throw th;
                        }
                    }
                } catch (java.io.IOException unused) {
                }
            }
        }
    }

    /* JADX INFO: renamed from: ᛸ.ⱍ$䊌, reason: contains not printable characters */
    public class C1287 extends p011.AbstractRunnableC0861 {

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ int f6199;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ java.util.List f6201;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final /* synthetic */ boolean f6202;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C1287(java.lang.String str, java.lang.Object[] objArr, int i, java.util.List list, boolean z) {
            super(str, objArr);
            this.f6199 = i;
            this.f6201 = list;
            this.f6202 = z;
        }

        @Override // p011.AbstractRunnableC0861
        /* JADX INFO: renamed from: 㭈 */
        public void mo4440() {
            boolean zMo5970 = p046.C1271.this.f6152.mo5970(this.f6199, this.f6201, this.f6202);
            if (zMo5970) {
                try {
                    p046.C1271.this.f6139.m5985(this.f6199, p046.EnumC1269.CANCEL);
                } catch (java.io.IOException unused) {
                    return;
                }
            }
            if (zMo5970 || this.f6202) {
                synchronized (p046.C1271.this) {
                    try {
                        p046.C1271.this.f6134.remove(java.lang.Integer.valueOf(this.f6199));
                    } catch (java.lang.Throwable th) {
                        throw th;
                    }
                }
            }
        }
    }

    public C1271(p046.C1271.C1272 c1272) {
        p046.C1298 c1298 = new p046.C1298();
        this.f6144 = c1298;
        this.f6134 = new java.util.LinkedHashSet();
        this.f6152 = c1272.f6162;
        boolean z = c1272.f6164;
        this.f6143 = z;
        this.f6145 = c1272.f6166;
        int i = z ? 1 : 2;
        this.f6150 = i;
        if (z) {
            this.f6150 = i + 2;
        }
        if (z) {
            this.f6151.m5990(7, 16777216);
        }
        java.lang.String str = c1272.f6160;
        this.f6158 = str;
        java.util.concurrent.ScheduledThreadPoolExecutor scheduledThreadPoolExecutor = new java.util.concurrent.ScheduledThreadPoolExecutor(1, p011.C0866.m4460(p011.C0866.m4483("OkHttp %s Writer", str), false));
        this.f6141 = scheduledThreadPoolExecutor;
        if (c1272.f6159 != 0) {
            p046.C1271.C1273 c1273 = new p046.C1271.C1273();
            int i2 = c1272.f6159;
            scheduledThreadPoolExecutor.scheduleAtFixedRate(c1273, i2, i2, java.util.concurrent.TimeUnit.MILLISECONDS);
        }
        this.f6156 = new java.util.concurrent.ThreadPoolExecutor(0, 1, 60L, java.util.concurrent.TimeUnit.SECONDS, new java.util.concurrent.LinkedBlockingQueue(), p011.C0866.m4460(p011.C0866.m4483("OkHttp %s Push Observer", str), true));
        c1298.m5990(7, 65535);
        c1298.m5990(5, 16384);
        this.f6149 = c1298.m5996();
        this.f6147 = c1272.f6163;
        this.f6139 = new p046.C1297(c1272.f6165, z);
        this.f6136 = new p046.C1271.C1281(new p046.C1261(c1272.f6161, z));
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public static /* synthetic */ long m5894(p046.C1271 c1271) {
        long j = c1271.f6154;
        c1271.f6154 = 1 + j;
        return j;
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public static /* synthetic */ long m5898(p046.C1271 c1271) {
        long j = c1271.f6157;
        c1271.f6157 = 1 + j;
        return j;
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public static /* synthetic */ long m5901(p046.C1271 c1271) {
        long j = c1271.f6155;
        c1271.f6155 = 1 + j;
        return j;
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public static /* synthetic */ long m5903(p046.C1271 c1271) {
        long j = c1271.f6140;
        c1271.f6140 = 1 + j;
        return j;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        m5924(p046.EnumC1269.NO_ERROR, p046.EnumC1269.CANCEL, null);
    }

    public void flush() {
        this.f6139.flush();
    }

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public void m5905() {
        synchronized (this) {
            try {
                long j = this.f6140;
                long j2 = this.f6142;
                if (j < j2) {
                    return;
                }
                this.f6142 = j2 + 1;
                this.f6138 = java.lang.System.nanoTime() + 1000000000;
                try {
                    this.f6141.execute(new p046.C1271.C1275("OkHttp %s ping", this.f6158));
                } catch (java.util.concurrent.RejectedExecutionException unused) {
                }
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }

    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't find top splitter block for handler:B:23:0x0041
        	at jadx.core.utils.BlockUtils.getTopSplitterForHandler(BlockUtils.java:1478)
        	at jadx.core.dex.visitors.regions.maker.ExcHandlersRegionMaker.collectHandlerRegions(ExcHandlersRegionMaker.java:53)
        	at jadx.core.dex.visitors.regions.maker.ExcHandlersRegionMaker.process(ExcHandlersRegionMaker.java:38)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:27)
        */
    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public void m5906(int r9, java.util.List<p046.C1270> r10) throws java.lang.Throwable {
        /*
            r8 = this;
            monitor-enter(r8)
            java.util.Set<java.lang.Integer> r0 = r8.f6134     // Catch: java.lang.Throwable -> L3c
            java.lang.Integer r1 = java.lang.Integer.valueOf(r9)     // Catch: java.lang.Throwable -> L3c
            boolean r0 = r0.contains(r1)     // Catch: java.lang.Throwable -> L3c
            if (r0 == 0) goto L18
            ᛸ.ᡋ r10 = p046.EnumC1269.PROTOCOL_ERROR     // Catch: java.lang.Throwable -> L14
            r8.m5909(r9, r10)     // Catch: java.lang.Throwable -> L14
            monitor-exit(r8)     // Catch: java.lang.Throwable -> L14
            return
        L14:
            r0 = move-exception
            r9 = r0
            r3 = r8
            goto L3f
        L18:
            java.util.Set<java.lang.Integer> r0 = r8.f6134     // Catch: java.lang.Throwable -> L3c
            java.lang.Integer r1 = java.lang.Integer.valueOf(r9)     // Catch: java.lang.Throwable -> L3c
            r0.add(r1)     // Catch: java.lang.Throwable -> L3c
            monitor-exit(r8)     // Catch: java.lang.Throwable -> L3c
            ᛸ.ⱍ$㷘 r2 = new ᛸ.ⱍ$㷘     // Catch: java.util.concurrent.RejectedExecutionException -> L3a
            java.lang.String r4 = "OkHttp %s Push Request[%s]"
            java.lang.String r0 = r8.f6158     // Catch: java.util.concurrent.RejectedExecutionException -> L3a
            java.lang.Integer r1 = java.lang.Integer.valueOf(r9)     // Catch: java.util.concurrent.RejectedExecutionException -> L3a
            java.lang.Object[] r5 = new java.lang.Object[]{r0, r1}     // Catch: java.util.concurrent.RejectedExecutionException -> L3a
            r3 = r8
            r6 = r9
            r7 = r10
            r2.<init>(r4, r5, r6, r7)     // Catch: java.util.concurrent.RejectedExecutionException -> L3b
            r8.m5908(r2)     // Catch: java.util.concurrent.RejectedExecutionException -> L3b
            return
        L3a:
            r3 = r8
        L3b:
            return
        L3c:
            r0 = move-exception
            r3 = r8
        L3e:
            r9 = r0
        L3f:
            monitor-exit(r8)     // Catch: java.lang.Throwable -> L41
            throw r9
        L41:
            r0 = move-exception
            goto L3e
        */
        throw new UnsupportedOperationException("Method not decompiled: p046.C1271.m5906(int, java.util.List):void");
    }

    /* JADX INFO: renamed from: ࠇ, reason: contains not printable characters */
    public void m5907(int i, long j) {
        try {
            this.f6141.execute(new p046.C1271.C1274("OkHttp Window Update %s stream %d", new java.lang.Object[]{this.f6158, java.lang.Integer.valueOf(i)}, i, j));
        } catch (java.util.concurrent.RejectedExecutionException unused) {
        }
    }

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public final synchronized void m5908(p011.AbstractRunnableC0861 abstractRunnableC0861) {
        if (!this.f6135) {
            this.f6156.execute(abstractRunnableC0861);
        }
    }

    /* JADX INFO: renamed from: མ, reason: contains not printable characters */
    public void m5909(int i, p046.EnumC1269 enumC1269) {
        try {
            this.f6141.execute(new p046.C1271.C1277("OkHttp %s stream %d", new java.lang.Object[]{this.f6158, java.lang.Integer.valueOf(i)}, i, enumC1269));
        } catch (java.util.concurrent.RejectedExecutionException unused) {
        }
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public synchronized int m5910() {
        return this.f6144.m5998(Integer.MAX_VALUE);
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public final p046.C1264 m5911(int i, java.util.List<p046.C1270> list, boolean z) throws java.lang.Throwable {
        java.lang.Throwable th;
        boolean z2 = !z;
        synchronized (this.f6139) {
            try {
                try {
                    try {
                        synchronized (this) {
                            try {
                                if (this.f6150 > 1073741823) {
                                    try {
                                        m5915(p046.EnumC1269.REFUSED_STREAM);
                                    } catch (java.lang.Throwable th2) {
                                        th = th2;
                                    }
                                }
                                if (this.f6135) {
                                    throw new p046.C1288();
                                }
                                int i2 = this.f6150;
                                this.f6150 = i2 + 2;
                                p046.C1264 c1264 = new p046.C1264(i2, this, z2, false, null);
                                boolean z3 = !z || this.f6149 == 0 || c1264.f6087 == 0;
                                if (c1264.m5881()) {
                                    this.f6153.put(java.lang.Integer.valueOf(i2), c1264);
                                }
                                if (i == 0) {
                                    this.f6139.m5986(z2, i2, list);
                                } else {
                                    if (this.f6143) {
                                        throw new java.lang.IllegalArgumentException("client streams shouldn't have associated stream IDs");
                                    }
                                    this.f6139.m5987(i, i2, list);
                                }
                                if (z3) {
                                    this.f6139.flush();
                                }
                                return c1264;
                            } catch (java.lang.Throwable th3) {
                                th = th3;
                                th = th;
                            }
                            throw th;
                        }
                    } catch (java.lang.Throwable th4) {
                        th = th4;
                        throw th;
                    }
                } catch (java.lang.Throwable th5) {
                    th = th5;
                }
            } catch (java.lang.Throwable th6) {
                th = th6;
            }
        }
    }

    /* JADX INFO: renamed from: ᓶ, reason: contains not printable characters */
    public void m5912(int i, boolean z, p027.C1065 c1065, long j) {
        long j2;
        int iMin;
        long j3;
        if (j == 0) {
            this.f6139.m5979(z, i, c1065, 0);
            return;
        }
        while (j > 0) {
            synchronized (this) {
                while (true) {
                    try {
                        try {
                            j2 = this.f6149;
                            if (j2 <= 0) {
                                if (!this.f6153.containsKey(java.lang.Integer.valueOf(i))) {
                                    throw new java.io.IOException("stream closed");
                                }
                                wait();
                            }
                        } catch (java.lang.InterruptedException unused) {
                            java.lang.Thread.currentThread().interrupt();
                            throw new java.io.InterruptedIOException();
                        }
                    } catch (java.lang.Throwable th) {
                        throw th;
                    }
                }
                iMin = java.lang.Math.min((int) java.lang.Math.min(j, j2), this.f6139.m5978());
                j3 = iMin;
                this.f6149 -= j3;
            }
            j -= j3;
            this.f6139.m5979(z && j == 0, i, c1065, iMin);
        }
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public final void m5913(@javax.annotation.Nullable java.io.IOException iOException) {
        p046.EnumC1269 enumC1269 = p046.EnumC1269.PROTOCOL_ERROR;
        m5924(enumC1269, enumC1269, iOException);
    }

    /* JADX INFO: renamed from: ឡ, reason: contains not printable characters */
    public synchronized void m5914(long j) {
        long j2 = this.f6148 + j;
        this.f6148 = j2;
        if (j2 >= this.f6151.m5996() / 2) {
            m5907(0, this.f6148);
            this.f6148 = 0L;
        }
    }

    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public void m5915(p046.EnumC1269 enumC1269) {
        synchronized (this.f6139) {
            synchronized (this) {
                if (this.f6135) {
                    return;
                }
                this.f6135 = true;
                this.f6139.m5988(this.f6146, enumC1269, p011.C0866.f3762);
            }
        }
    }

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public boolean m5916(int i) {
        return i != 0 && (i & 1) == 0;
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public synchronized boolean m5917(long j) {
        if (this.f6135) {
            return false;
        }
        return this.f6140 >= this.f6142 || j < this.f6138;
    }

    /* JADX INFO: renamed from: Ḙ, reason: contains not printable characters */
    public void m5918(int i, boolean z, java.util.List<p046.C1270> list) {
        this.f6139.m5986(z, i, list);
    }

    /* JADX INFO: renamed from: Ὗ, reason: contains not printable characters */
    public void m5919(boolean z) {
        if (z) {
            this.f6139.m5981();
            this.f6139.m5983(this.f6151);
            int iM5996 = this.f6151.m5996();
            if (iM5996 != 65535) {
                this.f6139.m5980(0, iM5996 - 65535);
            }
        }
        new java.lang.Thread(this.f6136).start();
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public void m5920(int i, p027.InterfaceC1085 interfaceC1085, int i2, boolean z) throws java.io.IOException {
        p027.C1065 c1065 = new p027.C1065();
        long j = i2;
        interfaceC1085.mo5111(j);
        interfaceC1085.mo4334(c1065, j);
        if (c1065.size() == j) {
            m5908(new p046.C1271.C1276("OkHttp %s Push Data[%s]", new java.lang.Object[]{this.f6158, java.lang.Integer.valueOf(i)}, i, c1065, i2, z));
            return;
        }
        throw new java.io.IOException(c1065.size() + " != " + i2);
    }

    /* JADX INFO: renamed from: ⲻ, reason: contains not printable characters */
    public void m5921(int i, p046.EnumC1269 enumC1269) {
        this.f6139.m5985(i, enumC1269);
    }

    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public void m5922() {
        m5919(true);
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public p046.C1264 m5923(java.util.List<p046.C1270> list, boolean z) {
        return m5911(0, list, z);
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public void m5924(p046.EnumC1269 enumC1269, p046.EnumC1269 enumC12610, @javax.annotation.Nullable java.io.IOException iOException) {
        p046.C1264[] c1264Arr;
        try {
            m5915(enumC1269);
        } catch (java.io.IOException unused) {
        }
        synchronized (this) {
            try {
                if (this.f6153.isEmpty()) {
                    c1264Arr = null;
                } else {
                    c1264Arr = (p046.C1264[]) this.f6153.values().toArray(new p046.C1264[this.f6153.size()]);
                    this.f6153.clear();
                }
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
        if (c1264Arr != null) {
            for (p046.C1264 c1264 : c1264Arr) {
                try {
                    c1264.m5882(enumC12610, iOException);
                } catch (java.io.IOException unused2) {
                }
            }
        }
        try {
            this.f6139.close();
        } catch (java.io.IOException unused3) {
        }
        try {
            this.f6147.close();
        } catch (java.io.IOException unused4) {
        }
        this.f6141.shutdown();
        this.f6156.shutdown();
    }

    /* JADX INFO: renamed from: 㜿, reason: contains not printable characters */
    public void m5925(boolean z, int i, int i2) {
        try {
            this.f6139.m5982(z, i, i2);
        } catch (java.io.IOException e) {
            m5913(e);
        }
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public synchronized p046.C1264 m5926(int i) {
        return this.f6153.get(java.lang.Integer.valueOf(i));
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public synchronized p046.C1264 m5927(int i) {
        p046.C1264 c1264Remove;
        c1264Remove = this.f6153.remove(java.lang.Integer.valueOf(i));
        notifyAll();
        return c1264Remove;
    }

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public void m5928(int i, p046.EnumC1269 enumC1269) {
        m5908(new p046.C1271.C1278("OkHttp %s Push Reset[%s]", new java.lang.Object[]{this.f6158, java.lang.Integer.valueOf(i)}, i, enumC1269));
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public void m5929(int i, java.util.List<p046.C1270> list, boolean z) {
        try {
            try {
                m5908(new p046.C1271.C1287("OkHttp %s Push Headers[%s]", new java.lang.Object[]{this.f6158, java.lang.Integer.valueOf(i)}, i, list, z));
            } catch (java.util.concurrent.RejectedExecutionException unused) {
            }
        } catch (java.util.concurrent.RejectedExecutionException unused2) {
        }
    }

    /* JADX INFO: renamed from: ᛸ.ⱍ$㿊, reason: contains not printable characters */
    public class C1281 extends p011.AbstractRunnableC0861 implements p046.C1261.InterfaceC1262 {

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final p046.C1261 f6190;

        /* JADX INFO: renamed from: ᛸ.ⱍ$㿊$ᡋ, reason: contains not printable characters */
        public class C1282 extends p011.AbstractRunnableC0861 {

            /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
            public final /* synthetic */ boolean f6192;

            /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
            public final /* synthetic */ p046.C1298 f6193;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C1282(java.lang.String str, java.lang.Object[] objArr, boolean z, p046.C1298 c1298) {
                super(str, objArr);
                this.f6192 = z;
                this.f6193 = c1298;
            }

            @Override // p011.AbstractRunnableC0861
            /* JADX INFO: renamed from: 㭈 */
            public void mo4440() {
                p046.C1271.C1281.this.m5934(this.f6192, this.f6193);
            }
        }

        /* JADX INFO: renamed from: ᛸ.ⱍ$㿊$ⰼ, reason: contains not printable characters */
        public class C1283 extends p011.AbstractRunnableC0861 {
            public C1283(java.lang.String str, java.lang.Object... objArr) {
                super(str, objArr);
            }

            @Override // p011.AbstractRunnableC0861
            /* JADX INFO: renamed from: 㭈 */
            public void mo4440() {
                p046.C1271 c1271 = p046.C1271.this;
                c1271.f6145.mo5055(c1271);
            }
        }

        /* JADX INFO: renamed from: ᛸ.ⱍ$㿊$Ⲩ, reason: contains not printable characters */
        public class C1284 extends p011.AbstractRunnableC0861 {

            /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
            public final /* synthetic */ p046.C1264 f6196;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C1284(java.lang.String str, java.lang.Object[] objArr, p046.C1264 c1264) {
                super(str, objArr);
                this.f6196 = c1264;
            }

            @Override // p011.AbstractRunnableC0861
            /* JADX INFO: renamed from: 㭈 */
            public void mo4440() {
                try {
                    p046.C1271.this.f6145.mo5051(this.f6196);
                } catch (java.io.IOException e) {
                    p035.C1175.m5557().mo5536(4, "Http2Connection.Listener failure for " + p046.C1271.this.f6158, e);
                    try {
                        this.f6196.m5882(p046.EnumC1269.PROTOCOL_ERROR, e);
                    } catch (java.io.IOException unused) {
                    }
                }
            }
        }

        public C1281(p046.C1261 c1261) {
            super("OkHttp %s", p046.C1271.this.f6158);
            this.f6190 = c1261;
        }

        @Override // p046.C1261.InterfaceC1262
        /* JADX INFO: renamed from: Խ */
        public void mo5859(int i, p046.EnumC1269 enumC1269) {
            if (p046.C1271.this.m5916(i)) {
                p046.C1271.this.m5928(i, enumC1269);
                return;
            }
            p046.C1264 c1264M5927 = p046.C1271.this.m5927(i);
            if (c1264M5927 != null) {
                c1264M5927.m5873(enumC1269);
            }
        }

        @Override // p046.C1261.InterfaceC1262
        /* JADX INFO: renamed from: ᜩ */
        public void mo5860(int i, long j) {
            if (i == 0) {
                synchronized (p046.C1271.this) {
                    p046.C1271 c1271 = p046.C1271.this;
                    c1271.f6149 += j;
                    c1271.notifyAll();
                }
                return;
            }
            p046.C1264 c1264M5926 = p046.C1271.this.m5926(i);
            if (c1264M5926 != null) {
                synchronized (c1264M5926) {
                    c1264M5926.m5879(j);
                }
            }
        }

        @Override // p046.C1261.InterfaceC1262
        /* JADX INFO: renamed from: ⰼ */
        public void mo5862(boolean z, int i, int i2) {
            if (!z) {
                try {
                    p046.C1271.this.f6141.execute(p046.C1271.this.new C1279(true, i, i2));
                    return;
                } catch (java.util.concurrent.RejectedExecutionException unused) {
                    return;
                }
            }
            synchronized (p046.C1271.this) {
                try {
                    if (i == 1) {
                        p046.C1271.m5898(p046.C1271.this);
                    } else if (i == 2) {
                        p046.C1271.m5903(p046.C1271.this);
                    } else if (i == 3) {
                        p046.C1271.m5901(p046.C1271.this);
                        p046.C1271.this.notifyAll();
                    }
                } catch (java.lang.Throwable th) {
                    throw th;
                }
            }
        }

        @Override // p046.C1261.InterfaceC1262
        /* JADX INFO: renamed from: Ⲩ */
        public void mo5864(boolean z, p046.C1298 c1298) {
            try {
                p046.C1271.this.f6141.execute(new p046.C1271.C1281.C1282("OkHttp %s ACK Settings", new java.lang.Object[]{p046.C1271.this.f6158}, z, c1298));
            } catch (java.util.concurrent.RejectedExecutionException unused) {
            }
        }

        @Override // p046.C1261.InterfaceC1262
        /* JADX INFO: renamed from: 㫗 */
        public void mo5865(boolean z, int i, int i2, java.util.List<p046.C1270> list) {
            if (p046.C1271.this.m5916(i)) {
                p046.C1271.this.m5929(i, list, z);
                return;
            }
            synchronized (p046.C1271.this) {
                try {
                    p046.C1264 c1264M5926 = p046.C1271.this.m5926(i);
                    if (c1264M5926 != null) {
                        c1264M5926.m5875(p011.C0866.m4464(list), z);
                        return;
                    }
                    if (p046.C1271.this.f6135) {
                        return;
                    }
                    p046.C1271 c1271 = p046.C1271.this;
                    if (i <= c1271.f6146) {
                        return;
                    }
                    if (i % 2 == c1271.f6150 % 2) {
                        return;
                    }
                    p046.C1264 c1264 = new p046.C1264(i, p046.C1271.this, false, z, p011.C0866.m4464(list));
                    p046.C1271 c1272 = p046.C1271.this;
                    c1272.f6146 = i;
                    c1272.f6153.put(java.lang.Integer.valueOf(i), c1264);
                    p046.C1271.f6133.execute(new p046.C1271.C1281.C1284("OkHttp %s stream %d", new java.lang.Object[]{p046.C1271.this.f6158, java.lang.Integer.valueOf(i)}, c1264));
                } catch (java.lang.Throwable th) {
                    throw th;
                }
            }
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v0, types: [ᛸ.ᡋ] */
        /* JADX WARN: Type inference failed for: r0v3 */
        /* JADX WARN: Type inference failed for: r0v5, types: [java.io.Closeable, ᛸ.Խ] */
        /* JADX WARN: Type inference fix 'apply assigned field type' failed
        java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
        	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
        	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
        	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
         */
        @Override // p011.AbstractRunnableC0861
        /* JADX INFO: renamed from: 㭈 */
        public void mo4440() throws java.lang.Throwable {
            p046.EnumC1269 enumC1269;
            p046.EnumC1269 enumC12610 = p046.EnumC1269.INTERNAL_ERROR;
            java.io.IOException e = null;
            try {
                try {
                    this.f6190.m5848(this);
                    while (this.f6190.m5851(false, this)) {
                    }
                    p046.EnumC1269 enumC12611 = p046.EnumC1269.NO_ERROR;
                    try {
                        p046.C1271.this.m5924(enumC12611, p046.EnumC1269.CANCEL, null);
                        enumC1269 = enumC12611;
                    } catch (java.io.IOException e2) {
                        e = e2;
                        p046.EnumC1269 enumC12612 = p046.EnumC1269.PROTOCOL_ERROR;
                        p046.C1271 c1271 = p046.C1271.this;
                        c1271.m5924(enumC12612, enumC12612, e);
                        enumC1269 = c1271;
                    }
                } catch (java.lang.Throwable th) {
                    th = th;
                    p046.C1271.this.m5924(enumC1269, enumC12610, e);
                    p011.C0866.m4475(this.f6190);
                    throw th;
                }
            } catch (java.io.IOException e3) {
                e = e3;
            } catch (java.lang.Throwable th2) {
                th = th2;
                enumC1269 = enumC12610;
                p046.C1271.this.m5924(enumC1269, enumC12610, e);
                p011.C0866.m4475(this.f6190);
                throw th;
            }
            enumC12610 = this.f6190;
            p011.C0866.m4475(enumC12610);
        }

        @Override // p046.C1261.InterfaceC1262
        /* JADX INFO: renamed from: 㷘 */
        public void mo5866(boolean z, int i, p027.InterfaceC1085 interfaceC1085, int i2) throws java.io.IOException {
            if (p046.C1271.this.m5916(i)) {
                p046.C1271.this.m5920(i, interfaceC1085, i2, z);
                return;
            }
            p046.C1264 c1264M5926 = p046.C1271.this.m5926(i);
            if (c1264M5926 == null) {
                p046.C1271.this.m5909(i, p046.EnumC1269.PROTOCOL_ERROR);
                long j = i2;
                p046.C1271.this.m5914(j);
                interfaceC1085.skip(j);
                return;
            }
            c1264M5926.m5886(interfaceC1085, i2);
            if (z) {
                c1264M5926.m5875(p011.C0866.f3760, true);
            }
        }

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public void m5934(boolean z, p046.C1298 c1298) {
            p046.C1264[] c1264Arr;
            long j;
            synchronized (p046.C1271.this.f6139) {
                synchronized (p046.C1271.this) {
                    try {
                        int iM5996 = p046.C1271.this.f6144.m5996();
                        if (z) {
                            p046.C1271.this.f6144.m5994();
                        }
                        p046.C1271.this.f6144.m5989(c1298);
                        int iM5997 = p046.C1271.this.f6144.m5996();
                        c1264Arr = null;
                        if (iM5997 == -1 || iM5997 == iM5996) {
                            j = 0;
                        } else {
                            j = iM5997 - iM5996;
                            if (!p046.C1271.this.f6153.isEmpty()) {
                                c1264Arr = (p046.C1264[]) p046.C1271.this.f6153.values().toArray(new p046.C1264[p046.C1271.this.f6153.size()]);
                            }
                        }
                    } catch (java.lang.Throwable th) {
                        throw th;
                    }
                }
                try {
                    p046.C1271 c1271 = p046.C1271.this;
                    c1271.f6139.m5976(c1271.f6144);
                } catch (java.io.IOException e) {
                    p046.C1271.this.m5913(e);
                }
            }
            if (c1264Arr != null) {
                for (p046.C1264 c1264 : c1264Arr) {
                    synchronized (c1264) {
                        c1264.m5879(j);
                    }
                }
            }
            p046.C1271.f6133.execute(new p046.C1271.C1281.C1283("OkHttp %s settings", p046.C1271.this.f6158));
        }

        @Override // p046.C1261.InterfaceC1262
        /* JADX INFO: renamed from: 䅮 */
        public void mo5867(int i, int i2, java.util.List<p046.C1270> list) throws java.lang.Throwable {
            p046.C1271.this.m5906(i2, list);
        }

        @Override // p046.C1261.InterfaceC1262
        /* JADX INFO: renamed from: 䊌 */
        public void mo5868(int i, p046.EnumC1269 enumC1269, p027.C1066 c1066) {
            p046.C1264[] c1264Arr;
            c1066.size();
            synchronized (p046.C1271.this) {
                c1264Arr = (p046.C1264[]) p046.C1271.this.f6153.values().toArray(new p046.C1264[p046.C1271.this.f6153.size()]);
                p046.C1271.this.f6135 = true;
            }
            for (p046.C1264 c1264 : c1264Arr) {
                if (c1264.m5880() > i && c1264.m5885()) {
                    c1264.m5873(p046.EnumC1269.REFUSED_STREAM);
                    p046.C1271.this.m5927(c1264.m5880());
                }
            }
        }

        @Override // p046.C1261.InterfaceC1262
        /* JADX INFO: renamed from: ᡋ */
        public void mo5861() {
        }

        @Override // p046.C1261.InterfaceC1262
        /* JADX INFO: renamed from: ⱍ */
        public void mo5863(int i, int i2, int i3, boolean z) {
        }
    }

    /* JADX INFO: renamed from: ᛸ.ⱍ$䅮, reason: contains not printable characters */
    public static abstract class AbstractC1285 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static final p046.C1271.AbstractC1285 f6198 = new p046.C1271.AbstractC1285.C1286();

        /* JADX INFO: renamed from: ᛸ.ⱍ$䅮$Ⲩ, reason: contains not printable characters */
        public class C1286 extends p046.C1271.AbstractC1285 {
            @Override // p046.C1271.AbstractC1285
            /* JADX INFO: renamed from: ᡋ */
            public void mo5051(p046.C1264 c1264) {
                c1264.m5882(p046.EnumC1269.REFUSED_STREAM, null);
            }
        }

        /* JADX INFO: renamed from: ᡋ */
        public abstract void mo5051(p046.C1264 c1264);

        /* JADX INFO: renamed from: Ⲩ */
        public void mo5055(p046.C1271 c1271) {
        }
    }
}
