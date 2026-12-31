package p145;

/* JADX INFO: renamed from: 䊋.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2782 extends java.lang.IllegalArgumentException {
    public C2782(java.lang.String str) {
        super(str);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.String m9868(long j, java.lang.String str) {
        java.lang.String str2;
        java.lang.String strM8087 = p111.C2266.m8159("yyyy-MM-dd'T'HH:mm:ss.SSS").m8087(new p145.C2785(j));
        if (str != null) {
            str2 = " (" + str + ")";
        } else {
            str2 = "";
        }
        return "Illegal instant due to time zone offset transition (daylight savings time 'gap'): " + strM8087 + str2;
    }

    public C2782(long j, java.lang.String str) {
        super(m9868(j, str));
    }
}
