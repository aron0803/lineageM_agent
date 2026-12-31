package p099;

/* JADX INFO: renamed from: 㚠.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2061 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final int f9803;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final byte[] f9804 = new byte[256];

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final byte[] f9802 = new byte[256];

    public C2061(byte[] bArr) {
        if (bArr.length < 1 || bArr.length > 256) {
            throw new java.lang.IllegalArgumentException(p067.C1497.m6528("5enjQy9PIYbBUlNPBiboQzWuQn/+TlLNGDUKFh1r9i766ek=\n", "joyaY0I6UvLhMDZvZEOcNFDLLF/PbjOjfBU4IytLlFc=\n"));
        }
        this.f9803 = bArr.length;
        for (int i = 0; i < 256; i++) {
            this.f9804[i] = (byte) i;
            this.f9802[i] = bArr[i % this.f9803];
        }
        int i2 = 0;
        for (int i3 = 0; i3 < 256; i3++) {
            byte[] bArr2 = this.f9804;
            byte b = bArr2[i3];
            i2 = (i2 + b + this.f9802[i3]) & 255;
            byte b2 = bArr2[i2];
            bArr2[i2] = b;
            bArr2[i3] = b2;
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public byte[] m7439(byte[] bArr) {
        byte[] bArr2 = new byte[bArr.length];
        int i = 0;
        int i2 = 0;
        for (int i3 = 0; i3 < bArr.length; i3++) {
            i = (i + 1) & 255;
            byte[] bArr3 = this.f9804;
            byte b = bArr3[i];
            i2 = (i2 + b) & 255;
            byte b2 = bArr3[i2];
            bArr3[i2] = b;
            bArr3[i] = b2;
            bArr2[i3] = (byte) (bArr3[(b2 + bArr3[i2]) & 255] ^ bArr[i3]);
        }
        return bArr2;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public byte[] m7440(byte[] bArr) {
        return m7439(bArr);
    }
}
