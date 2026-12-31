package p080;

/* JADX INFO: renamed from: Ⲩ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1714 extends p080.C1719 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m6998(int i, java.lang.String str) {
        try {
            java.io.File file = new java.io.File("/proc/" + i + "/maps");
            if (file.exists()) {
                for (java.lang.String str2 : p032.C1158.m5479(file, "UTF-8").split("\\n")) {
                    if (str2.contains(str)) {
                        return true;
                    }
                }
            }
        } catch (java.io.IOException e) {
            e.printStackTrace();
        }
        return false;
    }
}
