package p059;

/* JADX INFO: renamed from: ᮋ.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1400 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.lang.String m6255(int i) {
        if (i == 0 || i == 1) {
            return "h:mm:ss a z";
        }
        if (i == 2) {
            return "h:mm:ss a";
        }
        if (i == 3) {
            return "h:mm a";
        }
        throw new java.lang.IllegalArgumentException("Unknown DateFormat style: " + i);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.text.DateFormat m6256(int i, int i2) {
        return new java.text.SimpleDateFormat(m6257(i) + " " + m6255(i2), java.util.Locale.US);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.String m6257(int i) {
        if (i == 0) {
            return "EEEE, MMMM d, yyyy";
        }
        if (i == 1) {
            return "MMMM d, yyyy";
        }
        if (i == 2) {
            return "MMM d, yyyy";
        }
        if (i == 3) {
            return "M/d/yy";
        }
        throw new java.lang.IllegalArgumentException("Unknown DateFormat style: " + i);
    }
}
