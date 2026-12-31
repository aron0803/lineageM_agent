package p066;

/* JADX INFO: renamed from: Ṝ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1487 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static int m6508(android.content.Context context, java.lang.String str) {
        return m6509(context, str, android.os.Process.myPid(), android.os.Process.myUid(), context.getPackageName());
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static int m6509(android.content.Context context, java.lang.String str, int i, int i2, java.lang.String str2) {
        if (context.checkPermission(str, i, i2) == -1) {
            return -1;
        }
        java.lang.String strM8510 = p113.C2342.m8510(str);
        if (strM8510 == null) {
            return 0;
        }
        if (str2 == null) {
            java.lang.String[] packagesForUid = context.getPackageManager().getPackagesForUid(i2);
            if (packagesForUid == null || packagesForUid.length <= 0) {
                return -1;
            }
            str2 = packagesForUid[0];
        }
        return ((android.os.Process.myUid() != i2 || !p132.C2590.m9314(context.getPackageName(), str2)) ? p113.C2342.m8509(context, strM8510, str2) : p113.C2342.m8511(context, i2, strM8510, str2)) == 0 ? 0 : -2;
    }
}
