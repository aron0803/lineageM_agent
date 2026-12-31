package p050;

/* JADX INFO: renamed from: ᠰ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1307 extends p050.AbstractC1310 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static volatile p050.C1307 f6259;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final java.util.concurrent.Executor f6260 = new p050.C1307.ExecutorC1309();

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final java.util.concurrent.Executor f6261 = new p050.C1307.ExecutorC1308();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p050.AbstractC1310 f6262;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p050.AbstractC1310 f6263;

    /* JADX INFO: renamed from: ᠰ.Ⲩ$ᡋ, reason: contains not printable characters */
    public static class ExecutorC1308 implements java.util.concurrent.Executor {
        @Override // java.util.concurrent.Executor
        public void execute(java.lang.Runnable runnable) {
            p050.C1307.m6042().mo6041(runnable);
        }
    }

    /* JADX INFO: renamed from: ᠰ.Ⲩ$Ⲩ, reason: contains not printable characters */
    public static class ExecutorC1309 implements java.util.concurrent.Executor {
        @Override // java.util.concurrent.Executor
        public void execute(java.lang.Runnable runnable) {
            p050.C1307.m6042().mo6040(runnable);
        }
    }

    public C1307() {
        p050.C1305 c1305 = new p050.C1305();
        this.f6262 = c1305;
        this.f6263 = c1305;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static p050.C1307 m6042() {
        if (f6259 != null) {
            return f6259;
        }
        synchronized (p050.C1307.class) {
            try {
                if (f6259 == null) {
                    f6259 = new p050.C1307();
                }
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
        return f6259;
    }

    @Override // p050.AbstractC1310
    /* JADX INFO: renamed from: ᡋ */
    public boolean mo6039() {
        return this.f6263.mo6039();
    }

    @Override // p050.AbstractC1310
    /* JADX INFO: renamed from: ⰼ */
    public void mo6040(java.lang.Runnable runnable) {
        this.f6263.mo6040(runnable);
    }

    @Override // p050.AbstractC1310
    /* JADX INFO: renamed from: Ⲩ */
    public void mo6041(java.lang.Runnable runnable) {
        this.f6263.mo6041(runnable);
    }
}
