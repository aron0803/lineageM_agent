package p027;

/* JADX INFO: renamed from: ኵ.䆛, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1084 extends java.util.AbstractList<p027.C1066> implements java.util.RandomAccess {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p027.C1066[] f4792;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final int[] f4793;

    public C1084(p027.C1066[] c1066Arr, int[] iArr) {
        this.f4792 = c1066Arr;
        this.f4793 = iArr;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static int m5203(p027.C1065 c1065) {
        return (int) (c1065.size() / 4);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m5204(long j, p027.C1065 c1065, int i, java.util.List<p027.C1066> list, int i2, int i3, java.util.List<java.lang.Integer> list2) {
        int i4;
        int i5;
        long j2;
        int i6;
        java.util.List<java.lang.Integer> list3;
        long j3;
        int i7;
        java.util.List<p027.C1066> list4 = list;
        java.util.List<java.lang.Integer> list5 = list2;
        if (i2 >= i3) {
            throw new java.lang.AssertionError();
        }
        for (int i8 = i2; i8 < i3; i8++) {
            if (list4.get(i8).size() < i) {
                throw new java.lang.AssertionError();
            }
        }
        p027.C1066 c1066 = list.get(i2);
        p027.C1066 c1067 = list4.get(i3 - 1);
        if (i == c1066.size()) {
            int iIntValue = list5.get(i2).intValue();
            int i9 = i2 + 1;
            p027.C1066 c1068 = list4.get(i9);
            i4 = i9;
            i5 = iIntValue;
            c1066 = c1068;
        } else {
            i4 = i2;
            i5 = -1;
        }
        long j4 = 2;
        if (c1066.mo5095(i) == c1067.mo5095(i)) {
            int iMin = java.lang.Math.min(c1066.size(), c1067.size());
            int i10 = 0;
            int i11 = i;
            while (true) {
                if (i11 >= iMin) {
                    j2 = j4;
                    break;
                }
                j2 = j4;
                if (c1066.mo5095(i11) != c1067.mo5095(i11)) {
                    break;
                }
                i10++;
                i11++;
                j4 = j2;
            }
            long jM5203 = j + ((long) m5203(c1065)) + j2 + ((long) i10) + 1;
            c1065.writeInt(-i10);
            c1065.writeInt(i5);
            int i12 = i;
            while (true) {
                i6 = i + i10;
                if (i12 >= i6) {
                    break;
                }
                c1065.writeInt(c1066.mo5095(i12) & 255);
                i12++;
            }
            if (i4 + 1 == i3) {
                if (i6 != list4.get(i4).size()) {
                    throw new java.lang.AssertionError();
                }
                c1065.writeInt(list5.get(i4).intValue());
                return;
            } else {
                p027.C1065 c1069 = new p027.C1065();
                c1065.writeInt((int) ((((long) m5203(c1069)) + jM5203) * (-1)));
                m5204(jM5203, c1069, i6, list4, i4, i3, list5);
                c1065.mo4335(c1069, c1069.size());
                return;
            }
        }
        int i13 = 1;
        for (int i14 = i4 + 1; i14 < i3; i14++) {
            if (list4.get(i14 - 1).mo5095(i) != list4.get(i14).mo5095(i)) {
                i13++;
            }
        }
        long jM5204 = j + ((long) m5203(c1065)) + 2 + ((long) (i13 * 2));
        c1065.writeInt(i13);
        c1065.writeInt(i5);
        for (int i15 = i4; i15 < i3; i15++) {
            byte bMo5095 = list4.get(i15).mo5095(i);
            if (i15 == i4 || bMo5095 != list4.get(i15 - 1).mo5095(i)) {
                c1065.writeInt(bMo5095 & 255);
            }
        }
        p027.C1065 c10610 = new p027.C1065();
        int i16 = i4;
        while (i16 < i3) {
            byte bMo5096 = list4.get(i16).mo5095(i);
            int i17 = i16 + 1;
            int i18 = i17;
            while (true) {
                if (i18 >= i3) {
                    i18 = i3;
                    break;
                } else if (bMo5096 != list4.get(i18).mo5095(i)) {
                    break;
                } else {
                    i18++;
                }
            }
            if (i17 == i18 && i + 1 == list4.get(i16).size()) {
                c1065.writeInt(list5.get(i16).intValue());
                list3 = list5;
                j3 = jM5204;
                i7 = i18;
            } else {
                c1065.writeInt((int) ((((long) m5203(c10610)) + jM5204) * (-1)));
                list3 = list5;
                j3 = jM5204;
                i7 = i18;
                m5204(j3, c10610, i + 1, list, i16, i7, list3);
                list4 = list;
            }
            jM5204 = j3;
            i16 = i7;
            list5 = list3;
        }
        c1065.mo4335(c10610, c10610.size());
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static p027.C1084 m5205(p027.C1066... c1066Arr) {
        if (c1066Arr.length == 0) {
            return new p027.C1084(new p027.C1066[0], new int[]{0, -1});
        }
        java.util.ArrayList arrayList = new java.util.ArrayList(java.util.Arrays.asList(c1066Arr));
        java.util.Collections.sort(arrayList);
        java.util.ArrayList arrayList2 = new java.util.ArrayList();
        for (int i = 0; i < arrayList.size(); i++) {
            arrayList2.add(-1);
        }
        for (int i2 = 0; i2 < arrayList.size(); i2++) {
            arrayList2.set(java.util.Collections.binarySearch(arrayList, c1066Arr[i2]), java.lang.Integer.valueOf(i2));
        }
        if (((p027.C1066) arrayList.get(0)).size() == 0) {
            throw new java.lang.IllegalArgumentException("the empty byte string is not a supported option");
        }
        int i3 = 0;
        while (i3 < arrayList.size()) {
            p027.C1066 c1066 = (p027.C1066) arrayList.get(i3);
            int i4 = i3 + 1;
            int i5 = i4;
            while (i5 < arrayList.size()) {
                p027.C1066 c1067 = (p027.C1066) arrayList.get(i5);
                if (!c1067.m5171(c1066)) {
                    break;
                }
                if (c1067.size() == c1066.size()) {
                    throw new java.lang.IllegalArgumentException("duplicate option: " + c1067);
                }
                if (((java.lang.Integer) arrayList2.get(i5)).intValue() > ((java.lang.Integer) arrayList2.get(i3)).intValue()) {
                    arrayList.remove(i5);
                    arrayList2.remove(i5);
                } else {
                    i5++;
                }
            }
            i3 = i4;
        }
        p027.C1065 c1065 = new p027.C1065();
        m5204(0L, c1065, 0, arrayList, 0, arrayList.size(), arrayList2);
        int iM5203 = m5203(c1065);
        int[] iArr = new int[iM5203];
        for (int i6 = 0; i6 < iM5203; i6++) {
            iArr[i6] = c1065.readInt();
        }
        if (c1065.mo5109()) {
            return new p027.C1084((p027.C1066[]) c1066Arr.clone(), iArr);
        }
        throw new java.lang.AssertionError();
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.f4792.length;
    }

    @Override // java.util.AbstractList, java.util.List
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p027.C1066 get(int i) {
        return this.f4792[i];
    }
}
