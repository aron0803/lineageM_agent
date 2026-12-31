package androidx.recyclerview.widget;

/* JADX INFO: renamed from: androidx.recyclerview.widget.䆛, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0500 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final androidx.recyclerview.widget.C0500.InterfaceC0501 f2000;

    /* JADX INFO: renamed from: androidx.recyclerview.widget.䆛$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC0501 {
        /* JADX INFO: renamed from: ᡋ */
        androidx.recyclerview.widget.C0473.C0474 mo2300(int i, int i2, int i3, java.lang.Object obj);

        /* JADX INFO: renamed from: Ⲩ */
        void mo2305(androidx.recyclerview.widget.C0473.C0474 c0474);
    }

    public C0500(androidx.recyclerview.widget.C0500.InterfaceC0501 interfaceC0501) {
        this.f2000 = interfaceC0501;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m2444(java.util.List<androidx.recyclerview.widget.C0473.C0474> list) {
        while (true) {
            int iM2447 = m2447(list);
            if (iM2447 == -1) {
                return;
            } else {
                m2448(list, iM2447, iM2447 + 1);
            }
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final void m2445(java.util.List<androidx.recyclerview.widget.C0473.C0474> list, int i, androidx.recyclerview.widget.C0473.C0474 c0474, int i2, androidx.recyclerview.widget.C0473.C0474 c0475) {
        int i3 = c0474.f1902;
        int i4 = c0475.f1899;
        int i5 = i3 < i4 ? -1 : 0;
        int i6 = c0474.f1899;
        if (i6 < i4) {
            i5++;
        }
        if (i4 <= i6) {
            c0474.f1899 = i6 + c0475.f1902;
        }
        int i7 = c0475.f1899;
        if (i7 <= i3) {
            c0474.f1902 = i3 + c0475.f1902;
        }
        c0475.f1899 = i7 + i5;
        list.set(i, c0475);
        list.set(i2, c0474);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0027  */
    /* JADX WARN: Code duplicated, block: B:12:0x002b  */
    /* JADX WARN: Code duplicated, block: B:14:0x0031  */
    /* JADX WARN: Code duplicated, block: B:17:0x0048  */
    /* JADX WARN: Code duplicated, block: B:18:0x004c  */
    /* JADX WARN: Code duplicated, block: B:20:0x0056  */
    /* JADX WARN: Code duplicated, block: B:22:0x005b  */
    /* JADX WARN: Code duplicated, block: B:24:? A[RETURN, SYNTHETIC] */
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m2446(java.util.List<androidx.recyclerview.widget.C0473.C0474> list, int i, androidx.recyclerview.widget.C0473.C0474 c0474, int i2, androidx.recyclerview.widget.C0473.C0474 c0475) {
        androidx.recyclerview.widget.C0473.C0474 c0474Mo2300;
        int i3;
        int i4;
        int i5;
        int i6 = c0474.f1902;
        int i7 = c0475.f1899;
        androidx.recyclerview.widget.C0473.C0474 c0474Mo2301 = null;
        if (i6 >= i7) {
            int i8 = c0475.f1902;
            if (i6 < i7 + i8) {
                c0475.f1902 = i8 - 1;
                c0474Mo2300 = this.f2000.mo2300(4, c0474.f1899, 1, c0475.f1900);
            }
            i3 = c0474.f1899;
            i4 = c0475.f1899;
            if (i3 <= i4) {
                c0475.f1899 = i4 + 1;
            } else {
                i5 = c0475.f1902;
                if (i3 < i4 + i5) {
                    int i9 = (i4 + i5) - i3;
                    c0474Mo2301 = this.f2000.mo2300(4, i3 + 1, i9, c0475.f1900);
                    c0475.f1902 -= i9;
                }
            }
            list.set(i2, c0474);
            if (c0475.f1902 > 0) {
                list.set(i, c0475);
            } else {
                list.remove(i);
                this.f2000.mo2305(c0475);
            }
            if (c0474Mo2300 != null) {
                list.add(i, c0474Mo2300);
            }
            if (c0474Mo2301 != null) {
                list.add(i, c0474Mo2301);
            }
        }
        c0475.f1899 = i7 - 1;
        c0474Mo2300 = null;
        i3 = c0474.f1899;
        i4 = c0475.f1899;
        if (i3 <= i4) {
            c0475.f1899 = i4 + 1;
        } else {
            i5 = c0475.f1902;
            if (i3 < i4 + i5) {
                int i10 = (i4 + i5) - i3;
                c0474Mo2301 = this.f2000.mo2300(4, i3 + 1, i10, c0475.f1900);
                c0475.f1902 -= i10;
            }
        }
        list.set(i2, c0474);
        if (c0475.f1902 > 0) {
            list.set(i, c0475);
        } else {
            list.remove(i);
            this.f2000.mo2305(c0475);
        }
        if (c0474Mo2300 != null) {
            list.add(i, c0474Mo2300);
        }
        if (c0474Mo2301 != null) {
            list.add(i, c0474Mo2301);
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final int m2447(java.util.List<androidx.recyclerview.widget.C0473.C0474> list) {
        boolean z = false;
        for (int size = list.size() - 1; size >= 0; size--) {
            if (list.get(size).f1901 != 8) {
                z = true;
            } else if (z) {
                return size;
            }
        }
        return -1;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final void m2448(java.util.List<androidx.recyclerview.widget.C0473.C0474> list, int i, int i2) {
        androidx.recyclerview.widget.C0473.C0474 c0474 = list.get(i);
        androidx.recyclerview.widget.C0473.C0474 c0475 = list.get(i2);
        int i3 = c0475.f1901;
        if (i3 == 1) {
            m2445(list, i, c0474, i2, c0475);
        } else if (i3 == 2) {
            m2449(list, i, c0474, i2, c0475);
        } else {
            if (i3 != 4) {
                return;
            }
            m2446(list, i, c0474, i2, c0475);
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m2449(java.util.List<androidx.recyclerview.widget.C0473.C0474> list, int i, androidx.recyclerview.widget.C0473.C0474 c0474, int i2, androidx.recyclerview.widget.C0473.C0474 c0475) {
        boolean z;
        int i3 = c0474.f1899;
        int i4 = c0474.f1902;
        boolean z2 = false;
        if (i3 < i4) {
            if (c0475.f1899 == i3 && c0475.f1902 == i4 - i3) {
                z = false;
                z2 = true;
            } else {
                z = false;
            }
        } else if (c0475.f1899 == i4 + 1 && c0475.f1902 == i3 - i4) {
            z = true;
            z2 = true;
        } else {
            z = true;
        }
        int i5 = c0475.f1899;
        if (i4 < i5) {
            c0475.f1899 = i5 - 1;
        } else {
            int i6 = c0475.f1902;
            if (i4 < i5 + i6) {
                c0475.f1902 = i6 - 1;
                c0474.f1901 = 2;
                c0474.f1902 = 1;
                if (c0475.f1902 == 0) {
                    list.remove(i2);
                    this.f2000.mo2305(c0475);
                    return;
                }
                return;
            }
        }
        int i7 = c0474.f1899;
        int i8 = c0475.f1899;
        androidx.recyclerview.widget.C0473.C0474 c0474Mo2300 = null;
        if (i7 <= i8) {
            c0475.f1899 = i8 + 1;
        } else {
            int i9 = c0475.f1902;
            if (i7 < i8 + i9) {
                c0474Mo2300 = this.f2000.mo2300(2, i7 + 1, (i8 + i9) - i7, null);
                c0475.f1902 = c0474.f1899 - c0475.f1899;
            }
        }
        if (z2) {
            list.set(i, c0475);
            list.remove(i2);
            this.f2000.mo2305(c0474);
            return;
        }
        if (z) {
            if (c0474Mo2300 != null) {
                int i10 = c0474.f1899;
                if (i10 > c0474Mo2300.f1899) {
                    c0474.f1899 = i10 - c0474Mo2300.f1902;
                }
                int i11 = c0474.f1902;
                if (i11 > c0474Mo2300.f1899) {
                    c0474.f1902 = i11 - c0474Mo2300.f1902;
                }
            }
            int i12 = c0474.f1899;
            if (i12 > c0475.f1899) {
                c0474.f1899 = i12 - c0475.f1902;
            }
            int i13 = c0474.f1902;
            if (i13 > c0475.f1899) {
                c0474.f1902 = i13 - c0475.f1902;
            }
        } else {
            if (c0474Mo2300 != null) {
                int i14 = c0474.f1899;
                if (i14 >= c0474Mo2300.f1899) {
                    c0474.f1899 = i14 - c0474Mo2300.f1902;
                }
                int i15 = c0474.f1902;
                if (i15 >= c0474Mo2300.f1899) {
                    c0474.f1902 = i15 - c0474Mo2300.f1902;
                }
            }
            int i16 = c0474.f1899;
            if (i16 >= c0475.f1899) {
                c0474.f1899 = i16 - c0475.f1902;
            }
            int i17 = c0474.f1902;
            if (i17 >= c0475.f1899) {
                c0474.f1902 = i17 - c0475.f1902;
            }
        }
        list.set(i, c0475);
        if (c0474.f1899 != c0474.f1902) {
            list.set(i2, c0474);
        } else {
            list.remove(i2);
        }
        if (c0474Mo2300 != null) {
            list.add(i, c0474Mo2300);
        }
    }
}
