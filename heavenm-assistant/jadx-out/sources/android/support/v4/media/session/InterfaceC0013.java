package android.support.v4.media.session;

/* JADX INFO: renamed from: android.support.v4.media.session.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public interface InterfaceC0013 extends android.os.IInterface {

    /* JADX INFO: renamed from: android.support.v4.media.session.ᡋ$Ⲩ, reason: contains not printable characters */
    public static abstract class AbstractBinderC0014 extends android.os.Binder implements android.support.v4.media.session.InterfaceC0013 {

        /* JADX INFO: renamed from: android.support.v4.media.session.ᡋ$Ⲩ$Ⲩ, reason: contains not printable characters */
        public static class C0015 implements android.support.v4.media.session.InterfaceC0013 {

            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
            public android.os.IBinder f61;

            public C0015(android.os.IBinder iBinder) {
                this.f61 = iBinder;
            }

            @Override // android.os.IInterface
            public android.os.IBinder asBinder() {
                return this.f61;
            }

            @Override // android.support.v4.media.session.InterfaceC0013
            /* JADX INFO: renamed from: ⱍ */
            public void mo49(android.support.v4.media.session.InterfaceC0020 interfaceC0020) {
                android.os.Parcel parcelObtain = android.os.Parcel.obtain();
                android.os.Parcel parcelObtain2 = android.os.Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken("android.support.v4.media.session.IMediaSession");
                    parcelObtain.writeStrongBinder(interfaceC0020 != null ? interfaceC0020.asBinder() : null);
                    this.f61.transact(3, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }
        }

        /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
        public static android.support.v4.media.session.InterfaceC0013 m50(android.os.IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            android.os.IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("android.support.v4.media.session.IMediaSession");
            return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof android.support.v4.media.session.InterfaceC0013)) ? new android.support.v4.media.session.InterfaceC0013.AbstractBinderC0014.C0015(iBinder) : (android.support.v4.media.session.InterfaceC0013) iInterfaceQueryLocalInterface;
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    void mo49(android.support.v4.media.session.InterfaceC0020 interfaceC0020);
}
