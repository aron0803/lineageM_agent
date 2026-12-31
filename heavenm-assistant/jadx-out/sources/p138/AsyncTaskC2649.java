package p138;

/* JADX INFO: renamed from: 䅪.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class AsyncTaskC2649 extends android.os.AsyncTask<java.lang.Void, java.lang.Void, p095.C2010<java.util.List<com.lineagem.botv3.model.C0751>>> {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p138.AsyncTaskC2649.InterfaceC2650 f11381;

    /* JADX INFO: renamed from: 䅪.䊌$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC2650 {
        /* JADX INFO: renamed from: Ⲩ */
        void mo7168(p095.C2010<java.util.List<com.lineagem.botv3.model.C0751>> c2010);
    }

    public AsyncTaskC2649(p138.AsyncTaskC2649.InterfaceC2650 interfaceC2650) {
        this.f11381 = interfaceC2650;
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void onPostExecute(p095.C2010<java.util.List<com.lineagem.botv3.model.C0751>> c2010) {
        p138.AsyncTaskC2649.InterfaceC2650 interfaceC2650 = this.f11381;
        if (interfaceC2650 != null) {
            interfaceC2650.mo7168(c2010);
        }
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p095.C2010<java.util.List<com.lineagem.botv3.model.C0751>> doInBackground(java.lang.Void... voidArr) {
        return com.lineagem.botv3.plugin.C0755.m3873();
    }
}
