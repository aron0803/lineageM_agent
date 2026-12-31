package android.support.v4.media.session;

/* JADX INFO: loaded from: classes.dex */
public class MediaSessionCompat {

    public static final class ResultReceiverWrapper implements android.os.Parcelable {
        public static final android.os.Parcelable.Creator<android.support.v4.media.session.MediaSessionCompat.ResultReceiverWrapper> CREATOR = new android.support.v4.media.session.MediaSessionCompat.ResultReceiverWrapper.C0007();

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public android.os.ResultReceiver f35;

        /* JADX INFO: renamed from: android.support.v4.media.session.MediaSessionCompat$ResultReceiverWrapper$Ⲩ, reason: contains not printable characters */
        public static class C0007 implements android.os.Parcelable.Creator<android.support.v4.media.session.MediaSessionCompat.ResultReceiverWrapper> {
            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public android.support.v4.media.session.MediaSessionCompat.ResultReceiverWrapper[] newArray(int i) {
                return new android.support.v4.media.session.MediaSessionCompat.ResultReceiverWrapper[i];
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public android.support.v4.media.session.MediaSessionCompat.ResultReceiverWrapper createFromParcel(android.os.Parcel parcel) {
                return new android.support.v4.media.session.MediaSessionCompat.ResultReceiverWrapper(parcel);
            }
        }

        public ResultReceiverWrapper(android.os.Parcel parcel) {
            this.f35 = (android.os.ResultReceiver) android.os.ResultReceiver.CREATOR.createFromParcel(parcel);
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(android.os.Parcel parcel, int i) {
            this.f35.writeToParcel(parcel, i);
        }
    }

    public static final class Token implements android.os.Parcelable {
        public static final android.os.Parcelable.Creator<android.support.v4.media.session.MediaSessionCompat.Token> CREATOR = new android.support.v4.media.session.MediaSessionCompat.Token.C0008();

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.lang.Object f36;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public android.support.v4.media.session.InterfaceC0013 f37;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public android.os.Bundle f38;

        /* JADX INFO: renamed from: android.support.v4.media.session.MediaSessionCompat$Token$Ⲩ, reason: contains not printable characters */
        public static class C0008 implements android.os.Parcelable.Creator<android.support.v4.media.session.MediaSessionCompat.Token> {
            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public android.support.v4.media.session.MediaSessionCompat.Token[] newArray(int i) {
                return new android.support.v4.media.session.MediaSessionCompat.Token[i];
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public android.support.v4.media.session.MediaSessionCompat.Token createFromParcel(android.os.Parcel parcel) {
                return new android.support.v4.media.session.MediaSessionCompat.Token(parcel.readParcelable(null));
            }
        }

        public Token(java.lang.Object obj) {
            this(obj, null, null);
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public boolean equals(java.lang.Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof android.support.v4.media.session.MediaSessionCompat.Token)) {
                return false;
            }
            android.support.v4.media.session.MediaSessionCompat.Token token = (android.support.v4.media.session.MediaSessionCompat.Token) obj;
            java.lang.Object obj2 = this.f36;
            if (obj2 == null) {
                return token.f36 == null;
            }
            java.lang.Object obj3 = token.f36;
            if (obj3 == null) {
                return false;
            }
            return obj2.equals(obj3);
        }

        public int hashCode() {
            java.lang.Object obj = this.f36;
            if (obj == null) {
                return 0;
            }
            return obj.hashCode();
        }

        @Override // android.os.Parcelable
        public void writeToParcel(android.os.Parcel parcel, int i) {
            parcel.writeParcelable((android.os.Parcelable) this.f36, i);
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void m35(android.support.v4.media.session.InterfaceC0013 interfaceC0013) {
            this.f37 = interfaceC0013;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public android.support.v4.media.session.InterfaceC0013 m36() {
            return this.f37;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public void m37(android.os.Bundle bundle) {
            this.f38 = bundle;
        }

        public Token(java.lang.Object obj, android.support.v4.media.session.InterfaceC0013 interfaceC0013, android.os.Bundle bundle) {
            this.f36 = obj;
            this.f37 = interfaceC0013;
            this.f38 = bundle;
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m28(android.os.Bundle bundle) {
        if (bundle != null) {
            bundle.setClassLoader(android.support.v4.media.session.MediaSessionCompat.class.getClassLoader());
        }
    }

    public static final class QueueItem implements android.os.Parcelable {
        public static final android.os.Parcelable.Creator<android.support.v4.media.session.MediaSessionCompat.QueueItem> CREATOR = new android.support.v4.media.session.MediaSessionCompat.QueueItem.C0006();

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final android.support.v4.media.MediaDescriptionCompat f32;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final long f33;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public java.lang.Object f34;

        /* JADX INFO: renamed from: android.support.v4.media.session.MediaSessionCompat$QueueItem$Ⲩ, reason: contains not printable characters */
        public static class C0006 implements android.os.Parcelable.Creator<android.support.v4.media.session.MediaSessionCompat.QueueItem> {
            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public android.support.v4.media.session.MediaSessionCompat.QueueItem[] newArray(int i) {
                return new android.support.v4.media.session.MediaSessionCompat.QueueItem[i];
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public android.support.v4.media.session.MediaSessionCompat.QueueItem createFromParcel(android.os.Parcel parcel) {
                return new android.support.v4.media.session.MediaSessionCompat.QueueItem(parcel);
            }
        }

        public QueueItem(java.lang.Object obj, android.support.v4.media.MediaDescriptionCompat mediaDescriptionCompat, long j) {
            if (mediaDescriptionCompat == null) {
                throw new java.lang.IllegalArgumentException("Description cannot be null.");
            }
            if (j == -1) {
                throw new java.lang.IllegalArgumentException("Id cannot be QueueItem.UNKNOWN_ID");
            }
            this.f32 = mediaDescriptionCompat;
            this.f33 = j;
            this.f34 = obj;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static java.util.List<android.support.v4.media.session.MediaSessionCompat.QueueItem> m29(java.util.List<?> list) {
            if (list == null) {
                return null;
            }
            java.util.ArrayList arrayList = new java.util.ArrayList();
            java.util.Iterator<?> it = list.iterator();
            while (it.hasNext()) {
                arrayList.add(m30(it.next()));
            }
            return arrayList;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static android.support.v4.media.session.MediaSessionCompat.QueueItem m30(java.lang.Object obj) {
            if (obj != null) {
                return new android.support.v4.media.session.MediaSessionCompat.QueueItem(obj, android.support.v4.media.MediaDescriptionCompat.m3(android.support.v4.media.session.C0019.m76(obj)), android.support.v4.media.session.C0019.m75(obj));
            }
            return null;
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public java.lang.String toString() {
            return "MediaSession.QueueItem {Description=" + this.f32 + ", Id=" + this.f33 + " }";
        }

        @Override // android.os.Parcelable
        public void writeToParcel(android.os.Parcel parcel, int i) {
            this.f32.writeToParcel(parcel, i);
            parcel.writeLong(this.f33);
        }

        public QueueItem(android.os.Parcel parcel) {
            this.f32 = android.support.v4.media.MediaDescriptionCompat.CREATOR.createFromParcel(parcel);
            this.f33 = parcel.readLong();
        }
    }
}
