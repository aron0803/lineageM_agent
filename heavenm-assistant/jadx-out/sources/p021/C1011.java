package p021;

/* JADX INFO: renamed from: ཝ.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1011 {

    /* JADX INFO: renamed from: ཝ.㫗$ᡋ, reason: contains not printable characters */
    public static class RunnableC1012<T> implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public java.util.concurrent.Callable<T> f4596;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p132.InterfaceC2592<T> f4597;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public android.os.Handler f4598;

        /* JADX INFO: renamed from: ཝ.㫗$ᡋ$Ⲩ, reason: contains not printable characters */
        public class RunnableC1013 implements java.lang.Runnable {

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public final /* synthetic */ p132.InterfaceC2592 f4599;

            /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
            public final /* synthetic */ java.lang.Object f4600;

            public RunnableC1013(p132.InterfaceC2592 interfaceC2592, java.lang.Object obj) {
                this.f4599 = interfaceC2592;
                this.f4600 = obj;
            }

            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.lang.Runnable
            public void run() {
                this.f4599.accept(this.f4600);
            }
        }

        public RunnableC1012(android.os.Handler handler, java.util.concurrent.Callable<T> callable, p132.InterfaceC2592<T> interfaceC2592) {
            this.f4596 = callable;
            this.f4597 = interfaceC2592;
            this.f4598 = handler;
        }

        @Override // java.lang.Runnable
        public void run() {
            T tCall;
            try {
                tCall = this.f4596.call();
            } catch (java.lang.Exception unused) {
                tCall = null;
            }
            this.f4598.post(new p021.C1011.RunnableC1012.RunnableC1013(this.f4597, tCall));
        }
    }

    /* JADX INFO: renamed from: ཝ.㫗$Ⲩ, reason: contains not printable characters */
    public static class ThreadFactoryC1014 implements java.util.concurrent.ThreadFactory {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f4602;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public java.lang.String f4603;

        /* JADX INFO: renamed from: ཝ.㫗$Ⲩ$Ⲩ, reason: contains not printable characters */
        public static class C1015 extends java.lang.Thread {

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public final int f4604;

            public C1015(java.lang.Runnable runnable, java.lang.String str, int i) {
                super(runnable, str);
                this.f4604 = i;
            }

            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                android.os.Process.setThreadPriority(this.f4604);
                super.run();
            }
        }

        public ThreadFactoryC1014(java.lang.String str, int i) {
            this.f4603 = str;
            this.f4602 = i;
        }

        @Override // java.util.concurrent.ThreadFactory
        public java.lang.Thread newThread(java.lang.Runnable runnable) {
            return new p021.C1011.ThreadFactoryC1014.C1015(runnable, this.f4603, this.f4602);
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static <T> void m4942(java.util.concurrent.Executor executor, java.util.concurrent.Callable<T> callable, p132.InterfaceC2592<T> interfaceC2592) {
        executor.execute(new p021.C1011.RunnableC1012(p021.C1001.m4917(), callable, interfaceC2592));
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static <T> T m4943(java.util.concurrent.ExecutorService executorService, java.util.concurrent.Callable<T> callable, int i) throws java.lang.InterruptedException {
        try {
            return executorService.submit(callable).get(i, java.util.concurrent.TimeUnit.MILLISECONDS);
        } catch (java.lang.InterruptedException e) {
            throw e;
        } catch (java.util.concurrent.ExecutionException e2) {
            throw new java.lang.RuntimeException(e2);
        } catch (java.util.concurrent.TimeoutException unused) {
            throw new java.lang.InterruptedException("timeout");
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.util.concurrent.ThreadPoolExecutor m4944(java.lang.String str, int i, int i2) {
        java.util.concurrent.ThreadPoolExecutor threadPoolExecutor = new java.util.concurrent.ThreadPoolExecutor(0, 1, i2, java.util.concurrent.TimeUnit.MILLISECONDS, new java.util.concurrent.LinkedBlockingDeque(), new p021.C1011.ThreadFactoryC1014(str, i));
        threadPoolExecutor.allowCoreThreadTimeOut(true);
        return threadPoolExecutor;
    }
}
