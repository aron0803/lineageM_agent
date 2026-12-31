package p082;

/* JADX INFO: renamed from: ⲻ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1734 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.util.List<p082.C1733> f8980 = new java.util.ArrayList();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p082.C1734 m7076(java.lang.String str) {
        byte b;
        p082.C1734 c1734 = new p082.C1734();
        java.lang.String[] strArrSplit = str.split("\\n");
        int length = strArrSplit.length;
        byte b2 = 0;
        int i = 0;
        while (i < length) {
            java.lang.String[] strArrSplit2 = strArrSplit[i].split("\\$");
            if (strArrSplit2.length == 4) {
                java.lang.String strTrim = strArrSplit2[b2].trim();
                int i2 = java.lang.Integer.parseInt(strArrSplit2[2].split("\\.")[2]);
                int i3 = java.lang.Integer.parseInt(strArrSplit2[3]);
                int length2 = (strTrim.length() * 4) / i3;
                int i4 = i3 * length2;
                byte[] bArr = new byte[i4];
                int i5 = b2;
                int i6 = i5;
                while (i5 < i4) {
                    byte b3 = b2;
                    int i7 = java.lang.Integer.parseInt(java.lang.String.valueOf(strTrim.charAt(i6)), 16);
                    for (int i8 = b3; i5 < i4 && i8 < 4; i8++) {
                        if ((i7 & 8) > 0) {
                            bArr[i5] = 1;
                        } else {
                            bArr[i5] = b3;
                        }
                        i7 <<= 1;
                        i5++;
                    }
                    i6++;
                    b2 = b3;
                }
                b = b2;
                p082.C1733 c1733 = new p082.C1733();
                c1733.m7069(strArrSplit2[1]);
                c1733.m7072(i3);
                c1733.m7071(length2);
                c1733.m7070(bArr);
                c1733.m7067(i2);
                c1734.m7077().add(c1733);
            } else {
                b = b2;
            }
            i++;
            b2 = b;
        }
        return c1734;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.util.List<p082.C1733> m7077() {
        return this.f8980;
    }
}
