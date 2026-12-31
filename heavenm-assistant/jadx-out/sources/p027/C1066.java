package p027;

/* JADX INFO: renamed from: ኵ.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1066 implements java.io.Serializable, java.lang.Comparable<p027.C1066> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final byte[] f4757;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public transient int f4758;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public transient java.lang.String f4759;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final char[] f4756 = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f'};

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final p027.C1066 f4755 = m5165(new byte[0]);

    public C1066(byte[] bArr) {
        this.f4757 = bArr;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static int m5164(char c) {
        if (c >= '0' && c <= '9') {
            return c - '0';
        }
        if (c >= 'a' && c <= 'f') {
            return c - 'W';
        }
        if (c >= 'A' && c <= 'F') {
            return c - '7';
        }
        throw new java.lang.IllegalArgumentException("Unexpected hex digit: " + c);
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static p027.C1066 m5165(byte... bArr) {
        if (bArr != null) {
            return new p027.C1066((byte[]) bArr.clone());
        }
        throw new java.lang.IllegalArgumentException("data == null");
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static p027.C1066 m5166(java.lang.String str) {
        if (str == null) {
            throw new java.lang.IllegalArgumentException("hex == null");
        }
        if (str.length() % 2 != 0) {
            throw new java.lang.IllegalArgumentException("Unexpected hex string: " + str);
        }
        int length = str.length() / 2;
        byte[] bArr = new byte[length];
        for (int i = 0; i < length; i++) {
            int i2 = i * 2;
            bArr[i] = (byte) ((m5164(str.charAt(i2)) << 4) + m5164(str.charAt(i2 + 1)));
        }
        return m5165(bArr);
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static p027.C1066 m5167(java.lang.String str) {
        if (str == null) {
            throw new java.lang.IllegalArgumentException("s == null");
        }
        p027.C1066 c1066 = new p027.C1066(str.getBytes(p027.C1064.f4751));
        c1066.f4759 = str;
        return c1066;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static int m5168(java.lang.String str, int i) {
        int length = str.length();
        int iCharCount = 0;
        int i2 = 0;
        while (iCharCount < length) {
            if (i2 == i) {
                return iCharCount;
            }
            int iCodePointAt = str.codePointAt(iCharCount);
            if ((java.lang.Character.isISOControl(iCodePointAt) && iCodePointAt != 10 && iCodePointAt != 13) || iCodePointAt == 65533) {
                return -1;
            }
            i2++;
            iCharCount += java.lang.Character.charCount(iCodePointAt);
        }
        return str.length();
    }

    public boolean equals(java.lang.Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof p027.C1066) {
            p027.C1066 c1066 = (p027.C1066) obj;
            int size = c1066.size();
            byte[] bArr = this.f4757;
            if (size == bArr.length && c1066.mo5087(0, bArr, 0, bArr.length)) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        int i = this.f4758;
        if (i != 0) {
            return i;
        }
        int iHashCode = java.util.Arrays.hashCode(this.f4757);
        this.f4758 = iHashCode;
        return iHashCode;
    }

    public int size() {
        return this.f4757.length;
    }

    public java.lang.String toString() {
        if (this.f4757.length == 0) {
            return "[size=0]";
        }
        java.lang.String strMo5089 = mo5089();
        int iM5168 = m5168(strMo5089, 64);
        if (iM5168 == -1) {
            if (this.f4757.length <= 64) {
                return "[hex=" + mo5097() + "]";
            }
            return "[size=" + this.f4757.length + " hex=" + mo5093(0, 64).mo5097() + "…]";
        }
        java.lang.String strReplace = strMo5089.substring(0, iM5168).replace("\\", "\\\\").replace("\n", "\\n").replace("\r", "\\r");
        if (iM5168 >= strMo5089.length()) {
            return "[text=" + strReplace + "]";
        }
        return "[size=" + this.f4757.length + " text=" + strReplace + "…]";
    }

    /* JADX INFO: renamed from: խ */
    public void mo5086(p027.C1065 c1065) {
        byte[] bArr = this.f4757;
        c1065.write(bArr, 0, bArr.length);
    }

    /* JADX INFO: renamed from: ܓ */
    public boolean mo5087(int i, byte[] bArr, int i2, int i3) {
        if (i < 0) {
            return false;
        }
        byte[] bArr2 = this.f4757;
        return i <= bArr2.length - i3 && i2 >= 0 && i2 <= bArr.length - i3 && p027.C1064.m5134(bArr2, i, bArr, i2, i3);
    }

    /* JADX INFO: renamed from: ฝ */
    public p027.C1066 mo5088() {
        return m5169("SHA-256");
    }

    /* JADX INFO: renamed from: ᐂ */
    public java.lang.String mo5089() {
        java.lang.String str = this.f4759;
        if (str != null) {
            return str;
        }
        java.lang.String str2 = new java.lang.String(this.f4757, p027.C1064.f4751);
        this.f4759 = str2;
        return str2;
    }

    /* JADX INFO: renamed from: ᔫ */
    public boolean mo5090(int i, p027.C1066 c1066, int i2, int i3) {
        return c1066.mo5087(i2, this.f4757, i, i3);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final p027.C1066 m5169(java.lang.String str) {
        try {
            return m5165(java.security.MessageDigest.getInstance(str).digest(this.f4757));
        } catch (java.security.NoSuchAlgorithmException e) {
            throw new java.lang.AssertionError(e);
        }
    }

    /* JADX INFO: renamed from: ᡋ */
    public java.lang.String mo5091() {
        return p027.C1063.m5130(this.f4757);
    }

    /* JADX INFO: renamed from: Ṝ */
    public byte[] mo5092() {
        return (byte[]) this.f4757.clone();
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public int compareTo(p027.C1066 c1066) {
        int size = size();
        int size2 = c1066.size();
        int iMin = java.lang.Math.min(size, size2);
        for (int i = 0; i < iMin; i++) {
            int iMo5095 = mo5095(i) & 255;
            int iMo5096 = c1066.mo5095(i) & 255;
            if (iMo5095 != iMo5096) {
                return iMo5095 < iMo5096 ? -1 : 1;
            }
        }
        if (size == size2) {
            return 0;
        }
        return size < size2 ? -1 : 1;
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public final boolean m5171(p027.C1066 c1066) {
        return mo5090(0, c1066, 0, c1066.size());
    }

    /* JADX INFO: renamed from: 㧷 */
    public p027.C1066 mo5093(int i, int i2) {
        if (i < 0) {
            throw new java.lang.IllegalArgumentException("beginIndex < 0");
        }
        byte[] bArr = this.f4757;
        if (i2 > bArr.length) {
            throw new java.lang.IllegalArgumentException("endIndex > length(" + this.f4757.length + ")");
        }
        int i3 = i2 - i;
        if (i3 < 0) {
            throw new java.lang.IllegalArgumentException("endIndex < beginIndex");
        }
        if (i == 0 && i2 == bArr.length) {
            return this;
        }
        byte[] bArr2 = new byte[i3];
        java.lang.System.arraycopy(bArr, i, bArr2, 0, i3);
        return new p027.C1066(bArr2);
    }

    /* JADX INFO: renamed from: 㬸 */
    public p027.C1066 mo5094() {
        int i = 0;
        while (true) {
            byte[] bArr = this.f4757;
            if (i >= bArr.length) {
                return this;
            }
            byte b = bArr[i];
            if (b >= 65 && b <= 90) {
                byte[] bArr2 = (byte[]) bArr.clone();
                bArr2[i] = (byte) (b + 32);
                for (int i2 = i + 1; i2 < bArr2.length; i2++) {
                    byte b2 = bArr2[i2];
                    if (b2 >= 65 && b2 <= 90) {
                        bArr2[i2] = (byte) (b2 + 32);
                    }
                }
                return new p027.C1066(bArr2);
            }
            i++;
        }
    }

    /* JADX INFO: renamed from: 㭈 */
    public byte mo5095(int i) {
        return this.f4757[i];
    }

    /* JADX INFO: renamed from: 䅗 */
    public p027.C1066 mo5096() {
        return m5169("SHA-1");
    }

    /* JADX INFO: renamed from: 䆛 */
    public java.lang.String mo5097() {
        byte[] bArr = this.f4757;
        char[] cArr = new char[bArr.length * 2];
        int i = 0;
        for (byte b : bArr) {
            int i2 = i + 1;
            char[] cArr2 = f4756;
            cArr[i] = cArr2[(b >> 4) & 15];
            i += 2;
            cArr[i2] = cArr2[b & 15];
        }
        return new java.lang.String(cArr);
    }
}
