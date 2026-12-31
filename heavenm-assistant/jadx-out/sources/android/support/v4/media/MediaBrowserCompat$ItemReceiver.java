package android.support.v4.media;

/* JADX INFO: loaded from: classes.dex */
class MediaBrowserCompat$ItemReceiver extends p051.C1311 {
    @Override // p051.C1311
    /* JADX INFO: renamed from: Ⲩ */
    public void mo0(int i, android.os.Bundle bundle) {
        android.support.v4.media.session.MediaSessionCompat.m28(bundle);
        if (i != 0 || bundle == null || !bundle.containsKey("media_item")) {
            throw null;
        }
        android.os.Parcelable parcelable = bundle.getParcelable("media_item");
        if (parcelable != null && !(parcelable instanceof android.support.v4.media.MediaBrowserCompat$MediaItem)) {
            throw null;
        }
        throw null;
    }
}
