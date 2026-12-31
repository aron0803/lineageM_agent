package p113;

/* JADX INFO: renamed from: 㬸.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2344 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static android.content.Intent m8515(android.content.Context context, android.content.ComponentName componentName) throws android.content.pm.PackageManager.NameNotFoundException {
        java.lang.String strM8519 = m8519(context, componentName);
        if (strM8519 == null) {
            return null;
        }
        android.content.ComponentName componentName2 = new android.content.ComponentName(componentName.getPackageName(), strM8519);
        return m8519(context, componentName2) == null ? android.content.Intent.makeMainActivity(componentName2) : new android.content.Intent().setComponent(componentName2);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.lang.String m8516(android.app.Activity activity) {
        try {
            return m8519(activity, activity.getComponentName());
        } catch (android.content.pm.PackageManager.NameNotFoundException e) {
            throw new java.lang.IllegalArgumentException(e);
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static boolean m8517(android.app.Activity activity, android.content.Intent intent) {
        return activity.shouldUpRecreateTask(intent);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static android.content.Intent m8518(android.app.Activity activity) {
        android.content.Intent parentActivityIntent = activity.getParentActivityIntent();
        if (parentActivityIntent != null) {
            return parentActivityIntent;
        }
        java.lang.String strM8516 = m8516(activity);
        if (strM8516 == null) {
            return null;
        }
        android.content.ComponentName componentName = new android.content.ComponentName(activity, strM8516);
        try {
            return m8519(activity, componentName) == null ? android.content.Intent.makeMainActivity(componentName) : new android.content.Intent().setComponent(componentName);
        } catch (android.content.pm.PackageManager.NameNotFoundException unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.lang.String m8519(android.content.Context context, android.content.ComponentName componentName) throws android.content.pm.PackageManager.NameNotFoundException {
        java.lang.String string;
        android.content.pm.ActivityInfo activityInfo = context.getPackageManager().getActivityInfo(componentName, android.os.Build.VERSION.SDK_INT >= 29 ? 269222528 : 787072);
        java.lang.String str = activityInfo.parentActivityName;
        if (str != null) {
            return str;
        }
        android.os.Bundle bundle = activityInfo.metaData;
        if (bundle == null || (string = bundle.getString("android.support.PARENT_ACTIVITY")) == null) {
            return null;
        }
        if (string.charAt(0) != '.') {
            return string;
        }
        return context.getPackageName() + string;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static void m8520(android.app.Activity activity, android.content.Intent intent) {
        activity.navigateUpTo(intent);
    }
}
