package p138;

/* JADX INFO: renamed from: 䅪.ܓ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class AsyncTaskC2620 extends android.os.AsyncTask<java.lang.Void, java.lang.Void, java.lang.String> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f11348;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p104.C2156 f11349;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int f11350;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f11351;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public p138.AsyncTaskC2620.InterfaceC2621 f11352;

    /* JADX INFO: renamed from: 䅪.ܓ$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC2621 {
        /* JADX INFO: renamed from: Ⲩ */
        void mo7174(java.lang.String str);
    }

    public AsyncTaskC2620(android.content.Context context, p138.AsyncTaskC2620.InterfaceC2621 interfaceC2621) {
        this.f11349 = new p104.C2156(context);
        this.f11351 = new java.lang.ref.WeakReference<>(context);
        this.f11352 = interfaceC2621;
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void onCancelled(java.lang.String str) {
        p138.AsyncTaskC2620.InterfaceC2621 interfaceC2621;
        super.onCancelled(str);
        if (str == null || (interfaceC2621 = this.f11352) == null) {
            return;
        }
        interfaceC2621.mo7174(str);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final /* synthetic */ void m9425() throws java.lang.Throwable {
        this.f11349.m7875(p067.C1497.m6528("dMsmTG5AH8jvuI2uGsE59fNqhPZ7\n", "nGCtpdXe+VtlXREe/FyGElTRYX3uzeSwOjpdbvyYJjI=\n"), 2000);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final /* synthetic */ void m9426() throws java.lang.Throwable {
        this.f11349.m7875(p067.C1497.m6528("wTVXI3ZJm/tUyn+sSsaZ0k/g+NsJXxz2r+fS1RjOBWmzVHxsI1X4sF6PGIYmlb++AfGlgRAPUe7Q\n", "JrH2xcXcc1XUL/A6r3w+NOd5F2eFt7d9SmJaMI1R4OI=\n"), 2000);
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public java.lang.String doInBackground(java.lang.Void... voidArr) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        p095.C2007 c2007M3887 = com.lineagem.botv3.plugin.C0755.m3887();
        if (c2007M3887 != null) {
            this.f11350 = c2007M3887.m7245();
            this.f11348 = c2007M3887.m7246();
        } else {
            this.f11350 = 0;
            this.f11348 = 0;
        }
        while (!isCancelled()) {
            try {
                p095.C2007 c2007M3888 = com.lineagem.botv3.plugin.C0755.m3887();
                if (c2007M3888 == null) {
                    new android.os.Handler(android.os.Looper.getMainLooper()).post(new java.lang.Runnable() { // from class: 䅪.ᔫ
                        @Override // java.lang.Runnable
                        public final void run() throws java.lang.Throwable {
                            this.f11354.m9426();
                        }
                    });
                    java.lang.Thread.sleep(1250L);
                } else if (c2007M3888.m7245() == this.f11350 && c2007M3888.m7246() == this.f11348) {
                    new android.os.Handler(android.os.Looper.getMainLooper()).post(new java.lang.Runnable() { // from class: 䅪.ᠰ
                        @Override // java.lang.Runnable
                        public final void run() throws java.lang.Throwable {
                            this.f11356.m9425();
                        }
                    });
                } else {
                    this.f11350 = c2007M3888.m7245();
                    this.f11348 = c2007M3888.m7246();
                    sb.append(this.f11350);
                    sb.append(p067.C1497.m6528("iA==\n", "pIzykDOC25plTINR5uS1XlKBV1o0eN2qLtwnxrLYQhE=\n"));
                    sb.append(this.f11348);
                    sb.append(p067.C1497.m6528("ZQ==\n", "Xij8z5Z4kBFEacKHz0sMiWx01HNi8hQAhE3m72CFsjs=\n"));
                    new android.os.Handler(android.os.Looper.getMainLooper()).post(new java.lang.Runnable() { // from class: 䅪.䆛
                        @Override // java.lang.Runnable
                        public final void run() throws java.lang.Throwable {
                            this.f11380.m9428();
                        }
                    });
                    java.lang.Thread.sleep(750L);
                }
                java.lang.Thread.sleep(250L);
            } catch (java.lang.InterruptedException e) {
                e.printStackTrace();
            }
        }
        if (sb.length() <= 0) {
            return null;
        }
        sb.setLength(sb.length() - 1);
        return sb.toString();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final /* synthetic */ void m9428() throws java.lang.Throwable {
        this.f11349.m7875(p067.C1497.m6528("1VrzCwRp0guF+0m4Doy/pGlL/J0Y\n", "MO1B46zxO4cBHO4D6wcqQdPsGjWBf3KB+VaBMU63fnY=\n"), 2000);
    }
}
