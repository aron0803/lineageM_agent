package com.google.android.material.datepicker;

/* JADX INFO: renamed from: com.google.android.material.datepicker.わ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0640 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.util.concurrent.atomic.AtomicReference<com.google.android.material.datepicker.C0622> f2835 = new java.util.concurrent.atomic.AtomicReference<>();

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static java.util.Calendar m3230() {
        java.util.Calendar calendarM3179 = m3235().m3179();
        calendarM3179.set(11, 0);
        calendarM3179.set(12, 0);
        calendarM3179.set(13, 0);
        calendarM3179.set(14, 0);
        calendarM3179.setTimeZone(m3237());
        return calendarM3179;
    }

    @android.annotation.TargetApi(24)
    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static android.icu.util.TimeZone m3231() {
        return android.icu.util.TimeZone.getTimeZone("UTC");
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static java.text.SimpleDateFormat m3232(java.util.Locale locale) {
        return m3243("LLLL, yyyy", locale);
    }

    @android.annotation.TargetApi(24)
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static android.icu.text.DateFormat m3233(java.util.Locale locale) {
        return m3234("MMMEd", locale);
    }

    @android.annotation.TargetApi(24)
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static android.icu.text.DateFormat m3234(java.lang.String str, java.util.Locale locale) {
        android.icu.text.DateFormat instanceForSkeleton = android.icu.text.DateFormat.getInstanceForSkeleton(str, locale);
        instanceForSkeleton.setTimeZone(m3231());
        return instanceForSkeleton;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static com.google.android.material.datepicker.C0622 m3235() {
        com.google.android.material.datepicker.C0622 c0622 = f2835.get();
        return c0622 == null ? com.google.android.material.datepicker.C0622.m3177() : c0622;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static long m3236(long j) {
        java.util.Calendar calendarM3241 = m3241();
        calendarM3241.setTimeInMillis(j);
        return m3239(calendarM3241).getTimeInMillis();
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static java.util.TimeZone m3237() {
        return java.util.TimeZone.getTimeZone("UTC");
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static java.util.Calendar m3238(java.util.Calendar calendar) {
        java.util.Calendar calendar2 = java.util.Calendar.getInstance(m3237());
        if (calendar == null) {
            calendar2.clear();
            return calendar2;
        }
        calendar2.setTimeInMillis(calendar.getTimeInMillis());
        return calendar2;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.util.Calendar m3239(java.util.Calendar calendar) {
        java.util.Calendar calendarM3238 = m3238(calendar);
        java.util.Calendar calendarM3241 = m3241();
        calendarM3241.set(calendarM3238.get(1), calendarM3238.get(2), calendarM3238.get(5));
        return calendarM3241;
    }

    @android.annotation.TargetApi(24)
    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static android.icu.text.DateFormat m3240(java.util.Locale locale) {
        return m3234("yMMMEd", locale);
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static java.util.Calendar m3241() {
        return m3238(null);
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public static java.text.SimpleDateFormat m3242() {
        return m3232(java.util.Locale.getDefault());
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static java.text.SimpleDateFormat m3243(java.lang.String str, java.util.Locale locale) {
        java.text.SimpleDateFormat simpleDateFormat = new java.text.SimpleDateFormat(str, locale);
        simpleDateFormat.setTimeZone(m3237());
        return simpleDateFormat;
    }
}
