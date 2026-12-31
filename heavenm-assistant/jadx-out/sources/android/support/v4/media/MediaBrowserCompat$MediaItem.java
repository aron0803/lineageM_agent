package android.support.v4.media;

/* JADX INFO: loaded from: classes.dex */
public class MediaBrowserCompat$MediaItem implements android.os.Parcelable {
    public static final android.os.Parcelable.Creator<android.support.v4.media.MediaBrowserCompat$MediaItem> CREATOR = new android.support.v4.media.MediaBrowserCompat$MediaItem.C0000();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final int f0;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.support.v4.media.MediaDescriptionCompat f1;

    /* JADX INFO: renamed from: android.support.v4.media.MediaBrowserCompat$MediaItem$Ⲩ, reason: contains not printable characters */
    public static class C0000 implements android.os.Parcelable.Creator<android.support.v4.media.MediaBrowserCompat$MediaItem> {
        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public android.support.v4.media.MediaBrowserCompat$MediaItem[] newArray(int i) {
            return new android.support.v4.media.MediaBrowserCompat$MediaItem[i];
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public android.support.v4.media.MediaBrowserCompat$MediaItem createFromParcel(android.os.Parcel parcel) {
            return new android.support.v4.media.MediaBrowserCompat$MediaItem(parcel);
        }
    }

    public MediaBrowserCompat$MediaItem(android.os.Parcel parcel) {
        this.f0 = parcel.readInt();
        this.f1 = android.support.v4.media.MediaDescriptionCompat.CREATOR.createFromParcel(parcel);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public java.lang.String toString() {
        return "MediaItem{mFlags=" + this.f0 + ", mDescription=" + this.f1 + '}';
    }

    @Override // android.os.Parcelable
    public void writeToParcel(android.os.Parcel parcel, int i) {
        parcel.writeInt(this.f0);
        this.f1.writeToParcel(parcel, i);
    }
}
