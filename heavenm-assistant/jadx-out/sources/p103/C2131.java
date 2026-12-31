package p103;

/* JADX INFO: renamed from: 㝨.㙼, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class C2131 {
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static /* synthetic */ void m7762(java.util.concurrent.ExecutorService executorService) {
        boolean zIsTerminated;
        if (executorService == java.util.concurrent.ForkJoinPool.commonPool() || (zIsTerminated = executorService.isTerminated())) {
            return;
        }
        executorService.shutdown();
        boolean z = false;
        while (!zIsTerminated) {
            try {
                zIsTerminated = executorService.awaitTermination(1L, java.util.concurrent.TimeUnit.DAYS);
            } catch (java.lang.InterruptedException unused) {
                if (!z) {
                    executorService.shutdownNow();
                    z = true;
                }
            }
        }
        if (z) {
            java.lang.Thread.currentThread().interrupt();
        }
    }
}
