package android.support.v4.media;

/* JADX INFO: loaded from: classes.dex */
class MediaBrowserCompat$SearchResultReceiver extends p051.C1311 {
    @Override // p051.C1311
    /* JADX INFO: renamed from: Ⲩ */
    public void mo0(int i, android.os.Bundle bundle) {
        android.os.Parcelable[] parcelableArray;
        android.support.v4.media.session.MediaSessionCompat.m28(bundle);
        if (i != 0 || bundle == null || !bundle.containsKey("search_results") || (parcelableArray = bundle.getParcelableArray("search_results")) == null) {
            throw null;
        }
        java.util.ArrayList arrayList = new java.util.ArrayList();
        for (android.os.Parcelable parcelable : parcelableArray) {
            arrayList.add((android.support.v4.media.MediaBrowserCompat$MediaItem) parcelable);
        }
        throw null;
    }
}
