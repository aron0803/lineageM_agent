package p116;

/* JADX INFO: renamed from: 㳪.㾪, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2488 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final p116.C2488 f11034;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p116.C2488.C2499 f11035;

    /* JADX INFO: renamed from: 㳪.㾪$ᜩ, reason: contains not printable characters */
    public static class C2490 extends p116.C2488.C2489 {
        public C2490(p116.C2488 c2488, android.view.WindowInsets windowInsets) {
            super(c2488, windowInsets);
        }

        @Override // p116.C2488.C2496, p116.C2488.C2499
        public boolean equals(java.lang.Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof p116.C2488.C2490)) {
                return false;
            }
            p116.C2488.C2490 c2490 = (p116.C2488.C2490) obj;
            return java.util.Objects.equals(this.f11055, c2490.f11055) && java.util.Objects.equals(this.f11057, c2490.f11057);
        }

        @Override // p116.C2488.C2499
        public int hashCode() {
            return this.f11055.hashCode();
        }

        @Override // p116.C2488.C2499
        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public p116.C2395 mo8997() {
            return p116.C2395.m8612(this.f11055.getDisplayCutout());
        }

        @Override // p116.C2488.C2499
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public p116.C2488 mo8998() {
            return p116.C2488.m8970(this.f11055.consumeDisplayCutout());
        }

        public C2490(p116.C2488 c2488, p116.C2488.C2490 c2490) {
            super(c2488, c2490);
        }
    }

    /* JADX INFO: renamed from: 㳪.㾪$ᠰ, reason: contains not printable characters */
    public static final class C2491 {
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static int m8999(int i) {
            int iStatusBars;
            int i2 = 0;
            for (int i3 = 1; i3 <= 256; i3 <<= 1) {
                if ((i & i3) != 0) {
                    if (i3 == 1) {
                        iStatusBars = android.view.WindowInsets.Type.statusBars();
                    } else if (i3 == 2) {
                        iStatusBars = android.view.WindowInsets.Type.navigationBars();
                    } else if (i3 == 4) {
                        iStatusBars = android.view.WindowInsets.Type.captionBar();
                    } else if (i3 == 8) {
                        iStatusBars = android.view.WindowInsets.Type.ime();
                    } else if (i3 == 16) {
                        iStatusBars = android.view.WindowInsets.Type.systemGestures();
                    } else if (i3 == 32) {
                        iStatusBars = android.view.WindowInsets.Type.mandatorySystemGestures();
                    } else if (i3 == 64) {
                        iStatusBars = android.view.WindowInsets.Type.tappableElement();
                    } else if (i3 == 128) {
                        iStatusBars = android.view.WindowInsets.Type.displayCutout();
                    }
                    i2 |= iStatusBars;
                }
            }
            return i2;
        }
    }

    /* JADX INFO: renamed from: 㳪.㾪$ⱍ, reason: contains not printable characters */
    public static class C2494 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p029.C1107[] f11044;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final p116.C2488 f11045;

        public C2494() {
            this(new p116.C2488((p116.C2488) null));
        }

        /* JADX INFO: renamed from: ᡋ */
        public p116.C2488 mo9004() {
            throw null;
        }

        /* JADX INFO: renamed from: ⱍ */
        public void mo9005(p029.C1107 c1107) {
            throw null;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final void m9008() {
            p029.C1107[] c1107Arr = this.f11044;
            if (c1107Arr != null) {
                p029.C1107 c1107M8979 = c1107Arr[p116.C2488.C2501.m9029(1)];
                p029.C1107 c1107M89710 = this.f11044[p116.C2488.C2501.m9029(2)];
                if (c1107M89710 == null) {
                    c1107M89710 = this.f11045.m8979(2);
                }
                if (c1107M8979 == null) {
                    c1107M8979 = this.f11045.m8979(1);
                }
                mo9005(p029.C1107.m5256(c1107M8979, c1107M89710));
                p029.C1107 c1107 = this.f11044[p116.C2488.C2501.m9029(16)];
                if (c1107 != null) {
                    mo9010(c1107);
                }
                p029.C1107 c1108 = this.f11044[p116.C2488.C2501.m9029(32)];
                if (c1108 != null) {
                    mo9007(c1108);
                }
                p029.C1107 c1109 = this.f11044[p116.C2488.C2501.m9029(64)];
                if (c1109 != null) {
                    mo9009(c1109);
                }
            }
        }

        /* JADX INFO: renamed from: 㷘 */
        public void mo9006(p029.C1107 c1107) {
            throw null;
        }

        public C2494(p116.C2488 c2488) {
            this.f11045 = c2488;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void mo9007(p029.C1107 c1107) {
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public void mo9009(p029.C1107 c1107) {
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public void mo9010(p029.C1107 c1107) {
        }
    }

    /* JADX INFO: renamed from: 㳪.㾪$Ⲩ, reason: contains not printable characters */
    @android.annotation.SuppressLint({"SoonBlockedPrivateApi"})
    public static class C2495 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static java.lang.reflect.Field f11046;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static java.lang.reflect.Field f11047;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static java.lang.reflect.Field f11048;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public static boolean f11049;

        static {
            try {
                java.lang.reflect.Field declaredField = android.view.View.class.getDeclaredField("mAttachInfo");
                f11048 = declaredField;
                declaredField.setAccessible(true);
                java.lang.Class<?> cls = java.lang.Class.forName("android.view.View$AttachInfo");
                java.lang.reflect.Field declaredField2 = cls.getDeclaredField("mStableInsets");
                f11046 = declaredField2;
                declaredField2.setAccessible(true);
                java.lang.reflect.Field declaredField3 = cls.getDeclaredField("mContentInsets");
                f11047 = declaredField3;
                declaredField3.setAccessible(true);
                f11049 = true;
            } catch (java.lang.ReflectiveOperationException e) {
                e.getMessage();
            }
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static p116.C2488 m9011(android.view.View view) {
            if (f11049 && view.isAttachedToWindow()) {
                try {
                    java.lang.Object obj = f11048.get(view.getRootView());
                    if (obj != null) {
                        android.graphics.Rect rect = (android.graphics.Rect) f11046.get(obj);
                        android.graphics.Rect rect2 = (android.graphics.Rect) f11047.get(obj);
                        if (rect != null && rect2 != null) {
                            p116.C2488 c2488M9002 = new p116.C2488.C2492().m9000(p029.C1107.m5255(rect)).m9001(p029.C1107.m5255(rect2)).m9002();
                            c2488M9002.m8981(c2488M9002);
                            c2488M9002.m8986(view.getRootView());
                            return c2488M9002;
                        }
                    }
                } catch (java.lang.IllegalAccessException e) {
                    e.getMessage();
                }
            }
            return null;
        }
    }

    /* JADX INFO: renamed from: 㳪.㾪$㭈, reason: contains not printable characters */
    public static class C2497 extends p116.C2488.C2500 {

        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public static final p116.C2488 f11060 = p116.C2488.m8970(android.view.WindowInsets.CONSUMED);

        public C2497(p116.C2488 c2488, android.view.WindowInsets windowInsets) {
            super(c2488, windowInsets);
        }

        @Override // p116.C2488.C2496, p116.C2488.C2499
        /* JADX INFO: renamed from: 㫗 */
        public p029.C1107 mo9019(int i) {
            return p029.C1107.m5257(this.f11055.getInsets(p116.C2488.C2491.m8999(i)));
        }

        public C2497(p116.C2488 c2488, p116.C2488.C2497 c2497) {
            super(c2488, c2497);
        }

        @Override // p116.C2488.C2496, p116.C2488.C2499
        /* JADX INFO: renamed from: 㷘 */
        public final void mo9022(android.view.View view) {
        }
    }

    /* JADX INFO: renamed from: 㳪.㾪$䆛, reason: contains not printable characters */
    public static final class C2501 {
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static int m9029(int i) {
            if (i == 1) {
                return 0;
            }
            if (i == 2) {
                return 1;
            }
            if (i == 4) {
                return 2;
            }
            if (i == 8) {
                return 3;
            }
            if (i == 16) {
                return 4;
            }
            if (i == 32) {
                return 5;
            }
            if (i == 64) {
                return 6;
            }
            if (i == 128) {
                return 7;
            }
            if (i == 256) {
                return 8;
            }
            throw new java.lang.IllegalArgumentException("type needs to be >= FIRST and <= LAST, type=" + i);
        }
    }

    /* JADX INFO: renamed from: 㳪.㾪$䊌, reason: contains not printable characters */
    public static class C2502 extends p116.C2488.C2498 {
        public C2502() {
        }

        public C2502(p116.C2488 c2488) {
            super(c2488);
        }
    }

    static {
        if (android.os.Build.VERSION.SDK_INT >= 30) {
            f11034 = p116.C2488.C2497.f11060;
        } else {
            f11034 = p116.C2488.C2499.f11062;
        }
    }

    public C2488(android.view.WindowInsets windowInsets) {
        int i = android.os.Build.VERSION.SDK_INT;
        if (i >= 30) {
            this.f11035 = new p116.C2488.C2497(this, windowInsets);
            return;
        }
        if (i >= 29) {
            this.f11035 = new p116.C2488.C2500(this, windowInsets);
        } else if (i >= 28) {
            this.f11035 = new p116.C2488.C2490(this, windowInsets);
        } else {
            this.f11035 = new p116.C2488.C2489(this, windowInsets);
        }
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static p029.C1107 m8969(p029.C1107 c1107, int i, int i2, int i3, int i4) {
        int iMax = java.lang.Math.max(0, c1107.f4820 - i);
        int iMax2 = java.lang.Math.max(0, c1107.f4818 - i2);
        int iMax3 = java.lang.Math.max(0, c1107.f4819 - i3);
        int iMax4 = java.lang.Math.max(0, c1107.f4821 - i4);
        return (iMax == i && iMax2 == i2 && iMax3 == i3 && iMax4 == i4) ? c1107 : p029.C1107.m5254(iMax, iMax2, iMax3, iMax4);
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public static p116.C2488 m8970(android.view.WindowInsets windowInsets) {
        return m8971(windowInsets, null);
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public static p116.C2488 m8971(android.view.WindowInsets windowInsets, android.view.View view) {
        p116.C2488 c2488 = new p116.C2488((android.view.WindowInsets) p132.C2588.m9306(windowInsets));
        if (view != null && p116.C2415.m8685(view)) {
            c2488.m8981(p116.C2415.m8715(view));
            c2488.m8986(view.getRootView());
        }
        return c2488;
    }

    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof p116.C2488) {
            return p132.C2590.m9314(this.f11035, ((p116.C2488) obj).f11035);
        }
        return false;
    }

    public int hashCode() {
        p116.C2488.C2499 c2499 = this.f11035;
        if (c2499 == null) {
            return 0;
        }
        return c2499.hashCode();
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public p029.C1107 m8972() {
        return this.f11035.mo8992();
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public p116.C2488 m8973(int i, int i2, int i3, int i4) {
        return new p116.C2488.C2492(this).m9001(p029.C1107.m5254(i, i2, i3, i4)).m9002();
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public void m8974(p029.C1107 c1107) {
        this.f11035.mo9023(c1107);
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean m8975() {
        return this.f11035.mo8993();
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int m8976() {
        return this.f11035.mo9021().f4821;
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p116.C2488 m8977() {
        return this.f11035.mo8994();
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p116.C2488 m8978() {
        return this.f11035.mo8995();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p029.C1107 m8979(int i) {
        return this.f11035.mo9019(i);
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p116.C2488 m8980() {
        return this.f11035.mo8998();
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void m8981(p116.C2488 c2488) {
        this.f11035.mo9017(c2488);
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public void m8982(p029.C1107 c1107) {
        this.f11035.mo8996(c1107);
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public p029.C1107 m8983() {
        return this.f11035.mo9026();
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public android.view.WindowInsets m8984() {
        p116.C2488.C2499 c2499 = this.f11035;
        if (c2499 instanceof p116.C2488.C2496) {
            return ((p116.C2488.C2496) c2499).f11055;
        }
        return null;
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int m8985() {
        return this.f11035.mo9021().f4819;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m8986(android.view.View view) {
        this.f11035.mo9022(view);
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public int m8987() {
        return this.f11035.mo9021().f4818;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public void m8988(p029.C1107[] c1107Arr) {
        this.f11035.mo9016(c1107Arr);
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public int m8989() {
        return this.f11035.mo9021().f4820;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public p116.C2488 m8990(int i, int i2, int i3, int i4) {
        return this.f11035.mo9024(i, i2, i3, i4);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public p116.C2395 m8991() {
        return this.f11035.mo8997();
    }

    /* JADX INFO: renamed from: 㳪.㾪$Խ, reason: contains not printable characters */
    public static class C2489 extends p116.C2488.C2496 {

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public p029.C1107 f11036;

        public C2489(p116.C2488 c2488, android.view.WindowInsets windowInsets) {
            super(c2488, windowInsets);
            this.f11036 = null;
        }

        @Override // p116.C2488.C2499
        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public final p029.C1107 mo8992() {
            if (this.f11036 == null) {
                this.f11036 = p029.C1107.m5254(this.f11055.getStableInsetLeft(), this.f11055.getStableInsetTop(), this.f11055.getStableInsetRight(), this.f11055.getStableInsetBottom());
            }
            return this.f11036;
        }

        @Override // p116.C2488.C2499
        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public boolean mo8993() {
            return this.f11055.isConsumed();
        }

        @Override // p116.C2488.C2499
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p116.C2488 mo8994() {
            return p116.C2488.m8970(this.f11055.consumeStableInsets());
        }

        @Override // p116.C2488.C2499
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p116.C2488 mo8995() {
            return p116.C2488.m8970(this.f11055.consumeSystemWindowInsets());
        }

        @Override // p116.C2488.C2499
        /* JADX INFO: renamed from: わ, reason: contains not printable characters */
        public void mo8996(p029.C1107 c1107) {
            this.f11036 = c1107;
        }

        public C2489(p116.C2488 c2488, p116.C2488.C2489 c2489) {
            super(c2488, c2489);
            this.f11036 = null;
            this.f11036 = c2489.f11036;
        }
    }

    /* JADX INFO: renamed from: 㳪.㾪$ⰼ, reason: contains not printable characters */
    public static class C2493 extends p116.C2488.C2494 {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public static boolean f11038 = false;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public static boolean f11039 = false;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public static java.lang.reflect.Constructor<android.view.WindowInsets> f11040;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public static java.lang.reflect.Field f11041;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public android.view.WindowInsets f11042;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public p029.C1107 f11043;

        public C2493() {
            this.f11042 = m9003();
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        private static android.view.WindowInsets m9003() {
            if (!f11039) {
                try {
                    f11041 = android.view.WindowInsets.class.getDeclaredField("CONSUMED");
                } catch (java.lang.ReflectiveOperationException unused) {
                }
                f11039 = true;
            }
            java.lang.reflect.Field field = f11041;
            if (field != null) {
                try {
                    android.view.WindowInsets windowInsets = (android.view.WindowInsets) field.get(null);
                    if (windowInsets != null) {
                        return new android.view.WindowInsets(windowInsets);
                    }
                } catch (java.lang.ReflectiveOperationException unused2) {
                }
            }
            if (!f11038) {
                try {
                    f11040 = android.view.WindowInsets.class.getConstructor(android.graphics.Rect.class);
                } catch (java.lang.ReflectiveOperationException unused3) {
                }
                f11038 = true;
            }
            java.lang.reflect.Constructor<android.view.WindowInsets> constructor = f11040;
            if (constructor != null) {
                try {
                    return constructor.newInstance(new android.graphics.Rect());
                } catch (java.lang.ReflectiveOperationException unused4) {
                }
            }
            return null;
        }

        @Override // p116.C2488.C2494
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p116.C2488 mo9004() {
            m9008();
            p116.C2488 c2488M8970 = p116.C2488.m8970(this.f11042);
            c2488M8970.m8988(this.f11044);
            c2488M8970.m8982(this.f11043);
            return c2488M8970;
        }

        @Override // p116.C2488.C2494
        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public void mo9005(p029.C1107 c1107) {
            android.view.WindowInsets windowInsets = this.f11042;
            if (windowInsets != null) {
                this.f11042 = windowInsets.replaceSystemWindowInsets(c1107.f4820, c1107.f4818, c1107.f4819, c1107.f4821);
            }
        }

        @Override // p116.C2488.C2494
        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public void mo9006(p029.C1107 c1107) {
            this.f11043 = c1107;
        }

        public C2493(p116.C2488 c2488) {
            super(c2488);
            this.f11042 = c2488.m8984();
        }
    }

    /* JADX INFO: renamed from: 㳪.㾪$㷘, reason: contains not printable characters */
    public static class C2498 extends p116.C2488.C2494 {

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final android.view.WindowInsets.Builder f11061;

        public C2498() {
            this.f11061 = p116.C2507.m9034();
        }

        @Override // p116.C2488.C2494
        /* JADX INFO: renamed from: ᡋ */
        public p116.C2488 mo9004() {
            m9008();
            p116.C2488 c2488M8970 = p116.C2488.m8970(this.f11061.build());
            c2488M8970.m8988(this.f11044);
            return c2488M8970;
        }

        @Override // p116.C2488.C2494
        /* JADX INFO: renamed from: ⰼ */
        public void mo9007(p029.C1107 c1107) {
            this.f11061.setMandatorySystemGestureInsets(c1107.m5258());
        }

        @Override // p116.C2488.C2494
        /* JADX INFO: renamed from: ⱍ */
        public void mo9005(p029.C1107 c1107) {
            this.f11061.setSystemWindowInsets(c1107.m5258());
        }

        @Override // p116.C2488.C2494
        /* JADX INFO: renamed from: 㫗 */
        public void mo9009(p029.C1107 c1107) {
            this.f11061.setTappableElementInsets(c1107.m5258());
        }

        @Override // p116.C2488.C2494
        /* JADX INFO: renamed from: 㷘 */
        public void mo9006(p029.C1107 c1107) {
            this.f11061.setStableInsets(c1107.m5258());
        }

        @Override // p116.C2488.C2494
        /* JADX INFO: renamed from: 䊌 */
        public void mo9010(p029.C1107 c1107) {
            this.f11061.setSystemGestureInsets(c1107.m5258());
        }

        public C2498(p116.C2488 c2488) {
            android.view.WindowInsets.Builder builderM9034;
            super(c2488);
            android.view.WindowInsets windowInsetsM8984 = c2488.m8984();
            if (windowInsetsM8984 != null) {
                builderM9034 = p116.C2514.m9040(windowInsetsM8984);
            } else {
                builderM9034 = p116.C2507.m9034();
            }
            this.f11061 = builderM9034;
        }
    }

    /* JADX INFO: renamed from: 㳪.㾪$㫗, reason: contains not printable characters */
    public static class C2496 extends p116.C2488.C2499 {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public static boolean f11050 = false;

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public static java.lang.reflect.Method f11051;

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public static java.lang.reflect.Field f11052;

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public static java.lang.reflect.Field f11053;

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public static java.lang.Class<?> f11054;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final android.view.WindowInsets f11055;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public p116.C2488 f11056;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public p029.C1107 f11057;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public p029.C1107[] f11058;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public p029.C1107 f11059;

        public C2496(p116.C2488 c2488, android.view.WindowInsets windowInsets) {
            super(c2488);
            this.f11059 = null;
            this.f11055 = windowInsets;
        }

        @android.annotation.SuppressLint({"PrivateApi"})
        /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
        private static void m9012() {
            try {
                f11051 = android.view.View.class.getDeclaredMethod("getViewRootImpl", null);
                java.lang.Class<?> cls = java.lang.Class.forName("android.view.View$AttachInfo");
                f11054 = cls;
                f11052 = cls.getDeclaredField("mVisibleInsets");
                f11053 = java.lang.Class.forName("android.view.ViewRootImpl").getDeclaredField("mAttachInfo");
                f11052.setAccessible(true);
                f11053.setAccessible(true);
            } catch (java.lang.ReflectiveOperationException e) {
                e.getMessage();
            }
            f11050 = true;
        }

        /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
        private p029.C1107 m9013() {
            p116.C2488 c2488 = this.f11056;
            return c2488 != null ? c2488.m8972() : p029.C1107.f4817;
        }

        /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
        private p029.C1107 m9014(android.view.View view) {
            if (android.os.Build.VERSION.SDK_INT >= 30) {
                throw new java.lang.UnsupportedOperationException("getVisibleInsets() should not be called on API >= 30. Use WindowInsets.isVisible() instead.");
            }
            if (!f11050) {
                m9012();
            }
            java.lang.reflect.Method method = f11051;
            if (method != null && f11054 != null && f11052 != null) {
                try {
                    java.lang.Object objInvoke = method.invoke(view, null);
                    if (objInvoke == null) {
                        return null;
                    }
                    android.graphics.Rect rect = (android.graphics.Rect) f11052.get(f11053.get(objInvoke));
                    if (rect != null) {
                        return p029.C1107.m5255(rect);
                    }
                    return null;
                } catch (java.lang.ReflectiveOperationException e) {
                    e.getMessage();
                }
            }
            return null;
        }

        @android.annotation.SuppressLint({"WrongConstant"})
        /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
        private p029.C1107 m9015(int i, boolean z) {
            p029.C1107 c1107M5256 = p029.C1107.f4817;
            for (int i2 = 1; i2 <= 256; i2 <<= 1) {
                if ((i & i2) != 0) {
                    c1107M5256 = p029.C1107.m5256(c1107M5256, m9020(i2, z));
                }
            }
            return c1107M5256;
        }

        @Override // p116.C2488.C2499
        public boolean equals(java.lang.Object obj) {
            if (super.equals(obj)) {
                return java.util.Objects.equals(this.f11057, ((p116.C2488.C2496) obj).f11057);
            }
            return false;
        }

        @Override // p116.C2488.C2499
        /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
        public void mo9016(p029.C1107[] c1107Arr) {
            this.f11058 = c1107Arr;
        }

        @Override // p116.C2488.C2499
        /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
        public void mo9017(p116.C2488 c2488) {
            this.f11056 = c2488;
        }

        @Override // p116.C2488.C2499
        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public boolean mo9018() {
            return this.f11055.isRound();
        }

        @Override // p116.C2488.C2499
        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public p029.C1107 mo9019(int i) {
            return m9015(i, false);
        }

        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public p029.C1107 m9020(int i, boolean z) {
            p029.C1107 c1107M8972;
            int i2;
            if (i == 1) {
                return z ? p029.C1107.m5254(0, java.lang.Math.max(m9013().f4818, mo9021().f4818), 0, 0) : p029.C1107.m5254(0, mo9021().f4818, 0, 0);
            }
            if (i == 2) {
                if (z) {
                    p029.C1107 c1107M9013 = m9013();
                    p029.C1107 c1107Mo8992 = mo8992();
                    return p029.C1107.m5254(java.lang.Math.max(c1107M9013.f4820, c1107Mo8992.f4820), 0, java.lang.Math.max(c1107M9013.f4819, c1107Mo8992.f4819), java.lang.Math.max(c1107M9013.f4821, c1107Mo8992.f4821));
                }
                p029.C1107 c1107Mo9021 = mo9021();
                p116.C2488 c2488 = this.f11056;
                c1107M8972 = c2488 != null ? c2488.m8972() : null;
                int iMin = c1107Mo9021.f4821;
                if (c1107M8972 != null) {
                    iMin = java.lang.Math.min(iMin, c1107M8972.f4821);
                }
                return p029.C1107.m5254(c1107Mo9021.f4820, 0, c1107Mo9021.f4819, iMin);
            }
            if (i != 8) {
                if (i == 16) {
                    return mo9028();
                }
                if (i == 32) {
                    return mo9026();
                }
                if (i == 64) {
                    return mo9027();
                }
                if (i != 128) {
                    return p029.C1107.f4817;
                }
                p116.C2488 c2489 = this.f11056;
                p116.C2395 c2395M8991 = c2489 != null ? c2489.m8991() : mo8997();
                return c2395M8991 != null ? p029.C1107.m5254(c2395M8991.m8613(), c2395M8991.m8616(), c2395M8991.m8614(), c2395M8991.m8615()) : p029.C1107.f4817;
            }
            p029.C1107[] c1107Arr = this.f11058;
            c1107M8972 = c1107Arr != null ? c1107Arr[p116.C2488.C2501.m9029(8)] : null;
            if (c1107M8972 != null) {
                return c1107M8972;
            }
            p029.C1107 c1107Mo9022 = mo9021();
            p029.C1107 c1107M9014 = m9013();
            int i3 = c1107Mo9022.f4821;
            if (i3 > c1107M9014.f4821) {
                return p029.C1107.m5254(0, 0, 0, i3);
            }
            p029.C1107 c1107 = this.f11057;
            return (c1107 == null || c1107.equals(p029.C1107.f4817) || (i2 = this.f11057.f4821) <= c1107M9014.f4821) ? p029.C1107.f4817 : p029.C1107.m5254(0, 0, 0, i2);
        }

        @Override // p116.C2488.C2499
        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public final p029.C1107 mo9021() {
            if (this.f11059 == null) {
                this.f11059 = p029.C1107.m5254(this.f11055.getSystemWindowInsetLeft(), this.f11055.getSystemWindowInsetTop(), this.f11055.getSystemWindowInsetRight(), this.f11055.getSystemWindowInsetBottom());
            }
            return this.f11059;
        }

        @Override // p116.C2488.C2499
        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public void mo9022(android.view.View view) {
            p029.C1107 c1107M9014 = m9014(view);
            if (c1107M9014 == null) {
                c1107M9014 = p029.C1107.f4817;
            }
            mo9023(c1107M9014);
        }

        @Override // p116.C2488.C2499
        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public void mo9023(p029.C1107 c1107) {
            this.f11057 = c1107;
        }

        @Override // p116.C2488.C2499
        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public p116.C2488 mo9024(int i, int i2, int i3, int i4) {
            p116.C2488.C2492 c2492 = new p116.C2488.C2492(p116.C2488.m8970(this.f11055));
            c2492.m9001(p116.C2488.m8969(mo9021(), i, i2, i3, i4));
            c2492.m9000(p116.C2488.m8969(mo8992(), i, i2, i3, i4));
            return c2492.m9002();
        }

        @Override // p116.C2488.C2499
        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public void mo9025(p116.C2488 c2488) {
            c2488.m8981(this.f11056);
            c2488.m8974(this.f11057);
        }

        public C2496(p116.C2488 c2488, p116.C2488.C2496 c2496) {
            this(c2488, new android.view.WindowInsets(c2496.f11055));
        }
    }

    /* JADX INFO: renamed from: 㳪.㾪$䅮, reason: contains not printable characters */
    public static class C2500 extends p116.C2488.C2490 {

        /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
        public p029.C1107 f11064;

        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public p029.C1107 f11065;

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public p029.C1107 f11066;

        public C2500(p116.C2488 c2488, android.view.WindowInsets windowInsets) {
            super(c2488, windowInsets);
            this.f11066 = null;
            this.f11065 = null;
            this.f11064 = null;
        }

        @Override // p116.C2488.C2499
        /* JADX INFO: renamed from: Խ */
        public p029.C1107 mo9026() {
            if (this.f11065 == null) {
                this.f11065 = p029.C1107.m5257(this.f11055.getMandatorySystemGestureInsets());
            }
            return this.f11065;
        }

        @Override // p116.C2488.C2499
        /* JADX INFO: renamed from: 㿊 */
        public p029.C1107 mo9027() {
            if (this.f11064 == null) {
                this.f11064 = p029.C1107.m5257(this.f11055.getTappableElementInsets());
            }
            return this.f11064;
        }

        @Override // p116.C2488.C2499
        /* JADX INFO: renamed from: 䅮 */
        public p029.C1107 mo9028() {
            if (this.f11066 == null) {
                this.f11066 = p029.C1107.m5257(this.f11055.getSystemGestureInsets());
            }
            return this.f11066;
        }

        @Override // p116.C2488.C2496, p116.C2488.C2499
        /* JADX INFO: renamed from: 䆛 */
        public p116.C2488 mo9024(int i, int i2, int i3, int i4) {
            return p116.C2488.m8970(this.f11055.inset(i, i2, i3, i4));
        }

        public C2500(p116.C2488 c2488, p116.C2488.C2500 c2500) {
            super(c2488, c2500);
            this.f11066 = null;
            this.f11065 = null;
            this.f11064 = null;
        }

        @Override // p116.C2488.C2489, p116.C2488.C2499
        /* JADX INFO: renamed from: わ */
        public void mo8996(p029.C1107 c1107) {
        }
    }

    /* JADX INFO: renamed from: 㳪.㾪$ᡋ, reason: contains not printable characters */
    public static final class C2492 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final p116.C2488.C2494 f11037;

        public C2492() {
            int i = android.os.Build.VERSION.SDK_INT;
            if (i >= 30) {
                this.f11037 = new p116.C2488.C2502();
            } else if (i >= 29) {
                this.f11037 = new p116.C2488.C2498();
            } else {
                this.f11037 = new p116.C2488.C2493();
            }
        }

        @java.lang.Deprecated
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p116.C2488.C2492 m9000(p029.C1107 c1107) {
            this.f11037.mo9006(c1107);
            return this;
        }

        @java.lang.Deprecated
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p116.C2488.C2492 m9001(p029.C1107 c1107) {
            this.f11037.mo9005(c1107);
            return this;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public p116.C2488 m9002() {
            return this.f11037.mo9004();
        }

        public C2492(p116.C2488 c2488) {
            int i = android.os.Build.VERSION.SDK_INT;
            if (i >= 30) {
                this.f11037 = new p116.C2488.C2502(c2488);
            } else if (i >= 29) {
                this.f11037 = new p116.C2488.C2498(c2488);
            } else {
                this.f11037 = new p116.C2488.C2493(c2488);
            }
        }
    }

    public C2488(p116.C2488 c2488) {
        if (c2488 != null) {
            p116.C2488.C2499 c2499 = c2488.f11035;
            int i = android.os.Build.VERSION.SDK_INT;
            if (i >= 30 && (c2499 instanceof p116.C2488.C2497)) {
                this.f11035 = new p116.C2488.C2497(this, (p116.C2488.C2497) c2499);
            } else if (i >= 29 && (c2499 instanceof p116.C2488.C2500)) {
                this.f11035 = new p116.C2488.C2500(this, (p116.C2488.C2500) c2499);
            } else if (i >= 28 && (c2499 instanceof p116.C2488.C2490)) {
                this.f11035 = new p116.C2488.C2490(this, (p116.C2488.C2490) c2499);
            } else if (c2499 instanceof p116.C2488.C2489) {
                this.f11035 = new p116.C2488.C2489(this, (p116.C2488.C2489) c2499);
            } else if (c2499 instanceof p116.C2488.C2496) {
                this.f11035 = new p116.C2488.C2496(this, (p116.C2488.C2496) c2499);
            } else {
                this.f11035 = new p116.C2488.C2499(this);
            }
            c2499.mo9025(this);
            return;
        }
        this.f11035 = new p116.C2488.C2499(this);
    }

    /* JADX INFO: renamed from: 㳪.㾪$㿊, reason: contains not printable characters */
    public static class C2499 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static final p116.C2488 f11062 = new p116.C2488.C2492().m9002().m8980().m8977().m8978();

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final p116.C2488 f11063;

        public C2499(p116.C2488 c2488) {
            this.f11063 = c2488;
        }

        public boolean equals(java.lang.Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof p116.C2488.C2499)) {
                return false;
            }
            p116.C2488.C2499 c2499 = (p116.C2488.C2499) obj;
            return mo9018() == c2499.mo9018() && mo8993() == c2499.mo8993() && p132.C2590.m9314(mo9021(), c2499.mo9021()) && p132.C2590.m9314(mo8992(), c2499.mo8992()) && p132.C2590.m9314(mo8997(), c2499.mo8997());
        }

        public int hashCode() {
            return p132.C2590.m9312(java.lang.Boolean.valueOf(mo9018()), java.lang.Boolean.valueOf(mo8993()), mo9021(), mo8992(), mo8997());
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public p029.C1107 mo9026() {
            return mo9021();
        }

        /* JADX INFO: renamed from: ᔫ */
        public boolean mo9018() {
            return false;
        }

        /* JADX INFO: renamed from: ᜩ */
        public p029.C1107 mo8992() {
            return p029.C1107.f4817;
        }

        /* JADX INFO: renamed from: ᠰ */
        public boolean mo8993() {
            return false;
        }

        /* JADX INFO: renamed from: ᡋ */
        public p116.C2488 mo8994() {
            return this.f11063;
        }

        /* JADX INFO: renamed from: ⰼ */
        public p116.C2488 mo8995() {
            return this.f11063;
        }

        /* JADX INFO: renamed from: ⱍ */
        public p116.C2395 mo8997() {
            return null;
        }

        /* JADX INFO: renamed from: Ⲩ */
        public p116.C2488 mo8998() {
            return this.f11063;
        }

        /* JADX INFO: renamed from: 㫗 */
        public p029.C1107 mo9019(int i) {
            return p029.C1107.f4817;
        }

        /* JADX INFO: renamed from: 㭈 */
        public p029.C1107 mo9021() {
            return p029.C1107.f4817;
        }

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public p029.C1107 mo9027() {
            return mo9021();
        }

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public p029.C1107 mo9028() {
            return mo9021();
        }

        /* JADX INFO: renamed from: 䆛 */
        public p116.C2488 mo9024(int i, int i2, int i3, int i4) {
            return f11062;
        }

        /* JADX INFO: renamed from: ܓ */
        public void mo9016(p029.C1107[] c1107Arr) {
        }

        /* JADX INFO: renamed from: ฝ */
        public void mo9017(p116.C2488 c2488) {
        }

        /* JADX INFO: renamed from: わ */
        public void mo8996(p029.C1107 c1107) {
        }

        /* JADX INFO: renamed from: 㷘 */
        public void mo9022(android.view.View view) {
        }

        /* JADX INFO: renamed from: 䅗 */
        public void mo9023(p029.C1107 c1107) {
        }

        /* JADX INFO: renamed from: 䊌 */
        public void mo9025(p116.C2488 c2488) {
        }
    }
}
