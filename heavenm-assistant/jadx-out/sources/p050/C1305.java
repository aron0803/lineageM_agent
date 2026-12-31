package p050;

/* JADX INFO: renamed from: ᠰ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1305 extends p050.AbstractC1310 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public volatile android.os.Handler f6255;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.Object f6256 = new java.lang.Object();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.util.concurrent.ExecutorService f6254 = java.util.concurrent.Executors.newFixedThreadPool(4, new p050.C1305.ThreadFactoryC1306());

    /* JADX INFO: renamed from: ᠰ.ⰼ$Ⲩ, reason: contains not printable characters */
    public class ThreadFactoryC1306 implements java.util.concurrent.ThreadFactory {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.util.concurrent.atomic.AtomicInteger f6258 = new java.util.concurrent.atomic.AtomicInteger(0);

        public ThreadFactoryC1306() {
        }

        @Override // java.util.concurrent.ThreadFactory
        public java.lang.Thread newThread(java.lang.Runnable runnable) {
            java.lang.Thread thread = new java.lang.Thread(runnable);
            thread.setName(java.lang.String.format("arch_disk_io_%d", java.lang.Integer.valueOf(this.f6258.getAndIncrement())));
            return thread;
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static android.os.Handler m6038(android.os.Looper looper) {
        if (android.os.Build.VERSION.SDK_INT >= 28) {
            return android.os.Handler.createAsync(looper);
        }
        try {
            return (android.os.Handler) android.os.Handler.class.getDeclaredConstructor(android.os.Looper.class, android.os.Handler.Callback.class, java.lang.Boolean.TYPE).newInstance(looper, null, java.lang.Boolean.TRUE);
        } catch (java.lang.IllegalAccessException | java.lang.InstantiationException | java.lang.NoSuchMethodException unused) {
            return new android.os.Handler(looper);
        } catch (java.lang.reflect.InvocationTargetException unused2) {
            return new android.os.Handler(looper);
        }
    }

    @Override // p050.AbstractC1310
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean mo6039() {
        return android.os.Looper.getMainLooper().getThread() == java.lang.Thread.currentThread();
    }

    @Override // p050.AbstractC1310
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void mo6040(java.lang.Runnable runnable) {
        if (this.f6255 == null) {
            synchronized (this.f6256) {
                try {
                    if (this.f6255 == null) {
                        this.f6255 = m6038(android.os.Looper.getMainLooper());
                    }
                } catch (java.lang.Throwable th) {
                    throw th;
                }
            }
        }
        this.f6255.post(runnable);
    }

    @Override // p050.AbstractC1310
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void mo6041(java.lang.Runnable runnable) {
        this.f6254.execute(runnable);
    }
}
