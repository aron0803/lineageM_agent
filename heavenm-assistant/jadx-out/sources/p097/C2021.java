package p097;

/* JADX INFO: renamed from: 㘣.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2021 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.nio.ByteBuffer f9741;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f9742;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int f9743;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f9744;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public p097.AbstractC2023 f9745 = p097.AbstractC2023.m7334();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int m7320(int i) {
        if (i < this.f9744) {
            return this.f9741.getShort(this.f9742 + i);
        }
        return 0;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m7321(int i, java.nio.ByteBuffer byteBuffer) {
        this.f9741 = byteBuffer;
        if (byteBuffer == null) {
            this.f9743 = 0;
            this.f9742 = 0;
            this.f9744 = 0;
        } else {
            this.f9743 = i;
            int i2 = i - byteBuffer.getInt(i);
            this.f9742 = i2;
            this.f9744 = this.f9741.getShort(i2);
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int m7322(int i) {
        return i + this.f9741.getInt(i);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int m7323(int i) {
        int i2 = i + this.f9743;
        return i2 + this.f9741.getInt(i2) + 4;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int m7324(int i) {
        int i2 = i + this.f9743;
        return this.f9741.getInt(i2 + this.f9741.getInt(i2));
    }
}
