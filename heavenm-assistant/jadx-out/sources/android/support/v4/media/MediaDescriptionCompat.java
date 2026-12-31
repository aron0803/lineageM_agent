package android.support.v4.media;

/* JADX INFO: loaded from: classes.dex */
public final class MediaDescriptionCompat implements android.os.Parcelable {
    public static final android.os.Parcelable.Creator<android.support.v4.media.MediaDescriptionCompat> CREATOR = new android.support.v4.media.MediaDescriptionCompat.C0002();

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final android.os.Bundle f2;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final android.net.Uri f3;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.String f4;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.lang.CharSequence f5;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final android.graphics.Bitmap f6;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final android.net.Uri f7;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final java.lang.CharSequence f8;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public java.lang.Object f9;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final java.lang.CharSequence f10;

    /* JADX INFO: renamed from: android.support.v4.media.MediaDescriptionCompat$ᡋ, reason: contains not printable characters */
    public static final class C0001 {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public android.net.Uri f11;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public java.lang.CharSequence f12;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public java.lang.CharSequence f13;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public android.net.Uri f14;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public java.lang.String f15;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public android.os.Bundle f16;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public java.lang.CharSequence f17;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public android.graphics.Bitmap f18;

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public android.support.v4.media.MediaDescriptionCompat.C0001 m5(java.lang.CharSequence charSequence) {
            this.f13 = charSequence;
            return this;
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public android.support.v4.media.MediaDescriptionCompat.C0001 m6(java.lang.CharSequence charSequence) {
            this.f12 = charSequence;
            return this;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public android.support.v4.media.MediaDescriptionCompat.C0001 m7(java.lang.CharSequence charSequence) {
            this.f17 = charSequence;
            return this;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public android.support.v4.media.MediaDescriptionCompat.C0001 m8(android.os.Bundle bundle) {
            this.f16 = bundle;
            return this;
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public android.support.v4.media.MediaDescriptionCompat.C0001 m9(java.lang.String str) {
            this.f15 = str;
            return this;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public android.support.v4.media.MediaDescriptionCompat m10() {
            return new android.support.v4.media.MediaDescriptionCompat(this.f15, this.f12, this.f13, this.f17, this.f18, this.f14, this.f16, this.f11);
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public android.support.v4.media.MediaDescriptionCompat.C0001 m11(android.net.Uri uri) {
            this.f11 = uri;
            return this;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public android.support.v4.media.MediaDescriptionCompat.C0001 m12(android.graphics.Bitmap bitmap) {
            this.f18 = bitmap;
            return this;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public android.support.v4.media.MediaDescriptionCompat.C0001 m13(android.net.Uri uri) {
            this.f14 = uri;
            return this;
        }
    }

    /* JADX INFO: renamed from: android.support.v4.media.MediaDescriptionCompat$Ⲩ, reason: contains not printable characters */
    public static class C0002 implements android.os.Parcelable.Creator<android.support.v4.media.MediaDescriptionCompat> {
        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public android.support.v4.media.MediaDescriptionCompat[] newArray(int i) {
            return new android.support.v4.media.MediaDescriptionCompat[i];
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public android.support.v4.media.MediaDescriptionCompat createFromParcel(android.os.Parcel parcel) {
            return android.support.v4.media.MediaDescriptionCompat.m3(android.support.v4.media.C0032.m102(parcel));
        }
    }

    public MediaDescriptionCompat(java.lang.String str, java.lang.CharSequence charSequence, java.lang.CharSequence charSequence2, java.lang.CharSequence charSequence3, android.graphics.Bitmap bitmap, android.net.Uri uri, android.os.Bundle bundle, android.net.Uri uri2) {
        this.f4 = str;
        this.f5 = charSequence;
        this.f8 = charSequence2;
        this.f10 = charSequence3;
        this.f6 = bitmap;
        this.f7 = uri;
        this.f2 = bundle;
        this.f3 = uri2;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static android.support.v4.media.MediaDescriptionCompat m3(java.lang.Object obj) {
        android.net.Uri uri;
        android.os.Bundle bundle = null;
        if (obj == null) {
            return null;
        }
        android.support.v4.media.MediaDescriptionCompat.C0001 c0001 = new android.support.v4.media.MediaDescriptionCompat.C0001();
        c0001.m9(android.support.v4.media.C0032.m101(obj));
        c0001.m6(android.support.v4.media.C0032.m97(obj));
        c0001.m5(android.support.v4.media.C0032.m103(obj));
        c0001.m7(android.support.v4.media.C0032.m99(obj));
        c0001.m12(android.support.v4.media.C0032.m104(obj));
        c0001.m13(android.support.v4.media.C0032.m105(obj));
        android.os.Bundle bundleM100 = android.support.v4.media.C0032.m100(obj);
        if (bundleM100 != null) {
            android.support.v4.media.session.MediaSessionCompat.m28(bundleM100);
            uri = (android.net.Uri) bundleM100.getParcelable("android.support.v4.media.description.MEDIA_URI");
        } else {
            uri = null;
        }
        if (uri == null) {
            bundle = bundleM100;
        } else if (!bundleM100.containsKey("android.support.v4.media.description.NULL_BUNDLE_FLAG") || bundleM100.size() != 2) {
            bundleM100.remove("android.support.v4.media.description.MEDIA_URI");
            bundleM100.remove("android.support.v4.media.description.NULL_BUNDLE_FLAG");
            bundle = bundleM100;
        }
        c0001.m8(bundle);
        if (uri != null) {
            c0001.m11(uri);
        } else {
            c0001.m11(android.support.v4.media.C0029.m94(obj));
        }
        android.support.v4.media.MediaDescriptionCompat mediaDescriptionCompatM10 = c0001.m10();
        mediaDescriptionCompatM10.f9 = obj;
        return mediaDescriptionCompatM10;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public java.lang.String toString() {
        return ((java.lang.Object) this.f5) + ", " + ((java.lang.Object) this.f8) + ", " + ((java.lang.Object) this.f10);
    }

    @Override // android.os.Parcelable
    public void writeToParcel(android.os.Parcel parcel, int i) {
        android.support.v4.media.C0032.m98(m4(), parcel, i);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.lang.Object m4() {
        java.lang.Object obj = this.f9;
        if (obj != null) {
            return obj;
        }
        java.lang.Object objM108 = android.support.v4.media.C0032.C0033.m108();
        android.support.v4.media.C0032.C0033.m112(objM108, this.f4);
        android.support.v4.media.C0032.C0033.m107(objM108, this.f5);
        android.support.v4.media.C0032.C0033.m106(objM108, this.f8);
        android.support.v4.media.C0032.C0033.m109(objM108, this.f10);
        android.support.v4.media.C0032.C0033.m114(objM108, this.f6);
        android.support.v4.media.C0032.C0033.m110(objM108, this.f7);
        android.support.v4.media.C0032.C0033.m113(objM108, this.f2);
        android.support.v4.media.C0029.C0030.m95(objM108, this.f3);
        java.lang.Object objM111 = android.support.v4.media.C0032.C0033.m111(objM108);
        this.f9 = objM111;
        return objM111;
    }
}
