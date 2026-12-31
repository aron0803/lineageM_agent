package p138;

/* JADX INFO: renamed from: 䅪.わ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class AsyncTaskC2635 extends android.os.AsyncTask<java.lang.String, java.lang.Integer, java.lang.Boolean> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.io.File f11367;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p103.C2100 f11368;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<p138.AsyncTaskC2635.InterfaceC2636> f11369;

    /* JADX INFO: renamed from: 䅪.わ$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC2636 {
        /* JADX INFO: renamed from: 㭈 */
        void mo3591(int i);

        /* JADX INFO: renamed from: 㿊 */
        void mo3593();
    }

    public AsyncTaskC2635(p138.AsyncTaskC2635.InterfaceC2636 interfaceC2636, java.io.File file) {
        this.f11369 = new java.lang.ref.WeakReference<>(interfaceC2636);
        this.f11367 = file;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p103.C2100 m9442() {
        if (this.f11368 == null) {
            p103.C2100.C2101 c2101 = new p103.C2100.C2101();
            java.util.concurrent.TimeUnit timeUnit = java.util.concurrent.TimeUnit.SECONDS;
            this.f11368 = c2101.m7605(15L, timeUnit).m7609(15L, timeUnit).m7606(60L, timeUnit).m7608(false).m7607();
        }
        return this.f11368;
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void onPostExecute(java.lang.Boolean bool) {
        p138.AsyncTaskC2635.InterfaceC2636 interfaceC2636;
        if (!bool.booleanValue() || (interfaceC2636 = this.f11369.get()) == null) {
            return;
        }
        interfaceC2636.mo3593();
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public java.lang.Boolean doInBackground(java.lang.String... strArr) {
        try {
            p103.C2146 c2146Mo7822 = m9442().m7581(new p103.C2108.C2109().m7655(strArr[0]).m7654()).mo7822();
            if (c2146Mo7822.m7842()) {
                long jMo7772 = c2146Mo7822.m7840().mo7772();
                p027.InterfaceC1085 interfaceC1085Mo7774 = c2146Mo7822.m7840().mo7774();
                p027.InterfaceC1077 interfaceC1077M5191 = p027.C1078.m5191(p027.C1078.m5194(this.f11367));
                long j = 0;
                while (true) {
                    long jMo4334 = interfaceC1085Mo7774.mo4334(interfaceC1077M5191.mo5127(), 1024L);
                    if (jMo4334 == -1) {
                        interfaceC1077M5191.mo5125(interfaceC1085Mo7774);
                        interfaceC1077M5191.flush();
                        interfaceC1077M5191.close();
                        publishProgress(100);
                        return java.lang.Boolean.TRUE;
                    }
                    j += jMo4334;
                    publishProgress(java.lang.Integer.valueOf((int) ((100 * j) / jMo7772)));
                }
            }
        } catch (java.io.IOException e) {
            e.printStackTrace();
        }
        return java.lang.Boolean.FALSE;
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void onProgressUpdate(java.lang.Integer... numArr) {
        p138.AsyncTaskC2635.InterfaceC2636 interfaceC2636 = this.f11369.get();
        if (interfaceC2636 != null) {
            interfaceC2636.mo3591(numArr[0].intValue());
        }
    }
}
