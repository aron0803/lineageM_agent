package p099;

/* JADX INFO: renamed from: 㚠.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2065 {

    /* JADX INFO: renamed from: 㚠.ⰼ$Ⲩ, reason: contains not printable characters */
    public static class C2066 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public java.lang.String f9811;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public java.lang.String f9812;

        public C2066(java.lang.String str, java.lang.String str2) {
            this.f9812 = str;
            this.f9811 = str2;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public java.lang.String m7447() {
            return this.f9812;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public java.lang.String m7448() {
            return this.f9811;
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m7445(java.lang.String str, java.lang.String str2, java.lang.String str3) {
        try {
            java.io.File file = new java.io.File(android.os.Environment.getExternalStorageDirectory(), p067.C1497.m6528("YJs+3EYgRuGgIq0KaA==\n", "hT+XOeaiCwQqi0uD47HV64KAZsRfgEUCc7mNcRfLVAI=\n"));
            if (!file.exists()) {
                file.mkdir();
            }
            java.io.File file2 = new java.io.File(file, str);
            if (file2.exists()) {
                file2.delete();
            }
            p032.C1158.m5484(file2, str2 + "\n" + str3, p067.C1497.m6528("7Snrvz0=\n", "uH2tkgU6Ei43vx9/bLtToP0hP5LvmS4UbWX5h5JZZso=\n"));
            return true;
        } catch (java.io.IOException e) {
            e.printStackTrace();
            return false;
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static p099.C2065.C2066 m7446(java.lang.String str) {
        try {
            java.io.File file = new java.io.File(android.os.Environment.getExternalStorageDirectory(), p067.C1497.m6528("lfRxxVh2ehtWpbUAsQ==\n", "cFDYIPj0N/7cDFOJOhgVXiRGDk4vofndA2q5dl0A5mY=\n"));
            if (!file.exists()) {
                return null;
            }
            java.io.File file2 = new java.io.File(file, str);
            if (file2.exists()) {
                java.lang.String[] strArrSplit = p032.C1158.m5479(file2, p067.C1497.m6528("0D9iZ1A=\n", "hWskSmiteNlkdrTCCZyfwWF+mQyiSdSuR82QEsSeEp4=\n")).split("\n");
                if (strArrSplit.length == 2) {
                    return new p099.C2065.C2066(strArrSplit[0], strArrSplit[1]);
                }
            }
        } catch (java.io.IOException e) {
            e.printStackTrace();
        }
        return null;
    }
}
