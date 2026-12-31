package p086;

/* JADX INFO: renamed from: ⷞ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1741 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.lang.String m7096(android.content.Context context) {
        java.lang.String string = android.provider.Settings.Secure.getString(context.getContentResolver(), "android_id");
        return string != null ? string : "";
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.lang.String m7097(android.content.Context context) {
        p005.AbstractC0836.AbstractC0841 abstractC0841Mo4369 = p005.AbstractC0836.m4363("cat /sys/class/net/wlan0/address").mo4369();
        return abstractC0841Mo4369.m4378() ? abstractC0841Mo4369.mo4376().get(0) : "";
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static android.graphics.Point m7098(android.content.Context context) {
        android.view.Display defaultDisplay = ((android.view.WindowManager) context.getSystemService("window")).getDefaultDisplay();
        android.graphics.Point point = new android.graphics.Point();
        defaultDisplay.getSize(point);
        return point;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.String m7099(android.content.Context context) {
        return p086.C1744.m7113(m7096(context) + ":" + m7097(context));
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static boolean m7100() {
        return android.os.Build.VERSION.SDK_INT >= 31;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static long m7101(android.content.Context context) {
        android.app.ActivityManager activityManager = (android.app.ActivityManager) context.getSystemService("activity");
        if (activityManager == null) {
            return 0L;
        }
        android.app.ActivityManager.MemoryInfo memoryInfo = new android.app.ActivityManager.MemoryInfo();
        activityManager.getMemoryInfo(memoryInfo);
        return memoryInfo.totalMem;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static int m7102(android.content.Context context) {
        return context.getResources().getDisplayMetrics().densityDpi;
    }
}
