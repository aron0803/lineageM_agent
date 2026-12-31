package com.gamebot.sdk.core;

/* JADX INFO: loaded from: classes.dex */
public class ScreenService {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static android.graphics.Bitmap f2183;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static android.util.SparseArray<p082.C1734> f2184 = new android.util.SparseArray<>();

    /* JADX INFO: renamed from: com.gamebot.sdk.core.ScreenService$ᡋ, reason: contains not printable characters */
    public static class C0533 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public com.gamebot.sdk.core.ScreenService.C0534 f2185;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public android.graphics.Point f2186 = new android.graphics.Point();

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void m2575(int i) {
            this.f2186.x = i;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void m2576(com.gamebot.sdk.core.ScreenService.C0534 c0534) {
            this.f2185 = c0534;
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public int m2577() {
            return this.f2186.y;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public com.gamebot.sdk.core.ScreenService.C0534 m2578() {
            return this.f2185;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int m2579() {
            return this.f2186.x;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public void m2580(int i) {
            this.f2186.y = i;
        }
    }

    private static native android.graphics.Bitmap getScreenshot();

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static java.lang.String m2556(int i, int i2) {
        boolean z;
        java.lang.String str;
        if (f2183 == null) {
            m2571();
            z = true;
        } else {
            z = false;
        }
        int iM2565 = m2565(f2183, i, i2);
        int iM7575 = p102.C2099.m7575();
        if (iM7575 != 0) {
            str = iM7575 != 1 ? "000000" : java.lang.String.format("%02X%02X%02X", java.lang.Integer.valueOf(android.graphics.Color.blue(iM2565)), java.lang.Integer.valueOf(android.graphics.Color.green(iM2565)), java.lang.Integer.valueOf(android.graphics.Color.red(iM2565)));
        } else {
            str = java.lang.String.format("%06X", java.lang.Integer.valueOf(iM2565 & 16777215));
        }
        if (z) {
            m2566();
        }
        return str;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public static int m2557(int i, int i2, int i3, int i4, java.lang.String str, float f) {
        boolean z;
        if (f2183 == null) {
            m2571();
            z = true;
        } else {
            z = false;
        }
        com.gamebot.sdk.core.ScreenService.C0534[] c0534ArrM2583 = com.gamebot.sdk.core.ScreenService.C0534.m2583(str);
        int i5 = 0;
        while (i <= i3) {
            for (int i6 = i2; i6 <= i4; i6++) {
                for (com.gamebot.sdk.core.ScreenService.C0534 c0534 : c0534ArrM2583) {
                    if (m2573(i, i6, c0534, f)) {
                        i5++;
                        break;
                    }
                }
            }
            i++;
        }
        if (z) {
            m2566();
        }
        return i5;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public static android.graphics.Point[] m2558(int i, int i2, int i3, int i4, java.lang.String str, java.lang.String str2, int i5, float f) {
        boolean z;
        java.util.ArrayList arrayList = new java.util.ArrayList();
        if (f2183 == null) {
            m2571();
            z = true;
        } else {
            z = false;
        }
        com.gamebot.sdk.core.ScreenService.C0534 c0534M2582 = com.gamebot.sdk.core.ScreenService.C0534.m2582(str);
        java.lang.String[] strArrSplit = str2.split(",");
        int length = strArrSplit.length;
        com.gamebot.sdk.core.ScreenService.C0533[] c0533Arr = new com.gamebot.sdk.core.ScreenService.C0533[length];
        for (int i6 = 0; i6 < strArrSplit.length; i6++) {
            java.lang.String[] strArrSplit2 = strArrSplit[i6].split("\\|");
            if (strArrSplit2.length == 3) {
                com.gamebot.sdk.core.ScreenService.C0533 c0533 = new com.gamebot.sdk.core.ScreenService.C0533();
                c0533Arr[i6] = c0533;
                c0533.m2575(java.lang.Integer.parseInt(strArrSplit2[0]));
                c0533Arr[i6].m2580(java.lang.Integer.parseInt(strArrSplit2[1]));
                c0533Arr[i6].m2576(com.gamebot.sdk.core.ScreenService.C0534.m2582(strArrSplit2[2]));
            }
        }
        if (i5 == 0) {
            for (int i7 = i; i7 <= i3; i7++) {
                for (int i8 = i2; i8 <= i4; i8++) {
                    if (m2573(i7, i8, c0534M2582, f)) {
                        int i9 = 0;
                        while (true) {
                            if (i9 >= length) {
                                arrayList.add(new android.graphics.Point(i7, i8));
                                break;
                            }
                            com.gamebot.sdk.core.ScreenService.C0533 c0534 = c0533Arr[i9];
                            if (c0534.m2579() + i7 < 0 || c0534.m2577() + i8 < 0 || !m2573(c0534.m2579() + i7, c0534.m2577() + i8, c0534.m2578(), f)) {
                                break;
                            }
                            i9++;
                        }
                    }
                }
            }
        } else if (i5 == 1) {
            for (int i10 = i3; i10 >= i; i10--) {
                for (int i11 = i4; i11 >= i2; i11--) {
                    if (m2573(i10, i11, c0534M2582, f)) {
                        int i12 = 0;
                        while (true) {
                            if (i12 >= length) {
                                arrayList.add(new android.graphics.Point(i10, i11));
                                break;
                            }
                            com.gamebot.sdk.core.ScreenService.C0533 c0535 = c0533Arr[i12];
                            if (c0535.m2579() + i10 < 0 || c0535.m2577() + i11 < 0 || !m2573(c0535.m2579() + i10, c0535.m2577() + i11, c0535.m2578(), f)) {
                                break;
                            }
                            i12++;
                        }
                    }
                }
            }
        }
        if (z) {
            m2566();
        }
        android.graphics.Point[] pointArr = new android.graphics.Point[arrayList.size()];
        arrayList.toArray(pointArr);
        return pointArr;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public static boolean m2559(java.lang.String str, float f) {
        boolean z;
        boolean z2 = true;
        if (f2183 == null) {
            m2571();
            z = true;
        } else {
            z = false;
        }
        for (java.lang.String str2 : str.split(",")) {
            java.lang.String[] strArrSplit = str2.split("\\|");
            if (strArrSplit.length == 3 && !m2573(java.lang.Integer.parseInt(strArrSplit[0]), java.lang.Integer.parseInt(strArrSplit[1]), com.gamebot.sdk.core.ScreenService.C0534.m2582(strArrSplit[2]), f)) {
                z2 = false;
                break;
            }
        }
        if (z) {
            m2566();
        }
        return z2;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static java.lang.String m2560(int i, int i2, int i3, int i4, java.lang.String str, float f, int i5) {
        boolean z;
        boolean z2;
        com.gamebot.sdk.core.ScreenService.C0534[] c0534Arr;
        java.lang.String str2;
        int i6;
        int i7;
        boolean z3;
        java.lang.String strM7073 = "";
        if (f2184.get(i5) == null) {
            return "";
        }
        java.util.List<p082.C1733> listM7077 = f2184.get(i5).m7077();
        com.gamebot.sdk.core.ScreenService.C0534[] c0534ArrM2583 = com.gamebot.sdk.core.ScreenService.C0534.m2583(str);
        if (f2183 == null) {
            m2571();
            z = true;
        } else {
            z = false;
        }
        int iM7574 = p102.C2099.m7574() + 1;
        java.util.Iterator<p082.C1733> it = listM7077.iterator();
        loop0: while (true) {
            if (!it.hasNext()) {
                z2 = z;
                break;
            }
            p082.C1733 next = it.next();
            byte[] bArrM7074 = next.m7074();
            int iM7075 = next.m7075();
            int iM7068 = next.m7068();
            int i8 = (iM7068 / iM7574) * (iM7075 / iM7574);
            int i9 = (int) (i8 * f);
            int i10 = i8 - i9;
            int i11 = i3 - iM7068;
            int i12 = i4 - iM7075;
            for (int i13 = i; i13 <= i11; i13++) {
                int i14 = i2;
                while (i14 <= i12) {
                    java.util.Iterator<p082.C1733> it2 = it;
                    int i15 = 0;
                    int i16 = 0;
                    int i17 = 0;
                    while (true) {
                        if (i15 >= iM7068) {
                            c0534Arr = c0534ArrM2583;
                            str2 = strM7073;
                            z2 = z;
                            i6 = i14;
                            break;
                        }
                        int i18 = i15;
                        int i19 = i16;
                        str2 = strM7073;
                        int i20 = i17;
                        z2 = z;
                        int i21 = 0;
                        while (i21 < iM7075) {
                            int i22 = i21;
                            int length = c0534ArrM2583.length;
                            com.gamebot.sdk.core.ScreenService.C0534[] c0534Arr2 = c0534ArrM2583;
                            int i23 = 0;
                            while (true) {
                                if (i23 >= length) {
                                    i7 = i14;
                                    z3 = false;
                                    break;
                                }
                                int i24 = i23;
                                int i25 = length;
                                i7 = i14;
                                if (m2573(i13 + i18, i7 + i22, c0534Arr2[i24], f)) {
                                    z3 = true;
                                    break;
                                }
                                i23 = i24 + 1;
                                length = i25;
                                i14 = i7;
                            }
                            if (bArrM7074[(i18 * iM7075) + i22] != 1 ? !z3 : z3) {
                                i20++;
                            } else {
                                i19++;
                            }
                            i21 = i22 + iM7574;
                            c0534ArrM2583 = c0534Arr2;
                            i14 = i7;
                        }
                        c0534Arr = c0534ArrM2583;
                        i6 = i14;
                        if (i19 >= i10) {
                            break;
                        }
                        if (i20 >= i9) {
                            strM7073 = next.m7073();
                            break loop0;
                        }
                        z = z2;
                        i14 = i6;
                        i17 = i20;
                        strM7073 = str2;
                        i16 = i19;
                        i15 = i18 + iM7574;
                        c0534ArrM2583 = c0534Arr;
                    }
                    i14 = i6 + 1;
                    it = it2;
                    strM7073 = str2;
                    z = z2;
                    c0534ArrM2583 = c0534Arr;
                }
            }
        }
        if (z2) {
            m2566();
        }
        return strM7073;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static boolean m2561(int i, int i2, java.lang.String str, float f) {
        boolean z;
        boolean z2 = true;
        if (f2183 == null) {
            m2571();
            z = true;
        } else {
            z = false;
        }
        int iM2565 = m2565(f2183, i, i2);
        com.gamebot.sdk.core.ScreenService.C0534[] c0534ArrM2583 = com.gamebot.sdk.core.ScreenService.C0534.m2583(str);
        int length = c0534ArrM2583.length;
        int i3 = 0;
        while (true) {
            if (i3 >= length) {
                z2 = false;
                break;
            }
            com.gamebot.sdk.core.ScreenService.C0534 c0534 = c0534ArrM2583[i3];
            if (m2568(c0534.m2584(), c0534.m2585(), iM2565, f)) {
                break;
            }
            i3++;
        }
        if (z) {
            m2566();
        }
        return z2;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static android.graphics.Bitmap m2562() {
        android.graphics.Bitmap screenshot = getScreenshot();
        android.graphics.Bitmap bitmapCopy = screenshot.copy(android.graphics.Bitmap.Config.ARGB_8888, false);
        screenshot.recycle();
        return bitmapCopy;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static android.graphics.Bitmap m2563(int i, int i2, int i3, int i4) {
        android.graphics.Bitmap screenshot = getScreenshot();
        android.graphics.Bitmap bitmapCreateBitmap = android.graphics.Bitmap.createBitmap(screenshot, i, i2, i3 - i, i4 - i2);
        screenshot.recycle();
        return bitmapCreateBitmap;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static android.graphics.Point m2564(int i, int i2, int i3, int i4, java.lang.String str, java.lang.String str2, int i5, float f) {
        boolean z;
        android.graphics.Point point;
        if (f2183 == null) {
            m2571();
            z = true;
        } else {
            z = false;
        }
        com.gamebot.sdk.core.ScreenService.C0534 c0534M2582 = com.gamebot.sdk.core.ScreenService.C0534.m2582(str);
        java.lang.String[] strArrSplit = str2.split(",");
        int length = strArrSplit.length;
        com.gamebot.sdk.core.ScreenService.C0533[] c0533Arr = new com.gamebot.sdk.core.ScreenService.C0533[length];
        for (int i6 = 0; i6 < strArrSplit.length; i6++) {
            java.lang.String[] strArrSplit2 = strArrSplit[i6].split("\\|");
            if (strArrSplit2.length == 3) {
                com.gamebot.sdk.core.ScreenService.C0533 c0533 = new com.gamebot.sdk.core.ScreenService.C0533();
                c0533Arr[i6] = c0533;
                c0533.m2575(java.lang.Integer.parseInt(strArrSplit2[0]));
                c0533Arr[i6].m2580(java.lang.Integer.parseInt(strArrSplit2[1]));
                c0533Arr[i6].m2576(com.gamebot.sdk.core.ScreenService.C0534.m2582(strArrSplit2[2]));
            }
        }
        if (i5 != 0) {
            if (i5 != 1) {
                point = null;
                break;
            }
            int i7 = i3;
            loop1: while (true) {
                if (i7 < i) {
                    point = null;
                    break;
                }
                for (int i8 = i4; i8 >= i2; i8--) {
                    if (m2573(i7, i8, c0534M2582, f)) {
                        int i9 = 0;
                        while (true) {
                            if (i9 >= length) {
                                point = new android.graphics.Point(i7, i8);
                                break loop1;
                            }
                            com.gamebot.sdk.core.ScreenService.C0533 c0534 = c0533Arr[i9];
                            if (c0534.m2579() + i7 < 0 || c0534.m2577() + i8 < 0 || !m2573(c0534.m2579() + i7, c0534.m2577() + i8, c0534.m2578(), f)) {
                                break;
                            }
                            i9++;
                        }
                    }
                }
                i7--;
            }
        } else {
            int i10 = i2;
            loop4: while (true) {
                if (i10 > i4) {
                    point = null;
                    break;
                }
                for (int i11 = i; i11 <= i3; i11++) {
                    if (m2573(i11, i10, c0534M2582, f)) {
                        int i12 = 0;
                        while (true) {
                            if (i12 >= length) {
                                point = new android.graphics.Point(i11, i10);
                                break loop4;
                            }
                            com.gamebot.sdk.core.ScreenService.C0533 c0535 = c0533Arr[i12];
                            if (c0535.m2579() + i11 < 0 || c0535.m2577() + i10 < 0 || !m2573(c0535.m2579() + i11, c0535.m2577() + i10, c0535.m2578(), f)) {
                                break;
                            }
                            i12++;
                        }
                    }
                }
                i10++;
            }
        }
        if (z) {
            m2566();
        }
        return point;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static int m2565(android.graphics.Bitmap bitmap, int i, int i2) {
        if (bitmap == null || i < 0 || i2 < 0 || i >= bitmap.getWidth() || i2 >= bitmap.getHeight()) {
            return 0;
        }
        return bitmap.getPixel(i, i2);
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public static void m2566() {
        android.graphics.Bitmap bitmap = f2183;
        if (bitmap != null) {
            bitmap.recycle();
        }
        f2183 = null;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static android.graphics.Point m2567(int i, int i2, int i3, int i4, android.graphics.Bitmap[] bitmapArr, java.lang.String str, float f) {
        boolean z;
        android.graphics.Point point;
        boolean z2;
        android.graphics.Bitmap[] bitmapArr2 = bitmapArr;
        if (f2183 == null) {
            m2571();
            z = true;
        } else {
            z = false;
        }
        com.gamebot.sdk.core.ScreenService.C0534[][] c0534Arr = new com.gamebot.sdk.core.ScreenService.C0534[bitmapArr2.length][];
        for (int i5 = 0; i5 < bitmapArr2.length; i5++) {
            int width = bitmapArr2[i5].getWidth();
            int height = bitmapArr2[i5].getHeight();
            c0534Arr[i5] = new com.gamebot.sdk.core.ScreenService.C0534[width * height];
            for (int i6 = 0; i6 < width; i6++) {
                for (int i7 = 0; i7 < height; i7++) {
                    c0534Arr[i5][(i7 * width) + i6] = com.gamebot.sdk.core.ScreenService.C0534.m2581(m2565(bitmapArr2[i5], i6, i7), str);
                }
            }
        }
        int i8 = i;
        loop3: while (true) {
            if (i8 > i3) {
                point = null;
                break;
            }
            int i9 = i2;
            while (i9 <= i4) {
                int i10 = 0;
                while (i10 < bitmapArr2.length) {
                    int width2 = bitmapArr2[i10].getWidth();
                    int height2 = bitmapArr2[i10].getHeight();
                    int i11 = 0;
                    while (true) {
                        if (i11 >= width2) {
                            z2 = true;
                            break;
                        }
                        for (int i12 = 0; i12 < height2; i12 += 2) {
                            if (!m2573(i8 + i11, i9 + i12, c0534Arr[i10][i11 + (i12 * width2)], f)) {
                                z2 = false;
                                break;
                            }
                        }
                        i11 += 2;
                    }
                    for (int i13 = 1; i13 < width2; i13 += 2) {
                        for (int i14 = 1; i14 < height2; i14 += 2) {
                            if (!m2573(i8 + i13, i9 + i14, c0534Arr[i10][i13 + (i14 * width2)], f)) {
                                z2 = false;
                                break;
                            }
                        }
                    }
                    if (z2) {
                        point = new android.graphics.Point(i8, i9);
                        break loop3;
                    }
                    i10++;
                    bitmapArr2 = bitmapArr;
                }
                i9++;
                bitmapArr2 = bitmapArr;
            }
            i8++;
            bitmapArr2 = bitmapArr;
        }
        if (z) {
            m2566();
        }
        return point;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static boolean m2568(int i, int i2, int i3, float f) {
        int i4 = (int) ((1.0f - f) * 255.0f);
        if (java.lang.Math.abs(android.graphics.Color.red(i) - android.graphics.Color.red(i3)) > i4 || java.lang.Math.abs(android.graphics.Color.blue(i) - android.graphics.Color.blue(i3)) > i4 || java.lang.Math.abs(android.graphics.Color.green(i) - android.graphics.Color.green(i3)) > i4) {
            return java.lang.Math.abs(android.graphics.Color.red(i) - android.graphics.Color.red(i3)) <= android.graphics.Color.red(i2) && java.lang.Math.abs(android.graphics.Color.blue(i) - android.graphics.Color.blue(i3)) <= android.graphics.Color.blue(i2) && java.lang.Math.abs(android.graphics.Color.green(i) - android.graphics.Color.green(i3)) <= android.graphics.Color.green(i2);
        }
        return true;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static android.graphics.Point m2569(int i, int i2, int i3, int i4, android.graphics.Bitmap bitmap, java.lang.String str, float f) {
        boolean z;
        android.graphics.Point point;
        boolean z2;
        if (f2183 == null) {
            m2571();
            z = true;
        } else {
            z = false;
        }
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        com.gamebot.sdk.core.ScreenService.C0534[] c0534Arr = new com.gamebot.sdk.core.ScreenService.C0534[width * height];
        for (int i5 = 0; i5 < width; i5++) {
            for (int i6 = 0; i6 < height; i6++) {
                c0534Arr[(i6 * width) + i5] = com.gamebot.sdk.core.ScreenService.C0534.m2581(m2565(bitmap, i5, i6), str);
            }
        }
        int i7 = i;
        loop2: while (true) {
            if (i7 > i3) {
                point = null;
                break;
            }
            for (int i8 = i2; i8 <= i4; i8++) {
                int i9 = 0;
                while (true) {
                    if (i9 >= width) {
                        z2 = true;
                        break;
                    }
                    for (int i10 = 0; i10 < height; i10 += 2) {
                        if (!m2573(i7 + i9, i8 + i10, c0534Arr[(i10 * width) + i9], f)) {
                            z2 = false;
                            break;
                        }
                    }
                    i9 += 2;
                }
                for (int i11 = 1; i11 < width; i11 += 2) {
                    for (int i12 = 1; i12 < height; i12 += 2) {
                        if (!m2573(i7 + i11, i8 + i12, c0534Arr[i11 + (i12 * width)], f)) {
                            z2 = false;
                            break;
                        }
                    }
                }
                if (z2) {
                    point = new android.graphics.Point(i7, i8);
                    break loop2;
                }
            }
            i7++;
        }
        if (z) {
            m2566();
        }
        return point;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static boolean m2570(int i, int i2, int i3, int i4, java.lang.String str, java.lang.String str2, float f, int i5) {
        boolean z;
        boolean z2;
        boolean z3;
        java.util.Iterator<p082.C1733> it;
        int i6;
        com.gamebot.sdk.core.ScreenService.C0534[] c0534Arr;
        boolean z4;
        com.gamebot.sdk.core.ScreenService.C0534[] c0534Arr2;
        boolean z5;
        if (f2184.get(i5) == null) {
            return false;
        }
        p082.C1734 c1734 = f2184.get(i5);
        boolean z6 = true;
        if (f2183 == null) {
            m2571();
            z = true;
        } else {
            z = false;
        }
        com.gamebot.sdk.core.ScreenService.C0534[] c0534ArrM2583 = com.gamebot.sdk.core.ScreenService.C0534.m2583(str2);
        java.util.List<p082.C1733> listM7077 = c1734.m7077();
        int iM7574 = p102.C2099.m7574() + 1;
        java.util.Iterator<p082.C1733> it2 = listM7077.iterator();
        loop0: while (true) {
            if (!it2.hasNext()) {
                z2 = z;
                z3 = false;
                break;
            }
            p082.C1733 next = it2.next();
            if (str.equals(next.m7073())) {
                byte[] bArrM7074 = next.m7074();
                int iM7075 = next.m7075();
                int iM7068 = next.m7068();
                int i7 = (iM7068 / iM7574) * (iM7075 / iM7574);
                int i8 = (int) (i7 * f);
                int i9 = i7 - i8;
                int i10 = i3 - iM7068;
                int i11 = i4 - iM7075;
                int i12 = i;
                while (i12 <= i10) {
                    int i13 = i2;
                    while (i13 <= i11) {
                        int i14 = 0;
                        int i15 = 0;
                        int i16 = 0;
                        while (true) {
                            it = it2;
                            if (i14 >= iM7068) {
                                z2 = z;
                                i6 = i13;
                                c0534Arr = c0534ArrM2583;
                                z4 = true;
                                break;
                            }
                            int i17 = i15;
                            z2 = z;
                            int i18 = i16;
                            i6 = i13;
                            int i19 = 0;
                            while (i19 < iM7075) {
                                int i20 = i19;
                                int length = c0534ArrM2583.length;
                                int i21 = i14;
                                int i22 = 0;
                                while (true) {
                                    if (i22 >= length) {
                                        c0534Arr2 = c0534ArrM2583;
                                        z5 = false;
                                        break;
                                    }
                                    int i23 = length;
                                    int i24 = i22;
                                    c0534Arr2 = c0534ArrM2583;
                                    if (m2573(i12 + i21, i6 + i20, c0534ArrM2583[i22], f)) {
                                        z5 = true;
                                        break;
                                    }
                                    i22 = i24 + 1;
                                    length = i23;
                                    c0534ArrM2583 = c0534Arr2;
                                }
                                if (bArrM7074[(i21 * iM7075) + i20] != 1 ? !z5 : z5) {
                                    i18++;
                                } else {
                                    i17++;
                                }
                                i19 = i20 + iM7574;
                                i14 = i21;
                                c0534ArrM2583 = c0534Arr2;
                            }
                            int i25 = i14;
                            c0534Arr = c0534ArrM2583;
                            z4 = true;
                            if (i17 >= i9) {
                                break;
                            }
                            if (i18 >= i8) {
                                z3 = true;
                                break loop0;
                            }
                            i14 = i25 + iM7574;
                            i13 = i6;
                            c0534ArrM2583 = c0534Arr;
                            i16 = i18;
                            z = z2;
                            i15 = i17;
                            it2 = it;
                        }
                        i13 = i6 + 1;
                        it2 = it;
                        z6 = z4;
                        z = z2;
                        c0534ArrM2583 = c0534Arr;
                    }
                    i12++;
                    c0534ArrM2583 = c0534ArrM2583;
                }
            }
        }
        if (z2) {
            m2566();
        }
        return z3;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public static boolean m2571() {
        m2566();
        android.graphics.Bitmap bitmapM2562 = m2562();
        f2183 = bitmapM2562;
        return bitmapM2562 != null;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static void m2572(int i, java.lang.String str) {
        if (f2184.get(i) != null) {
            f2184.remove(i);
        }
        f2184.append(i, p082.C1734.m7076(str));
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public static boolean m2573(int i, int i2, com.gamebot.sdk.core.ScreenService.C0534 c0534, float f) {
        boolean z;
        if (f2183 == null) {
            m2571();
            z = true;
        } else {
            z = false;
        }
        boolean zM2568 = m2568(c0534.m2584(), c0534.m2585(), m2565(f2183, i, i2), f);
        if (z) {
            m2566();
        }
        return zM2568;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static android.graphics.Point m2574(int i, int i2, int i3, int i4, java.lang.String str, float f) {
        boolean z;
        android.graphics.Point point;
        if (f2183 == null) {
            m2571();
            z = true;
        } else {
            z = false;
        }
        com.gamebot.sdk.core.ScreenService.C0534[] c0534ArrM2583 = com.gamebot.sdk.core.ScreenService.C0534.m2583(str);
        loop0: while (true) {
            if (i > i3) {
                point = null;
                break;
            }
            for (int i5 = i2; i5 <= i4; i5++) {
                for (com.gamebot.sdk.core.ScreenService.C0534 c0534 : c0534ArrM2583) {
                    if (m2573(i, i5, c0534, f)) {
                        point = new android.graphics.Point(i, i5);
                        break loop0;
                    }
                }
            }
            i++;
        }
        if (z) {
            m2566();
        }
        return point;
    }

    /* JADX INFO: renamed from: com.gamebot.sdk.core.ScreenService$Ⲩ, reason: contains not printable characters */
    public static class C0534 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f2187;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int f2188;

        public C0534(java.lang.String str) {
            java.lang.String strSubstring;
            int iIndexOf = str.indexOf("-");
            if (iIndexOf >= 0) {
                strSubstring = str.substring(iIndexOf + 1);
                str = str.substring(0, iIndexOf);
            } else {
                strSubstring = "000000";
            }
            int iM7575 = p102.C2099.m7575();
            if (iM7575 == 0) {
                this.f2188 = java.lang.Integer.parseInt(str, 16);
                this.f2187 = java.lang.Integer.parseInt(strSubstring, 16);
            } else {
                if (iM7575 != 1) {
                    return;
                }
                int i = java.lang.Integer.parseInt(str, 16);
                int i2 = java.lang.Integer.parseInt(strSubstring, 16);
                this.f2188 = android.graphics.Color.rgb(android.graphics.Color.blue(i), android.graphics.Color.green(i), android.graphics.Color.red(i));
                this.f2187 = android.graphics.Color.rgb(android.graphics.Color.blue(i2), android.graphics.Color.green(i2), android.graphics.Color.red(i2));
            }
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static com.gamebot.sdk.core.ScreenService.C0534 m2581(int i, java.lang.String str) {
            return new com.gamebot.sdk.core.ScreenService.C0534(i, str);
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static com.gamebot.sdk.core.ScreenService.C0534 m2582(java.lang.String str) {
            return new com.gamebot.sdk.core.ScreenService.C0534(str);
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public static com.gamebot.sdk.core.ScreenService.C0534[] m2583(java.lang.String str) {
            java.lang.String[] strArrSplit = str.split("\\|");
            com.gamebot.sdk.core.ScreenService.C0534[] c0534Arr = new com.gamebot.sdk.core.ScreenService.C0534[strArrSplit.length];
            for (int i = 0; i < strArrSplit.length; i++) {
                c0534Arr[i] = m2582(strArrSplit[i]);
            }
            return c0534Arr;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int m2584() {
            return this.f2188;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int m2585() {
            return this.f2187;
        }

        public C0534(int i, java.lang.String str) {
            int iM7575 = p102.C2099.m7575();
            if (iM7575 == 0) {
                this.f2188 = i;
                this.f2187 = java.lang.Integer.parseInt(str, 16);
            } else if (iM7575 != 1) {
                return;
            }
            int i2 = java.lang.Integer.parseInt(str, 16);
            this.f2188 = i;
            this.f2187 = android.graphics.Color.rgb(android.graphics.Color.blue(i2), android.graphics.Color.green(i2), android.graphics.Color.red(i2));
        }
    }
}
