package android.support.v4.media.session;

/* JADX INFO: loaded from: classes.dex */
public final class PlaybackStateCompat implements android.os.Parcelable {
    public static final android.os.Parcelable.Creator<android.support.v4.media.session.PlaybackStateCompat> CREATOR = new android.support.v4.media.session.PlaybackStateCompat.C0011();

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final java.lang.CharSequence f44;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final long f45;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final int f46;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final long f47;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final long f48;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final int f49;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final long f50;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final long f51;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final android.os.Bundle f52;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public java.util.List<android.support.v4.media.session.PlaybackStateCompat.CustomAction> f53;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public java.lang.Object f54;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final float f55;

    /* JADX INFO: renamed from: android.support.v4.media.session.PlaybackStateCompat$Ⲩ, reason: contains not printable characters */
    public static class C0011 implements android.os.Parcelable.Creator<android.support.v4.media.session.PlaybackStateCompat> {
        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public android.support.v4.media.session.PlaybackStateCompat[] newArray(int i) {
            return new android.support.v4.media.session.PlaybackStateCompat[i];
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public android.support.v4.media.session.PlaybackStateCompat createFromParcel(android.os.Parcel parcel) {
            return new android.support.v4.media.session.PlaybackStateCompat(parcel);
        }
    }

    public PlaybackStateCompat(int i, long j, long j2, float f, long j3, int i2, java.lang.CharSequence charSequence, long j4, java.util.List<android.support.v4.media.session.PlaybackStateCompat.CustomAction> list, long j5, android.os.Bundle bundle) {
        this.f46 = i;
        this.f47 = j;
        this.f51 = j2;
        this.f55 = f;
        this.f48 = j3;
        this.f49 = i2;
        this.f44 = charSequence;
        this.f45 = j4;
        this.f53 = new java.util.ArrayList(list);
        this.f50 = j5;
        this.f52 = bundle;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static android.support.v4.media.session.PlaybackStateCompat m42(java.lang.Object obj) {
        java.util.ArrayList arrayList = null;
        if (obj == null) {
            return null;
        }
        java.util.List<java.lang.Object> listM84 = android.support.v4.media.session.C0022.m84(obj);
        if (listM84 != null) {
            arrayList = new java.util.ArrayList(listM84.size());
            java.util.Iterator<java.lang.Object> it = listM84.iterator();
            while (it.hasNext()) {
                arrayList.add(android.support.v4.media.session.PlaybackStateCompat.CustomAction.m43(it.next()));
            }
        }
        android.os.Bundle bundleM48 = android.support.v4.media.session.C0012.m48(obj);
        android.support.v4.media.session.PlaybackStateCompat playbackStateCompat = new android.support.v4.media.session.PlaybackStateCompat(android.support.v4.media.session.C0022.m78(obj), android.support.v4.media.session.C0022.m77(obj), android.support.v4.media.session.C0022.m80(obj), android.support.v4.media.session.C0022.m83(obj), android.support.v4.media.session.C0022.m82(obj), 0, android.support.v4.media.session.C0022.m85(obj), android.support.v4.media.session.C0022.m81(obj), arrayList, android.support.v4.media.session.C0022.m79(obj), bundleM48);
        playbackStateCompat.f54 = obj;
        return playbackStateCompat;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public java.lang.String toString() {
        return "PlaybackState {state=" + this.f46 + ", position=" + this.f47 + ", buffered position=" + this.f51 + ", speed=" + this.f55 + ", updated=" + this.f45 + ", actions=" + this.f48 + ", error code=" + this.f49 + ", error message=" + this.f44 + ", custom actions=" + this.f53 + ", active item id=" + this.f50 + "}";
    }

    @Override // android.os.Parcelable
    public void writeToParcel(android.os.Parcel parcel, int i) {
        parcel.writeInt(this.f46);
        parcel.writeLong(this.f47);
        parcel.writeFloat(this.f55);
        parcel.writeLong(this.f45);
        parcel.writeLong(this.f51);
        parcel.writeLong(this.f48);
        android.text.TextUtils.writeToParcel(this.f44, parcel, i);
        parcel.writeTypedList(this.f53);
        parcel.writeLong(this.f50);
        parcel.writeBundle(this.f52);
        parcel.writeInt(this.f49);
    }

    public static final class CustomAction implements android.os.Parcelable {
        public static final android.os.Parcelable.Creator<android.support.v4.media.session.PlaybackStateCompat.CustomAction> CREATOR = new android.support.v4.media.session.PlaybackStateCompat.CustomAction.C0010();

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.lang.String f56;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final java.lang.CharSequence f57;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public java.lang.Object f58;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final int f59;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final android.os.Bundle f60;

        /* JADX INFO: renamed from: android.support.v4.media.session.PlaybackStateCompat$CustomAction$Ⲩ, reason: contains not printable characters */
        public static class C0010 implements android.os.Parcelable.Creator<android.support.v4.media.session.PlaybackStateCompat.CustomAction> {
            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public android.support.v4.media.session.PlaybackStateCompat.CustomAction[] newArray(int i) {
                return new android.support.v4.media.session.PlaybackStateCompat.CustomAction[i];
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public android.support.v4.media.session.PlaybackStateCompat.CustomAction createFromParcel(android.os.Parcel parcel) {
                return new android.support.v4.media.session.PlaybackStateCompat.CustomAction(parcel);
            }
        }

        public CustomAction(java.lang.String str, java.lang.CharSequence charSequence, int i, android.os.Bundle bundle) {
            this.f56 = str;
            this.f57 = charSequence;
            this.f59 = i;
            this.f60 = bundle;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static android.support.v4.media.session.PlaybackStateCompat.CustomAction m43(java.lang.Object obj) {
            if (obj == null) {
                return null;
            }
            android.support.v4.media.session.PlaybackStateCompat.CustomAction customAction = new android.support.v4.media.session.PlaybackStateCompat.CustomAction(android.support.v4.media.session.C0022.C0023.m88(obj), android.support.v4.media.session.C0022.C0023.m89(obj), android.support.v4.media.session.C0022.C0023.m87(obj), android.support.v4.media.session.C0022.C0023.m86(obj));
            customAction.f58 = obj;
            return customAction;
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public java.lang.String toString() {
            return "Action:mName='" + ((java.lang.Object) this.f57) + ", mIcon=" + this.f59 + ", mExtras=" + this.f60;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(android.os.Parcel parcel, int i) {
            parcel.writeString(this.f56);
            android.text.TextUtils.writeToParcel(this.f57, parcel, i);
            parcel.writeInt(this.f59);
            parcel.writeBundle(this.f60);
        }

        public CustomAction(android.os.Parcel parcel) {
            this.f56 = parcel.readString();
            this.f57 = (java.lang.CharSequence) android.text.TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(parcel);
            this.f59 = parcel.readInt();
            this.f60 = parcel.readBundle(android.support.v4.media.session.MediaSessionCompat.class.getClassLoader());
        }
    }

    public PlaybackStateCompat(android.os.Parcel parcel) {
        this.f46 = parcel.readInt();
        this.f47 = parcel.readLong();
        this.f55 = parcel.readFloat();
        this.f45 = parcel.readLong();
        this.f51 = parcel.readLong();
        this.f48 = parcel.readLong();
        this.f44 = (java.lang.CharSequence) android.text.TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(parcel);
        this.f53 = parcel.createTypedArrayList(android.support.v4.media.session.PlaybackStateCompat.CustomAction.CREATOR);
        this.f50 = parcel.readLong();
        this.f52 = parcel.readBundle(android.support.v4.media.session.MediaSessionCompat.class.getClassLoader());
        this.f49 = parcel.readInt();
    }
}
