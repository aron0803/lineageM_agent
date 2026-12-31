package p005;

/* JADX INFO: renamed from: ر.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C0843 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.lang.String m4380(java.lang.String str) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        sb.append('\'');
        int length = str.length();
        for (int i = 0; i < length; i++) {
            char cCharAt = str.charAt(i);
            if (cCharAt == '\'') {
                sb.append("'\\''");
            } else {
                sb.append(cCharAt);
            }
        }
        sb.append('\'');
        return sb.toString();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m4381(java.io.InputStream inputStream) {
        while (inputStream.available() != 0) {
            try {
                inputStream.skip(inputStream.available());
            } catch (java.io.IOException unused) {
                return;
            }
        }
    }
}
