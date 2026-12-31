package p046;

/* JADX INFO: renamed from: ᛸ.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1299 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final p027.C1066 f6250 = p027.C1066.m5167("PRI * HTTP/2.0\r\n\r\nSM\r\n\r\n");

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final java.lang.String[] f6248 = {"DATA", "HEADERS", "PRIORITY", "RST_STREAM", "SETTINGS", "PUSH_PROMISE", "PING", "GOAWAY", "WINDOW_UPDATE", "CONTINUATION"};

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final java.lang.String[] f6249 = new java.lang.String[64];

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final java.lang.String[] f6251 = new java.lang.String[256];

    static {
        int i = 0;
        int i2 = 0;
        while (true) {
            java.lang.String[] strArr = f6251;
            if (i2 >= strArr.length) {
                break;
            }
            strArr[i2] = p011.C0866.m4483("%8s", java.lang.Integer.toBinaryString(i2)).replace(' ', '0');
            i2++;
        }
        java.lang.String[] strArr2 = f6249;
        strArr2[0] = "";
        strArr2[1] = "END_STREAM";
        int[] iArr = {1};
        strArr2[8] = "PADDED";
        int i3 = iArr[0];
        strArr2[i3 | 8] = strArr2[i3] + "|PADDED";
        strArr2[4] = "END_HEADERS";
        strArr2[32] = "PRIORITY";
        strArr2[36] = "END_HEADERS|PRIORITY";
        int[] iArr2 = {4, 32, 36};
        for (int i4 = 0; i4 < 3; i4++) {
            int i5 = iArr2[i4];
            int i6 = iArr[0];
            java.lang.String[] strArr3 = f6249;
            int i7 = i6 | i5;
            strArr3[i7] = strArr3[i6] + '|' + strArr3[i5];
            strArr3[i7 | 8] = strArr3[i6] + '|' + strArr3[i5] + "|PADDED";
        }
        while (true) {
            java.lang.String[] strArr4 = f6249;
            if (i >= strArr4.length) {
                return;
            }
            if (strArr4[i] == null) {
                strArr4[i] = f6251[i];
            }
            i++;
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.lang.String m5999(boolean z, int i, int i2, byte b, byte b2) {
        java.lang.String[] strArr = f6248;
        return p011.C0866.m4483("%s 0x%08x %5d %-13s %s", z ? "<<" : ">>", java.lang.Integer.valueOf(i), java.lang.Integer.valueOf(i2), b < strArr.length ? strArr[b] : p011.C0866.m4483("0x%02x", java.lang.Byte.valueOf(b)), m6001(b, b2));
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.lang.IllegalArgumentException m6000(java.lang.String str, java.lang.Object... objArr) {
        throw new java.lang.IllegalArgumentException(p011.C0866.m4483(str, objArr));
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.String m6001(byte b, byte b2) {
        if (b2 == 0) {
            return "";
        }
        if (b != 2 && b != 3) {
            if (b == 4 || b == 6) {
                return b2 == 1 ? "ACK" : f6251[b2];
            }
            if (b != 7 && b != 8) {
                java.lang.String[] strArr = f6249;
                java.lang.String str = b2 < strArr.length ? strArr[b2] : f6251[b2];
                if (b != 5 || (b2 & 4) == 0) {
                    return (b != 0 || (b2 & 32) == 0) ? str : str.replace("PRIORITY", "COMPRESSED");
                }
                return str.replace("HEADERS", "PUSH_PROMISE");
            }
        }
        return f6251[b2];
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.io.IOException m6002(java.lang.String str, java.lang.Object... objArr) throws java.io.IOException {
        throw new java.io.IOException(p011.C0866.m4483(str, objArr));
    }
}
