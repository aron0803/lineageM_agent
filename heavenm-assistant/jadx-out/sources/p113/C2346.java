package p113;

/* JADX INFO: renamed from: 㬸.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2346 extends p066.C1488 {

    /* JADX INFO: renamed from: 㬸.Ⲩ$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC2347 {
        /* JADX INFO: renamed from: ᡋ */
        void mo1505(int i);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static void m8522(android.app.Activity activity) {
        if (android.os.Build.VERSION.SDK_INT >= 28) {
            activity.recreate();
        } else {
            if (p113.C2335.m8498(activity)) {
                return;
            }
            activity.recreate();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static void m8523(android.app.Activity activity, java.lang.String[] strArr, int i) {
        for (java.lang.String str : strArr) {
            if (android.text.TextUtils.isEmpty(str)) {
                throw new java.lang.IllegalArgumentException("Permission request for permissions " + java.util.Arrays.toString(strArr) + " must not contain null or empty values");
            }
        }
        if (activity instanceof p113.C2346.InterfaceC2347) {
            ((p113.C2346.InterfaceC2347) activity).mo1505(i);
        }
        activity.requestPermissions(strArr, i);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static void m8524(android.app.Activity activity) {
        activity.finishAffinity();
    }
}
