package androidx.emoji2.text;

/* JADX INFO: renamed from: androidx.emoji2.text.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0187 {

    /* JADX INFO: renamed from: androidx.emoji2.text.ᡋ$Ⲩ, reason: contains not printable characters */
    public static class C0188 {
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static android.os.Handler m857(android.os.Looper looper) {
            return android.os.Handler.createAsync(looper);
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.util.concurrent.ThreadPoolExecutor m854(final java.lang.String str) {
        java.util.concurrent.ThreadPoolExecutor threadPoolExecutor = new java.util.concurrent.ThreadPoolExecutor(0, 1, 15L, java.util.concurrent.TimeUnit.SECONDS, new java.util.concurrent.LinkedBlockingDeque(), new java.util.concurrent.ThreadFactory() { // from class: androidx.emoji2.text.Ⲩ
            @Override // java.util.concurrent.ThreadFactory
            public final java.lang.Thread newThread(java.lang.Runnable runnable) {
                return androidx.emoji2.text.C0187.m856(str, runnable);
            }
        });
        threadPoolExecutor.allowCoreThreadTimeOut(true);
        return threadPoolExecutor;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static android.os.Handler m855() {
        return android.os.Build.VERSION.SDK_INT >= 28 ? androidx.emoji2.text.C0187.C0188.m857(android.os.Looper.getMainLooper()) : new android.os.Handler(android.os.Looper.getMainLooper());
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static /* synthetic */ java.lang.Thread m856(java.lang.String str, java.lang.Runnable runnable) {
        java.lang.Thread thread = new java.lang.Thread(runnable, str);
        thread.setPriority(10);
        return thread;
    }
}
