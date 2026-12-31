package androidx.fragment.app;

/* JADX INFO: renamed from: androidx.fragment.app.わ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
@android.annotation.SuppressLint({"BanParcelableUsage"})
public final class C0308 implements android.os.Parcelable {
    public static final android.os.Parcelable.Creator<androidx.fragment.app.C0308> CREATOR = new androidx.fragment.app.C0308.C0309();

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final boolean f1333;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final boolean f1334;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public android.os.Bundle f1335;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.String f1336;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.lang.String f1337;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final int f1338;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final java.lang.String f1339;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final android.os.Bundle f1340;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final boolean f1341;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final boolean f1342;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final boolean f1343;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final int f1344;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final int f1345;

    /* JADX INFO: renamed from: androidx.fragment.app.わ$Ⲩ, reason: contains not printable characters */
    public class C0309 implements android.os.Parcelable.Creator<androidx.fragment.app.C0308> {
        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public androidx.fragment.app.C0308[] newArray(int i) {
            return new androidx.fragment.app.C0308[i];
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public androidx.fragment.app.C0308 createFromParcel(android.os.Parcel parcel) {
            return new androidx.fragment.app.C0308(parcel);
        }
    }

    public C0308(androidx.fragment.app.Fragment fragment) {
        this.f1336 = fragment.getClass().getName();
        this.f1337 = fragment.f1003;
        this.f1341 = fragment.f980;
        this.f1345 = fragment.f977;
        this.f1338 = fragment.f969;
        this.f1339 = fragment.f967;
        this.f1333 = fragment.f975;
        this.f1334 = fragment.f984;
        this.f1343 = fragment.f1009;
        this.f1340 = fragment.f968;
        this.f1342 = fragment.f1017;
        this.f1344 = fragment.f987.ordinal();
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public java.lang.String toString() {
        java.lang.StringBuilder sb = new java.lang.StringBuilder(128);
        sb.append("FragmentState{");
        sb.append(this.f1336);
        sb.append(" (");
        sb.append(this.f1337);
        sb.append(")}:");
        if (this.f1341) {
            sb.append(" fromLayout");
        }
        if (this.f1338 != 0) {
            sb.append(" id=0x");
            sb.append(java.lang.Integer.toHexString(this.f1338));
        }
        java.lang.String str = this.f1339;
        if (str != null && !str.isEmpty()) {
            sb.append(" tag=");
            sb.append(this.f1339);
        }
        if (this.f1333) {
            sb.append(" retainInstance");
        }
        if (this.f1334) {
            sb.append(" removing");
        }
        if (this.f1343) {
            sb.append(" detached");
        }
        if (this.f1342) {
            sb.append(" hidden");
        }
        return sb.toString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(android.os.Parcel parcel, int i) {
        parcel.writeString(this.f1336);
        parcel.writeString(this.f1337);
        parcel.writeInt(this.f1341 ? 1 : 0);
        parcel.writeInt(this.f1345);
        parcel.writeInt(this.f1338);
        parcel.writeString(this.f1339);
        parcel.writeInt(this.f1333 ? 1 : 0);
        parcel.writeInt(this.f1334 ? 1 : 0);
        parcel.writeInt(this.f1343 ? 1 : 0);
        parcel.writeBundle(this.f1340);
        parcel.writeInt(this.f1342 ? 1 : 0);
        parcel.writeBundle(this.f1335);
        parcel.writeInt(this.f1344);
    }

    public C0308(android.os.Parcel parcel) {
        this.f1336 = parcel.readString();
        this.f1337 = parcel.readString();
        this.f1341 = parcel.readInt() != 0;
        this.f1345 = parcel.readInt();
        this.f1338 = parcel.readInt();
        this.f1339 = parcel.readString();
        this.f1333 = parcel.readInt() != 0;
        this.f1334 = parcel.readInt() != 0;
        this.f1343 = parcel.readInt() != 0;
        this.f1340 = parcel.readBundle();
        this.f1342 = parcel.readInt() != 0;
        this.f1335 = parcel.readBundle();
        this.f1344 = parcel.readInt();
    }
}
