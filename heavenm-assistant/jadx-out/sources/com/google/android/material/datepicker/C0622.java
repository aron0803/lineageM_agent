package com.google.android.material.datepicker;

/* JADX INFO: renamed from: com.google.android.material.datepicker.ฝ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0622 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final com.google.android.material.datepicker.C0622 f2773 = new com.google.android.material.datepicker.C0622(null, null);

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.util.TimeZone f2774;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.Long f2775;

    public C0622(java.lang.Long l, java.util.TimeZone timeZone) {
        this.f2775 = l;
        this.f2774 = timeZone;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static com.google.android.material.datepicker.C0622 m3177() {
        return f2773;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.util.Calendar m3178(java.util.TimeZone timeZone) {
        java.util.Calendar calendar = timeZone == null ? java.util.Calendar.getInstance() : java.util.Calendar.getInstance(timeZone);
        java.lang.Long l = this.f2775;
        if (l != null) {
            calendar.setTimeInMillis(l.longValue());
        }
        return calendar;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.util.Calendar m3179() {
        return m3178(this.f2774);
    }
}
