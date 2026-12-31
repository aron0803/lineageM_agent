package android.support.v4.media;

/* JADX INFO: loaded from: classes.dex */
public final class MediaMetadataCompat implements android.os.Parcelable {
    public static final android.os.Parcelable.Creator<android.support.v4.media.MediaMetadataCompat> CREATOR;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final java.lang.String[] f19;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static final java.lang.String[] f20;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final p137.C2613<java.lang.String, java.lang.Integer> f21;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final java.lang.String[] f22;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.os.Bundle f23;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.lang.Object f24;

    /* JADX INFO: renamed from: android.support.v4.media.MediaMetadataCompat$Ⲩ, reason: contains not printable characters */
    public static class C0003 implements android.os.Parcelable.Creator<android.support.v4.media.MediaMetadataCompat> {
        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public android.support.v4.media.MediaMetadataCompat[] newArray(int i) {
            return new android.support.v4.media.MediaMetadataCompat[i];
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public android.support.v4.media.MediaMetadataCompat createFromParcel(android.os.Parcel parcel) {
            return new android.support.v4.media.MediaMetadataCompat(parcel);
        }
    }

    static {
        p137.C2613<java.lang.String, java.lang.Integer> c2613 = new p137.C2613<>();
        f21 = c2613;
        c2613.put("android.media.metadata.TITLE", 1);
        c2613.put("android.media.metadata.ARTIST", 1);
        c2613.put("android.media.metadata.DURATION", 0);
        c2613.put("android.media.metadata.ALBUM", 1);
        c2613.put("android.media.metadata.AUTHOR", 1);
        c2613.put("android.media.metadata.WRITER", 1);
        c2613.put("android.media.metadata.COMPOSER", 1);
        c2613.put("android.media.metadata.COMPILATION", 1);
        c2613.put("android.media.metadata.DATE", 1);
        c2613.put("android.media.metadata.YEAR", 0);
        c2613.put("android.media.metadata.GENRE", 1);
        c2613.put("android.media.metadata.TRACK_NUMBER", 0);
        c2613.put("android.media.metadata.NUM_TRACKS", 0);
        c2613.put("android.media.metadata.DISC_NUMBER", 0);
        c2613.put("android.media.metadata.ALBUM_ARTIST", 1);
        c2613.put("android.media.metadata.ART", 2);
        c2613.put("android.media.metadata.ART_URI", 1);
        c2613.put("android.media.metadata.ALBUM_ART", 2);
        c2613.put("android.media.metadata.ALBUM_ART_URI", 1);
        c2613.put("android.media.metadata.USER_RATING", 3);
        c2613.put("android.media.metadata.RATING", 3);
        c2613.put("android.media.metadata.DISPLAY_TITLE", 1);
        c2613.put("android.media.metadata.DISPLAY_SUBTITLE", 1);
        c2613.put("android.media.metadata.DISPLAY_DESCRIPTION", 1);
        c2613.put("android.media.metadata.DISPLAY_ICON", 2);
        c2613.put("android.media.metadata.DISPLAY_ICON_URI", 1);
        c2613.put("android.media.metadata.MEDIA_ID", 1);
        c2613.put("android.media.metadata.BT_FOLDER_TYPE", 0);
        c2613.put("android.media.metadata.MEDIA_URI", 1);
        c2613.put("android.media.metadata.ADVERTISEMENT", 0);
        c2613.put("android.media.metadata.DOWNLOAD_STATUS", 0);
        f22 = new java.lang.String[]{"android.media.metadata.TITLE", "android.media.metadata.ARTIST", "android.media.metadata.ALBUM", "android.media.metadata.ALBUM_ARTIST", "android.media.metadata.WRITER", "android.media.metadata.AUTHOR", "android.media.metadata.COMPOSER"};
        f19 = new java.lang.String[]{"android.media.metadata.DISPLAY_ICON", "android.media.metadata.ART", "android.media.metadata.ALBUM_ART"};
        f20 = new java.lang.String[]{"android.media.metadata.DISPLAY_ICON_URI", "android.media.metadata.ART_URI", "android.media.metadata.ALBUM_ART_URI"};
        CREATOR = new android.support.v4.media.MediaMetadataCompat.C0003();
    }

    public MediaMetadataCompat(android.os.Parcel parcel) {
        this.f23 = parcel.readBundle(android.support.v4.media.session.MediaSessionCompat.class.getClassLoader());
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static android.support.v4.media.MediaMetadataCompat m16(java.lang.Object obj) {
        if (obj == null) {
            return null;
        }
        android.os.Parcel parcelObtain = android.os.Parcel.obtain();
        android.support.v4.media.C0031.m96(obj, parcelObtain, 0);
        parcelObtain.setDataPosition(0);
        android.support.v4.media.MediaMetadataCompat mediaMetadataCompatCreateFromParcel = CREATOR.createFromParcel(parcelObtain);
        parcelObtain.recycle();
        mediaMetadataCompatCreateFromParcel.f24 = obj;
        return mediaMetadataCompatCreateFromParcel;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(android.os.Parcel parcel, int i) {
        parcel.writeBundle(this.f23);
    }
}
