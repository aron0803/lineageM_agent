package p051;

/* JADX INFO: renamed from: ᡋ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public interface InterfaceC1315 extends android.os.IInterface {
    /* JADX INFO: renamed from: ᠰ */
    void mo6043(int i, android.os.Bundle bundle);

    /* JADX INFO: renamed from: ᡋ.Ⲩ$Ⲩ, reason: contains not printable characters */
    public static abstract class AbstractBinderC1316 extends android.os.Binder implements p051.InterfaceC1315 {

        /* JADX INFO: renamed from: ᡋ.Ⲩ$Ⲩ$Ⲩ, reason: contains not printable characters */
        public static class C1317 implements p051.InterfaceC1315 {

            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
            public android.os.IBinder f6271;

            public C1317(android.os.IBinder iBinder) {
                this.f6271 = iBinder;
            }

            @Override // android.os.IInterface
            public android.os.IBinder asBinder() {
                return this.f6271;
            }
        }

        public AbstractBinderC1316() {
            attachInterface(this, "android.support.v4.os.IResultReceiver");
        }

        /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
        public static p051.InterfaceC1315 m6046(android.os.IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            android.os.IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("android.support.v4.os.IResultReceiver");
            return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof p051.InterfaceC1315)) ? new p051.InterfaceC1315.AbstractBinderC1316.C1317(iBinder) : (p051.InterfaceC1315) iInterfaceQueryLocalInterface;
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, android.os.Parcel parcel, android.os.Parcel parcel2, int i2) {
            if (i == 1) {
                parcel.enforceInterface("android.support.v4.os.IResultReceiver");
                mo6043(parcel.readInt(), parcel.readInt() != 0 ? (android.os.Bundle) android.os.Bundle.CREATOR.createFromParcel(parcel) : null);
                return true;
            }
            if (i != 1598968902) {
                return super.onTransact(i, parcel, parcel2, i2);
            }
            parcel2.writeString("android.support.v4.os.IResultReceiver");
            return true;
        }

        @Override // android.os.IInterface
        public android.os.IBinder asBinder() {
            return this;
        }
    }
}
