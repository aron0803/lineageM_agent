package p086;

/* JADX INFO: renamed from: ⷞ.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1743 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static int m7107(java.lang.String str) {
        p005.AbstractC0836.AbstractC0841 abstractC0841Mo4369;
        if (android.os.Build.VERSION.SDK_INT >= 26) {
            abstractC0841Mo4369 = p005.AbstractC0836.m4363("ps -A | grep '" + str + "$'").mo4369();
        } else {
            abstractC0841Mo4369 = p005.AbstractC0836.m4363("ps | grep '" + str + "$'").mo4369();
        }
        if (abstractC0841Mo4369.m4378() && abstractC0841Mo4369.mo4376().size() > 0) {
            java.lang.String[] strArrSplit = abstractC0841Mo4369.mo4376().get(0).split("\\s+");
            if (strArrSplit.length == 9) {
                return java.lang.Integer.parseInt(strArrSplit[1]);
            }
            if (strArrSplit.length == 8) {
                return java.lang.Integer.parseInt(strArrSplit[1]);
            }
        }
        return 0;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.String m7108() {
        if (new java.io.File("/system/bin/app_process64").exists()) {
            return "app_process64";
        }
        return new java.io.File("/system/bin/app_process32").exists() ? "app_process32" : "app_process";
    }
}
