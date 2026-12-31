package com.google.android.flexbox;

/* JADX INFO: renamed from: com.google.android.flexbox.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0557 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean[] f2423;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int[] f2424;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final com.google.android.flexbox.InterfaceC0556 f2425;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public long[] f2426;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public long[] f2427;

    /* JADX INFO: renamed from: com.google.android.flexbox.㷘$ᡋ, reason: contains not printable characters */
    public static class C0558 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f2428;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public java.util.List<com.google.android.flexbox.C0555> f2429;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m2756() {
            this.f2429 = null;
            this.f2428 = 0;
        }
    }

    /* JADX INFO: renamed from: com.google.android.flexbox.㷘$ⰼ, reason: contains not printable characters */
    public static class C0559 implements java.lang.Comparable<com.google.android.flexbox.C0557.C0559> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f2430;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f2431;

        public C0559() {
        }

        public java.lang.String toString() {
            return "Order{order=" + this.f2431 + ", index=" + this.f2430 + '}';
        }

        @Override // java.lang.Comparable
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public int compareTo(com.google.android.flexbox.C0557.C0559 c0559) {
            int i = this.f2431;
            int i2 = c0559.f2431;
            return i != i2 ? i - i2 : this.f2430 - c0559.f2430;
        }
    }

    public C0557(com.google.android.flexbox.InterfaceC0556 interfaceC0556) {
        this.f2425 = interfaceC0556;
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final int m2704(int i, com.google.android.flexbox.InterfaceC0554 interfaceC0554, int i2) {
        com.google.android.flexbox.InterfaceC0556 interfaceC0556 = this.f2425;
        int childHeightMeasureSpec = interfaceC0556.getChildHeightMeasureSpec(i, interfaceC0556.getPaddingTop() + this.f2425.getPaddingBottom() + interfaceC0554.mo2632() + interfaceC0554.mo2619() + i2, interfaceC0554.mo2620());
        int size = android.view.View.MeasureSpec.getSize(childHeightMeasureSpec);
        if (size > interfaceC0554.mo2622()) {
            return android.view.View.MeasureSpec.makeMeasureSpec(interfaceC0554.mo2622(), android.view.View.MeasureSpec.getMode(childHeightMeasureSpec));
        }
        return size < interfaceC0554.mo2627() ? android.view.View.MeasureSpec.makeMeasureSpec(interfaceC0554.mo2627(), android.view.View.MeasureSpec.getMode(childHeightMeasureSpec)) : childHeightMeasureSpec;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m2705(com.google.android.flexbox.C0557.C0558 c0558, int i, int i2, int i3, int i4, java.util.List<com.google.android.flexbox.C0555> list) {
        m2722(c0558, i2, i, i3, 0, i4, list);
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public int m2706(long j) {
        return (int) j;
    }

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public final int[] m2707(int i, java.util.List<com.google.android.flexbox.C0557.C0559> list, android.util.SparseIntArray sparseIntArray) {
        java.util.Collections.sort(list);
        sparseIntArray.clear();
        int[] iArr = new int[i];
        int i2 = 0;
        for (com.google.android.flexbox.C0557.C0559 c0559 : list) {
            int i3 = c0559.f2430;
            iArr[i2] = i3;
            sparseIntArray.append(i3, c0559.f2431);
            i2++;
        }
        return iArr;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public void m2708(int i, int i2) {
        m2750(i, i2, 0);
    }

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public void m2709(android.view.View view, com.google.android.flexbox.C0555 c0555, int i, int i2, int i3, int i4) {
        com.google.android.flexbox.InterfaceC0554 interfaceC0554 = (com.google.android.flexbox.InterfaceC0554) view.getLayoutParams();
        int alignItems = this.f2425.getAlignItems();
        if (interfaceC0554.mo2624() != -1) {
            alignItems = interfaceC0554.mo2624();
        }
        int i5 = c0555.f2415;
        if (alignItems != 0) {
            if (alignItems == 1) {
                if (this.f2425.getFlexWrap() == 2) {
                    view.layout(i, (i2 - i5) + view.getMeasuredHeight() + interfaceC0554.mo2632(), i3, (i4 - i5) + view.getMeasuredHeight() + interfaceC0554.mo2632());
                    return;
                } else {
                    int i6 = i2 + i5;
                    view.layout(i, (i6 - view.getMeasuredHeight()) - interfaceC0554.mo2619(), i3, i6 - interfaceC0554.mo2619());
                    return;
                }
            }
            if (alignItems == 2) {
                int measuredHeight = (((i5 - view.getMeasuredHeight()) + interfaceC0554.mo2632()) - interfaceC0554.mo2619()) / 2;
                if (this.f2425.getFlexWrap() != 2) {
                    int i7 = i2 + measuredHeight;
                    view.layout(i, i7, i3, view.getMeasuredHeight() + i7);
                    return;
                } else {
                    int i8 = i2 - measuredHeight;
                    view.layout(i, i8, i3, view.getMeasuredHeight() + i8);
                    return;
                }
            }
            if (alignItems == 3) {
                if (this.f2425.getFlexWrap() != 2) {
                    int iMax = java.lang.Math.max(c0555.f2418 - view.getBaseline(), interfaceC0554.mo2632());
                    view.layout(i, i2 + iMax, i3, i4 + iMax);
                    return;
                } else {
                    int iMax2 = java.lang.Math.max((c0555.f2418 - view.getMeasuredHeight()) + view.getBaseline(), interfaceC0554.mo2619());
                    view.layout(i, i2 - iMax2, i3, i4 - iMax2);
                    return;
                }
            }
            if (alignItems != 4) {
                return;
            }
        }
        if (this.f2425.getFlexWrap() != 2) {
            view.layout(i, i2 + interfaceC0554.mo2632(), i3, i4 + interfaceC0554.mo2632());
        } else {
            view.layout(i, i2 - interfaceC0554.mo2619(), i3, i4 - interfaceC0554.mo2619());
        }
    }

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public boolean m2710(android.util.SparseIntArray sparseIntArray) {
        int flexItemCount = this.f2425.getFlexItemCount();
        if (sparseIntArray.size() != flexItemCount) {
            return true;
        }
        for (int i = 0; i < flexItemCount; i++) {
            android.view.View flexItemAt = this.f2425.getFlexItemAt(i);
            if (flexItemAt != null && ((com.google.android.flexbox.InterfaceC0554) flexItemAt.getLayoutParams()).getOrder() != sparseIntArray.get(i)) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public final void m2711(int i) {
        boolean[] zArr = this.f2423;
        if (zArr == null) {
            this.f2423 = new boolean[java.lang.Math.max(i, 10)];
        } else if (zArr.length < i) {
            this.f2423 = new boolean[java.lang.Math.max(zArr.length * 2, i)];
        } else {
            java.util.Arrays.fill(zArr, false);
        }
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public final int m2712(com.google.android.flexbox.InterfaceC0554 interfaceC0554, boolean z) {
        return z ? interfaceC0554.mo2633() : interfaceC0554.mo2619();
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public final int m2713(boolean z) {
        return z ? this.f2425.getPaddingStart() : this.f2425.getPaddingTop();
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public int m2714(long j) {
        return (int) (j >> 32);
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public final int m2715(android.view.View view, boolean z) {
        return z ? view.getMeasuredHeight() : view.getMeasuredWidth();
    }

    /* JADX INFO: renamed from: ᓶ, reason: contains not printable characters */
    public final void m2716(int i, int i2, int i3, android.view.View view) {
        long[] jArr = this.f2426;
        if (jArr != null) {
            jArr[i] = m2724(i2, i3);
        }
        long[] jArr2 = this.f2427;
        if (jArr2 != null) {
            jArr2[i] = m2724(view.getMeasuredWidth(), view.getMeasuredHeight());
        }
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public void m2717(int i, int i2, int i3) {
        int mode;
        int size;
        int flexDirection = this.f2425.getFlexDirection();
        if (flexDirection == 0 || flexDirection == 1) {
            int mode2 = android.view.View.MeasureSpec.getMode(i2);
            int size2 = android.view.View.MeasureSpec.getSize(i2);
            mode = mode2;
            size = size2;
        } else {
            if (flexDirection != 2 && flexDirection != 3) {
                throw new java.lang.IllegalArgumentException("Invalid flex direction: " + flexDirection);
            }
            mode = android.view.View.MeasureSpec.getMode(i);
            size = android.view.View.MeasureSpec.getSize(i);
        }
        java.util.List<com.google.android.flexbox.C0555> flexLinesInternal = this.f2425.getFlexLinesInternal();
        if (mode == 1073741824) {
            int sumOfCrossSize = this.f2425.getSumOfCrossSize() + i3;
            int i4 = 0;
            if (flexLinesInternal.size() == 1) {
                flexLinesInternal.get(0).f2415 = size - i3;
                return;
            }
            if (flexLinesInternal.size() >= 2) {
                int alignContent = this.f2425.getAlignContent();
                if (alignContent == 1) {
                    int i5 = size - sumOfCrossSize;
                    com.google.android.flexbox.C0555 c0555 = new com.google.android.flexbox.C0555();
                    c0555.f2415 = i5;
                    flexLinesInternal.add(0, c0555);
                    return;
                }
                if (alignContent == 2) {
                    this.f2425.setFlexLines(m2742(flexLinesInternal, size, sumOfCrossSize));
                    return;
                }
                if (alignContent == 3) {
                    if (sumOfCrossSize >= size) {
                        return;
                    }
                    float size3 = (size - sumOfCrossSize) / (flexLinesInternal.size() - 1);
                    java.util.ArrayList arrayList = new java.util.ArrayList();
                    int size4 = flexLinesInternal.size();
                    float f = 0.0f;
                    while (i4 < size4) {
                        arrayList.add(flexLinesInternal.get(i4));
                        if (i4 != flexLinesInternal.size() - 1) {
                            com.google.android.flexbox.C0555 c0556 = new com.google.android.flexbox.C0555();
                            if (i4 == flexLinesInternal.size() - 2) {
                                c0556.f2415 = java.lang.Math.round(f + size3);
                                f = 0.0f;
                            } else {
                                c0556.f2415 = java.lang.Math.round(size3);
                            }
                            int i6 = c0556.f2415;
                            f += size3 - i6;
                            if (f > 1.0f) {
                                c0556.f2415 = i6 + 1;
                                f -= 1.0f;
                            } else if (f < -1.0f) {
                                c0556.f2415 = i6 - 1;
                                f += 1.0f;
                            }
                            arrayList.add(c0556);
                        }
                        i4++;
                    }
                    this.f2425.setFlexLines(arrayList);
                    return;
                }
                if (alignContent == 4) {
                    if (sumOfCrossSize >= size) {
                        this.f2425.setFlexLines(m2742(flexLinesInternal, size, sumOfCrossSize));
                        return;
                    }
                    int size5 = (size - sumOfCrossSize) / (flexLinesInternal.size() * 2);
                    java.util.ArrayList arrayList2 = new java.util.ArrayList();
                    com.google.android.flexbox.C0555 c0557 = new com.google.android.flexbox.C0555();
                    c0557.f2415 = size5;
                    for (com.google.android.flexbox.C0555 c0558 : flexLinesInternal) {
                        arrayList2.add(c0557);
                        arrayList2.add(c0558);
                        arrayList2.add(c0557);
                    }
                    this.f2425.setFlexLines(arrayList2);
                    return;
                }
                if (alignContent == 5 && sumOfCrossSize < size) {
                    float size6 = (size - sumOfCrossSize) / flexLinesInternal.size();
                    int size7 = flexLinesInternal.size();
                    float f2 = 0.0f;
                    while (i4 < size7) {
                        com.google.android.flexbox.C0555 c0559 = flexLinesInternal.get(i4);
                        float f3 = c0559.f2415 + size6;
                        if (i4 == flexLinesInternal.size() - 1) {
                            f3 += f2;
                            f2 = 0.0f;
                        }
                        int iRound = java.lang.Math.round(f3);
                        f2 += f3 - iRound;
                        if (f2 > 1.0f) {
                            iRound++;
                            f2 -= 1.0f;
                        } else if (f2 < -1.0f) {
                            iRound--;
                            f2 += 1.0f;
                        }
                        c0559.f2415 = iRound;
                        i4++;
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public final int m2718(boolean z) {
        return z ? this.f2425.getPaddingBottom() : this.f2425.getPaddingEnd();
    }

    /* JADX WARN: Code duplicated, block: B:12:0x002d  */
    /* JADX WARN: Code duplicated, block: B:13:0x0032  */
    /* JADX WARN: Code duplicated, block: B:15:0x0038  */
    /* JADX WARN: Code duplicated, block: B:16:0x003d  */
    /* JADX WARN: Code duplicated, block: B:18:0x0040  */
    /* JADX WARN: Code duplicated, block: B:20:? A[RETURN, SYNTHETIC] */
    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final void m2719(android.view.View view, int i) {
        boolean z;
        com.google.android.flexbox.InterfaceC0554 interfaceC0554 = (com.google.android.flexbox.InterfaceC0554) view.getLayoutParams();
        int measuredWidth = view.getMeasuredWidth();
        int measuredHeight = view.getMeasuredHeight();
        boolean z2 = true;
        if (measuredWidth >= interfaceC0554.mo2629()) {
            if (measuredWidth > interfaceC0554.mo2628()) {
                measuredWidth = interfaceC0554.mo2628();
            } else {
                z = false;
            }
            if (measuredHeight < interfaceC0554.mo2627()) {
                measuredHeight = interfaceC0554.mo2627();
            } else if (measuredHeight > interfaceC0554.mo2622()) {
                measuredHeight = interfaceC0554.mo2622();
            } else {
                z2 = z;
            }
            if (z2) {
                int iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(measuredWidth, 1073741824);
                int iMakeMeasureSpec2 = android.view.View.MeasureSpec.makeMeasureSpec(measuredHeight, 1073741824);
                view.measure(iMakeMeasureSpec, iMakeMeasureSpec2);
                m2716(i, iMakeMeasureSpec, iMakeMeasureSpec2, view);
                this.f2425.updateViewCache(i, view);
            }
        }
        measuredWidth = interfaceC0554.mo2629();
        z = true;
        if (measuredHeight < interfaceC0554.mo2627()) {
            measuredHeight = interfaceC0554.mo2627();
        } else if (measuredHeight > interfaceC0554.mo2622()) {
            measuredHeight = interfaceC0554.mo2622();
        } else {
            z2 = z;
        }
        if (z2) {
            int iMakeMeasureSpec3 = android.view.View.MeasureSpec.makeMeasureSpec(measuredWidth, 1073741824);
            int iMakeMeasureSpec4 = android.view.View.MeasureSpec.makeMeasureSpec(measuredHeight, 1073741824);
            view.measure(iMakeMeasureSpec3, iMakeMeasureSpec4);
            m2716(i, iMakeMeasureSpec3, iMakeMeasureSpec4, view);
            this.f2425.updateViewCache(i, view);
        }
    }

    /* JADX INFO: renamed from: ឡ, reason: contains not printable characters */
    public void m2720(int i) {
        android.view.View reorderedFlexItemAt;
        if (i >= this.f2425.getFlexItemCount()) {
            return;
        }
        int flexDirection = this.f2425.getFlexDirection();
        if (this.f2425.getAlignItems() != 4) {
            for (com.google.android.flexbox.C0555 c0555 : this.f2425.getFlexLinesInternal()) {
                for (java.lang.Integer num : c0555.f2410) {
                    android.view.View reorderedFlexItemAt2 = this.f2425.getReorderedFlexItemAt(num.intValue());
                    if (flexDirection == 0 || flexDirection == 1) {
                        m2735(reorderedFlexItemAt2, c0555.f2415, num.intValue());
                    } else {
                        if (flexDirection != 2 && flexDirection != 3) {
                            throw new java.lang.IllegalArgumentException("Invalid flex direction: " + flexDirection);
                        }
                        m2723(reorderedFlexItemAt2, c0555.f2415, num.intValue());
                    }
                }
            }
            return;
        }
        int[] iArr = this.f2424;
        java.util.List<com.google.android.flexbox.C0555> flexLinesInternal = this.f2425.getFlexLinesInternal();
        int size = flexLinesInternal.size();
        for (int i2 = iArr != null ? iArr[i] : 0; i2 < size; i2++) {
            com.google.android.flexbox.C0555 c0556 = flexLinesInternal.get(i2);
            int i3 = c0556.f2405;
            for (int i4 = 0; i4 < i3; i4++) {
                int i5 = c0556.f2408 + i4;
                if (i4 < this.f2425.getFlexItemCount() && (reorderedFlexItemAt = this.f2425.getReorderedFlexItemAt(i5)) != null && reorderedFlexItemAt.getVisibility() != 8) {
                    com.google.android.flexbox.InterfaceC0554 interfaceC0554 = (com.google.android.flexbox.InterfaceC0554) reorderedFlexItemAt.getLayoutParams();
                    if (interfaceC0554.mo2624() == -1 || interfaceC0554.mo2624() == 4) {
                        if (flexDirection == 0 || flexDirection == 1) {
                            m2735(reorderedFlexItemAt, c0556.f2415, i5);
                        } else {
                            if (flexDirection != 2 && flexDirection != 3) {
                                throw new java.lang.IllegalArgumentException("Invalid flex direction: " + flexDirection);
                            }
                            m2723(reorderedFlexItemAt, c0556.f2415, i5);
                        }
                    }
                }
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public int[] m2721(android.view.View view, int i, android.view.ViewGroup.LayoutParams layoutParams, android.util.SparseIntArray sparseIntArray) {
        int flexItemCount = this.f2425.getFlexItemCount();
        java.util.List<com.google.android.flexbox.C0557.C0559> listM2747 = m2747(flexItemCount);
        com.google.android.flexbox.C0557.C0559 c0559 = new com.google.android.flexbox.C0557.C0559();
        if (view == null || !(layoutParams instanceof com.google.android.flexbox.InterfaceC0554)) {
            c0559.f2431 = 1;
        } else {
            c0559.f2431 = ((com.google.android.flexbox.InterfaceC0554) layoutParams).getOrder();
        }
        if (i == -1 || i == flexItemCount || i >= this.f2425.getFlexItemCount()) {
            c0559.f2430 = flexItemCount;
        } else {
            c0559.f2430 = i;
            while (i < flexItemCount) {
                listM2747.get(i).f2430++;
                i++;
            }
        }
        listM2747.add(c0559);
        return m2707(flexItemCount + 1, listM2747, sparseIntArray);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m2722(com.google.android.flexbox.C0557.C0558 c0558, int i, int i2, int i3, int i4, int i5, java.util.List<com.google.android.flexbox.C0555> list) {
        int i6;
        int i7;
        int i8;
        int i9;
        int childWidthMeasureSpec;
        int i10;
        int i11;
        int i12;
        com.google.android.flexbox.C0555 c0555;
        int i13;
        int i14;
        boolean z;
        int i15;
        boolean z2;
        int i16;
        int i17 = i;
        boolean zIsMainAxisDirectionHorizontal = this.f2425.isMainAxisDirectionHorizontal();
        int mode = android.view.View.MeasureSpec.getMode(i17);
        int size = android.view.View.MeasureSpec.getSize(i17);
        java.util.List<com.google.android.flexbox.C0555> arrayList = list == null ? new java.util.ArrayList() : list;
        c0558.f2429 = arrayList;
        boolean z3 = i5 == -1;
        int iM2713 = m2713(zIsMainAxisDirectionHorizontal);
        int iM2739 = m2739(zIsMainAxisDirectionHorizontal);
        int iM2725 = m2725(zIsMainAxisDirectionHorizontal);
        int iM2718 = m2718(zIsMainAxisDirectionHorizontal);
        com.google.android.flexbox.C0555 c0556 = new com.google.android.flexbox.C0555();
        int i18 = i4;
        c0556.f2408 = i18;
        int i19 = iM2713 + iM2739;
        c0556.f2422 = i19;
        int flexItemCount = this.f2425.getFlexItemCount();
        boolean z4 = z3;
        com.google.android.flexbox.C0555 c0557 = c0556;
        int i20 = Integer.MIN_VALUE;
        int i21 = 0;
        int iCombineMeasuredStates = 0;
        int i22 = 0;
        while (i18 < flexItemCount) {
            android.view.View reorderedFlexItemAt = this.f2425.getReorderedFlexItemAt(i18);
            if (reorderedFlexItemAt == null) {
                if (m2728(i18, flexItemCount, c0557)) {
                    m2732(arrayList, c0557, i18, i21);
                }
                i7 = i19;
            } else {
                i7 = i19;
                if (reorderedFlexItemAt.getVisibility() == 8) {
                    c0557.f2409++;
                    c0557.f2405++;
                    if (m2728(i18, flexItemCount, c0557)) {
                        m2732(arrayList, c0557, i18, i21);
                    }
                } else {
                    if (reorderedFlexItemAt instanceof android.widget.CompoundButton) {
                        m2726((android.widget.CompoundButton) reorderedFlexItemAt);
                    }
                    com.google.android.flexbox.InterfaceC0554 interfaceC0554 = (com.google.android.flexbox.InterfaceC0554) reorderedFlexItemAt.getLayoutParams();
                    int i23 = flexItemCount;
                    if (interfaceC0554.mo2624() == 4) {
                        c0557.f2410.add(java.lang.Integer.valueOf(i18));
                    }
                    int iM2737 = m2737(interfaceC0554, zIsMainAxisDirectionHorizontal);
                    if (interfaceC0554.mo2631() != -1.0f && mode == 1073741824) {
                        iM2737 = java.lang.Math.round(size * interfaceC0554.mo2631());
                    }
                    if (zIsMainAxisDirectionHorizontal) {
                        childWidthMeasureSpec = this.f2425.getChildWidthMeasureSpec(i17, i7 + m2748(interfaceC0554, true) + m2712(interfaceC0554, true), iM2737);
                        i8 = i21;
                        int childHeightMeasureSpec = this.f2425.getChildHeightMeasureSpec(i2, iM2725 + iM2718 + m2734(interfaceC0554, true) + m2746(interfaceC0554, true) + i21, m2743(interfaceC0554, true));
                        reorderedFlexItemAt.measure(childWidthMeasureSpec, childHeightMeasureSpec);
                        m2716(i18, childWidthMeasureSpec, childHeightMeasureSpec, reorderedFlexItemAt);
                        i9 = 0;
                    } else {
                        i8 = i21;
                        i9 = 0;
                        int childWidthMeasureSpec2 = this.f2425.getChildWidthMeasureSpec(i2, iM2725 + iM2718 + m2734(interfaceC0554, false) + m2746(interfaceC0554, false) + i8, m2743(interfaceC0554, false));
                        int childHeightMeasureSpec2 = this.f2425.getChildHeightMeasureSpec(i17, i7 + m2748(interfaceC0554, false) + m2712(interfaceC0554, false), iM2737);
                        reorderedFlexItemAt.measure(childWidthMeasureSpec2, childHeightMeasureSpec2);
                        m2716(i18, childWidthMeasureSpec2, childHeightMeasureSpec2, reorderedFlexItemAt);
                        childWidthMeasureSpec = childHeightMeasureSpec2;
                    }
                    this.f2425.updateViewCache(i18, reorderedFlexItemAt);
                    m2719(reorderedFlexItemAt, i18);
                    iCombineMeasuredStates = android.view.View.combineMeasuredStates(iCombineMeasuredStates, reorderedFlexItemAt.getMeasuredState());
                    int i24 = i9;
                    i10 = i18;
                    int i25 = childWidthMeasureSpec;
                    com.google.android.flexbox.C0555 c0559 = c0557;
                    int i26 = i22;
                    i11 = i7;
                    i12 = i8;
                    boolean z5 = zIsMainAxisDirectionHorizontal;
                    size = size;
                    if (m2753(reorderedFlexItemAt, mode, size, c0557.f2422, m2736(reorderedFlexItemAt, zIsMainAxisDirectionHorizontal) + m2748(interfaceC0554, zIsMainAxisDirectionHorizontal) + m2712(interfaceC0554, zIsMainAxisDirectionHorizontal), interfaceC0554, i10, i26, arrayList.size())) {
                        if (c0559.m2701() > 0) {
                            m2732(arrayList, c0559, i10 > 0 ? i10 - 1 : i24, i12);
                            i16 = i12 + c0559.f2415;
                        } else {
                            i16 = i12;
                        }
                        if (z5) {
                            if (interfaceC0554.mo2620() == -1) {
                                com.google.android.flexbox.InterfaceC0556 interfaceC0556 = this.f2425;
                                reorderedFlexItemAt.measure(i25, interfaceC0556.getChildHeightMeasureSpec(i2, interfaceC0556.getPaddingTop() + this.f2425.getPaddingBottom() + interfaceC0554.mo2632() + interfaceC0554.mo2619() + i16, interfaceC0554.mo2620()));
                                m2719(reorderedFlexItemAt, i10);
                            }
                        } else if (interfaceC0554.mo2626() == -1) {
                            com.google.android.flexbox.InterfaceC0556 interfaceC0557 = this.f2425;
                            reorderedFlexItemAt.measure(interfaceC0557.getChildWidthMeasureSpec(i2, interfaceC0557.getPaddingLeft() + this.f2425.getPaddingRight() + interfaceC0554.mo2634() + interfaceC0554.mo2633() + i16, interfaceC0554.mo2626()), i25);
                            m2719(reorderedFlexItemAt, i10);
                        }
                        com.google.android.flexbox.C0555 c05510 = new com.google.android.flexbox.C0555();
                        c05510.f2405 = 1;
                        c05510.f2422 = i11;
                        c05510.f2408 = i10;
                        i12 = i16;
                        i13 = i24;
                        c0555 = c05510;
                        i14 = Integer.MIN_VALUE;
                    } else {
                        c0555 = c0559;
                        c0555.f2405++;
                        i13 = i26 + 1;
                        i14 = i20;
                    }
                    c0555.f2419 = (c0555.f2419 ? 1 : 0) | (interfaceC0554.mo2635() != 0.0f ? 1 : i24);
                    c0555.f2407 = (c0555.f2407 ? 1 : 0) | (interfaceC0554.mo2623() != 0.0f ? 1 : i24);
                    int[] iArr = this.f2424;
                    if (iArr != null) {
                        iArr[i10] = arrayList.size();
                    }
                    z = z5;
                    c0555.f2422 += m2736(reorderedFlexItemAt, z) + m2748(interfaceC0554, z) + m2712(interfaceC0554, z);
                    c0555.f2420 += interfaceC0554.mo2635();
                    c0555.f2416 += interfaceC0554.mo2623();
                    this.f2425.onNewFlexItemAdded(reorderedFlexItemAt, i10, i13, c0555);
                    int iMax = java.lang.Math.max(i14, m2715(reorderedFlexItemAt, z) + m2734(interfaceC0554, z) + m2746(interfaceC0554, z) + this.f2425.getDecorationLengthCrossAxis(reorderedFlexItemAt));
                    c0555.f2415 = java.lang.Math.max(c0555.f2415, iMax);
                    if (z) {
                        if (this.f2425.getFlexWrap() != 2) {
                            c0555.f2418 = java.lang.Math.max(c0555.f2418, reorderedFlexItemAt.getBaseline() + interfaceC0554.mo2632());
                        } else {
                            c0555.f2418 = java.lang.Math.max(c0555.f2418, (reorderedFlexItemAt.getMeasuredHeight() - reorderedFlexItemAt.getBaseline()) + interfaceC0554.mo2619());
                        }
                    }
                    i15 = i23;
                    if (m2728(i10, i15, c0555)) {
                        m2732(arrayList, c0555, i10, i12);
                        i12 += c0555.f2415;
                    }
                    if (i5 != -1 && arrayList.size() > 0) {
                        if (arrayList.get(arrayList.size() - 1).f2406 >= i5 && i10 >= i5 && !z4) {
                            i12 = -c0555.m2702();
                            z2 = true;
                        }
                        if (i12 <= i3 && z2) {
                            i6 = iCombineMeasuredStates;
                            c0558.f2428 = i6;
                        } else {
                            i20 = iMax;
                            z4 = z2;
                            i22 = i13;
                        }
                    }
                    z2 = z4;
                    if (i12 <= i3) {
                    }
                    i20 = iMax;
                    z4 = z2;
                    i22 = i13;
                }
                int i27 = i10 + 1;
                zIsMainAxisDirectionHorizontal = z;
                c0557 = c0555;
                i19 = i11;
                i21 = i12;
                i17 = i;
                flexItemCount = i15;
                i18 = i27;
                mode = mode;
            }
            i10 = i18;
            mode = mode;
            i15 = flexItemCount;
            i12 = i21;
            z = zIsMainAxisDirectionHorizontal;
            i11 = i7;
            c0555 = c0557;
            int i28 = i10 + 1;
            zIsMainAxisDirectionHorizontal = z;
            c0557 = c0555;
            i19 = i11;
            i21 = i12;
            i17 = i;
            flexItemCount = i15;
            i18 = i28;
            mode = mode;
        }
        i6 = iCombineMeasuredStates;
        c0558.f2428 = i6;
    }

    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public final void m2723(android.view.View view, int i, int i2) {
        com.google.android.flexbox.InterfaceC0554 interfaceC0554 = (com.google.android.flexbox.InterfaceC0554) view.getLayoutParams();
        int iMin = java.lang.Math.min(java.lang.Math.max(((i - interfaceC0554.mo2634()) - interfaceC0554.mo2633()) - this.f2425.getDecorationLengthCrossAxis(view), interfaceC0554.mo2629()), interfaceC0554.mo2628());
        long[] jArr = this.f2427;
        int iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(jArr != null ? m2714(jArr[i2]) : view.getMeasuredHeight(), 1073741824);
        int iMakeMeasureSpec2 = android.view.View.MeasureSpec.makeMeasureSpec(iMin, 1073741824);
        view.measure(iMakeMeasureSpec2, iMakeMeasureSpec);
        m2716(i2, iMakeMeasureSpec2, iMakeMeasureSpec, view);
        this.f2425.updateViewCache(i2, view);
    }

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public long m2724(int i, int i2) {
        return (((long) i) & 4294967295L) | (((long) i2) << 32);
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public final int m2725(boolean z) {
        return z ? this.f2425.getPaddingTop() : this.f2425.getPaddingStart();
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public final void m2726(android.widget.CompoundButton compoundButton) {
        com.google.android.flexbox.InterfaceC0554 interfaceC0554 = (com.google.android.flexbox.InterfaceC0554) compoundButton.getLayoutParams();
        int iMo2629 = interfaceC0554.mo2629();
        int iMo2627 = interfaceC0554.mo2627();
        android.graphics.drawable.Drawable drawableM8029 = p110.C2240.m8029(compoundButton);
        int minimumWidth = drawableM8029 == null ? 0 : drawableM8029.getMinimumWidth();
        int minimumHeight = drawableM8029 != null ? drawableM8029.getMinimumHeight() : 0;
        if (iMo2629 == -1) {
            iMo2629 = minimumWidth;
        }
        interfaceC0554.mo2621(iMo2629);
        if (iMo2627 == -1) {
            iMo2627 = minimumHeight;
        }
        interfaceC0554.mo2625(iMo2627);
    }

    /* JADX INFO: renamed from: Ὗ, reason: contains not printable characters */
    public void m2727() {
        m2720(0);
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public final boolean m2728(int i, int i2, com.google.android.flexbox.C0555 c0555) {
        return i == i2 - 1 && c0555.m2701() != 0;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m2729(com.google.android.flexbox.C0557.C0558 c0558, int i, int i2) {
        m2722(c0558, i, i2, Integer.MAX_VALUE, 0, -1, null);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m2730(com.google.android.flexbox.C0557.C0558 c0558, int i, int i2) {
        m2722(c0558, i2, i, Integer.MAX_VALUE, 0, -1, null);
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public final void m2731(int i, int i2, com.google.android.flexbox.C0555 c0555, int i3, int i4, boolean z) {
        int i5;
        float f;
        float f2;
        int iMax;
        double d;
        double d2;
        float f3 = c0555.f2420;
        float f4 = 0.0f;
        if (f3 <= 0.0f || i3 < (i5 = c0555.f2422)) {
            return;
        }
        float f5 = (i3 - i5) / f3;
        c0555.f2422 = i4 + c0555.f2413;
        if (!z) {
            c0555.f2415 = Integer.MIN_VALUE;
        }
        int i6 = 0;
        boolean z2 = false;
        int i7 = 0;
        float f6 = 0.0f;
        while (i6 < c0555.f2405) {
            int i8 = c0555.f2408 + i6;
            android.view.View reorderedFlexItemAt = this.f2425.getReorderedFlexItemAt(i8);
            if (reorderedFlexItemAt == null || reorderedFlexItemAt.getVisibility() == 8) {
                f = f4;
                f2 = f5;
                z2 = z2;
            } else {
                com.google.android.flexbox.InterfaceC0554 interfaceC0554 = (com.google.android.flexbox.InterfaceC0554) reorderedFlexItemAt.getLayoutParams();
                int flexDirection = this.f2425.getFlexDirection();
                f = f4;
                if (flexDirection == 0 || flexDirection == 1) {
                    f2 = f5;
                    boolean z3 = z2;
                    int measuredWidth = reorderedFlexItemAt.getMeasuredWidth();
                    long[] jArr = this.f2427;
                    if (jArr != null) {
                        measuredWidth = m2706(jArr[i8]);
                    }
                    int measuredHeight = reorderedFlexItemAt.getMeasuredHeight();
                    long[] jArr2 = this.f2427;
                    if (jArr2 != null) {
                        measuredHeight = m2714(jArr2[i8]);
                    }
                    if (this.f2423[i8] || interfaceC0554.mo2635() <= f) {
                        z2 = z3;
                    } else {
                        float fMo2635 = measuredWidth + (interfaceC0554.mo2635() * f2);
                        if (i6 == c0555.f2405 - 1) {
                            fMo2635 += f6;
                            f6 = f;
                        }
                        int iRound = java.lang.Math.round(fMo2635);
                        if (iRound > interfaceC0554.mo2628()) {
                            iRound = interfaceC0554.mo2628();
                            this.f2423[i8] = true;
                            c0555.f2420 -= interfaceC0554.mo2635();
                            z2 = true;
                        } else {
                            f6 += fMo2635 - iRound;
                            double d3 = f6;
                            if (d3 > 1.0d) {
                                iRound++;
                                d = d3 - 1.0d;
                            } else {
                                if (d3 < -1.0d) {
                                    iRound--;
                                    d = d3 + 1.0d;
                                }
                                z2 = z3;
                            }
                            f6 = (float) d;
                            z2 = z3;
                        }
                        int iM2704 = m2704(i2, interfaceC0554, c0555.f2421);
                        int iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(iRound, 1073741824);
                        reorderedFlexItemAt.measure(iMakeMeasureSpec, iM2704);
                        int measuredWidth2 = reorderedFlexItemAt.getMeasuredWidth();
                        int measuredHeight2 = reorderedFlexItemAt.getMeasuredHeight();
                        m2716(i8, iMakeMeasureSpec, iM2704, reorderedFlexItemAt);
                        this.f2425.updateViewCache(i8, reorderedFlexItemAt);
                        measuredWidth = measuredWidth2;
                        measuredHeight = measuredHeight2;
                    }
                    int iMax2 = java.lang.Math.max(i7, measuredHeight + interfaceC0554.mo2632() + interfaceC0554.mo2619() + this.f2425.getDecorationLengthCrossAxis(reorderedFlexItemAt));
                    c0555.f2422 += measuredWidth + interfaceC0554.mo2634() + interfaceC0554.mo2633();
                    iMax = iMax2;
                } else {
                    int measuredHeight3 = reorderedFlexItemAt.getMeasuredHeight();
                    long[] jArr3 = this.f2427;
                    if (jArr3 != null) {
                        measuredHeight3 = m2714(jArr3[i8]);
                    }
                    int measuredWidth3 = reorderedFlexItemAt.getMeasuredWidth();
                    long[] jArr4 = this.f2427;
                    f2 = f5;
                    boolean z4 = z2;
                    if (jArr4 != null) {
                        measuredWidth3 = m2706(jArr4[i8]);
                    }
                    if (this.f2423[i8] || interfaceC0554.mo2635() <= f) {
                        z2 = z4;
                    } else {
                        float fMo2636 = measuredHeight3 + (interfaceC0554.mo2635() * f2);
                        if (i6 == c0555.f2405 - 1) {
                            fMo2636 += f6;
                            f6 = f;
                        }
                        int iRound2 = java.lang.Math.round(fMo2636);
                        if (iRound2 > interfaceC0554.mo2622()) {
                            iRound2 = interfaceC0554.mo2622();
                            this.f2423[i8] = true;
                            c0555.f2420 -= interfaceC0554.mo2635();
                            z2 = true;
                        } else {
                            f6 += fMo2636 - iRound2;
                            double d4 = f6;
                            if (d4 > 1.0d) {
                                iRound2++;
                                d2 = d4 - 1.0d;
                            } else {
                                if (d4 < -1.0d) {
                                    iRound2--;
                                    d2 = d4 + 1.0d;
                                }
                                z2 = z4;
                            }
                            f6 = (float) d2;
                            z2 = z4;
                        }
                        int iM2754 = m2754(i, interfaceC0554, c0555.f2421);
                        int iMakeMeasureSpec2 = android.view.View.MeasureSpec.makeMeasureSpec(iRound2, 1073741824);
                        reorderedFlexItemAt.measure(iM2754, iMakeMeasureSpec2);
                        int measuredWidth4 = reorderedFlexItemAt.getMeasuredWidth();
                        int measuredHeight4 = reorderedFlexItemAt.getMeasuredHeight();
                        m2716(i8, iM2754, iMakeMeasureSpec2, reorderedFlexItemAt);
                        this.f2425.updateViewCache(i8, reorderedFlexItemAt);
                        measuredWidth3 = measuredWidth4;
                        measuredHeight3 = measuredHeight4;
                    }
                    iMax = java.lang.Math.max(i7, measuredWidth3 + interfaceC0554.mo2634() + interfaceC0554.mo2633() + this.f2425.getDecorationLengthCrossAxis(reorderedFlexItemAt));
                    c0555.f2422 += measuredHeight3 + interfaceC0554.mo2632() + interfaceC0554.mo2619();
                }
                c0555.f2415 = java.lang.Math.max(c0555.f2415, iMax);
                i7 = iMax;
            }
            i6++;
            f5 = f2;
            f4 = f;
        }
        if (!z2 || i5 == c0555.f2422) {
            return;
        }
        m2731(i, i2, c0555, i3, i4, true);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m2732(java.util.List<com.google.android.flexbox.C0555> list, com.google.android.flexbox.C0555 c0555, int i, int i2) {
        c0555.f2421 = i2;
        this.f2425.onNewFlexLineAdded(c0555);
        c0555.f2406 = i;
        list.add(c0555);
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void m2733(int i) {
        int[] iArr = this.f2424;
        if (iArr == null) {
            this.f2424 = new int[java.lang.Math.max(i, 10)];
        } else if (iArr.length < i) {
            this.f2424 = java.util.Arrays.copyOf(this.f2424, java.lang.Math.max(iArr.length * 2, i));
        }
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public final int m2734(com.google.android.flexbox.InterfaceC0554 interfaceC0554, boolean z) {
        return z ? interfaceC0554.mo2632() : interfaceC0554.mo2634();
    }

    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public final void m2735(android.view.View view, int i, int i2) {
        com.google.android.flexbox.InterfaceC0554 interfaceC0554 = (com.google.android.flexbox.InterfaceC0554) view.getLayoutParams();
        int iMin = java.lang.Math.min(java.lang.Math.max(((i - interfaceC0554.mo2632()) - interfaceC0554.mo2619()) - this.f2425.getDecorationLengthCrossAxis(view), interfaceC0554.mo2627()), interfaceC0554.mo2622());
        long[] jArr = this.f2427;
        int iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(jArr != null ? m2706(jArr[i2]) : view.getMeasuredWidth(), 1073741824);
        int iMakeMeasureSpec2 = android.view.View.MeasureSpec.makeMeasureSpec(iMin, 1073741824);
        view.measure(iMakeMeasureSpec, iMakeMeasureSpec2);
        m2716(i2, iMakeMeasureSpec, iMakeMeasureSpec2, view);
        this.f2425.updateViewCache(i2, view);
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public final int m2736(android.view.View view, boolean z) {
        return z ? view.getMeasuredWidth() : view.getMeasuredHeight();
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public final int m2737(com.google.android.flexbox.InterfaceC0554 interfaceC0554, boolean z) {
        return z ? interfaceC0554.mo2626() : interfaceC0554.mo2620();
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public void m2738(int i) {
        long[] jArr = this.f2426;
        if (jArr == null) {
            this.f2426 = new long[java.lang.Math.max(i, 10)];
        } else if (jArr.length < i) {
            this.f2426 = java.util.Arrays.copyOf(this.f2426, java.lang.Math.max(jArr.length * 2, i));
        }
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public final int m2739(boolean z) {
        return z ? this.f2425.getPaddingEnd() : this.f2425.getPaddingBottom();
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m2740(com.google.android.flexbox.C0557.C0558 c0558, int i, int i2, int i3, int i4, java.util.List<com.google.android.flexbox.C0555> list) {
        m2722(c0558, i2, i, i3, i4, -1, list);
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public void m2741(int i) {
        long[] jArr = this.f2427;
        if (jArr == null) {
            this.f2427 = new long[java.lang.Math.max(i, 10)];
        } else if (jArr.length < i) {
            this.f2427 = java.util.Arrays.copyOf(this.f2427, java.lang.Math.max(jArr.length * 2, i));
        }
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final java.util.List<com.google.android.flexbox.C0555> m2742(java.util.List<com.google.android.flexbox.C0555> list, int i, int i2) {
        int i3 = (i - i2) / 2;
        java.util.ArrayList arrayList = new java.util.ArrayList();
        com.google.android.flexbox.C0555 c0555 = new com.google.android.flexbox.C0555();
        c0555.f2415 = i3;
        int size = list.size();
        for (int i4 = 0; i4 < size; i4++) {
            if (i4 == 0) {
                arrayList.add(c0555);
            }
            arrayList.add(list.get(i4));
            if (i4 == list.size() - 1) {
                arrayList.add(c0555);
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public final int m2743(com.google.android.flexbox.InterfaceC0554 interfaceC0554, boolean z) {
        return z ? interfaceC0554.mo2620() : interfaceC0554.mo2626();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m2744(com.google.android.flexbox.C0557.C0558 c0558, int i, int i2, int i3, int i4, java.util.List<com.google.android.flexbox.C0555> list) {
        m2722(c0558, i, i2, i3, i4, -1, list);
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public final void m2745(int i, int i2, com.google.android.flexbox.C0555 c0555, int i3, int i4, boolean z) {
        float f;
        float f2;
        int iMax;
        int iMo2629;
        int i5 = c0555.f2422;
        float f3 = c0555.f2416;
        float f4 = 0.0f;
        if (f3 <= 0.0f || i3 > i5) {
            return;
        }
        float f5 = (i5 - i3) / f3;
        c0555.f2422 = i4 + c0555.f2413;
        if (!z) {
            c0555.f2415 = Integer.MIN_VALUE;
        }
        int i6 = 0;
        boolean z2 = false;
        int i7 = 0;
        float f6 = 0.0f;
        while (i6 < c0555.f2405) {
            int i8 = c0555.f2408 + i6;
            android.view.View reorderedFlexItemAt = this.f2425.getReorderedFlexItemAt(i8);
            if (reorderedFlexItemAt == null || reorderedFlexItemAt.getVisibility() == 8) {
                f = f4;
                f2 = f5;
            } else {
                com.google.android.flexbox.InterfaceC0554 interfaceC0554 = (com.google.android.flexbox.InterfaceC0554) reorderedFlexItemAt.getLayoutParams();
                int flexDirection = this.f2425.getFlexDirection();
                f = f4;
                if (flexDirection == 0 || flexDirection == 1) {
                    int measuredWidth = reorderedFlexItemAt.getMeasuredWidth();
                    long[] jArr = this.f2427;
                    if (jArr != null) {
                        measuredWidth = m2706(jArr[i8]);
                    }
                    int measuredHeight = reorderedFlexItemAt.getMeasuredHeight();
                    long[] jArr2 = this.f2427;
                    f2 = f5;
                    if (jArr2 != null) {
                        measuredHeight = m2714(jArr2[i8]);
                    }
                    if (!this.f2423[i8] && interfaceC0554.mo2623() > f) {
                        float fMo2623 = measuredWidth - (f2 * interfaceC0554.mo2623());
                        if (i6 == c0555.f2405 - 1) {
                            fMo2623 += f6;
                            f6 = f;
                        }
                        int iRound = java.lang.Math.round(fMo2623);
                        if (iRound < interfaceC0554.mo2629()) {
                            iMo2629 = interfaceC0554.mo2629();
                            this.f2423[i8] = true;
                            c0555.f2416 -= interfaceC0554.mo2623();
                            z2 = true;
                        } else {
                            f6 += fMo2623 - iRound;
                            double d = f6;
                            if (d > 1.0d) {
                                iMo2629 = iRound + 1;
                                f6 -= 1.0f;
                            } else if (d < -1.0d) {
                                iMo2629 = iRound - 1;
                                f6 += 1.0f;
                            } else {
                                iMo2629 = iRound;
                            }
                        }
                        int iM2704 = m2704(i2, interfaceC0554, c0555.f2421);
                        int iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(iMo2629, 1073741824);
                        reorderedFlexItemAt.measure(iMakeMeasureSpec, iM2704);
                        int measuredWidth2 = reorderedFlexItemAt.getMeasuredWidth();
                        int measuredHeight2 = reorderedFlexItemAt.getMeasuredHeight();
                        m2716(i8, iMakeMeasureSpec, iM2704, reorderedFlexItemAt);
                        this.f2425.updateViewCache(i8, reorderedFlexItemAt);
                        measuredWidth = measuredWidth2;
                        measuredHeight = measuredHeight2;
                    }
                    int iMax2 = java.lang.Math.max(i7, measuredHeight + interfaceC0554.mo2632() + interfaceC0554.mo2619() + this.f2425.getDecorationLengthCrossAxis(reorderedFlexItemAt));
                    c0555.f2422 += measuredWidth + interfaceC0554.mo2634() + interfaceC0554.mo2633();
                    iMax = iMax2;
                } else {
                    int measuredHeight3 = reorderedFlexItemAt.getMeasuredHeight();
                    long[] jArr3 = this.f2427;
                    if (jArr3 != null) {
                        measuredHeight3 = m2714(jArr3[i8]);
                    }
                    int measuredWidth3 = reorderedFlexItemAt.getMeasuredWidth();
                    long[] jArr4 = this.f2427;
                    if (jArr4 != null) {
                        measuredWidth3 = m2706(jArr4[i8]);
                    }
                    if (!this.f2423[i8] && interfaceC0554.mo2623() > f) {
                        float fMo2624 = measuredHeight3 - (interfaceC0554.mo2623() * f5);
                        if (i6 == c0555.f2405 - 1) {
                            fMo2624 += f6;
                            f6 = f;
                        }
                        int iRound2 = java.lang.Math.round(fMo2624);
                        if (iRound2 < interfaceC0554.mo2627()) {
                            iRound2 = interfaceC0554.mo2627();
                            this.f2423[i8] = true;
                            c0555.f2416 -= interfaceC0554.mo2623();
                            z2 = true;
                        } else {
                            f6 += fMo2624 - iRound2;
                            double d2 = f6;
                            if (d2 > 1.0d) {
                                iRound2++;
                                f6 -= 1.0f;
                            } else if (d2 < -1.0d) {
                                iRound2--;
                                f6 += 1.0f;
                            }
                        }
                        int iM2754 = m2754(i, interfaceC0554, c0555.f2421);
                        int iMakeMeasureSpec2 = android.view.View.MeasureSpec.makeMeasureSpec(iRound2, 1073741824);
                        reorderedFlexItemAt.measure(iM2754, iMakeMeasureSpec2);
                        int measuredWidth4 = reorderedFlexItemAt.getMeasuredWidth();
                        int measuredHeight4 = reorderedFlexItemAt.getMeasuredHeight();
                        m2716(i8, iM2754, iMakeMeasureSpec2, reorderedFlexItemAt);
                        this.f2425.updateViewCache(i8, reorderedFlexItemAt);
                        measuredWidth3 = measuredWidth4;
                        measuredHeight3 = measuredHeight4;
                    }
                    iMax = java.lang.Math.max(i7, measuredWidth3 + interfaceC0554.mo2634() + interfaceC0554.mo2633() + this.f2425.getDecorationLengthCrossAxis(reorderedFlexItemAt));
                    c0555.f2422 += measuredHeight3 + interfaceC0554.mo2632() + interfaceC0554.mo2619();
                    f2 = f5;
                }
                c0555.f2415 = java.lang.Math.max(c0555.f2415, iMax);
                i7 = iMax;
            }
            i6++;
            f5 = f2;
            f4 = f;
        }
        if (!z2 || i5 == c0555.f2422) {
            return;
        }
        m2745(i, i2, c0555, i3, i4, true);
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public final int m2746(com.google.android.flexbox.InterfaceC0554 interfaceC0554, boolean z) {
        return z ? interfaceC0554.mo2619() : interfaceC0554.mo2633();
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final java.util.List<com.google.android.flexbox.C0557.C0559> m2747(int i) {
        java.util.ArrayList arrayList = new java.util.ArrayList(i);
        for (int i2 = 0; i2 < i; i2++) {
            com.google.android.flexbox.InterfaceC0554 interfaceC0554 = (com.google.android.flexbox.InterfaceC0554) this.f2425.getFlexItemAt(i2).getLayoutParams();
            com.google.android.flexbox.C0557.C0559 c0559 = new com.google.android.flexbox.C0557.C0559();
            c0559.f2431 = interfaceC0554.getOrder();
            c0559.f2430 = i2;
            arrayList.add(c0559);
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public final int m2748(com.google.android.flexbox.InterfaceC0554 interfaceC0554, boolean z) {
        return z ? interfaceC0554.mo2634() : interfaceC0554.mo2632();
    }

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public void m2749(android.view.View view, com.google.android.flexbox.C0555 c0555, boolean z, int i, int i2, int i3, int i4) {
        com.google.android.flexbox.InterfaceC0554 interfaceC0554 = (com.google.android.flexbox.InterfaceC0554) view.getLayoutParams();
        int alignItems = this.f2425.getAlignItems();
        if (interfaceC0554.mo2624() != -1) {
            alignItems = interfaceC0554.mo2624();
        }
        int i5 = c0555.f2415;
        if (alignItems != 0) {
            if (alignItems == 1) {
                if (z) {
                    view.layout((i - i5) + view.getMeasuredWidth() + interfaceC0554.mo2634(), i2, (i3 - i5) + view.getMeasuredWidth() + interfaceC0554.mo2634(), i4);
                    return;
                } else {
                    view.layout(((i + i5) - view.getMeasuredWidth()) - interfaceC0554.mo2633(), i2, ((i3 + i5) - view.getMeasuredWidth()) - interfaceC0554.mo2633(), i4);
                    return;
                }
            }
            if (alignItems == 2) {
                android.view.ViewGroup.MarginLayoutParams marginLayoutParams = (android.view.ViewGroup.MarginLayoutParams) view.getLayoutParams();
                int measuredWidth = (((i5 - view.getMeasuredWidth()) + p116.C2458.m8916(marginLayoutParams)) - p116.C2458.m8918(marginLayoutParams)) / 2;
                if (z) {
                    view.layout(i - measuredWidth, i2, i3 - measuredWidth, i4);
                    return;
                } else {
                    view.layout(i + measuredWidth, i2, i3 + measuredWidth, i4);
                    return;
                }
            }
            if (alignItems != 3 && alignItems != 4) {
                return;
            }
        }
        if (z) {
            view.layout(i - interfaceC0554.mo2633(), i2, i3 - interfaceC0554.mo2633(), i4);
        } else {
            view.layout(i + interfaceC0554.mo2634(), i2, i3 + interfaceC0554.mo2634(), i4);
        }
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public void m2750(int i, int i2, int i3) {
        int size;
        int paddingLeft;
        int paddingRight;
        int i4;
        int i5;
        m2711(this.f2425.getFlexItemCount());
        if (i3 >= this.f2425.getFlexItemCount()) {
            return;
        }
        int flexDirection = this.f2425.getFlexDirection();
        int flexDirection2 = this.f2425.getFlexDirection();
        if (flexDirection2 == 0 || flexDirection2 == 1) {
            int mode = android.view.View.MeasureSpec.getMode(i);
            size = android.view.View.MeasureSpec.getSize(i);
            int largestMainSize = this.f2425.getLargestMainSize();
            if (mode != 1073741824) {
                size = java.lang.Math.min(largestMainSize, size);
            }
            paddingLeft = this.f2425.getPaddingLeft();
            paddingRight = this.f2425.getPaddingRight();
        } else {
            if (flexDirection2 != 2 && flexDirection2 != 3) {
                throw new java.lang.IllegalArgumentException("Invalid flex direction: " + flexDirection);
            }
            int mode2 = android.view.View.MeasureSpec.getMode(i2);
            size = android.view.View.MeasureSpec.getSize(i2);
            if (mode2 != 1073741824) {
                size = this.f2425.getLargestMainSize();
            }
            paddingLeft = this.f2425.getPaddingTop();
            paddingRight = this.f2425.getPaddingBottom();
        }
        int i6 = paddingLeft + paddingRight;
        int i7 = size;
        int[] iArr = this.f2424;
        int i8 = iArr != null ? iArr[i3] : 0;
        java.util.List<com.google.android.flexbox.C0555> flexLinesInternal = this.f2425.getFlexLinesInternal();
        int size2 = flexLinesInternal.size();
        while (i8 < size2) {
            com.google.android.flexbox.C0555 c0555 = flexLinesInternal.get(i8);
            int i9 = c0555.f2422;
            if (i9 >= i7 || !c0555.f2419) {
                i4 = i;
                i5 = i2;
                if (i9 > i7 && c0555.f2407) {
                    m2745(i4, i5, c0555, i7, i6, false);
                }
            } else {
                i4 = i;
                i5 = i2;
                m2731(i4, i5, c0555, i7, i6, false);
            }
            i8++;
            i = i4;
            i2 = i5;
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m2751(java.util.List<com.google.android.flexbox.C0555> list, int i) {
        int i2 = this.f2424[i];
        if (i2 == -1) {
            i2 = 0;
        }
        if (list.size() > i2) {
            list.subList(i2, list.size()).clear();
        }
        int[] iArr = this.f2424;
        int length = iArr.length - 1;
        if (i > length) {
            java.util.Arrays.fill(iArr, -1);
        } else {
            java.util.Arrays.fill(iArr, i, length, -1);
        }
        long[] jArr = this.f2426;
        int length2 = jArr.length - 1;
        if (i > length2) {
            java.util.Arrays.fill(jArr, 0L);
        } else {
            java.util.Arrays.fill(jArr, i, length2, 0L);
        }
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public int[] m2752(android.util.SparseIntArray sparseIntArray) {
        int flexItemCount = this.f2425.getFlexItemCount();
        return m2707(flexItemCount, m2747(flexItemCount), sparseIntArray);
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public final boolean m2753(android.view.View view, int i, int i2, int i3, int i4, com.google.android.flexbox.InterfaceC0554 interfaceC0554, int i5, int i6, int i7) {
        if (this.f2425.getFlexWrap() == 0) {
            return false;
        }
        if (interfaceC0554.mo2630()) {
            return true;
        }
        if (i == 0) {
            return false;
        }
        int maxLine = this.f2425.getMaxLine();
        if (maxLine != -1 && maxLine <= i7 + 1) {
            return false;
        }
        int decorationLengthMainAxis = this.f2425.getDecorationLengthMainAxis(view, i5, i6);
        if (decorationLengthMainAxis > 0) {
            i4 += decorationLengthMainAxis;
        }
        return i2 < i3 + i4;
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public final int m2754(int i, com.google.android.flexbox.InterfaceC0554 interfaceC0554, int i2) {
        com.google.android.flexbox.InterfaceC0556 interfaceC0556 = this.f2425;
        int childWidthMeasureSpec = interfaceC0556.getChildWidthMeasureSpec(i, interfaceC0556.getPaddingLeft() + this.f2425.getPaddingRight() + interfaceC0554.mo2634() + interfaceC0554.mo2633() + i2, interfaceC0554.mo2626());
        int size = android.view.View.MeasureSpec.getSize(childWidthMeasureSpec);
        if (size > interfaceC0554.mo2628()) {
            return android.view.View.MeasureSpec.makeMeasureSpec(interfaceC0554.mo2628(), android.view.View.MeasureSpec.getMode(childWidthMeasureSpec));
        }
        return size < interfaceC0554.mo2629() ? android.view.View.MeasureSpec.makeMeasureSpec(interfaceC0554.mo2629(), android.view.View.MeasureSpec.getMode(childWidthMeasureSpec)) : childWidthMeasureSpec;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m2755(com.google.android.flexbox.C0557.C0558 c0558, int i, int i2, int i3, int i4, java.util.List<com.google.android.flexbox.C0555> list) {
        m2722(c0558, i, i2, i3, 0, i4, list);
    }
}
