package p138;

/* JADX INFO: renamed from: 䅪.䅮, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class AsyncTaskC2646 extends android.os.AsyncTask<java.lang.Void, java.lang.Void, p095.C2010<p017.C0980>> {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p138.AsyncTaskC2646.InterfaceC2647 f11379;

    /* JADX INFO: renamed from: 䅪.䅮$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC2647 {
        /* JADX INFO: renamed from: Ⲩ */
        void mo7145(p095.C2010<p017.C0980> c2010);
    }

    public AsyncTaskC2646(p138.AsyncTaskC2646.InterfaceC2647 interfaceC2647) {
        this.f11379 = interfaceC2647;
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void onPostExecute(p095.C2010<p017.C0980> c2010) {
        if (c2010 != null) {
            this.f11379.mo7145(c2010);
        }
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p095.C2010<p017.C0980> doInBackground(java.lang.Void... voidArr) {
        return com.lineagem.botv3.plugin.C0755.m3897();
    }
}
