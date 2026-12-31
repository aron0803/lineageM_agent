package p138;

/* JADX INFO: renamed from: 䅪.䅗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class AsyncTaskC2645 extends android.os.AsyncTask<java.lang.Void, java.lang.Void, java.lang.Void> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean f11374;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean f11375;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f11376;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean f11377;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.lang.String f11378;

    public AsyncTaskC2645(android.content.Context context, java.lang.String str, boolean z, boolean z2, boolean z3) {
        this.f11376 = new java.lang.ref.WeakReference<>(context);
        this.f11378 = str;
        this.f11374 = z;
        this.f11375 = z2;
        this.f11377 = z3;
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public java.lang.Void doInBackground(java.lang.Void... voidArr) {
        long j;
        long jM3802;
        boolean z;
        p095.C2017 c2017;
        p017.C0981 c0981;
        int i;
        boolean z2;
        p095.C2017 c2017M3955 = com.lineagem.botv3.plugin.C0755.m3955();
        p095.C2010<p017.C0981> c2010M3909 = com.lineagem.botv3.plugin.C0755.m3909();
        if (c2017M3955 == null || c2010M3909 == null) {
            return null;
        }
        int i2 = Integer.MAX_VALUE;
        if (this.f11375) {
            java.lang.String[] strArrSplit = this.f11378.split(p067.C1497.m6528("Xw==\n", "cyQY4+VKLBZDdF3ZV0hAtdfJ/YjpzFnFDUUzp4oP3IY=\n"));
            p017.C0981 c0981M7252 = c2010M3909.m7252();
            int size = c0981M7252.size();
            int i3 = 0;
            jM3802 = 0;
            while (i3 < size) {
                com.lineagem.botv3.model.C0744 c0744 = c0981M7252.get(i3);
                i3++;
                com.lineagem.botv3.model.C0744 c0745 = c0744;
                if (c0745.m3794() && ((this.f11377 && c0745.m3788()) || (!"".equals(c0745.m3789()) && p099.C2069.m7451(strArrSplit, c0745.m3789())))) {
                    int iM7120 = p086.C1746.m7120(c2017M3955.m7263(), c2017M3955.m7292(), c0745.m3783(), c0745.m3787());
                    if (iM7120 < i2) {
                        jM3802 = c0745.m3802();
                        i2 = iM7120;
                    }
                }
            }
            j = 0;
        } else {
            j = 0;
            android.content.Context context = this.f11376.get();
            if (context != null) {
                java.lang.String[] stringArray = context.getResources().getStringArray(com.lineagem.botv3.R.array.global_login_server_list);
                java.lang.String[] strArrSplit2 = this.f11378.split(p067.C1497.m6528("rA==\n", "gHmHTvrOmbLqbyWLdQNNvXhIjfeafBOn7nSMTh+FQVk=\n"));
                int length = strArrSplit2.length;
                java.lang.String[] strArr = new java.lang.String[length];
                java.lang.String[] strArr2 = new java.lang.String[strArrSplit2.length];
                java.util.regex.Pattern patternCompile = java.util.regex.Pattern.compile(p067.C1497.m6528("9W+7jkfh75KJHlrFCQw=\n", "3UGRsW69tLqnNGXsVVFtxRaaXMDDbKX42dpmQDSUEik=\n"));
                int i4 = 0;
                while (true) {
                    z = true;
                    if (i4 >= strArrSplit2.length) {
                        break;
                    }
                    java.lang.String str = strArrSplit2[i4];
                    java.util.regex.Matcher matcher = patternCompile.matcher(str);
                    if (matcher.matches()) {
                        strArr[i4] = matcher.group(1);
                        strArr2[i4] = matcher.group(2);
                    } else {
                        strArr[i4] = str;
                        strArr2[i4] = "";
                    }
                    i4++;
                }
                p017.C0981 c0981M7253 = c2010M3909.m7252();
                int size2 = c0981M7253.size();
                long jM3803 = 0;
                int i5 = 0;
                while (i5 < size2) {
                    com.lineagem.botv3.model.C0744 c0746 = c0981M7253.get(i5);
                    i5++;
                    com.lineagem.botv3.model.C0744 c0747 = c0746;
                    if (!c0747.m3794()) {
                        c2017 = c2017M3955;
                        c0981 = c0981M7253;
                        i = size2;
                        z2 = z;
                        break;
                        break;
                    }
                    int i6 = 0;
                    while (true) {
                        if (i6 >= length) {
                            c2017 = c2017M3955;
                            c0981 = c0981M7253;
                            i = size2;
                            z2 = z;
                            break;
                        }
                        z2 = z;
                        if (!"".equals(strArr2[i6])) {
                            c2017 = c2017M3955;
                            c0981 = c0981M7253;
                            i = size2;
                            if (p099.C2069.m7452(stringArray, strArr2[i6]) == c0747.m3791() - 1 && strArr[i6].equals(c0747.m3797())) {
                                int iM7121 = p086.C1746.m7120(c2017.m7263(), c2017.m7292(), c0747.m3783(), c0747.m3787());
                                if (iM7121 >= i2) {
                                    break;
                                }
                                jM3803 = c0747.m3802();
                                i2 = iM7121;
                                break;
                            }
                        } else {
                            c2017 = c2017M3955;
                            if (strArr[i6].equals(c0747.m3797())) {
                                c0981 = c0981M7253;
                                i = size2;
                                int iM7122 = p086.C1746.m7120(c2017.m7263(), c2017.m7292(), c0747.m3783(), c0747.m3787());
                                if (iM7122 < i2) {
                                    jM3803 = c0747.m3802();
                                    i2 = iM7122;
                                }
                            } else {
                                c0981 = c0981M7253;
                                i = size2;
                            }
                        }
                        i6++;
                        z = z2;
                        c2017M3955 = c2017;
                        c0981M7253 = c0981;
                        size2 = i;
                    }
                    z = z2;
                    c2017M3955 = c2017;
                    c0981M7253 = c0981;
                    size2 = i;
                }
                jM3802 = jM3803;
            } else {
                jM3802 = 0;
            }
        }
        if (jM3802 == j || !m9455(jM3802) || !this.f11374) {
            return null;
        }
        com.lineagem.botv3.plugin.C0755.m3923();
        return null;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final boolean m9455(long j) {
        p095.C2017 c2017M3955;
        long jCurrentTimeMillis = java.lang.System.currentTimeMillis();
        while (java.lang.System.currentTimeMillis() - jCurrentTimeMillis <= 500 && (c2017M3955 = com.lineagem.botv3.plugin.C0755.m3955()) != null) {
            if (c2017M3955.m7280() != j) {
                if (!com.lineagem.botv3.plugin.C0755.m3944(j)) {
                    break;
                }
                m9456(50);
            } else {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m9456(int i) {
        try {
            java.lang.Thread.sleep(i);
        } catch (java.lang.InterruptedException e) {
            e.printStackTrace();
        }
    }
}
