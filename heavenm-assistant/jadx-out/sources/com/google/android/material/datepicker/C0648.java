package com.google.android.material.datepicker;

/* JADX INFO: renamed from: com.google.android.material.datepicker.㿊, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C0648 implements java.lang.Comparable<com.google.android.material.datepicker.C0648>, android.os.Parcelable {
    public static final android.os.Parcelable.Creator<com.google.android.material.datepicker.C0648> CREATOR = new com.google.android.material.datepicker.C0648.C0649();

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final long f2847;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.util.Calendar f2848;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.lang.String f2849;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final int f2850;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final int f2851;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final int f2852;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final int f2853;

    /* JADX INFO: renamed from: com.google.android.material.datepicker.㿊$Ⲩ, reason: contains not printable characters */
    public static class C0649 implements android.os.Parcelable.Creator<com.google.android.material.datepicker.C0648> {
        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public com.google.android.material.datepicker.C0648[] newArray(int i) {
            return new com.google.android.material.datepicker.C0648[i];
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public com.google.android.material.datepicker.C0648 createFromParcel(android.os.Parcel parcel) {
            return com.google.android.material.datepicker.C0648.m3262(parcel.readInt(), parcel.readInt());
        }
    }

    public C0648(java.util.Calendar calendar) {
        calendar.set(5, 1);
        java.util.Calendar calendarM3239 = com.google.android.material.datepicker.C0640.m3239(calendar);
        this.f2848 = calendarM3239;
        this.f2852 = calendarM3239.get(2);
        this.f2853 = calendarM3239.get(1);
        this.f2850 = calendarM3239.getMaximum(7);
        this.f2851 = calendarM3239.getActualMaximum(5);
        this.f2849 = com.google.android.material.datepicker.C0640.m3242().format(calendarM3239.getTime());
        this.f2847 = calendarM3239.getTimeInMillis();
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public static com.google.android.material.datepicker.C0648 m3261(long j) {
        java.util.Calendar calendarM3241 = com.google.android.material.datepicker.C0640.m3241();
        calendarM3241.setTimeInMillis(j);
        return new com.google.android.material.datepicker.C0648(calendarM3241);
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public static com.google.android.material.datepicker.C0648 m3262(int i, int i2) {
        java.util.Calendar calendarM3241 = com.google.android.material.datepicker.C0640.m3241();
        calendarM3241.set(1, i);
        calendarM3241.set(2, i2);
        return new com.google.android.material.datepicker.C0648(calendarM3241);
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public static com.google.android.material.datepicker.C0648 m3263() {
        return new com.google.android.material.datepicker.C0648(com.google.android.material.datepicker.C0640.m3230());
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof com.google.android.material.datepicker.C0648)) {
            return false;
        }
        com.google.android.material.datepicker.C0648 c0648 = (com.google.android.material.datepicker.C0648) obj;
        return this.f2852 == c0648.f2852 && this.f2853 == c0648.f2853;
    }

    public int hashCode() {
        return java.util.Arrays.hashCode(new java.lang.Object[]{java.lang.Integer.valueOf(this.f2852), java.lang.Integer.valueOf(this.f2853)});
    }

    @Override // android.os.Parcelable
    public void writeToParcel(android.os.Parcel parcel, int i) {
        parcel.writeInt(this.f2853);
        parcel.writeInt(this.f2852);
    }

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public int m3264(com.google.android.material.datepicker.C0648 c0648) {
        if (this.f2848 instanceof java.util.GregorianCalendar) {
            return ((c0648.f2853 - this.f2853) * 12) + (c0648.f2852 - this.f2852);
        }
        throw new java.lang.IllegalArgumentException("Only Gregorian calendars are supported.");
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public long m3265(int i) {
        java.util.Calendar calendarM3239 = com.google.android.material.datepicker.C0640.m3239(this.f2848);
        calendarM3239.set(5, i);
        return calendarM3239.getTimeInMillis();
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public java.lang.String m3266() {
        return this.f2849;
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public int m3267() {
        int firstDayOfWeek = this.f2848.get(7) - this.f2848.getFirstDayOfWeek();
        return firstDayOfWeek < 0 ? firstDayOfWeek + this.f2850 : firstDayOfWeek;
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public com.google.android.material.datepicker.C0648 m3268(int i) {
        java.util.Calendar calendarM3239 = com.google.android.material.datepicker.C0640.m3239(this.f2848);
        calendarM3239.add(2, i);
        return new com.google.android.material.datepicker.C0648(calendarM3239);
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public long m3269() {
        return this.f2848.getTimeInMillis();
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public int compareTo(com.google.android.material.datepicker.C0648 c0648) {
        return this.f2848.compareTo(c0648.f2848);
    }
}
