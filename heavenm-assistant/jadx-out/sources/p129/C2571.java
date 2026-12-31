package p129;

/* JADX INFO: renamed from: 㾾.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2571 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p129.C2571.InterfaceC2572 f11221;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.lang.Object f11222;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public boolean f11223;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean f11224;

    /* JADX INFO: renamed from: 㾾.ᡋ$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC2572 {
        void onCancel();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean m9278() {
        boolean z;
        synchronized (this) {
            z = this.f11223;
        }
        return z;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m9279(p129.C2571.InterfaceC2572 interfaceC2572) {
        synchronized (this) {
            try {
                m9281();
                if (this.f11221 == interfaceC2572) {
                    return;
                }
                this.f11221 = interfaceC2572;
                if (this.f11223 && interfaceC2572 != null) {
                    interfaceC2572.onCancel();
                }
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m9280() {
        synchronized (this) {
            try {
                if (this.f11223) {
                    return;
                }
                this.f11223 = true;
                this.f11224 = true;
                p129.C2571.InterfaceC2572 interfaceC2572 = this.f11221;
                java.lang.Object obj = this.f11222;
                if (interfaceC2572 != null) {
                    try {
                        interfaceC2572.onCancel();
                    } catch (java.lang.Throwable th) {
                        synchronized (this) {
                            this.f11224 = false;
                            notifyAll();
                            throw th;
                        }
                    }
                }
                if (obj != null) {
                    ((android.os.CancellationSignal) obj).cancel();
                }
                synchronized (this) {
                    this.f11224 = false;
                    notifyAll();
                }
            } catch (java.lang.Throwable th2) {
                throw th2;
            }
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final void m9281() {
        while (this.f11224) {
            try {
                wait();
            } catch (java.lang.InterruptedException unused) {
            }
        }
    }
}
