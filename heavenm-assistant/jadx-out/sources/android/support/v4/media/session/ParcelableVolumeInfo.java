package android.support.v4.media.session;

/* JADX INFO: loaded from: classes.dex */
public class ParcelableVolumeInfo implements android.os.Parcelable {
    public static final android.os.Parcelable.Creator<android.support.v4.media.session.ParcelableVolumeInfo> CREATOR = new android.support.v4.media.session.ParcelableVolumeInfo.C0009();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f39;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f40;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f41;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f42;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f43;

    /* JADX INFO: renamed from: android.support.v4.media.session.ParcelableVolumeInfo$Ⲩ, reason: contains not printable characters */
    public static class C0009 implements android.os.Parcelable.Creator<android.support.v4.media.session.ParcelableVolumeInfo> {
        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public android.support.v4.media.session.ParcelableVolumeInfo[] newArray(int i) {
            return new android.support.v4.media.session.ParcelableVolumeInfo[i];
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public android.support.v4.media.session.ParcelableVolumeInfo createFromParcel(android.os.Parcel parcel) {
            return new android.support.v4.media.session.ParcelableVolumeInfo(parcel);
        }
    }

    public ParcelableVolumeInfo(android.os.Parcel parcel) {
        this.f39 = parcel.readInt();
        this.f42 = parcel.readInt();
        this.f43 = parcel.readInt();
        this.f41 = parcel.readInt();
        this.f40 = parcel.readInt();
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(android.os.Parcel parcel, int i) {
        parcel.writeInt(this.f39);
        parcel.writeInt(this.f42);
        parcel.writeInt(this.f43);
        parcel.writeInt(this.f41);
        parcel.writeInt(this.f40);
    }
}
