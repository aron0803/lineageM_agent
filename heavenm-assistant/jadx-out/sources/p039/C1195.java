package p039;

/* JADX INFO: renamed from: ᓶ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1195 extends p039.AbstractC1197 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final java.lang.String f5130;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int f5131;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final int f5132;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final int f5133;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int f5134;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final android.util.SparseIntArray f5135;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public int f5136;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final android.os.Parcel f5137;

    public C1195(android.os.Parcel parcel) {
        this(parcel, parcel.dataPosition(), parcel.dataSize(), "", new p137.C2613(), new p137.C2613(), new p137.C2613());
    }

    @Override // p039.AbstractC1197
    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public void mo5664(boolean z) {
        this.f5137.writeInt(z ? 1 : 0);
    }

    @Override // p039.AbstractC1197
    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public void mo5665(java.lang.CharSequence charSequence) {
        android.text.TextUtils.writeToParcel(charSequence, this.f5137, 0);
    }

    @Override // p039.AbstractC1197
    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public int mo5666() {
        return this.f5137.readInt();
    }

    @Override // p039.AbstractC1197
    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public byte[] mo5667() {
        int i = this.f5137.readInt();
        if (i < 0) {
            return null;
        }
        byte[] bArr = new byte[i];
        this.f5137.readByteArray(bArr);
        return bArr;
    }

    @Override // p039.AbstractC1197
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p039.AbstractC1197 mo5668() {
        android.os.Parcel parcel = this.f5137;
        int iDataPosition = parcel.dataPosition();
        int i = this.f5136;
        if (i == this.f5132) {
            i = this.f5133;
        }
        return new p039.C1195(parcel, iDataPosition, i, this.f5130 + "  ", this.f5140, this.f5138, this.f5139);
    }

    @Override // p039.AbstractC1197
    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public void mo5669(int i) {
        mo5670();
        this.f5131 = i;
        this.f5135.put(i, this.f5137.dataPosition());
        mo5676(0);
        mo5676(i);
    }

    @Override // p039.AbstractC1197
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void mo5670() {
        int i = this.f5131;
        if (i >= 0) {
            int i2 = this.f5135.get(i);
            int iDataPosition = this.f5137.dataPosition();
            this.f5137.setDataPosition(i2);
            this.f5137.writeInt(iDataPosition - i2);
            this.f5137.setDataPosition(iDataPosition);
        }
    }

    @Override // p039.AbstractC1197
    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public java.lang.String mo5671() {
        return this.f5137.readString();
    }

    @Override // p039.AbstractC1197
    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public void mo5672(android.os.Parcelable parcelable) {
        this.f5137.writeParcelable(parcelable, 0);
    }

    @Override // p039.AbstractC1197
    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public void mo5673(java.lang.String str) {
        this.f5137.writeString(str);
    }

    @Override // p039.AbstractC1197
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean mo5674() {
        return this.f5137.readInt() != 0;
    }

    @Override // p039.AbstractC1197
    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public java.lang.CharSequence mo5675() {
        return (java.lang.CharSequence) android.text.TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(this.f5137);
    }

    @Override // p039.AbstractC1197
    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public void mo5676(int i) {
        this.f5137.writeInt(i);
    }

    @Override // p039.AbstractC1197
    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public <T extends android.os.Parcelable> T mo5677() {
        return (T) this.f5137.readParcelable(getClass().getClassLoader());
    }

    @Override // p039.AbstractC1197
    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public boolean mo5678(int i) {
        while (this.f5136 < this.f5133) {
            int i2 = this.f5134;
            if (i2 == i) {
                return true;
            }
            if (java.lang.String.valueOf(i2).compareTo(java.lang.String.valueOf(i)) > 0) {
                return false;
            }
            this.f5137.setDataPosition(this.f5136);
            int i3 = this.f5137.readInt();
            this.f5134 = this.f5137.readInt();
            this.f5136 += i3;
        }
        return this.f5134 == i;
    }

    @Override // p039.AbstractC1197
    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public void mo5679(byte[] bArr) {
        if (bArr == null) {
            this.f5137.writeInt(-1);
        } else {
            this.f5137.writeInt(bArr.length);
            this.f5137.writeByteArray(bArr);
        }
    }

    public C1195(android.os.Parcel parcel, int i, int i2, java.lang.String str, p137.C2613<java.lang.String, java.lang.reflect.Method> c2613, p137.C2613<java.lang.String, java.lang.reflect.Method> c2614, p137.C2613<java.lang.String, java.lang.Class> c2615) {
        super(c2613, c2614, c2615);
        this.f5135 = new android.util.SparseIntArray();
        this.f5131 = -1;
        this.f5134 = -1;
        this.f5137 = parcel;
        this.f5132 = i;
        this.f5133 = i2;
        this.f5136 = i;
        this.f5130 = str;
    }
}
