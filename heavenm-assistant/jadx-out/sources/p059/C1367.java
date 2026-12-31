package p059;

/* JADX INFO: renamed from: ᮋ.ᜩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1367 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.math.BigDecimal m6217(java.lang.String str) {
        m6219(str);
        java.math.BigDecimal bigDecimal = new java.math.BigDecimal(str);
        if (java.lang.Math.abs(bigDecimal.scale()) < 10000) {
            return bigDecimal;
        }
        throw new java.lang.NumberFormatException("Number has unsupported scale: " + str);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.math.BigInteger m6218(java.lang.String str) {
        m6219(str);
        return new java.math.BigInteger(str);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m6219(java.lang.String str) {
        if (str.length() <= 10000) {
            return;
        }
        throw new java.lang.NumberFormatException("Number string too large: " + str.substring(0, 30) + "...");
    }
}
