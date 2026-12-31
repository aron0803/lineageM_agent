package p059;

/* JADX INFO: renamed from: ᮋ.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1410 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final int f6463 = m6273();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static int m6271(java.lang.String str) {
        try {
            java.lang.StringBuilder sb = new java.lang.StringBuilder();
            for (int i = 0; i < str.length(); i++) {
                char cCharAt = str.charAt(i);
                if (!java.lang.Character.isDigit(cCharAt)) {
                    break;
                }
                sb.append(cCharAt);
            }
            return java.lang.Integer.parseInt(sb.toString());
        } catch (java.lang.NumberFormatException unused) {
            return -1;
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static boolean m6272() {
        return f6463 >= 9;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static int m6273() {
        return m6275(java.lang.System.getProperty("java.version"));
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static int m6274(java.lang.String str) {
        try {
            java.lang.String[] strArrSplit = str.split("[._]", 3);
            int i = java.lang.Integer.parseInt(strArrSplit[0]);
            return (i != 1 || strArrSplit.length <= 1) ? i : java.lang.Integer.parseInt(strArrSplit[1]);
        } catch (java.lang.NumberFormatException unused) {
            return -1;
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static int m6275(java.lang.String str) {
        int iM6274 = m6274(str);
        if (iM6274 == -1) {
            iM6274 = m6271(str);
        }
        if (iM6274 == -1) {
            return 6;
        }
        return iM6274;
    }
}
