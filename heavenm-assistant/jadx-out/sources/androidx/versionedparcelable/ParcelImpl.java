package androidx.versionedparcelable;

/* JADX INFO: loaded from: classes.dex */
@android.annotation.SuppressLint({"BanParcelableUsage"})
public class ParcelImpl implements android.os.Parcelable {
    public static final android.os.Parcelable.Creator<androidx.versionedparcelable.ParcelImpl> CREATOR = new androidx.versionedparcelable.ParcelImpl.C0514();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p039.InterfaceC1196 f2048;

    /* JADX INFO: renamed from: androidx.versionedparcelable.ParcelImpl$Ⲩ, reason: contains not printable characters */
    public static class C0514 implements android.os.Parcelable.Creator<androidx.versionedparcelable.ParcelImpl> {
        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public androidx.versionedparcelable.ParcelImpl[] newArray(int i) {
            return new androidx.versionedparcelable.ParcelImpl[i];
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public androidx.versionedparcelable.ParcelImpl createFromParcel(android.os.Parcel parcel) {
            return new androidx.versionedparcelable.ParcelImpl(parcel);
        }
    }

    public ParcelImpl(android.os.Parcel parcel) {
        this.f2048 = new p039.C1195(parcel).m5697();
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(android.os.Parcel parcel, int i) {
        new p039.C1195(parcel).m5686(this.f2048);
    }
}
