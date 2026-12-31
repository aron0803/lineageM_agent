package p138;

/* JADX INFO: renamed from: 䅪.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class AsyncTaskC2633 extends android.os.AsyncTask<java.lang.Void, java.lang.Void, com.lineagem.botv3.verification.VersionModel> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p103.C2100 f11364;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean f11365;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<p138.AsyncTaskC2633.InterfaceC2634> f11366;

    /* JADX INFO: renamed from: 䅪.Ⲩ$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC2634 {
        /* JADX INFO: renamed from: ᠰ */
        void mo3589(com.lineagem.botv3.verification.VersionModel versionModel);
    }

    public AsyncTaskC2633(p138.AsyncTaskC2633.InterfaceC2634 interfaceC2634, boolean z) {
        this.f11366 = new java.lang.ref.WeakReference<>(interfaceC2634);
        this.f11365 = z;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p103.C2100 m9439() {
        if (this.f11364 == null) {
            p103.C2100.C2101 c2101 = new p103.C2100.C2101();
            java.util.concurrent.TimeUnit timeUnit = java.util.concurrent.TimeUnit.SECONDS;
            this.f11364 = c2101.m7605(15L, timeUnit).m7609(15L, timeUnit).m7606(30L, timeUnit).m7608(false).m7607();
        }
        return this.f11364;
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void onPostExecute(com.lineagem.botv3.verification.VersionModel versionModel) {
        p138.AsyncTaskC2633.InterfaceC2634 interfaceC2634 = this.f11366.get();
        if (interfaceC2634 != null) {
            interfaceC2634.mo3589(versionModel);
        }
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public com.lineagem.botv3.verification.VersionModel doInBackground(java.lang.Void... voidArr) throws java.lang.Exception {
        try {
            p103.C2146 c2146Mo7822 = m9439().m7581(new p103.C2108.C2109().m7655(this.f11365 ? p067.C1497.m6528("Jdz3ZUlTA0HyVkfQ3LF6D7mWc366rRR6MtlfmvsYwFs5x+d6TQcDCftLX97PsnpOsJ52fba8E3t7\nxQ==\n", "TaiDFTppLG6ePym7vcETId7yHxPdg3ofRvY+6pI3oS4=\n") : p067.C1497.m6528("kdLIQOTeu02phDbUQ2NVjmOfHIC3+pXWtSzqfHmIR36Nydhf4Iq7BaCZLtpQYFXPapcZg7vrktf8\nMQ==\n", "+aa8MJfklGLF7Vi/IhM8oAT7cO3Q1PuzwQOLDBCnJgs=\n")).m7654()).mo7822();
            if (!c2146Mo7822.m7842()) {
                return null;
            }
            java.lang.String strM7771 = c2146Mo7822.m7840().m7771();
            if (p099.C2074.m7465(strM7771)) {
                return null;
            }
            return (com.lineagem.botv3.verification.VersionModel) p086.C1742.m7105(strM7771, com.lineagem.botv3.verification.VersionModel.class);
        } catch (java.io.IOException e) {
            e.printStackTrace();
            return null;
        }
    }
}
