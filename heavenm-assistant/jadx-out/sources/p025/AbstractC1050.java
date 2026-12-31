package p025;

/* JADX INFO: renamed from: ሧ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC1050 implements android.os.Parcelable {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.os.Parcelable f4725;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final p025.AbstractC1050 f4724 = new p025.AbstractC1050.C1052();
    public static final android.os.Parcelable.Creator<p025.AbstractC1050> CREATOR = new p025.AbstractC1050.C1051();

    /* JADX INFO: renamed from: ሧ.Ⲩ$ᡋ, reason: contains not printable characters */
    public static class C1051 implements android.os.Parcelable.ClassLoaderCreator<p025.AbstractC1050> {
        @Override // android.os.Parcelable.ClassLoaderCreator
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public p025.AbstractC1050 createFromParcel(android.os.Parcel parcel, java.lang.ClassLoader classLoader) {
            if (parcel.readParcelable(classLoader) == null) {
                return p025.AbstractC1050.f4724;
            }
            throw new java.lang.IllegalStateException("superState must be null");
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public p025.AbstractC1050[] newArray(int i) {
            return new p025.AbstractC1050[i];
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public p025.AbstractC1050 createFromParcel(android.os.Parcel parcel) {
            return createFromParcel(parcel, null);
        }
    }

    /* JADX INFO: renamed from: ሧ.Ⲩ$Ⲩ, reason: contains not printable characters */
    public static class C1052 extends p025.AbstractC1050 {
        public C1052() {
            super((p025.AbstractC1050.C1052) null);
        }
    }

    public /* synthetic */ AbstractC1050(p025.AbstractC1050.C1052 c1052) {
        this();
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(android.os.Parcel parcel, int i) {
        parcel.writeParcelable(this.f4725, i);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.os.Parcelable m5067() {
        return this.f4725;
    }

    public AbstractC1050() {
        this.f4725 = null;
    }

    public AbstractC1050(android.os.Parcelable parcelable) {
        if (parcelable != null) {
            this.f4725 = parcelable == f4724 ? null : parcelable;
            return;
        }
        throw new java.lang.IllegalArgumentException("superState must not be null");
    }

    public AbstractC1050(android.os.Parcel parcel, java.lang.ClassLoader classLoader) {
        android.os.Parcelable parcelable = parcel.readParcelable(classLoader);
        this.f4725 = parcelable == null ? f4724 : parcelable;
    }
}
