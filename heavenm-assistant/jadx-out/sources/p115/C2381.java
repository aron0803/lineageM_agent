package p115;

/* JADX INFO: renamed from: 㱚.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2381 extends p025.AbstractC1050 {
    public static final android.os.Parcelable.Creator<p115.C2381> CREATOR = new p115.C2381.C2382();

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p137.C2615<java.lang.String, android.os.Bundle> f10960;

    /* JADX INFO: renamed from: 㱚.Ⲩ$Ⲩ, reason: contains not printable characters */
    public static class C2382 implements android.os.Parcelable.ClassLoaderCreator<p115.C2381> {
        @Override // android.os.Parcelable.ClassLoaderCreator
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public p115.C2381 createFromParcel(android.os.Parcel parcel, java.lang.ClassLoader classLoader) {
            return new p115.C2381(parcel, classLoader, null);
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public p115.C2381[] newArray(int i) {
            return new p115.C2381[i];
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public p115.C2381 createFromParcel(android.os.Parcel parcel) {
            return new p115.C2381(parcel, null, 0 == true ? 1 : 0);
        }
    }

    public /* synthetic */ C2381(android.os.Parcel parcel, java.lang.ClassLoader classLoader, p115.C2381.C2382 c2382) {
        this(parcel, classLoader);
    }

    public java.lang.String toString() {
        return "ExtendableSavedState{" + java.lang.Integer.toHexString(java.lang.System.identityHashCode(this)) + " states=" + this.f10960 + "}";
    }

    @Override // p025.AbstractC1050, android.os.Parcelable
    public void writeToParcel(android.os.Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        int size = this.f10960.size();
        parcel.writeInt(size);
        java.lang.String[] strArr = new java.lang.String[size];
        android.os.Bundle[] bundleArr = new android.os.Bundle[size];
        for (int i2 = 0; i2 < size; i2++) {
            strArr[i2] = this.f10960.m9390(i2);
            bundleArr[i2] = this.f10960.m9398(i2);
        }
        parcel.writeStringArray(strArr);
        parcel.writeTypedArray(bundleArr, 0);
    }

    public C2381(android.os.Parcelable parcelable) {
        super(parcelable);
        this.f10960 = new p137.C2615<>();
    }

    public C2381(android.os.Parcel parcel, java.lang.ClassLoader classLoader) {
        super(parcel, classLoader);
        int i = parcel.readInt();
        java.lang.String[] strArr = new java.lang.String[i];
        parcel.readStringArray(strArr);
        android.os.Bundle[] bundleArr = new android.os.Bundle[i];
        parcel.readTypedArray(bundleArr, android.os.Bundle.CREATOR);
        this.f10960 = new p137.C2615<>(i);
        for (int i2 = 0; i2 < i; i2++) {
            this.f10960.put(strArr[i2], bundleArr[i2]);
        }
    }
}
