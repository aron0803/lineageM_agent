package android.support.v4.media;

/* JADX INFO: renamed from: android.support.v4.media.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0032 {

    /* JADX INFO: renamed from: android.support.v4.media.Ⲩ$Ⲩ, reason: contains not printable characters */
    public static class C0033 {
        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public static void m106(java.lang.Object obj, java.lang.CharSequence charSequence) {
            ((android.media.MediaDescription.Builder) obj).setSubtitle(charSequence);
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public static void m107(java.lang.Object obj, java.lang.CharSequence charSequence) {
            ((android.media.MediaDescription.Builder) obj).setTitle(charSequence);
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static java.lang.Object m108() {
            return new android.media.MediaDescription.Builder();
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static void m109(java.lang.Object obj, java.lang.CharSequence charSequence) {
            ((android.media.MediaDescription.Builder) obj).setDescription(charSequence);
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public static void m110(java.lang.Object obj, android.net.Uri uri) {
            ((android.media.MediaDescription.Builder) obj).setIconUri(uri);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static java.lang.Object m111(java.lang.Object obj) {
            return ((android.media.MediaDescription.Builder) obj).build();
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public static void m112(java.lang.Object obj, java.lang.String str) {
            ((android.media.MediaDescription.Builder) obj).setMediaId(str);
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public static void m113(java.lang.Object obj, android.os.Bundle bundle) {
            ((android.media.MediaDescription.Builder) obj).setExtras(bundle);
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public static void m114(java.lang.Object obj, android.graphics.Bitmap bitmap) {
            ((android.media.MediaDescription.Builder) obj).setIconBitmap(bitmap);
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static java.lang.CharSequence m97(java.lang.Object obj) {
        return ((android.media.MediaDescription) obj).getTitle();
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static void m98(java.lang.Object obj, android.os.Parcel parcel, int i) {
        ((android.media.MediaDescription) obj).writeToParcel(parcel, i);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.lang.CharSequence m99(java.lang.Object obj) {
        return ((android.media.MediaDescription) obj).getDescription();
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static android.os.Bundle m100(java.lang.Object obj) {
        return ((android.media.MediaDescription) obj).getExtras();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static java.lang.String m101(java.lang.Object obj) {
        return ((android.media.MediaDescription) obj).getMediaId();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.Object m102(android.os.Parcel parcel) {
        return android.media.MediaDescription.CREATOR.createFromParcel(parcel);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static java.lang.CharSequence m103(java.lang.Object obj) {
        return ((android.media.MediaDescription) obj).getSubtitle();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static android.graphics.Bitmap m104(java.lang.Object obj) {
        return ((android.media.MediaDescription) obj).getIconBitmap();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static android.net.Uri m105(java.lang.Object obj) {
        return ((android.media.MediaDescription) obj).getIconUri();
    }
}
