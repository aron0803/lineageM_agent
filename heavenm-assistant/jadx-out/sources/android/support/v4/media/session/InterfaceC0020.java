package android.support.v4.media.session;

/* JADX INFO: renamed from: android.support.v4.media.session.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public interface InterfaceC0020 extends android.os.IInterface {

    /* JADX INFO: renamed from: android.support.v4.media.session.Ⲩ$Ⲩ, reason: contains not printable characters */
    public static abstract class AbstractBinderC0021 extends android.os.Binder implements android.support.v4.media.session.InterfaceC0020 {
        public AbstractBinderC0021() {
            attachInterface(this, "android.support.v4.media.session.IMediaControllerCallback");
        }

        @Override // android.os.IInterface
        public android.os.IBinder asBinder() {
            return this;
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, android.os.Parcel parcel, android.os.Parcel parcel2, int i2) {
            if (i == 1598968902) {
                parcel2.writeString("android.support.v4.media.session.IMediaControllerCallback");
                return true;
            }
            switch (i) {
                case 1:
                    parcel.enforceInterface("android.support.v4.media.session.IMediaControllerCallback");
                    mo65(parcel.readString(), parcel.readInt() != 0 ? (android.os.Bundle) android.os.Bundle.CREATOR.createFromParcel(parcel) : null);
                    return true;
                case 2:
                    parcel.enforceInterface("android.support.v4.media.session.IMediaControllerCallback");
                    mo23();
                    return true;
                case 3:
                    parcel.enforceInterface("android.support.v4.media.session.IMediaControllerCallback");
                    mo63(parcel.readInt() != 0 ? android.support.v4.media.session.PlaybackStateCompat.CREATOR.createFromParcel(parcel) : null);
                    return true;
                case 4:
                    parcel.enforceInterface("android.support.v4.media.session.IMediaControllerCallback");
                    mo26(parcel.readInt() != 0 ? android.support.v4.media.MediaMetadataCompat.CREATOR.createFromParcel(parcel) : null);
                    return true;
                case 5:
                    parcel.enforceInterface("android.support.v4.media.session.IMediaControllerCallback");
                    mo27(parcel.createTypedArrayList(android.support.v4.media.session.MediaSessionCompat.QueueItem.CREATOR));
                    return true;
                case 6:
                    parcel.enforceInterface("android.support.v4.media.session.IMediaControllerCallback");
                    mo25(parcel.readInt() != 0 ? (java.lang.CharSequence) android.text.TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(parcel) : null);
                    return true;
                case 7:
                    parcel.enforceInterface("android.support.v4.media.session.IMediaControllerCallback");
                    mo24(parcel.readInt() != 0 ? (android.os.Bundle) android.os.Bundle.CREATOR.createFromParcel(parcel) : null);
                    return true;
                case 8:
                    parcel.enforceInterface("android.support.v4.media.session.IMediaControllerCallback");
                    mo22(parcel.readInt() != 0 ? android.support.v4.media.session.ParcelableVolumeInfo.CREATOR.createFromParcel(parcel) : null);
                    return true;
                case 9:
                    parcel.enforceInterface("android.support.v4.media.session.IMediaControllerCallback");
                    mo60(parcel.readInt());
                    return true;
                case 10:
                    parcel.enforceInterface("android.support.v4.media.session.IMediaControllerCallback");
                    mo66(parcel.readInt() != 0);
                    return true;
                case 11:
                    parcel.enforceInterface("android.support.v4.media.session.IMediaControllerCallback");
                    mo62(parcel.readInt() != 0);
                    return true;
                case 12:
                    parcel.enforceInterface("android.support.v4.media.session.IMediaControllerCallback");
                    mo61(parcel.readInt());
                    return true;
                case 13:
                    parcel.enforceInterface("android.support.v4.media.session.IMediaControllerCallback");
                    mo64();
                    return true;
                default:
                    return super.onTransact(i, parcel, parcel2, i2);
            }
        }
    }

    /* JADX INFO: renamed from: Խ */
    void mo60(int i);

    /* JADX INFO: renamed from: ᔫ */
    void mo22(android.support.v4.media.session.ParcelableVolumeInfo parcelableVolumeInfo);

    /* JADX INFO: renamed from: ᜩ */
    void mo61(int i);

    /* JADX INFO: renamed from: ᡋ */
    void mo23();

    /* JADX INFO: renamed from: ⰼ */
    void mo24(android.os.Bundle bundle);

    /* JADX INFO: renamed from: Ⲩ */
    void mo25(java.lang.CharSequence charSequence);

    /* JADX INFO: renamed from: 㫗 */
    void mo26(android.support.v4.media.MediaMetadataCompat mediaMetadataCompat);

    /* JADX INFO: renamed from: 㭈 */
    void mo62(boolean z);

    /* JADX INFO: renamed from: 㷘 */
    void mo27(java.util.List<android.support.v4.media.session.MediaSessionCompat.QueueItem> list);

    /* JADX INFO: renamed from: 㿊 */
    void mo63(android.support.v4.media.session.PlaybackStateCompat playbackStateCompat);

    /* JADX INFO: renamed from: 䅮 */
    void mo64();

    /* JADX INFO: renamed from: 䆛 */
    void mo65(java.lang.String str, android.os.Bundle bundle);

    /* JADX INFO: renamed from: 䊌 */
    void mo66(boolean z);
}
