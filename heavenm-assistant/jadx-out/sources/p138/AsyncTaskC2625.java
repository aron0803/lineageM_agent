package p138;

/* JADX INFO: renamed from: 䅪.ᜩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class AsyncTaskC2625 extends android.os.AsyncTask<java.lang.Void, java.lang.Void, p095.C2017> {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p138.AsyncTaskC2625.InterfaceC2626 f11355;

    /* JADX INFO: renamed from: 䅪.ᜩ$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC2626 {
        /* JADX INFO: renamed from: Ⲩ */
        void mo7123(p095.C2017 c2017);
    }

    public AsyncTaskC2625(p138.AsyncTaskC2625.InterfaceC2626 interfaceC2626) {
        this.f11355 = interfaceC2626;
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void onPostExecute(p095.C2017 c2017) {
        if (c2017 != null) {
            this.f11355.mo7123(c2017);
        }
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p095.C2017 doInBackground(java.lang.Void... voidArr) {
        return com.lineagem.botv3.plugin.C0755.m3955();
    }
}
