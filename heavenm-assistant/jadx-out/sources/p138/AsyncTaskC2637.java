package p138;

/* JADX INFO: renamed from: 䅪.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class AsyncTaskC2637 extends android.os.AsyncTask<java.lang.Void, java.lang.Void, p095.C2010<p017.C0981>> {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p138.AsyncTaskC2637.InterfaceC2638 f11370;

    /* JADX INFO: renamed from: 䅪.㫗$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC2638 {
        /* JADX INFO: renamed from: Ⲩ */
        void mo7130(p095.C2010<p017.C0981> c2010);
    }

    public AsyncTaskC2637(p138.AsyncTaskC2637.InterfaceC2638 interfaceC2638) {
        this.f11370 = interfaceC2638;
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void onPostExecute(p095.C2010<p017.C0981> c2010) {
        if (c2010 != null) {
            this.f11370.mo7130(c2010);
        }
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p095.C2010<p017.C0981> doInBackground(java.lang.Void... voidArr) {
        return com.lineagem.botv3.plugin.C0755.m3909();
    }
}
