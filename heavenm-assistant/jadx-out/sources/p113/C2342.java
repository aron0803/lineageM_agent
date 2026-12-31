package p113;

/* JADX INFO: renamed from: 㬸.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2342 {

    /* JADX INFO: renamed from: 㬸.ⰼ$Ⲩ, reason: contains not printable characters */
    public static class C2343 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static java.lang.String m8512(android.content.Context context) {
            return context.getOpPackageName();
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static android.app.AppOpsManager m8513(android.content.Context context) {
            return (android.app.AppOpsManager) context.getSystemService(android.app.AppOpsManager.class);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static int m8514(android.app.AppOpsManager appOpsManager, java.lang.String str, int i, java.lang.String str2) {
            if (appOpsManager == null) {
                return 1;
            }
            return appOpsManager.checkOpNoThrow(str, i, str2);
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static int m8509(android.content.Context context, java.lang.String str, java.lang.String str2) {
        return ((android.app.AppOpsManager) context.getSystemService(android.app.AppOpsManager.class)).noteProxyOpNoThrow(str, str2);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.lang.String m8510(java.lang.String str) {
        return android.app.AppOpsManager.permissionToOp(str);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static int m8511(android.content.Context context, int i, java.lang.String str, java.lang.String str2) {
        if (android.os.Build.VERSION.SDK_INT < 29) {
            return m8509(context, str, str2);
        }
        android.app.AppOpsManager appOpsManagerM8513 = p113.C2342.C2343.m8513(context);
        int iM8514 = p113.C2342.C2343.m8514(appOpsManagerM8513, str, android.os.Binder.getCallingUid(), str2);
        return iM8514 != 0 ? iM8514 : p113.C2342.C2343.m8514(appOpsManagerM8513, str, i, p113.C2342.C2343.m8512(context));
    }
}
