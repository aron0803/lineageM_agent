package p011;

/* JADX INFO: renamed from: ݻ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractRunnableC0861 implements java.lang.Runnable {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.String f3753;

    public AbstractRunnableC0861(java.lang.String str, java.lang.Object... objArr) {
        this.f3753 = p011.C0866.m4483(str, objArr);
    }

    @Override // java.lang.Runnable
    public final void run() {
        java.lang.String name = java.lang.Thread.currentThread().getName();
        java.lang.Thread.currentThread().setName(this.f3753);
        try {
            mo4440();
        } finally {
            java.lang.Thread.currentThread().setName(name);
        }
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public abstract void mo4440();
}
