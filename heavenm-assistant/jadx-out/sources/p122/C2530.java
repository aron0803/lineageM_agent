package p122;

/* JADX INFO: renamed from: 㶮.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2530 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final java.lang.String[] f11089;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final java.text.DateFormat[] f11090;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.lang.ThreadLocal<java.text.DateFormat> f11091 = new p122.C2530.C2531();

    /* JADX INFO: renamed from: 㶮.㷘$Ⲩ, reason: contains not printable characters */
    public class C2531 extends java.lang.ThreadLocal<java.text.DateFormat> {
        @Override // java.lang.ThreadLocal
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public java.text.DateFormat initialValue() {
            java.text.SimpleDateFormat simpleDateFormat = new java.text.SimpleDateFormat("EEE, dd MMM yyyy HH:mm:ss 'GMT'", java.util.Locale.US);
            simpleDateFormat.setLenient(false);
            simpleDateFormat.setTimeZone(p011.C0866.f3758);
            return simpleDateFormat;
        }
    }

    static {
        java.lang.String[] strArr = {"EEE, dd MMM yyyy HH:mm:ss zzz", "EEEE, dd-MMM-yy HH:mm:ss zzz", "EEE MMM d HH:mm:ss yyyy", "EEE, dd-MMM-yyyy HH:mm:ss z", "EEE, dd-MMM-yyyy HH-mm-ss z", "EEE, dd MMM yy HH:mm:ss z", "EEE dd-MMM-yyyy HH:mm:ss z", "EEE dd MMM yyyy HH:mm:ss z", "EEE dd-MMM-yyyy HH-mm-ss z", "EEE dd-MMM-yy HH:mm:ss z", "EEE dd MMM yy HH:mm:ss z", "EEE,dd-MMM-yy HH:mm:ss z", "EEE,dd-MMM-yyyy HH:mm:ss z", "EEE, dd-MM-yyyy HH:mm:ss z", "EEE MMM d yyyy HH:mm:ss z"};
        f11089 = strArr;
        f11090 = new java.text.DateFormat[strArr.length];
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.util.Date m9061(java.lang.String str) {
        if (str.length() == 0) {
            return null;
        }
        java.text.ParsePosition parsePosition = new java.text.ParsePosition(0);
        java.util.Date date = f11091.get().parse(str, parsePosition);
        if (parsePosition.getIndex() == str.length()) {
            return date;
        }
        java.lang.String[] strArr = f11089;
        synchronized (strArr) {
            try {
                int length = strArr.length;
                for (int i = 0; i < length; i++) {
                    java.text.DateFormat[] dateFormatArr = f11090;
                    java.text.DateFormat simpleDateFormat = dateFormatArr[i];
                    if (simpleDateFormat == null) {
                        simpleDateFormat = new java.text.SimpleDateFormat(f11089[i], java.util.Locale.US);
                        simpleDateFormat.setTimeZone(p011.C0866.f3758);
                        dateFormatArr[i] = simpleDateFormat;
                    }
                    parsePosition.setIndex(0);
                    java.util.Date date2 = simpleDateFormat.parse(str, parsePosition);
                    if (parsePosition.getIndex() != 0) {
                        return date2;
                    }
                }
                return null;
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.String m9062(java.util.Date date) {
        return f11091.get().format(date);
    }
}
