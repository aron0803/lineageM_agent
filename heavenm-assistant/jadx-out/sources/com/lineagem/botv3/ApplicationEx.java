package com.lineagem.botv3;

/* JADX INFO: loaded from: classes.dex */
public class ApplicationEx extends com.gamebot.sdk.ApplicationC0538 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static android.content.Context f3146;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.lang.String f3147;

    static {
        p005.AbstractC0836.f3688 = false;
        p005.AbstractC0836.m4366(p005.AbstractC0836.AbstractC0840.m4372().mo4373(2).mo4374(10L));
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.String m3584() {
        return f3147;
    }

    @Override // com.gamebot.sdk.ApplicationC0538, android.app.Application
    public void onCreate() {
        super.onCreate();
        if (m3585(getApplicationContext())) {
            android.content.Context applicationContext = getApplicationContext();
            f3146 = applicationContext;
            if (!p092.C1972.m7177(applicationContext)) {
                java.lang.System.exit(0);
                return;
            }
            java.lang.String strM7099 = p086.C1741.m7099(this);
            f3147 = strM7099;
            if (strM7099.length() == 32) {
                f3147 = f3147.substring(8, 24);
            }
            p062.C1453.m6423(this, 1, p062.C1453.f7249);
            p062.C1453.m6423(this, 2, p062.C1453.f7246);
            p062.C1453.m6423(this, 98, p062.C1453.f7247);
            p062.C1447.m6389(this, p062.C1447.f6844);
            p062.C1442.m6372(this, p062.C1442.f6614);
            p062.C1437.m6364(this, p062.C1437.f6560);
            p062.C1457.m6435(this, p062.C1457.f7262);
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean m3585(android.content.Context context) {
        int iMyPid = android.os.Process.myPid();
        java.util.List<android.app.ActivityManager.RunningAppProcessInfo> runningAppProcesses = ((android.app.ActivityManager) context.getSystemService(p067.C1497.m6528("+B7yVByy9IA=\n", "mX2GPWrbgPkmmDjM/V32CQ0bagwtIGW2/WqWgxZaP/g=\n"))).getRunningAppProcesses();
        java.lang.String str = null;
        if (runningAppProcesses != null) {
            for (android.app.ActivityManager.RunningAppProcessInfo runningAppProcessInfo : runningAppProcesses) {
                if (runningAppProcessInfo.pid == iMyPid) {
                    str = runningAppProcessInfo.processName;
                }
            }
        }
        return context.getApplicationInfo().packageName.equals(str);
    }
}
