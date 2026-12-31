package com.google.android.material.datepicker;

/* JADX INFO: renamed from: com.google.android.material.datepicker.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0634 implements com.google.android.material.datepicker.C0636.InterfaceC0638 {
    public static final android.os.Parcelable.Creator<com.google.android.material.datepicker.C0634> CREATOR = new com.google.android.material.datepicker.C0634.C0635();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final long f2822;

    /* JADX INFO: renamed from: com.google.android.material.datepicker.ⱍ$Ⲩ, reason: contains not printable characters */
    public static class C0635 implements android.os.Parcelable.Creator<com.google.android.material.datepicker.C0634> {
        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public com.google.android.material.datepicker.C0634[] newArray(int i) {
            return new com.google.android.material.datepicker.C0634[i];
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public com.google.android.material.datepicker.C0634 createFromParcel(android.os.Parcel parcel) {
            return new com.google.android.material.datepicker.C0634(parcel.readLong(), null);
        }
    }

    public /* synthetic */ C0634(long j, com.google.android.material.datepicker.C0634.C0635 c0635) {
        this(j);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static com.google.android.material.datepicker.C0634 m3211(long j) {
        return new com.google.android.material.datepicker.C0634(j);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof com.google.android.material.datepicker.C0634) && this.f2822 == ((com.google.android.material.datepicker.C0634) obj).f2822;
    }

    public int hashCode() {
        return java.util.Arrays.hashCode(new java.lang.Object[]{java.lang.Long.valueOf(this.f2822)});
    }

    @Override // android.os.Parcelable
    public void writeToParcel(android.os.Parcel parcel, int i) {
        parcel.writeLong(this.f2822);
    }

    @Override // com.google.android.material.datepicker.C0636.InterfaceC0638
    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean mo3212(long j) {
        return j >= this.f2822;
    }

    public C0634(long j) {
        this.f2822 = j;
    }
}
