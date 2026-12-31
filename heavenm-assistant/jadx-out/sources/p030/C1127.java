package p030;

/* JADX INFO: renamed from: ᐔ.㿊, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1127 extends p005.AbstractC0836 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final p030.C1127.C1130 f4865;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final p030.C1127.C1130 f4866;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final java.lang.Process f4867;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final p030.C1127.C1128 f4868;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final java.util.concurrent.locks.Condition f4869;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final java.util.ArrayDeque<p005.AbstractC0836.InterfaceC0839> f4870;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final java.util.concurrent.locks.ReentrantLock f4871;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public boolean f4872;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public volatile int f4873;

    /* JADX INFO: renamed from: ᐔ.㿊$ᡋ, reason: contains not printable characters */
    public static class C1128 extends java.io.FilterOutputStream {
        public C1128(java.io.OutputStream outputStream) {
            super(outputStream instanceof java.io.BufferedOutputStream ? outputStream : new java.io.BufferedOutputStream(outputStream));
        }

        @Override // java.io.FilterOutputStream, java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws java.io.IOException {
            ((java.io.FilterOutputStream) this).out.flush();
        }

        @Override // java.io.FilterOutputStream, java.io.OutputStream
        public void write(byte[] bArr, int i, int i2) throws java.io.IOException {
            ((java.io.FilterOutputStream) this).out.write(bArr, i, i2);
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public void m5317() throws java.io.IOException {
            super.close();
        }
    }

    public C1127(p030.C1123 c1123, java.lang.Process process) throws java.io.IOException {
        java.util.concurrent.locks.ReentrantLock reentrantLock = new java.util.concurrent.locks.ReentrantLock();
        this.f4871 = reentrantLock;
        this.f4869 = reentrantLock.newCondition();
        this.f4870 = new java.util.ArrayDeque<>();
        this.f4872 = false;
        this.f4873 = -1;
        this.f4867 = process;
        this.f4868 = new p030.C1127.C1128(process.getOutputStream());
        this.f4865 = new p030.C1127.C1130(process.getInputStream());
        this.f4866 = new p030.C1127.C1130(process.getErrorStream());
        java.util.concurrent.FutureTask futureTask = new java.util.concurrent.FutureTask(new java.util.concurrent.Callable() { // from class: ᐔ.䅮
            @Override // java.util.concurrent.Callable
            public final java.lang.Object call() {
                return this.f4876.m5314();
            }
        });
        p005.AbstractC0836.f3687.execute(futureTask);
        try {
            try {
                this.f4873 = ((java.lang.Integer) futureTask.get(c1123.f4853, java.util.concurrent.TimeUnit.SECONDS)).intValue();
            } catch (java.lang.InterruptedException e) {
                throw new java.io.IOException("Shell check interrupted", e);
            } catch (java.util.concurrent.ExecutionException e2) {
                java.lang.Throwable cause = e2.getCause();
                if (!(cause instanceof java.io.IOException)) {
                    throw new java.io.IOException("Unknown ExecutionException", cause);
                }
                throw ((java.io.IOException) cause);
            } catch (java.util.concurrent.TimeoutException e3) {
                throw new java.io.IOException("Shell check timeout", e3);
            }
        } catch (java.io.IOException e4) {
            m5311();
            throw e4;
        }
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        if (this.f4873 < 0) {
            return;
        }
        m5311();
    }

    @Override // p005.AbstractC0836
    /* JADX INFO: renamed from: ᐂ */
    public int mo4368() {
        return this.f4873;
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public final void m5311() {
        this.f4873 = -1;
        try {
            this.f4868.m5317();
        } catch (java.io.IOException unused) {
        }
        try {
            this.f4866.m5320();
        } catch (java.io.IOException unused2) {
        }
        try {
            this.f4865.m5320();
        } catch (java.io.IOException unused3) {
        }
        this.f4867.destroy();
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public final synchronized void m5312(p005.AbstractC0836.InterfaceC0839 interfaceC0839) {
        if (this.f4873 < 0) {
            interfaceC0839.mo4371();
            return;
        }
        p005.C0843.m4381(this.f4865);
        p005.C0843.m4381(this.f4866);
        try {
            this.f4868.write(10);
            this.f4868.flush();
            interfaceC0839.mo4370(this.f4868, this.f4865, this.f4866);
        } catch (java.io.IOException unused) {
            m5311();
            interfaceC0839.mo4371();
        }
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public final void m5313() {
        while (true) {
            p005.AbstractC0836.InterfaceC0839 interfaceC0839M5315 = m5315(false);
            if (interfaceC0839M5315 == null) {
                return;
            } else {
                try {
                    m5312(interfaceC0839M5315);
                } catch (java.io.IOException unused) {
                }
            }
        }
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public final java.lang.Integer m5314() throws java.io.IOException {
        int i;
        try {
            this.f4867.exitValue();
            throw new java.io.IOException("Created process has terminated");
        } catch (java.lang.IllegalThreadStateException unused) {
            p005.C0843.m4381(this.f4865);
            p005.C0843.m4381(this.f4866);
            java.io.BufferedReader bufferedReader = new java.io.BufferedReader(new java.io.InputStreamReader(this.f4865));
            try {
                p030.C1127.C1128 c1128 = this.f4868;
                java.nio.charset.Charset charset = java.nio.charset.StandardCharsets.UTF_8;
                c1128.write("echo SHELL_TEST\n".getBytes(charset));
                this.f4868.flush();
                java.lang.String line = bufferedReader.readLine();
                if (android.text.TextUtils.isEmpty(line) || !line.contains("SHELL_TEST")) {
                    throw new java.io.IOException("Created process is not a shell");
                }
                this.f4868.write("id\n".getBytes(charset));
                this.f4868.flush();
                java.lang.String line2 = bufferedReader.readLine();
                if (android.text.TextUtils.isEmpty(line2) || !line2.contains("uid=0")) {
                    i = 0;
                } else {
                    i = 1;
                    p030.C1115.m5289(true);
                    java.lang.String strM4380 = p005.C0843.m4380(java.lang.System.getProperty("user.dir"));
                    this.f4868.write(("cd " + strM4380 + "\n").getBytes(charset));
                    this.f4868.flush();
                }
                bufferedReader.close();
                return java.lang.Integer.valueOf(i);
            } catch (java.lang.Throwable th) {
                try {
                    bufferedReader.close();
                } catch (java.lang.Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public final p005.AbstractC0836.InterfaceC0839 m5315(boolean z) {
        this.f4871.lock();
        try {
            p005.AbstractC0836.InterfaceC0839 interfaceC0839Poll = this.f4870.poll();
            if (interfaceC0839Poll == null) {
                this.f4872 = false;
                this.f4869.signalAll();
                this.f4871.unlock();
                return null;
            }
            if (interfaceC0839Poll instanceof p030.C1127.C1129) {
                ((p030.C1127.C1129) interfaceC0839Poll).m5319();
                this.f4871.unlock();
                return null;
            }
            if (!z) {
                this.f4871.unlock();
                return interfaceC0839Poll;
            }
            this.f4870.offerFirst(interfaceC0839Poll);
            this.f4871.unlock();
            p005.AbstractC0836.f3687.execute(new java.lang.Runnable() { // from class: ᐔ.㭈
                @Override // java.lang.Runnable
                public final void run() {
                    this.f4856.m5313();
                }
            });
            return null;
        } catch (java.lang.Throwable th) {
            this.f4871.unlock();
            throw th;
        }
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public void m5316(p005.AbstractC0836.InterfaceC0839 interfaceC0839) {
        this.f4871.lock();
        try {
            if (this.f4872) {
                p030.C1127.C1129 c1129 = new p030.C1127.C1129(this.f4871.newCondition());
                this.f4870.offer(c1129);
                c1129.m5318();
            }
            this.f4872 = true;
            this.f4871.unlock();
            m5312(interfaceC0839);
            m5315(true);
        } catch (java.lang.Throwable th) {
            this.f4871.unlock();
            throw th;
        }
    }

    /* JADX INFO: renamed from: ᐔ.㿊$Ⲩ, reason: contains not printable characters */
    public static class C1130 extends java.io.FilterInputStream {
        public C1130(java.io.InputStream inputStream) {
            super(inputStream);
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public void m5320() throws java.io.IOException {
            ((java.io.FilterInputStream) this).in.close();
        }

        @Override // java.io.FilterInputStream, java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
        public void close() {
        }
    }

    /* JADX INFO: renamed from: ᐔ.㿊$ⰼ, reason: contains not printable characters */
    public static final class C1129 implements p005.AbstractC0836.InterfaceC0839 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public boolean f4874 = false;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.util.concurrent.locks.Condition f4875;

        public C1129(java.util.concurrent.locks.Condition condition) {
            this.f4875 = condition;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void m5318() {
            while (!this.f4874) {
                try {
                    this.f4875.await();
                } catch (java.lang.InterruptedException unused) {
                }
            }
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public void m5319() {
            this.f4874 = true;
            this.f4875.signal();
        }

        @Override // p005.AbstractC0836.InterfaceC0839
        /* JADX INFO: renamed from: ᡋ */
        public void mo4370(java.io.OutputStream outputStream, java.io.InputStream inputStream, java.io.InputStream inputStream2) {
        }
    }
}
