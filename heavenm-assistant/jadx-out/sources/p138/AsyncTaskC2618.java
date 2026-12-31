package p138;

/* JADX INFO: renamed from: 䅪.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class AsyncTaskC2618 extends android.os.AsyncTask<java.lang.Void, java.lang.Void, p095.C2010<java.util.List<com.lineagem.botv3.model.C0748>>> {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p138.AsyncTaskC2618.InterfaceC2619 f11347;

    /* JADX INFO: renamed from: 䅪.Խ$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC2619 {
        /* JADX INFO: renamed from: Ⲩ */
        void mo7126(p095.C2010<java.util.List<com.lineagem.botv3.model.C0748>> c2010);
    }

    public AsyncTaskC2618(p138.AsyncTaskC2618.InterfaceC2619 interfaceC2619) {
        this.f11347 = interfaceC2619;
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void onPostExecute(p095.C2010<java.util.List<com.lineagem.botv3.model.C0748>> c2010) {
        if (c2010 != null) {
            this.f11347.mo7126(c2010);
        }
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p095.C2010<java.util.List<com.lineagem.botv3.model.C0748>> doInBackground(java.lang.Void... voidArr) {
        return com.lineagem.botv3.plugin.C0755.m3877();
    }
}
