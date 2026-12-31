package p036;

/* JADX INFO: renamed from: ᓕ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1177 {

    /* JADX INFO: renamed from: ᓕ.ᡋ$ᡋ, reason: contains not printable characters */
    public interface InterfaceC1178<T, V> {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        int mo5577(T t);

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        V mo5578(T t, int i);
    }

    /* JADX INFO: renamed from: ᓕ.ᡋ$ⰼ, reason: contains not printable characters */
    public static class C1179<T> implements java.util.Comparator<T> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final android.graphics.Rect f5085 = new android.graphics.Rect();

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final android.graphics.Rect f5086 = new android.graphics.Rect();

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final boolean f5087;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final p036.C1177.InterfaceC1180<T> f5088;

        public C1179(boolean z, p036.C1177.InterfaceC1180<T> interfaceC1180) {
            this.f5087 = z;
            this.f5088 = interfaceC1180;
        }

        @Override // java.util.Comparator
        public int compare(T t, T t2) {
            android.graphics.Rect rect = this.f5085;
            android.graphics.Rect rect2 = this.f5086;
            this.f5088.mo5579(t, rect);
            this.f5088.mo5579(t2, rect2);
            int i = rect.top;
            int i2 = rect2.top;
            if (i < i2) {
                return -1;
            }
            if (i > i2) {
                return 1;
            }
            int i3 = rect.left;
            int i4 = rect2.left;
            if (i3 < i4) {
                return this.f5087 ? 1 : -1;
            }
            if (i3 > i4) {
                return this.f5087 ? -1 : 1;
            }
            int i5 = rect.bottom;
            int i6 = rect2.bottom;
            if (i5 < i6) {
                return -1;
            }
            if (i5 > i6) {
                return 1;
            }
            int i7 = rect.right;
            int i8 = rect2.right;
            if (i7 < i8) {
                return this.f5087 ? 1 : -1;
            }
            if (i7 > i8) {
                return this.f5087 ? -1 : 1;
            }
            return 0;
        }
    }

    /* JADX INFO: renamed from: ᓕ.ᡋ$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC1180<T> {
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        void mo5579(T t, android.graphics.Rect rect);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static boolean m5562(int i, android.graphics.Rect rect, android.graphics.Rect rect2, android.graphics.Rect rect3) {
        if (!m5564(rect, rect2, i)) {
            return false;
        }
        if (m5564(rect, rect3, i) && !m5569(i, rect, rect2, rect3)) {
            return !m5569(i, rect, rect3, rect2) && m5570(m5571(i, rect, rect2), m5563(i, rect, rect2)) < m5570(m5571(i, rect, rect3), m5563(i, rect, rect3));
        }
        return true;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public static int m5563(int i, android.graphics.Rect rect, android.graphics.Rect rect2) {
        if (i != 17) {
            if (i != 33) {
                if (i != 66) {
                    if (i != 130) {
                        throw new java.lang.IllegalArgumentException("direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
                    }
                }
            }
            return java.lang.Math.abs((rect.left + (rect.width() / 2)) - (rect2.left + (rect2.width() / 2)));
        }
        return java.lang.Math.abs((rect.top + (rect.height() / 2)) - (rect2.top + (rect2.height() / 2)));
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static boolean m5564(android.graphics.Rect rect, android.graphics.Rect rect2, int i) {
        if (i == 17) {
            int i2 = rect.right;
            int i3 = rect2.right;
            return (i2 > i3 || rect.left >= i3) && rect.left > rect2.left;
        }
        if (i == 33) {
            int i4 = rect.bottom;
            int i5 = rect2.bottom;
            return (i4 > i5 || rect.top >= i5) && rect.top > rect2.top;
        }
        if (i == 66) {
            int i6 = rect.left;
            int i7 = rect2.left;
            return (i6 < i7 || rect.right <= i7) && rect.right < rect2.right;
        }
        if (i != 130) {
            throw new java.lang.IllegalArgumentException("direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
        }
        int i8 = rect.top;
        int i9 = rect2.top;
        return (i8 < i9 || rect.bottom <= i9) && rect.bottom < rect2.bottom;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static int m5565(int i, android.graphics.Rect rect, android.graphics.Rect rect2) {
        int i2;
        int i3;
        if (i == 17) {
            i2 = rect.left;
            i3 = rect2.left;
        } else if (i == 33) {
            i2 = rect.top;
            i3 = rect2.top;
        } else if (i == 66) {
            i2 = rect2.right;
            i3 = rect.right;
        } else {
            if (i != 130) {
                throw new java.lang.IllegalArgumentException("direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
            }
            i2 = rect2.bottom;
            i3 = rect.bottom;
        }
        return i2 - i3;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m5566(int i, android.graphics.Rect rect, android.graphics.Rect rect2) {
        if (i != 17) {
            if (i != 33) {
                if (i != 66) {
                    if (i != 130) {
                        throw new java.lang.IllegalArgumentException("direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
                    }
                }
            }
            return rect2.right >= rect.left && rect2.left <= rect.right;
        }
        return rect2.bottom >= rect.top && rect2.top <= rect.bottom;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static <L, T> T m5567(L l, p036.C1177.InterfaceC1178<L, T> interfaceC1178, p036.C1177.InterfaceC1180<T> interfaceC1180, T t, android.graphics.Rect rect, int i) {
        android.graphics.Rect rect2 = new android.graphics.Rect(rect);
        if (i == 17) {
            rect2.offset(rect.width() + 1, 0);
        } else if (i == 33) {
            rect2.offset(0, rect.height() + 1);
        } else if (i == 66) {
            rect2.offset(-(rect.width() + 1), 0);
        } else {
            if (i != 130) {
                throw new java.lang.IllegalArgumentException("direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
            }
            rect2.offset(0, -(rect.height() + 1));
        }
        int iMo5577 = interfaceC1178.mo5577(l);
        android.graphics.Rect rect3 = new android.graphics.Rect();
        T t2 = null;
        for (int i2 = 0; i2 < iMo5577; i2++) {
            T tMo5578 = interfaceC1178.mo5578(l, i2);
            if (tMo5578 != t) {
                interfaceC1180.mo5579(tMo5578, rect3);
                if (m5562(i, rect, rect3, rect2)) {
                    rect2.set(rect3);
                    t2 = tMo5578;
                }
            }
        }
        return t2;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static <T> T m5568(T t, java.util.ArrayList<T> arrayList, boolean z) {
        int size = arrayList.size();
        int iIndexOf = (t == null ? size : arrayList.indexOf(t)) - 1;
        if (iIndexOf >= 0) {
            return arrayList.get(iIndexOf);
        }
        if (!z || size <= 0) {
            return null;
        }
        return arrayList.get(size - 1);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static boolean m5569(int i, android.graphics.Rect rect, android.graphics.Rect rect2, android.graphics.Rect rect3) {
        boolean zM5566 = m5566(i, rect, rect2);
        if (m5566(i, rect, rect3) || !zM5566) {
            return false;
        }
        return !m5574(i, rect, rect3) || i == 17 || i == 66 || m5571(i, rect, rect2) < m5575(i, rect, rect3);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static int m5570(int i, int i2) {
        return (i * 13 * i) + (i2 * i2);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static int m5571(int i, android.graphics.Rect rect, android.graphics.Rect rect2) {
        return java.lang.Math.max(0, m5573(i, rect, rect2));
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static <L, T> T m5572(L l, p036.C1177.InterfaceC1178<L, T> interfaceC1178, p036.C1177.InterfaceC1180<T> interfaceC1180, T t, int i, boolean z, boolean z2) {
        int iMo5577 = interfaceC1178.mo5577(l);
        java.util.ArrayList arrayList = new java.util.ArrayList(iMo5577);
        for (int i2 = 0; i2 < iMo5577; i2++) {
            arrayList.add(interfaceC1178.mo5578(l, i2));
        }
        java.util.Collections.sort(arrayList, new p036.C1177.C1179(z, interfaceC1180));
        if (i == 1) {
            return (T) m5568(t, arrayList, z2);
        }
        if (i == 2) {
            return (T) m5576(t, arrayList, z2);
        }
        throw new java.lang.IllegalArgumentException("direction must be one of {FOCUS_FORWARD, FOCUS_BACKWARD}.");
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static int m5573(int i, android.graphics.Rect rect, android.graphics.Rect rect2) {
        int i2;
        int i3;
        if (i == 17) {
            i2 = rect.left;
            i3 = rect2.right;
        } else if (i == 33) {
            i2 = rect.top;
            i3 = rect2.bottom;
        } else if (i == 66) {
            i2 = rect2.left;
            i3 = rect.right;
        } else {
            if (i != 130) {
                throw new java.lang.IllegalArgumentException("direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
            }
            i2 = rect2.top;
            i3 = rect.bottom;
        }
        return i2 - i3;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static boolean m5574(int i, android.graphics.Rect rect, android.graphics.Rect rect2) {
        if (i == 17) {
            return rect.left >= rect2.right;
        }
        if (i == 33) {
            return rect.top >= rect2.bottom;
        }
        if (i == 66) {
            return rect.right <= rect2.left;
        }
        if (i == 130) {
            return rect.bottom <= rect2.top;
        }
        throw new java.lang.IllegalArgumentException("direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public static int m5575(int i, android.graphics.Rect rect, android.graphics.Rect rect2) {
        return java.lang.Math.max(1, m5565(i, rect, rect2));
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static <T> T m5576(T t, java.util.ArrayList<T> arrayList, boolean z) {
        int size = arrayList.size();
        int iLastIndexOf = (t == null ? -1 : arrayList.lastIndexOf(t)) + 1;
        if (iLastIndexOf < size) {
            return arrayList.get(iLastIndexOf);
        }
        if (!z || size <= 0) {
            return null;
        }
        return arrayList.get(0);
    }
}
