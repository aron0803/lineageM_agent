package p138;

/* JADX INFO: renamed from: 䅪.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class AsyncTaskC2631 extends android.os.AsyncTask<java.lang.Void, java.lang.Void, p095.C2010<p017.C0976>> {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p138.AsyncTaskC2631.InterfaceC2632 f11363;

    /* JADX INFO: renamed from: 䅪.ⱍ$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC2632 {
        /* JADX INFO: renamed from: Ⲩ */
        void mo7141(p095.C2010<p017.C0976> c2010);
    }

    public AsyncTaskC2631(p138.AsyncTaskC2631.InterfaceC2632 interfaceC2632) {
        this.f11363 = interfaceC2632;
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void onPostExecute(p095.C2010<p017.C0976> c2010) {
        if (c2010 != null) {
            this.f11363.mo7141(c2010);
        }
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p095.C2010<p017.C0976> doInBackground(java.lang.Void... voidArr) {
        return com.lineagem.botv3.plugin.C0755.m3901();
    }
}
