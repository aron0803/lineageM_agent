package p138;

/* JADX INFO: renamed from: 䅪.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class AsyncTaskC2639 extends android.os.AsyncTask<java.lang.Void, java.lang.Void, p095.C2010<java.util.List<com.lineagem.botv3.model.C0729>>> {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p138.AsyncTaskC2639.InterfaceC2640 f11371;

    /* JADX INFO: renamed from: 䅪.㭈$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC2640 {
        /* JADX INFO: renamed from: Ⲩ */
        void mo7172(p095.C2010<java.util.List<com.lineagem.botv3.model.C0729>> c2010);
    }

    public AsyncTaskC2639(p138.AsyncTaskC2639.InterfaceC2640 interfaceC2640) {
        this.f11371 = interfaceC2640;
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void onPostExecute(p095.C2010<java.util.List<com.lineagem.botv3.model.C0729>> c2010) {
        if (c2010 != null) {
            this.f11371.mo7172(c2010);
        }
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p095.C2010<java.util.List<com.lineagem.botv3.model.C0729>> doInBackground(java.lang.Void... voidArr) {
        return com.lineagem.botv3.plugin.C0755.m3928();
    }
}
