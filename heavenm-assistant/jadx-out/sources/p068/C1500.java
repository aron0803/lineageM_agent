package p068;

/* JADX INFO: renamed from: ỽ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1500 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static byte[] m6529(byte[] bArr, byte[] bArr2) {
        int length = bArr.length;
        int length2 = bArr2.length;
        int i = 0;
        int i2 = 0;
        while (i < length) {
            if (i2 >= length2) {
                i2 = 0;
            }
            bArr[i] = (byte) (bArr[i] ^ bArr2[i2]);
            i++;
            i2++;
        }
        return bArr;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.lang.String m6530(byte[] bArr, byte[] bArr2) {
        return new java.lang.String(m6529(bArr, bArr2), java.nio.charset.StandardCharsets.UTF_8);
    }
}
