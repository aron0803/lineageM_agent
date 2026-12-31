package androidx.activity.result;

/* JADX INFO: renamed from: androidx.activity.result.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
@android.annotation.SuppressLint({"BanParcelableUsage"})
public final class C0042 implements android.os.Parcelable {
    public static final android.os.Parcelable.Creator<androidx.activity.result.C0042> CREATOR = new androidx.activity.result.C0042.C0043();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final int f106;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.content.Intent f107;

    /* JADX INFO: renamed from: androidx.activity.result.Ⲩ$Ⲩ, reason: contains not printable characters */
    public class C0043 implements android.os.Parcelable.Creator<androidx.activity.result.C0042> {
        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public androidx.activity.result.C0042[] newArray(int i) {
            return new androidx.activity.result.C0042[i];
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public androidx.activity.result.C0042 createFromParcel(android.os.Parcel parcel) {
            return new androidx.activity.result.C0042(parcel);
        }
    }

    public C0042(int i, android.content.Intent intent) {
        this.f106 = i;
        this.f107 = intent;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.lang.String m135(int i) {
        if (i != -1) {
            return i != 0 ? java.lang.String.valueOf(i) : "RESULT_CANCELED";
        }
        return "RESULT_OK";
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public java.lang.String toString() {
        return "ActivityResult{resultCode=" + m135(this.f106) + ", data=" + this.f107 + '}';
    }

    @Override // android.os.Parcelable
    public void writeToParcel(android.os.Parcel parcel, int i) {
        parcel.writeInt(this.f106);
        parcel.writeInt(this.f107 == null ? 0 : 1);
        android.content.Intent intent = this.f107;
        if (intent != null) {
            intent.writeToParcel(parcel, i);
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int m136() {
        return this.f106;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.content.Intent m137() {
        return this.f107;
    }

    public C0042(android.os.Parcel parcel) {
        this.f106 = parcel.readInt();
        this.f107 = parcel.readInt() == 0 ? null : (android.content.Intent) android.content.Intent.CREATOR.createFromParcel(parcel);
    }
}
