package android.support.v4.media;

/* JADX INFO: loaded from: classes.dex */
public final class RatingCompat implements android.os.Parcelable {
    public static final android.os.Parcelable.Creator<android.support.v4.media.RatingCompat> CREATOR = new android.support.v4.media.RatingCompat.C0004();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final int f25;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final float f26;

    /* JADX INFO: renamed from: android.support.v4.media.RatingCompat$Ⲩ, reason: contains not printable characters */
    public static class C0004 implements android.os.Parcelable.Creator<android.support.v4.media.RatingCompat> {
        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public android.support.v4.media.RatingCompat[] newArray(int i) {
            return new android.support.v4.media.RatingCompat[i];
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public android.support.v4.media.RatingCompat createFromParcel(android.os.Parcel parcel) {
            return new android.support.v4.media.RatingCompat(parcel.readInt(), parcel.readFloat());
        }
    }

    public RatingCompat(int i, float f) {
        this.f25 = i;
        this.f26 = f;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return this.f25;
    }

    public java.lang.String toString() {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        sb.append("Rating:style=");
        sb.append(this.f25);
        sb.append(" rating=");
        float f = this.f26;
        sb.append(f < 0.0f ? "unrated" : java.lang.String.valueOf(f));
        return sb.toString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(android.os.Parcel parcel, int i) {
        parcel.writeInt(this.f25);
        parcel.writeFloat(this.f26);
    }
}
