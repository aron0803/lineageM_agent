package p138;

/* JADX INFO: renamed from: 䅪.㿊, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class AsyncTaskC2643 extends android.os.AsyncTask<java.lang.Void, java.lang.Void, p095.C2010<java.util.List<java.lang.String>>> {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p138.AsyncTaskC2643.InterfaceC2644 f11373;

    /* JADX INFO: renamed from: 䅪.㿊$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC2644 {
        /* JADX INFO: renamed from: Ⲩ */
        void mo7173(p095.C2010<java.util.List<java.lang.String>> c2010);
    }

    public AsyncTaskC2643(p138.AsyncTaskC2643.InterfaceC2644 interfaceC2644) {
        this.f11373 = interfaceC2644;
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void onPostExecute(p095.C2010<java.util.List<java.lang.String>> c2010) {
        if (c2010 != null) {
            this.f11373.mo7173(c2010);
        }
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p095.C2010<java.util.List<java.lang.String>> doInBackground(java.lang.Void... voidArr) {
        return com.lineagem.botv3.plugin.C0755.m3917();
    }
}
