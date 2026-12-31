package p136;

/* JADX INFO: renamed from: 䄒.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
@android.annotation.SuppressLint({"ApplySharedPref"})
public class C2602 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.lang.String f11289 = "PREF_SETTING";

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.ref.WeakReference<android.content.Context> f11290;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static boolean m9328(java.lang.String str) {
        return m9339().contains(str);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static void m9329(java.lang.String str, boolean z) {
        m9339().edit().putBoolean(str, z).commit();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m9330(java.lang.String str, boolean z) {
        return m9339().getBoolean(str, z);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static int m9331(java.lang.String str) {
        return m9336(str, 0);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static java.lang.String m9332(java.lang.String str) {
        return m9334(str, "");
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static boolean m9333(java.lang.String str) {
        return m9330(str, false);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static java.lang.String m9334(java.lang.String str, java.lang.String str2) {
        return m9339().getString(str, str2);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static void m9335(java.lang.String str, java.lang.String str2) {
        m9339().edit().putString(str, str2).commit();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static int m9336(java.lang.String str, int i) {
        return m9339().getInt(str, i);
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static void m9337(android.content.Context context) {
        f11290 = new java.lang.ref.WeakReference<>(context);
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static void m9338(java.lang.String str, int i) {
        m9339().edit().putInt(str, i).commit();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static android.content.SharedPreferences m9339() {
        android.content.Context context = f11290.get();
        if (context != null) {
            return context.getSharedPreferences(f11289, 0);
        }
        return null;
    }
}
