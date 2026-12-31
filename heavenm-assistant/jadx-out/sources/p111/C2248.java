package p111;

/* JADX INFO: renamed from: 㪕.ᜩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2248 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final double f10485 = java.lang.Math.log(10.0d);

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m8068(java.lang.StringBuffer stringBuffer, int i, int i2) {
        try {
            m8070(stringBuffer, i, i2);
        } catch (java.io.IOException unused) {
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static void m8069(java.lang.Appendable appendable, int i) throws java.io.IOException {
        if (i < 0) {
            appendable.append('-');
            if (i == Integer.MIN_VALUE) {
                appendable.append("2147483648");
                return;
            }
            i = -i;
        }
        if (i < 10) {
            appendable.append((char) (i + 48));
        } else {
            if (i >= 100) {
                appendable.append(java.lang.Integer.toString(i));
                return;
            }
            int i2 = ((i + 1) * 13421772) >> 27;
            appendable.append((char) (i2 + 48));
            appendable.append((char) (((i - (i2 << 3)) - (i2 << 1)) + 48));
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m8070(java.lang.Appendable appendable, int i, int i2) throws java.io.IOException {
        int iLog;
        if (i < 0) {
            appendable.append('-');
            if (i == Integer.MIN_VALUE) {
                while (i2 > 10) {
                    appendable.append('0');
                    i2--;
                }
                appendable.append("2147483648");
                return;
            }
            i = -i;
        }
        if (i < 10) {
            while (i2 > 1) {
                appendable.append('0');
                i2--;
            }
            appendable.append((char) (i + 48));
            return;
        }
        if (i < 100) {
            while (i2 > 2) {
                appendable.append('0');
                i2--;
            }
            int i3 = ((i + 1) * 13421772) >> 27;
            appendable.append((char) (i3 + 48));
            appendable.append((char) (((i - (i3 << 3)) - (i3 << 1)) + 48));
            return;
        }
        if (i < 1000) {
            iLog = 3;
        } else {
            iLog = i < 10000 ? 4 : ((int) (java.lang.Math.log(i) / f10485)) + 1;
        }
        while (i2 > iLog) {
            appendable.append('0');
            i2--;
        }
        appendable.append(java.lang.Integer.toString(i));
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.lang.String m8071(java.lang.String str, int i) {
        java.lang.String strConcat = str.length() <= i + 35 ? str : str.substring(0, i + 32).concat("...");
        if (i <= 0) {
            return "Invalid format: \"" + strConcat + '\"';
        }
        if (i >= str.length()) {
            return "Invalid format: \"" + strConcat + "\" is too short";
        }
        return "Invalid format: \"" + strConcat + "\" is malformed at \"" + strConcat.substring(i) + '\"';
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static int m8072(java.lang.CharSequence charSequence, int i) {
        int iCharAt = charSequence.charAt(i) - '0';
        return (((iCharAt << 3) + (iCharAt << 1)) + charSequence.charAt(i + 1)) - 48;
    }
}
