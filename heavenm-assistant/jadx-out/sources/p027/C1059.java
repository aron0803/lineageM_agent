package p027;

/* JADX INFO: renamed from: ኵ.ฝ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1059 extends p027.C1066 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final transient int[] f4740;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final transient byte[][] f4741;

    public C1059(p027.C1065 c1065, int i) {
        super(null);
        p027.C1064.m5131(c1065.f4754, 0L, i);
        p027.C1058 c1058 = c1065.f4753;
        int i2 = 0;
        int i3 = 0;
        int i4 = 0;
        while (i3 < i) {
            int i5 = c1058.f4734;
            int i6 = c1058.f4733;
            if (i5 == i6) {
                throw new java.lang.AssertionError("s.limit == s.pos");
            }
            i3 += i5 - i6;
            i4++;
            c1058 = c1058.f4735;
        }
        this.f4741 = new byte[i4][];
        this.f4740 = new int[i4 * 2];
        p027.C1058 c1059 = c1065.f4753;
        int i7 = 0;
        while (i2 < i) {
            byte[][] bArr = this.f4741;
            bArr[i7] = c1059.f4736;
            int i8 = c1059.f4734;
            int i9 = c1059.f4733;
            i2 += i8 - i9;
            if (i2 > i) {
                i2 = i;
            }
            int[] iArr = this.f4740;
            iArr[i7] = i2;
            iArr[bArr.length + i7] = i9;
            c1059.f4738 = true;
            i7++;
            c1059 = c1059.f4735;
        }
    }

    @Override // p027.C1066
    public boolean equals(java.lang.Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof p027.C1066) {
            p027.C1066 c1066 = (p027.C1066) obj;
            if (c1066.size() == size() && mo5090(0, c1066, 0, size())) {
                return true;
            }
        }
        return false;
    }

    @Override // p027.C1066
    public int hashCode() {
        int i = this.f4758;
        if (i != 0) {
            return i;
        }
        int length = this.f4741.length;
        int i2 = 0;
        int i3 = 1;
        int i4 = 0;
        while (i2 < length) {
            byte[] bArr = this.f4741[i2];
            int[] iArr = this.f4740;
            int i5 = iArr[length + i2];
            int i6 = iArr[i2];
            int i7 = (i6 - i4) + i5;
            while (i5 < i7) {
                i3 = (i3 * 31) + bArr[i5];
                i5++;
            }
            i2++;
            i4 = i6;
        }
        this.f4758 = i3;
        return i3;
    }

    @Override // p027.C1066
    public int size() {
        return this.f4740[this.f4741.length - 1];
    }

    @Override // p027.C1066
    public java.lang.String toString() {
        return m5098().toString();
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final int m5085(int i) {
        int iBinarySearch = java.util.Arrays.binarySearch(this.f4740, 0, this.f4741.length, i + 1);
        return iBinarySearch >= 0 ? iBinarySearch : ~iBinarySearch;
    }

    @Override // p027.C1066
    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public void mo5086(p027.C1065 c1065) {
        int length = this.f4741.length;
        int i = 0;
        int i2 = 0;
        while (i < length) {
            int[] iArr = this.f4740;
            int i3 = iArr[length + i];
            int i4 = iArr[i];
            p027.C1058 c1058 = new p027.C1058(this.f4741[i], i3, (i3 + i4) - i2, true, false);
            p027.C1058 c1059 = c1065.f4753;
            if (c1059 == null) {
                c1058.f4737 = c1058;
                c1058.f4735 = c1058;
                c1065.f4753 = c1058;
            } else {
                c1059.f4737.m5080(c1058);
            }
            i++;
            i2 = i4;
        }
        c1065.f4754 += (long) i2;
    }

    @Override // p027.C1066
    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public boolean mo5087(int i, byte[] bArr, int i2, int i3) {
        if (i < 0 || i > size() - i3 || i2 < 0 || i2 > bArr.length - i3) {
            return false;
        }
        int iM5085 = m5085(i);
        while (i3 > 0) {
            int i4 = iM5085 == 0 ? 0 : this.f4740[iM5085 - 1];
            int iMin = java.lang.Math.min(i3, ((this.f4740[iM5085] - i4) + i4) - i);
            int[] iArr = this.f4740;
            byte[][] bArr2 = this.f4741;
            if (!p027.C1064.m5134(bArr2[iM5085], (i - i4) + iArr[bArr2.length + iM5085], bArr, i2, iMin)) {
                return false;
            }
            i += iMin;
            i2 += iMin;
            i3 -= iMin;
            iM5085++;
        }
        return true;
    }

    @Override // p027.C1066
    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public p027.C1066 mo5088() {
        return m5098().mo5088();
    }

    @Override // p027.C1066
    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public java.lang.String mo5089() {
        return m5098().mo5089();
    }

    @Override // p027.C1066
    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean mo5090(int i, p027.C1066 c1066, int i2, int i3) {
        if (i < 0 || i > size() - i3) {
            return false;
        }
        int iM5085 = m5085(i);
        while (i3 > 0) {
            int i4 = iM5085 == 0 ? 0 : this.f4740[iM5085 - 1];
            int iMin = java.lang.Math.min(i3, ((this.f4740[iM5085] - i4) + i4) - i);
            int[] iArr = this.f4740;
            byte[][] bArr = this.f4741;
            if (!c1066.mo5087(i2, bArr[iM5085], (i - i4) + iArr[bArr.length + iM5085], iMin)) {
                return false;
            }
            i += iMin;
            i2 += iMin;
            i3 -= iMin;
            iM5085++;
        }
        return true;
    }

    @Override // p027.C1066
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.String mo5091() {
        return m5098().mo5091();
    }

    @Override // p027.C1066
    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public byte[] mo5092() {
        int[] iArr = this.f4740;
        byte[][] bArr = this.f4741;
        byte[] bArr2 = new byte[iArr[bArr.length - 1]];
        int length = bArr.length;
        int i = 0;
        int i2 = 0;
        while (i < length) {
            int[] iArr2 = this.f4740;
            int i3 = iArr2[length + i];
            int i4 = iArr2[i];
            java.lang.System.arraycopy(this.f4741[i], i3, bArr2, i2, i4 - i2);
            i++;
            i2 = i4;
        }
        return bArr2;
    }

    @Override // p027.C1066
    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public p027.C1066 mo5093(int i, int i2) {
        return m5098().mo5093(i, i2);
    }

    @Override // p027.C1066
    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public p027.C1066 mo5094() {
        return m5098().mo5094();
    }

    @Override // p027.C1066
    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public byte mo5095(int i) {
        p027.C1064.m5131(this.f4740[this.f4741.length - 1], i, 1L);
        int iM5085 = m5085(i);
        int i2 = iM5085 == 0 ? 0 : this.f4740[iM5085 - 1];
        int[] iArr = this.f4740;
        byte[][] bArr = this.f4741;
        return bArr[iM5085][(i - i2) + iArr[bArr.length + iM5085]];
    }

    @Override // p027.C1066
    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public p027.C1066 mo5096() {
        return m5098().mo5096();
    }

    @Override // p027.C1066
    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public java.lang.String mo5097() {
        return m5098().mo5097();
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public final p027.C1066 m5098() {
        return new p027.C1066(mo5092());
    }
}
