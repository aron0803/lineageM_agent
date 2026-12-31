package p099;

/* JADX INFO: renamed from: 㚠.㿊, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2073 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m7460(int i, int i2, int i3) {
        if (i < i2) {
            return i3 >= i && i3 < i2;
        }
        return i <= i2 || i3 >= i || i3 < i2;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.util.Calendar m7461() {
        return java.util.Calendar.getInstance(java.util.TimeZone.getTimeZone(p067.C1497.m6528("dnUFKRs=\n", "MThRAiPaXh0nG6Voc9BKngvbB8DmE5dxyHeSiAFffDQ=\n")));
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static long m7462() {
        java.util.Calendar calendarM7461 = m7461();
        calendarM7461.set(11, 0);
        calendarM7461.set(12, 0);
        calendarM7461.set(13, 0);
        calendarM7461.set(14, 0);
        return calendarM7461.getTimeInMillis();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.lang.String m7463(long j) {
        long j2 = j / 60;
        long j3 = j2 / 60;
        long j4 = j2 - (j3 * 60);
        return java.lang.String.format(java.util.Locale.TAIWAN, p067.C1497.m6528("wrX78y4bcHncPDEbpfw=\n", "54XJlxQ+QEu4BhQrl5g7YDnzkW9XFNqtfsOXNXMR5Nc=\n"), java.lang.Long.valueOf(j3), java.lang.Long.valueOf(j4), java.lang.Long.valueOf((j - (60 * j4)) - (3600 * j3)));
    }
}
