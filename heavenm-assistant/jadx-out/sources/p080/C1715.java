package p080;

/* JADX INFO: renamed from: Ⲩ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1715 extends p080.C1719 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p080.C1715.C1717[] f8917;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static android.view.MotionEvent.PointerProperties[] f8918;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static android.app.Instrumentation f8919;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static android.view.MotionEvent.PointerCoords[] f8920;

    /* JADX INFO: renamed from: Ⲩ.ⰼ$ᡋ, reason: contains not printable characters */
    public enum EnumC1716 {
        TOUCH_DOWN,
        TOUCH_MOVE,
        TOUCH_UP
    }

    /* JADX INFO: renamed from: Ⲩ.ⰼ$ⰼ, reason: contains not printable characters */
    public static class C1717 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean f8927 = false;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f8925 = 0;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f8926 = 0;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f8928 = 0;
    }

    /* JADX INFO: renamed from: Ⲩ.ⰼ$Ⲩ, reason: contains not printable characters */
    public static /* synthetic */ class C1718 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static final /* synthetic */ int[] f8929;

        static {
            int[] iArr = new int[p080.C1715.EnumC1716.values().length];
            f8929 = iArr;
            try {
                iArr[p080.C1715.EnumC1716.TOUCH_DOWN.ordinal()] = 1;
            } catch (java.lang.NoSuchFieldError unused) {
            }
            try {
                f8929[p080.C1715.EnumC1716.TOUCH_MOVE.ordinal()] = 2;
            } catch (java.lang.NoSuchFieldError unused2) {
            }
            try {
                f8929[p080.C1715.EnumC1716.TOUCH_UP.ordinal()] = 3;
            } catch (java.lang.NoSuchFieldError unused3) {
            }
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static int m6999(int i) {
        int i2 = 0;
        for (int i3 = 0; i3 < i; i3++) {
            if (f8917[i3].f8927) {
                i2++;
            }
        }
        return i2;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public static void m7000(int i, int i2, int i3) {
        m7014();
        if (m7012(i3) != null) {
            int iM7005 = m7005(i3, p080.C1715.EnumC1716.TOUCH_MOVE);
            int iM7010 = m7010();
            m7002();
            m7013(i3, i, i2);
            long jUptimeMillis = android.os.SystemClock.uptimeMillis();
            m7006().sendPointerSync(android.view.MotionEvent.obtain(jUptimeMillis, jUptimeMillis, iM7005, iM7010, f8918, f8920, 0, 0, 0.0f, 0.0f, 0, 0, 0, 0));
        }
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public static void m7001(int i) {
        m7006().sendKeyDownUpSync(i);
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public static void m7002() {
        int iM7010 = m7010();
        if (iM7010 <= 0) {
            return;
        }
        f8918 = new android.view.MotionEvent.PointerProperties[iM7010];
        f8920 = new android.view.MotionEvent.PointerCoords[iM7010];
        int i = 0;
        int i2 = 0;
        while (true) {
            p080.C1715.C1717[] c1717Arr = f8917;
            if (i >= c1717Arr.length) {
                return;
            }
            if (c1717Arr[i].f8927) {
                android.view.MotionEvent.PointerProperties pointerProperties = new android.view.MotionEvent.PointerProperties();
                pointerProperties.id = f8917[i].f8925;
                android.view.MotionEvent.PointerCoords pointerCoords = new android.view.MotionEvent.PointerCoords();
                p080.C1715.C1717 c1717 = f8917[i];
                pointerCoords.x = c1717.f8926;
                pointerCoords.y = c1717.f8928;
                f8918[i2] = pointerProperties;
                f8920[i2] = pointerCoords;
                i2++;
            }
            i++;
        }
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static void m7003(int i, int i2, int i3) {
        m7017(i, i2, 0);
        p080.C1719.m7020(i3);
        m7011(0);
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static int m7004(int i) {
        int i2 = 0;
        while (true) {
            p080.C1715.C1717[] c1717Arr = f8917;
            if (i2 >= c1717Arr.length) {
                return -1;
            }
            p080.C1715.C1717 c1717 = c1717Arr[i2];
            if (c1717.f8927 && c1717.f8925 == i) {
                return i2;
            }
            i2++;
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static int m7005(int i, p080.C1715.EnumC1716 enumC1716) {
        int iM7010 = m7010();
        int iM6999 = m6999(m7004(i));
        int i2 = p080.C1715.C1718.f8929[enumC1716.ordinal()];
        if (i2 == 1) {
            if (iM7010 == 1) {
                return 0;
            }
            return (iM6999 << 8) + 5;
        }
        if (i2 == 2) {
            if (iM7010 == 1) {
                return 2;
            }
            return (iM6999 << 8) + 2;
        }
        if (i2 != 3) {
            return 0;
        }
        if (iM7010 == 1) {
            return 1;
        }
        return (iM6999 << 8) + 6;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static android.app.Instrumentation m7006() {
        if (f8919 == null) {
            f8919 = new android.app.Instrumentation();
        }
        return f8919;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static void m7007(int i, int i2, int i3, int i4, int i5) {
        int i6 = i5 / 11;
        float f = (i3 - i) / 11.0f;
        float f2 = (i4 - i2) / 11.0f;
        m7017(i, i2, 1);
        for (int i7 = 1; i7 <= 11; i7++) {
            float f3 = i7;
            m7000((int) (i + (f3 * f)), (int) (i2 + (f3 * f2)), 1);
            p080.C1719.m7020(i6);
        }
        m7011(1);
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public static void m7008(int i) {
        m7006().sendKeySync(new android.view.KeyEvent(1, i));
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public static void m7009(int i) {
        int i2 = 0;
        while (true) {
            p080.C1715.C1717[] c1717Arr = f8917;
            if (i2 >= c1717Arr.length) {
                return;
            }
            p080.C1715.C1717 c1717 = c1717Arr[i2];
            if (c1717.f8927 && c1717.f8925 == i) {
                c1717.f8927 = false;
                c1717.f8925 = 0;
                c1717.f8926 = 0;
                c1717.f8928 = 0;
                return;
            }
            i2++;
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static int m7010() {
        int i = 0;
        int i2 = 0;
        while (true) {
            p080.C1715.C1717[] c1717Arr = f8917;
            if (i >= c1717Arr.length) {
                return i2;
            }
            if (c1717Arr[i].f8927) {
                i2++;
            }
            i++;
        }
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public static void m7011(int i) {
        m7014();
        long jUptimeMillis = android.os.SystemClock.uptimeMillis();
        if (m7012(i) != null) {
            int iM7005 = m7005(i, p080.C1715.EnumC1716.TOUCH_UP);
            int iM7010 = m7010();
            m7002();
            m7006().sendPointerSync(android.view.MotionEvent.obtain(jUptimeMillis, jUptimeMillis, iM7005, iM7010, f8918, f8920, 0, 0, 0.0f, 0.0f, 0, 0, 0, 0));
            m7009(i);
        }
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static p080.C1715.C1717 m7012(int i) {
        int i2 = 0;
        while (true) {
            p080.C1715.C1717[] c1717Arr = f8917;
            if (i2 >= c1717Arr.length) {
                return null;
            }
            p080.C1715.C1717 c1717 = c1717Arr[i2];
            if (c1717.f8927 && c1717.f8925 == i) {
                return c1717;
            }
            i2++;
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static void m7013(int i, int i2, int i3) {
        int i4 = 0;
        int i5 = 0;
        while (true) {
            p080.C1715.C1717[] c1717Arr = f8917;
            if (i5 < c1717Arr.length) {
                p080.C1715.C1717 c1717 = c1717Arr[i5];
                if (c1717.f8927 && c1717.f8925 == i) {
                    c1717.f8926 = i2;
                    c1717.f8928 = i3;
                    return;
                }
                i5++;
            } else {
                while (true) {
                    p080.C1715.C1717[] c1717Arr2 = f8917;
                    if (i4 >= c1717Arr2.length) {
                        return;
                    }
                    p080.C1715.C1717 c1718 = c1717Arr2[i4];
                    if (!c1718.f8927) {
                        c1718.f8927 = true;
                        c1718.f8925 = i;
                        c1718.f8926 = i2;
                        c1718.f8928 = i3;
                        return;
                    }
                    i4++;
                }
            }
        }
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static void m7014() {
        if (f8917 == null) {
            f8917 = new p080.C1715.C1717[10];
            for (int i = 0; i < f8917.length; i++) {
                p080.C1715.C1717 c1717 = new p080.C1715.C1717();
                c1717.f8927 = false;
                c1717.f8925 = 0;
                c1717.f8926 = 0;
                c1717.f8928 = 0;
                f8917[i] = c1717;
            }
        }
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public static void m7015(int i) {
        m7006().sendKeySync(new android.view.KeyEvent(0, i));
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static void m7016(int i, int i2, int i3, int i4) {
        m7014();
        if (i4 < 200) {
            i4 = 200;
        }
        p080.C1715.C1717 c1717M7012 = m7012(i3);
        if (c1717M7012 != null) {
            int i5 = i4 / 11;
            int i6 = c1717M7012.f8926;
            int i7 = c1717M7012.f8928;
            float f = (i - i6) / 11.0f;
            float f2 = (i2 - i7) / 11.0f;
            for (int i8 = 1; i8 <= 11; i8++) {
                float f3 = i8;
                m7000((int) (i6 + (f * f3)), (int) (i7 + (f3 * f2)), i3);
                p080.C1719.m7020(i5);
            }
        }
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public static void m7017(int i, int i2, int i3) {
        m7014();
        m7013(i3, i, i2);
        long jUptimeMillis = android.os.SystemClock.uptimeMillis();
        int iM7005 = m7005(i3, p080.C1715.EnumC1716.TOUCH_DOWN);
        int iM7010 = m7010();
        m7002();
        m7006().sendPointerSync(android.view.MotionEvent.obtain(jUptimeMillis, jUptimeMillis, iM7005, iM7010, f8918, f8920, 0, 0, 0.0f, 0.0f, 0, 0, 0, 0));
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static void m7018(int i, int i2, int i3, int i4) {
        m7017(i, i2, 1);
        int i5 = i > i3 ? -20 : 20;
        int i6 = i2 <= i4 ? 20 : -20;
        while (true) {
            int i7 = i - i3;
            if (java.lang.Math.abs(i7) < 20 && java.lang.Math.abs(i2 - i4) < 20) {
                m7000(i3, i4, 1);
                p080.C1719.m7020(30);
                m7011(1);
                return;
            } else {
                if (java.lang.Math.abs(i7) >= 20) {
                    i += i5;
                }
                if (java.lang.Math.abs(i2 - i4) >= 20) {
                    i2 += i6;
                }
                m7000(i, i2, 1);
                p080.C1719.m7020(20);
            }
        }
    }
}
