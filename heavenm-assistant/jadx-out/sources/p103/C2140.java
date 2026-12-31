package p103;

/* JADX INFO: renamed from: 㝨.㳪, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class C2140 {
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static /* synthetic */ void m7804(java.lang.Object obj) throws java.lang.Exception {
        if (obj instanceof java.lang.AutoCloseable) {
            ((java.lang.AutoCloseable) obj).close();
            return;
        }
        if (obj instanceof java.util.concurrent.ExecutorService) {
            p103.C2131.m7762((java.util.concurrent.ExecutorService) obj);
            return;
        }
        if (obj instanceof android.content.res.TypedArray) {
            ((android.content.res.TypedArray) obj).recycle();
            return;
        }
        if (obj instanceof android.media.MediaMetadataRetriever) {
            ((android.media.MediaMetadataRetriever) obj).release();
        } else if (obj instanceof android.media.MediaDrm) {
            ((android.media.MediaDrm) obj).release();
        } else {
            p103.C2113.m7663(obj);
        }
    }
}
