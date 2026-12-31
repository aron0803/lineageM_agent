package p021;

/* JADX INFO: renamed from: ཝ.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1017 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final p137.C2617<java.lang.String, android.graphics.Typeface> f4613 = new p137.C2617<>(16);

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final java.util.concurrent.ExecutorService f4611 = p021.C1011.m4944("fonts-androidx", 10, 10000);

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final java.lang.Object f4612 = new java.lang.Object();

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final p137.C2615<java.lang.String, java.util.ArrayList<p132.InterfaceC2592<p021.C1017.C1022>>> f4614 = new p137.C2615<>();

    /* JADX INFO: renamed from: ཝ.䊌$ᡋ, reason: contains not printable characters */
    public class C1018 implements p132.InterfaceC2592<p021.C1017.C1022> {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ p021.C1008 f4615;

        public C1018(p021.C1008 c1008) {
            this.f4615 = c1008;
        }

        @Override // p132.InterfaceC2592
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void accept(p021.C1017.C1022 c1022) {
            if (c1022 == null) {
                c1022 = new p021.C1017.C1022(-3);
            }
            this.f4615.m4939(c1022);
        }
    }

    /* JADX INFO: renamed from: ཝ.䊌$ⰼ, reason: contains not printable characters */
    public class CallableC1019 implements java.util.concurrent.Callable<p021.C1017.C1022> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.content.Context f4616;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ p021.C1016 f4617;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.String f4618;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ int f4619;

        public CallableC1019(java.lang.String str, android.content.Context context, p021.C1016 c1016, int i) {
            this.f4618 = str;
            this.f4616 = context;
            this.f4617 = c1016;
            this.f4619 = i;
        }

        @Override // java.util.concurrent.Callable
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public p021.C1017.C1022 call() {
            try {
                return p021.C1017.m4953(this.f4618, this.f4616, this.f4617, this.f4619);
            } catch (java.lang.Throwable unused) {
                return new p021.C1017.C1022(-3);
            }
        }
    }

    /* JADX INFO: renamed from: ཝ.䊌$Ⲩ, reason: contains not printable characters */
    public class CallableC1020 implements java.util.concurrent.Callable<p021.C1017.C1022> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.content.Context f4620;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ p021.C1016 f4621;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.String f4622;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ int f4623;

        public CallableC1020(java.lang.String str, android.content.Context context, p021.C1016 c1016, int i) {
            this.f4622 = str;
            this.f4620 = context;
            this.f4621 = c1016;
            this.f4623 = i;
        }

        @Override // java.util.concurrent.Callable
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public p021.C1017.C1022 call() {
            return p021.C1017.m4953(this.f4622, this.f4620, this.f4621, this.f4623);
        }
    }

    /* JADX INFO: renamed from: ཝ.䊌$㷘, reason: contains not printable characters */
    public class C1021 implements p132.InterfaceC2592<p021.C1017.C1022> {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.String f4624;

        public C1021(java.lang.String str) {
            this.f4624 = str;
        }

        @Override // p132.InterfaceC2592
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void accept(p021.C1017.C1022 c1022) {
            synchronized (p021.C1017.f4612) {
                try {
                    p137.C2615<java.lang.String, java.util.ArrayList<p132.InterfaceC2592<p021.C1017.C1022>>> c2615 = p021.C1017.f4614;
                    java.util.ArrayList<p132.InterfaceC2592<p021.C1017.C1022>> arrayList = c2615.get(this.f4624);
                    if (arrayList == null) {
                        return;
                    }
                    c2615.remove(this.f4624);
                    for (int i = 0; i < arrayList.size(); i++) {
                        arrayList.get(i).accept(c1022);
                    }
                } catch (java.lang.Throwable th) {
                    throw th;
                }
            }
        }
    }

    @android.annotation.SuppressLint({"WrongConstant"})
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static int m4952(p021.C1004.C1007 c1007) {
        int i = 1;
        if (c1007.m4938() != 0) {
            return c1007.m4938() != 1 ? -3 : -2;
        }
        p021.C1004.C1005[] c1005ArrM4937 = c1007.m4937();
        if (c1005ArrM4937 != null && c1005ArrM4937.length != 0) {
            i = 0;
            for (p021.C1004.C1005 c1005 : c1005ArrM4937) {
                int iM4929 = c1005.m4929();
                if (iM4929 != 0) {
                    if (iM4929 < 0) {
                        return -3;
                    }
                    return iM4929;
                }
            }
        }
        return i;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static p021.C1017.C1022 m4953(java.lang.String str, android.content.Context context, p021.C1016 c1016, int i) {
        p137.C2617<java.lang.String, android.graphics.Typeface> c2617 = f4613;
        android.graphics.Typeface typefaceM9413 = c2617.m9413(str);
        if (typefaceM9413 != null) {
            return new p021.C1017.C1022(typefaceM9413);
        }
        try {
            p021.C1004.C1007 c1007M4922 = p021.C1002.m4922(context, c1016, null);
            int iM4952 = m4952(c1007M4922);
            if (iM4952 != 0) {
                return new p021.C1017.C1022(iM4952);
            }
            android.graphics.Typeface typefaceM5238 = p029.C1100.m5238(context, null, c1007M4922.m4937(), i);
            if (typefaceM5238 == null) {
                return new p021.C1017.C1022(-3);
            }
            c2617.m9417(str, typefaceM5238);
            return new p021.C1017.C1022(typefaceM5238);
        } catch (android.content.pm.PackageManager.NameNotFoundException unused) {
            return new p021.C1017.C1022(-1);
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.String m4954(p021.C1016 c1016, int i) {
        return c1016.m4950() + "-" + i;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static android.graphics.Typeface m4955(android.content.Context context, p021.C1016 c1016, int i, java.util.concurrent.Executor executor, p021.C1008 c1008) {
        java.lang.String strM4954 = m4954(c1016, i);
        android.graphics.Typeface typefaceM9413 = f4613.m9413(strM4954);
        if (typefaceM9413 != null) {
            c1008.m4939(new p021.C1017.C1022(typefaceM9413));
            return typefaceM9413;
        }
        p021.C1017.C1018 c1018 = new p021.C1017.C1018(c1008);
        synchronized (f4612) {
            try {
                p137.C2615<java.lang.String, java.util.ArrayList<p132.InterfaceC2592<p021.C1017.C1022>>> c2615 = f4614;
                java.util.ArrayList<p132.InterfaceC2592<p021.C1017.C1022>> arrayList = c2615.get(strM4954);
                if (arrayList != null) {
                    arrayList.add(c1018);
                    return null;
                }
                java.util.ArrayList<p132.InterfaceC2592<p021.C1017.C1022>> arrayList2 = new java.util.ArrayList<>();
                arrayList2.add(c1018);
                c2615.put(strM4954, arrayList2);
                p021.C1017.CallableC1019 callableC1019 = new p021.C1017.CallableC1019(strM4954, context, c1016, i);
                if (executor == null) {
                    executor = f4611;
                }
                p021.C1011.m4942(executor, callableC1019, new p021.C1017.C1021(strM4954));
                return null;
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static android.graphics.Typeface m4956(android.content.Context context, p021.C1016 c1016, p021.C1008 c1008, int i, int i2) {
        java.lang.String strM4954 = m4954(c1016, i);
        android.graphics.Typeface typefaceM9413 = f4613.m9413(strM4954);
        if (typefaceM9413 != null) {
            c1008.m4939(new p021.C1017.C1022(typefaceM9413));
            return typefaceM9413;
        }
        if (i2 == -1) {
            p021.C1017.C1022 c1022M4953 = m4953(strM4954, context, c1016, i);
            c1008.m4939(c1022M4953);
            return c1022M4953.f4626;
        }
        try {
            p021.C1017.C1022 c1022 = (p021.C1017.C1022) p021.C1011.m4943(f4611, new p021.C1017.CallableC1020(strM4954, context, c1016, i), i2);
            c1008.m4939(c1022);
            return c1022.f4626;
        } catch (java.lang.InterruptedException unused) {
            c1008.m4939(new p021.C1017.C1022(-3));
            return null;
        }
    }

    /* JADX INFO: renamed from: ཝ.䊌$䊌, reason: contains not printable characters */
    public static final class C1022 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final int f4625;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.graphics.Typeface f4626;

        public C1022(int i) {
            this.f4626 = null;
            this.f4625 = i;
        }

        @android.annotation.SuppressLint({"WrongConstant"})
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean m4961() {
            return this.f4625 == 0;
        }

        @android.annotation.SuppressLint({"WrongConstant"})
        public C1022(android.graphics.Typeface typeface) {
            this.f4626 = typeface;
            this.f4625 = 0;
        }
    }
}
