package androidx.fragment.app;

/* JADX INFO: renamed from: androidx.fragment.app.ܓ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
@android.annotation.SuppressLint({"BanParcelableUsage"})
public final class C0234 implements android.os.Parcelable {
    public static final android.os.Parcelable.Creator<androidx.fragment.app.C0234> CREATOR = new androidx.fragment.app.C0234.C0235();

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public java.util.ArrayList<android.os.Bundle> f1067;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public java.util.ArrayList<androidx.fragment.app.AbstractC0254.C0267> f1068;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.util.ArrayList<androidx.fragment.app.C0308> f1069;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.util.ArrayList<java.lang.String> f1070;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public java.lang.String f1071;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public java.util.ArrayList<java.lang.String> f1072;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public androidx.fragment.app.C0272[] f1073;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f1074;

    /* JADX INFO: renamed from: androidx.fragment.app.ܓ$Ⲩ, reason: contains not printable characters */
    public class C0235 implements android.os.Parcelable.Creator<androidx.fragment.app.C0234> {
        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public androidx.fragment.app.C0234[] newArray(int i) {
            return new androidx.fragment.app.C0234[i];
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public androidx.fragment.app.C0234 createFromParcel(android.os.Parcel parcel) {
            return new androidx.fragment.app.C0234(parcel);
        }
    }

    public C0234() {
        this.f1071 = null;
        this.f1072 = new java.util.ArrayList<>();
        this.f1067 = new java.util.ArrayList<>();
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(android.os.Parcel parcel, int i) {
        parcel.writeTypedList(this.f1069);
        parcel.writeStringList(this.f1070);
        parcel.writeTypedArray(this.f1073, i);
        parcel.writeInt(this.f1074);
        parcel.writeString(this.f1071);
        parcel.writeStringList(this.f1072);
        parcel.writeTypedList(this.f1067);
        parcel.writeTypedList(this.f1068);
    }

    public C0234(android.os.Parcel parcel) {
        this.f1071 = null;
        this.f1072 = new java.util.ArrayList<>();
        this.f1067 = new java.util.ArrayList<>();
        this.f1069 = parcel.createTypedArrayList(androidx.fragment.app.C0308.CREATOR);
        this.f1070 = parcel.createStringArrayList();
        this.f1073 = (androidx.fragment.app.C0272[]) parcel.createTypedArray(androidx.fragment.app.C0272.CREATOR);
        this.f1074 = parcel.readInt();
        this.f1071 = parcel.readString();
        this.f1072 = parcel.createStringArrayList();
        this.f1067 = parcel.createTypedArrayList(android.os.Bundle.CREATOR);
        this.f1068 = parcel.createTypedArrayList(androidx.fragment.app.AbstractC0254.C0267.CREATOR);
    }
}
