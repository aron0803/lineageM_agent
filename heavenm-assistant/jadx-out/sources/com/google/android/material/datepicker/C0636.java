package com.google.android.material.datepicker;

/* JADX INFO: renamed from: com.google.android.material.datepicker.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C0636 implements android.os.Parcelable {
    public static final android.os.Parcelable.Creator<com.google.android.material.datepicker.C0636> CREATOR = new com.google.android.material.datepicker.C0636.C0639();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final com.google.android.material.datepicker.C0648 f2823;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final com.google.android.material.datepicker.C0648 f2824;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final int f2825;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final int f2826;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final com.google.android.material.datepicker.C0648 f2827;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final com.google.android.material.datepicker.C0636.InterfaceC0638 f2828;

    /* JADX INFO: renamed from: com.google.android.material.datepicker.Ⲩ$ᡋ, reason: contains not printable characters */
    public static final class C0637 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public long f2831;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public java.lang.Long f2832;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public long f2833;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public com.google.android.material.datepicker.C0636.InterfaceC0638 f2834;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public static final long f2830 = com.google.android.material.datepicker.C0640.m3236(com.google.android.material.datepicker.C0648.m3262(1900, 0).f2847);

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public static final long f2829 = com.google.android.material.datepicker.C0640.m3236(com.google.android.material.datepicker.C0648.m3262(2100, 11).f2847);

        public C0637(com.google.android.material.datepicker.C0636 c0636) {
            this.f2833 = f2830;
            this.f2831 = f2829;
            this.f2834 = com.google.android.material.datepicker.C0634.m3211(Long.MIN_VALUE);
            this.f2833 = c0636.f2823.f2847;
            this.f2831 = c0636.f2824.f2847;
            this.f2832 = java.lang.Long.valueOf(c0636.f2827.f2847);
            this.f2834 = c0636.f2828;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public com.google.android.material.datepicker.C0636.C0637 m3226(long j) {
            this.f2832 = java.lang.Long.valueOf(j);
            return this;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public com.google.android.material.datepicker.C0636 m3227() {
            if (this.f2832 == null) {
                long jM3181 = com.google.android.material.datepicker.C0624.m3181();
                long j = this.f2833;
                if (j > jM3181 || jM3181 > this.f2831) {
                    jM3181 = j;
                }
                this.f2832 = java.lang.Long.valueOf(jM3181);
            }
            android.os.Bundle bundle = new android.os.Bundle();
            bundle.putParcelable("DEEP_COPY_VALIDATOR_KEY", this.f2834);
            return new com.google.android.material.datepicker.C0636(com.google.android.material.datepicker.C0648.m3261(this.f2833), com.google.android.material.datepicker.C0648.m3261(this.f2831), com.google.android.material.datepicker.C0648.m3261(this.f2832.longValue()), (com.google.android.material.datepicker.C0636.InterfaceC0638) bundle.getParcelable("DEEP_COPY_VALIDATOR_KEY"), null);
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.datepicker.Ⲩ$ⰼ, reason: contains not printable characters */
    public interface InterfaceC0638 extends android.os.Parcelable {
        /* JADX INFO: renamed from: 䅮 */
        boolean mo3212(long j);
    }

    /* JADX INFO: renamed from: com.google.android.material.datepicker.Ⲩ$Ⲩ, reason: contains not printable characters */
    public static class C0639 implements android.os.Parcelable.Creator<com.google.android.material.datepicker.C0636> {
        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public com.google.android.material.datepicker.C0636[] newArray(int i) {
            return new com.google.android.material.datepicker.C0636[i];
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public com.google.android.material.datepicker.C0636 createFromParcel(android.os.Parcel parcel) {
            return new com.google.android.material.datepicker.C0636((com.google.android.material.datepicker.C0648) parcel.readParcelable(com.google.android.material.datepicker.C0648.class.getClassLoader()), (com.google.android.material.datepicker.C0648) parcel.readParcelable(com.google.android.material.datepicker.C0648.class.getClassLoader()), (com.google.android.material.datepicker.C0648) parcel.readParcelable(com.google.android.material.datepicker.C0648.class.getClassLoader()), (com.google.android.material.datepicker.C0636.InterfaceC0638) parcel.readParcelable(com.google.android.material.datepicker.C0636.InterfaceC0638.class.getClassLoader()), null);
        }
    }

    public /* synthetic */ C0636(com.google.android.material.datepicker.C0648 c0648, com.google.android.material.datepicker.C0648 c0649, com.google.android.material.datepicker.C0648 c06410, com.google.android.material.datepicker.C0636.InterfaceC0638 interfaceC0638, com.google.android.material.datepicker.C0636.C0639 c0639) {
        this(c0648, c0649, c06410, interfaceC0638);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof com.google.android.material.datepicker.C0636)) {
            return false;
        }
        com.google.android.material.datepicker.C0636 c0636 = (com.google.android.material.datepicker.C0636) obj;
        return this.f2823.equals(c0636.f2823) && this.f2824.equals(c0636.f2824) && this.f2827.equals(c0636.f2827) && this.f2828.equals(c0636.f2828);
    }

    public int hashCode() {
        return java.util.Arrays.hashCode(new java.lang.Object[]{this.f2823, this.f2824, this.f2827, this.f2828});
    }

    @Override // android.os.Parcelable
    public void writeToParcel(android.os.Parcel parcel, int i) {
        parcel.writeParcelable(this.f2823, 0);
        parcel.writeParcelable(this.f2824, 0);
        parcel.writeParcelable(this.f2827, 0);
        parcel.writeParcelable(this.f2828, 0);
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public int m3219() {
        return this.f2825;
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public int m3220() {
        return this.f2826;
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public com.google.android.material.datepicker.C0648 m3221() {
        return this.f2823;
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public com.google.android.material.datepicker.C0648 m3222(com.google.android.material.datepicker.C0648 c0648) {
        if (c0648.compareTo(this.f2823) < 0) {
            return this.f2823;
        }
        return c0648.compareTo(this.f2824) > 0 ? this.f2824 : c0648;
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public com.google.android.material.datepicker.C0648 m3223() {
        return this.f2824;
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public com.google.android.material.datepicker.C0648 m3224() {
        return this.f2827;
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public com.google.android.material.datepicker.C0636.InterfaceC0638 m3225() {
        return this.f2828;
    }

    public C0636(com.google.android.material.datepicker.C0648 c0648, com.google.android.material.datepicker.C0648 c0649, com.google.android.material.datepicker.C0648 c06410, com.google.android.material.datepicker.C0636.InterfaceC0638 interfaceC0638) {
        this.f2823 = c0648;
        this.f2824 = c0649;
        this.f2827 = c06410;
        this.f2828 = interfaceC0638;
        if (c0648.compareTo(c06410) > 0) {
            throw new java.lang.IllegalArgumentException("start Month cannot be after current Month");
        }
        if (c06410.compareTo(c0649) > 0) {
            throw new java.lang.IllegalArgumentException("current Month cannot be after end Month");
        }
        this.f2826 = c0648.m3264(c0649) + 1;
        this.f2825 = (c0649.f2853 - c0648.f2853) + 1;
    }
}
