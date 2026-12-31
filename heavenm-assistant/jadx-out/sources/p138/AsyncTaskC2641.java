package p138;

/* JADX INFO: renamed from: 䅪.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class AsyncTaskC2641 extends android.os.AsyncTask<java.lang.Void, java.lang.Void, com.lineagem.botv3.model.C0744> {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p138.AsyncTaskC2641.InterfaceC2642 f11372;

    /* JADX INFO: renamed from: 䅪.㷘$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC2642 {
        /* JADX INFO: renamed from: Ⲩ */
        void mo7176(com.lineagem.botv3.model.C0744 c0744);
    }

    public AsyncTaskC2641(p138.AsyncTaskC2641.InterfaceC2642 interfaceC2642) {
        this.f11372 = interfaceC2642;
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void onPostExecute(com.lineagem.botv3.model.C0744 c0744) {
        if (c0744 != null) {
            this.f11372.mo7176(c0744);
        }
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public com.lineagem.botv3.model.C0744 doInBackground(java.lang.Void... voidArr) {
        p095.C2010<p017.C0981> c2010M3909;
        p095.C2017 c2017M3955 = com.lineagem.botv3.plugin.C0755.m3955();
        if (c2017M3955 == null || c2017M3955.m7282() != 2 || c2017M3955.m7280() <= 0 || (c2010M3909 = com.lineagem.botv3.plugin.C0755.m3909()) == null) {
            return null;
        }
        p017.C0981 c0981M7252 = c2010M3909.m7252();
        int size = c0981M7252.size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0744 c0744 = c0981M7252.get(i);
            i++;
            com.lineagem.botv3.model.C0744 c0745 = c0744;
            if (c0745.m3802() == c2017M3955.m7280()) {
                return c0745;
            }
        }
        return null;
    }
}
