package p138;

/* JADX INFO: renamed from: 䅪.ฝ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class AsyncTaskC2622 extends android.os.AsyncTask<java.lang.Void, java.lang.Void, p095.C2010<java.util.List<com.lineagem.botv3.model.C0751>>> {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p138.AsyncTaskC2622.InterfaceC2623 f11353;

    /* JADX INFO: renamed from: 䅪.ฝ$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC2623 {
        /* JADX INFO: renamed from: Ⲩ */
        void mo7167(p095.C2010<java.util.List<com.lineagem.botv3.model.C0751>> c2010);
    }

    public AsyncTaskC2622(p138.AsyncTaskC2622.InterfaceC2623 interfaceC2623) {
        this.f11353 = interfaceC2623;
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void onPostExecute(p095.C2010<java.util.List<com.lineagem.botv3.model.C0751>> c2010) {
        p138.AsyncTaskC2622.InterfaceC2623 interfaceC2623 = this.f11353;
        if (interfaceC2623 != null) {
            interfaceC2623.mo7167(c2010);
        }
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p095.C2010<java.util.List<com.lineagem.botv3.model.C0751>> doInBackground(java.lang.Void... voidArr) {
        return com.lineagem.botv3.plugin.C0755.m3893();
    }
}
