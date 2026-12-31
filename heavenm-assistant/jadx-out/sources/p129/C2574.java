package p129;

/* JADX INFO: renamed from: 㾾.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2574 {
    @java.lang.Deprecated
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m9284() {
        return android.os.Build.VERSION.SDK_INT >= 30;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static boolean m9285() {
        return android.os.Build.VERSION.SDK_INT >= 31 || m9286("S", android.os.Build.VERSION.CODENAME);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static boolean m9286(java.lang.String str, java.lang.String str2) {
        return !"REL".equals(str2) && str2.compareTo(str) >= 0;
    }
}
