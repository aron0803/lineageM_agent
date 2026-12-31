package androidx.fragment.app;

/* JADX INFO: renamed from: androidx.fragment.app.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
@android.annotation.SuppressLint({"BanParcelableUsage"})
public final class C0272 implements android.os.Parcelable {
    public static final android.os.Parcelable.Creator<androidx.fragment.app.C0272> CREATOR = new androidx.fragment.app.C0272.C0273();

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final int f1186;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public final boolean f1187;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final int f1188;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public final java.util.ArrayList<java.lang.String> f1189;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final int[] f1190;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.util.ArrayList<java.lang.String> f1191;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final int f1192;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final java.lang.String f1193;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final int f1194;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final int[] f1195;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final java.lang.CharSequence f1196;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final java.lang.CharSequence f1197;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final java.util.ArrayList<java.lang.String> f1198;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final int[] f1199;

    /* JADX INFO: renamed from: androidx.fragment.app.ᡋ$Ⲩ, reason: contains not printable characters */
    public class C0273 implements android.os.Parcelable.Creator<androidx.fragment.app.C0272> {
        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public androidx.fragment.app.C0272[] newArray(int i) {
            return new androidx.fragment.app.C0272[i];
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public androidx.fragment.app.C0272 createFromParcel(android.os.Parcel parcel) {
            return new androidx.fragment.app.C0272(parcel);
        }
    }

    public C0272(androidx.fragment.app.C0307 c0307) {
        int size = c0307.f1207.size();
        this.f1190 = new int[size * 5];
        if (!c0307.f1204) {
            throw new java.lang.IllegalStateException("Not on back stack");
        }
        this.f1191 = new java.util.ArrayList<>(size);
        this.f1195 = new int[size];
        this.f1199 = new int[size];
        int i = 0;
        for (int i2 = 0; i2 < size; i2++) {
            androidx.fragment.app.AbstractC0274.C0275 c0275 = c0307.f1207.get(i2);
            int i3 = i + 1;
            this.f1190[i] = c0275.f1223;
            java.util.ArrayList<java.lang.String> arrayList = this.f1191;
            androidx.fragment.app.Fragment fragment = c0275.f1220;
            arrayList.add(fragment != null ? fragment.f1003 : null);
            int[] iArr = this.f1190;
            iArr[i3] = c0275.f1221;
            iArr[i + 2] = c0275.f1225;
            int i4 = i + 4;
            iArr[i + 3] = c0275.f1226;
            i += 5;
            iArr[i4] = c0275.f1222;
            this.f1195[i2] = c0275.f1224.ordinal();
            this.f1199[i2] = c0275.f1219.ordinal();
        }
        this.f1192 = c0307.f1200;
        this.f1193 = c0307.f1212;
        this.f1186 = c0307.f1330;
        this.f1188 = c0307.f1214;
        this.f1197 = c0307.f1217;
        this.f1194 = c0307.f1205;
        this.f1196 = c0307.f1203;
        this.f1198 = c0307.f1201;
        this.f1189 = c0307.f1215;
        this.f1187 = c0307.f1202;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(android.os.Parcel parcel, int i) {
        parcel.writeIntArray(this.f1190);
        parcel.writeStringList(this.f1191);
        parcel.writeIntArray(this.f1195);
        parcel.writeIntArray(this.f1199);
        parcel.writeInt(this.f1192);
        parcel.writeString(this.f1193);
        parcel.writeInt(this.f1186);
        parcel.writeInt(this.f1188);
        android.text.TextUtils.writeToParcel(this.f1197, parcel, 0);
        parcel.writeInt(this.f1194);
        android.text.TextUtils.writeToParcel(this.f1196, parcel, 0);
        parcel.writeStringList(this.f1198);
        parcel.writeStringList(this.f1189);
        parcel.writeInt(this.f1187 ? 1 : 0);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public androidx.fragment.app.C0307 m1314(androidx.fragment.app.AbstractC0254 abstractC0254) {
        androidx.fragment.app.C0307 c0307 = new androidx.fragment.app.C0307(abstractC0254);
        int i = 0;
        int i2 = 0;
        while (i < this.f1190.length) {
            androidx.fragment.app.AbstractC0274.C0275 c0275 = new androidx.fragment.app.AbstractC0274.C0275();
            int i3 = i + 1;
            c0275.f1223 = this.f1190[i];
            if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                c0307.toString();
                int i4 = this.f1190[i3];
            }
            java.lang.String str = this.f1191.get(i2);
            if (str != null) {
                c0275.f1220 = abstractC0254.m1201(str);
            } else {
                c0275.f1220 = null;
            }
            c0275.f1224 = androidx.lifecycle.AbstractC0360.EnumC0362.values()[this.f1195[i2]];
            c0275.f1219 = androidx.lifecycle.AbstractC0360.EnumC0362.values()[this.f1199[i2]];
            int[] iArr = this.f1190;
            int i5 = iArr[i3];
            c0275.f1221 = i5;
            int i6 = iArr[i + 2];
            c0275.f1225 = i6;
            int i7 = i + 4;
            int i8 = iArr[i + 3];
            c0275.f1226 = i8;
            i += 5;
            int i9 = iArr[i7];
            c0275.f1222 = i9;
            c0307.f1213 = i5;
            c0307.f1218 = i6;
            c0307.f1208 = i8;
            c0307.f1211 = i9;
            c0307.m1325(c0275);
            i2++;
        }
        c0307.f1200 = this.f1192;
        c0307.f1212 = this.f1193;
        c0307.f1330 = this.f1186;
        c0307.f1204 = true;
        c0307.f1214 = this.f1188;
        c0307.f1217 = this.f1197;
        c0307.f1205 = this.f1194;
        c0307.f1203 = this.f1196;
        c0307.f1201 = this.f1198;
        c0307.f1215 = this.f1189;
        c0307.f1202 = this.f1187;
        c0307.m1385(1);
        return c0307;
    }

    public C0272(android.os.Parcel parcel) {
        this.f1190 = parcel.createIntArray();
        this.f1191 = parcel.createStringArrayList();
        this.f1195 = parcel.createIntArray();
        this.f1199 = parcel.createIntArray();
        this.f1192 = parcel.readInt();
        this.f1193 = parcel.readString();
        this.f1186 = parcel.readInt();
        this.f1188 = parcel.readInt();
        android.os.Parcelable.Creator creator = android.text.TextUtils.CHAR_SEQUENCE_CREATOR;
        this.f1197 = (java.lang.CharSequence) creator.createFromParcel(parcel);
        this.f1194 = parcel.readInt();
        this.f1196 = (java.lang.CharSequence) creator.createFromParcel(parcel);
        this.f1198 = parcel.createStringArrayList();
        this.f1189 = parcel.createStringArrayList();
        this.f1187 = parcel.readInt() != 0;
    }
}
