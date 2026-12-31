package androidx.fragment.app;

/* JADX INFO: renamed from: androidx.fragment.app.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0276 extends androidx.fragment.app.AbstractC0237 {

    /* JADX INFO: renamed from: androidx.fragment.app.ⰼ$Խ, reason: contains not printable characters */
    public class RunnableC0277 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.AbstractC0229 f1227;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f1228;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ android.graphics.Rect f1229;

        public RunnableC0277(androidx.fragment.app.AbstractC0229 abstractC0229, android.view.View view, android.graphics.Rect rect) {
            this.f1227 = abstractC0229;
            this.f1228 = view;
            this.f1229 = rect;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f1227.m1115(this.f1228, this.f1229);
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ⰼ$ᜩ, reason: contains not printable characters */
    public class RunnableC0278 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f1231;

        public RunnableC0278(java.util.ArrayList arrayList) {
            this.f1231 = arrayList;
        }

        @Override // java.lang.Runnable
        public void run() {
            androidx.fragment.app.C0298.m1377(this.f1231, 4);
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ⰼ$ᡋ, reason: contains not printable characters */
    public class RunnableC0279 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ java.util.List f1233;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.AbstractC0237.C0242 f1234;

        public RunnableC0279(java.util.List list, androidx.fragment.app.AbstractC0237.C0242 c0242) {
            this.f1233 = list;
            this.f1234 = c0242;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (this.f1233.contains(this.f1234)) {
                this.f1233.remove(this.f1234);
                androidx.fragment.app.C0276.this.m1333(this.f1234);
            }
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ⰼ$ⰼ, reason: contains not printable characters */
    public class C0280 extends android.animation.AnimatorListenerAdapter {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f1236;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ boolean f1237;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ android.view.ViewGroup f1239;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.AbstractC0237.C0242 f1240;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.C0276.C0284 f1241;

        public C0280(android.view.ViewGroup viewGroup, android.view.View view, boolean z, androidx.fragment.app.AbstractC0237.C0242 c0242, androidx.fragment.app.C0276.C0284 c0284) {
            this.f1239 = viewGroup;
            this.f1236 = view;
            this.f1237 = z;
            this.f1240 = c0242;
            this.f1241 = c0284;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            this.f1239.endViewTransition(this.f1236);
            if (this.f1237) {
                this.f1240.m1155().m1158(this.f1236);
            }
            this.f1241.m1339();
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ⰼ$ⱍ, reason: contains not printable characters */
    public class C0281 implements p129.C2571.InterfaceC2572 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.view.ViewGroup f1242;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.C0276.C0284 f1243;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f1244;

        public C0281(android.view.View view, android.view.ViewGroup viewGroup, androidx.fragment.app.C0276.C0284 c0284) {
            this.f1244 = view;
            this.f1242 = viewGroup;
            this.f1243 = c0284;
        }

        @Override // p129.C2571.InterfaceC2572
        public void onCancel() {
            this.f1244.clearAnimation();
            this.f1242.endViewTransition(this.f1244);
            this.f1243.m1339();
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ⰼ$Ⲩ, reason: contains not printable characters */
    public static /* synthetic */ class C0282 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static final /* synthetic */ int[] f1246;

        static {
            int[] iArr = new int[androidx.fragment.app.AbstractC0237.C0242.EnumC0244.values().length];
            f1246 = iArr;
            try {
                iArr[androidx.fragment.app.AbstractC0237.C0242.EnumC0244.GONE.ordinal()] = 1;
            } catch (java.lang.NoSuchFieldError unused) {
            }
            try {
                f1246[androidx.fragment.app.AbstractC0237.C0242.EnumC0244.INVISIBLE.ordinal()] = 2;
            } catch (java.lang.NoSuchFieldError unused2) {
            }
            try {
                f1246[androidx.fragment.app.AbstractC0237.C0242.EnumC0244.REMOVED.ordinal()] = 3;
            } catch (java.lang.NoSuchFieldError unused3) {
            }
            try {
                f1246[androidx.fragment.app.AbstractC0237.C0242.EnumC0244.VISIBLE.ordinal()] = 4;
            } catch (java.lang.NoSuchFieldError unused4) {
            }
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ⰼ$㫗, reason: contains not printable characters */
    public class RunnableC0283 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.AbstractC0237.C0242 f1247;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.AbstractC0237.C0242 f1248;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ boolean f1250;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final /* synthetic */ p137.C2613 f1251;

        public RunnableC0283(androidx.fragment.app.AbstractC0237.C0242 c0242, androidx.fragment.app.AbstractC0237.C0242 c0243, boolean z, p137.C2613 c2613) {
            this.f1247 = c0242;
            this.f1248 = c0243;
            this.f1250 = z;
            this.f1251 = c2613;
        }

        @Override // java.lang.Runnable
        public void run() {
            androidx.fragment.app.C0298.m1363(this.f1247.m1149(), this.f1248.m1149(), this.f1250, this.f1251, false);
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ⰼ$㭈, reason: contains not printable characters */
    public static class C0284 extends androidx.fragment.app.C0276.C0286 {

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean f1252;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public boolean f1253;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public androidx.fragment.app.C0291.C0296 f1254;

        public C0284(androidx.fragment.app.AbstractC0237.C0242 c0242, p129.C2571 c2571, boolean z) {
            super(c0242, c2571);
            this.f1253 = false;
            this.f1252 = z;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public androidx.fragment.app.C0291.C0296 m1336(android.content.Context context) {
            if (this.f1253) {
                return this.f1254;
            }
            androidx.fragment.app.C0291.C0296 c0296M1348 = androidx.fragment.app.C0291.m1348(context, m1337().m1149(), m1337().m1155() == androidx.fragment.app.AbstractC0237.C0242.EnumC0244.VISIBLE, this.f1252);
            this.f1254 = c0296M1348;
            this.f1253 = true;
            return c0296M1348;
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ⰼ$㷘, reason: contains not printable characters */
    public class C0285 implements p129.C2571.InterfaceC2572 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ android.animation.Animator f1256;

        public C0285(android.animation.Animator animator) {
            this.f1256 = animator;
        }

        @Override // p129.C2571.InterfaceC2572
        public void onCancel() {
            this.f1256.end();
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ⰼ$㿊, reason: contains not printable characters */
    public static class C0286 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p129.C2571 f1257;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final androidx.fragment.app.AbstractC0237.C0242 f1258;

        public C0286(androidx.fragment.app.AbstractC0237.C0242 c0242, p129.C2571 c2571) {
            this.f1258 = c0242;
            this.f1257 = c2571;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public androidx.fragment.app.AbstractC0237.C0242 m1337() {
            return this.f1258;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p129.C2571 m1338() {
            return this.f1257;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m1339() {
            this.f1258.m1153(this.f1257);
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public boolean m1340() {
            androidx.fragment.app.AbstractC0237.C0242.EnumC0244 enumC0244M1156 = androidx.fragment.app.AbstractC0237.C0242.EnumC0244.m1156(this.f1258.m1149().f1002);
            androidx.fragment.app.AbstractC0237.C0242.EnumC0244 enumC0244M1155 = this.f1258.m1155();
            if (enumC0244M1156 == enumC0244M1155) {
                return true;
            }
            androidx.fragment.app.AbstractC0237.C0242.EnumC0244 enumC0244 = androidx.fragment.app.AbstractC0237.C0242.EnumC0244.VISIBLE;
            return (enumC0244M1156 == enumC0244 || enumC0244M1155 == enumC0244) ? false : true;
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ⰼ$䅮, reason: contains not printable characters */
    public class RunnableC0287 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.C0276.C0288 f1259;

        public RunnableC0287(androidx.fragment.app.C0276.C0288 c0288) {
            this.f1259 = c0288;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f1259.m1339();
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ⰼ$䆛, reason: contains not printable characters */
    public static class C0288 extends androidx.fragment.app.C0276.C0286 {

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final java.lang.Object f1261;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final boolean f1262;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final java.lang.Object f1263;

        public C0288(androidx.fragment.app.AbstractC0237.C0242 c0242, p129.C2571 c2571, boolean z, boolean z2) {
            super(c0242, c2571);
            if (c0242.m1155() == androidx.fragment.app.AbstractC0237.C0242.EnumC0244.VISIBLE) {
                this.f1261 = z ? c0242.m1149().m1058() : c0242.m1149().m1037();
                this.f1262 = z ? c0242.m1149().m1074() : c0242.m1149().m1061();
            } else {
                this.f1261 = z ? c0242.m1149().m986() : c0242.m1149().m1018();
                this.f1262 = true;
            }
            if (!z2) {
                this.f1263 = null;
            } else if (z) {
                this.f1263 = c0242.m1149().m1046();
            } else {
                this.f1263 = c0242.m1149().m993();
            }
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public java.lang.Object m1341() {
            return this.f1261;
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public boolean m1342() {
            return this.f1263 != null;
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final androidx.fragment.app.AbstractC0229 m1343(java.lang.Object obj) {
            if (obj == null) {
                return null;
            }
            androidx.fragment.app.AbstractC0229 abstractC0229 = androidx.fragment.app.C0298.f1287;
            if (abstractC0229 != null && abstractC0229.mo1121(obj)) {
                return abstractC0229;
            }
            androidx.fragment.app.AbstractC0229 abstractC02210 = androidx.fragment.app.C0298.f1288;
            if (abstractC02210 != null && abstractC02210.mo1121(obj)) {
                return abstractC02210;
            }
            throw new java.lang.IllegalArgumentException("Transition " + obj + " for fragment " + m1337().m1149() + " is not a valid framework Transition or AndroidX Transition");
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public java.lang.Object m1344() {
            return this.f1263;
        }

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public boolean m1345() {
            return this.f1262;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public androidx.fragment.app.AbstractC0229 m1346() {
            androidx.fragment.app.AbstractC0229 abstractC0229M1343 = m1343(this.f1261);
            androidx.fragment.app.AbstractC0229 abstractC0229M1344 = m1343(this.f1263);
            if (abstractC0229M1343 == null || abstractC0229M1344 == null || abstractC0229M1343 == abstractC0229M1344) {
                return abstractC0229M1343 != null ? abstractC0229M1343 : abstractC0229M1344;
            }
            throw new java.lang.IllegalArgumentException("Mixing framework transitions and AndroidX transitions is not allowed. Fragment " + m1337().m1149() + " returned Transition " + this.f1261 + " which uses a different Transition  type than its shared element transition " + this.f1263);
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ⰼ$䊌, reason: contains not printable characters */
    public class AnimationAnimationListenerC0289 implements android.view.animation.Animation.AnimationListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f1264;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.C0276.C0284 f1265;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ android.view.ViewGroup f1266;

        /* JADX INFO: renamed from: androidx.fragment.app.ⰼ$䊌$Ⲩ, reason: contains not printable characters */
        public class RunnableC0290 implements java.lang.Runnable {
            public RunnableC0290() {
            }

            @Override // java.lang.Runnable
            public void run() {
                androidx.fragment.app.C0276.AnimationAnimationListenerC0289 animationAnimationListenerC0289 = androidx.fragment.app.C0276.AnimationAnimationListenerC0289.this;
                animationAnimationListenerC0289.f1266.endViewTransition(animationAnimationListenerC0289.f1264);
                androidx.fragment.app.C0276.AnimationAnimationListenerC0289.this.f1265.m1339();
            }
        }

        public AnimationAnimationListenerC0289(android.view.ViewGroup viewGroup, android.view.View view, androidx.fragment.app.C0276.C0284 c0284) {
            this.f1266 = viewGroup;
            this.f1264 = view;
            this.f1265 = c0284;
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationEnd(android.view.animation.Animation animation) {
            this.f1266.post(new androidx.fragment.app.C0276.AnimationAnimationListenerC0289.RunnableC0290());
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationRepeat(android.view.animation.Animation animation) {
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationStart(android.view.animation.Animation animation) {
        }
    }

    public C0276(android.view.ViewGroup viewGroup) {
        super(viewGroup);
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public final java.util.Map<androidx.fragment.app.AbstractC0237.C0242, java.lang.Boolean> m1330(java.util.List<androidx.fragment.app.C0276.C0288> list, java.util.List<androidx.fragment.app.AbstractC0237.C0242> list2, boolean z, androidx.fragment.app.AbstractC0237.C0242 c0242, androidx.fragment.app.AbstractC0237.C0242 c0243) {
        java.lang.Object obj;
        java.util.ArrayList<android.view.View> arrayList;
        java.lang.Object objMo1104;
        java.lang.Object objMo1105;
        android.view.View view;
        android.view.View view2;
        java.util.ArrayList<android.view.View> arrayList2;
        java.util.ArrayList arrayList3;
        androidx.fragment.app.AbstractC0237.C0242 c0244;
        android.graphics.Rect rect;
        java.util.ArrayList<android.view.View> arrayList4;
        android.view.View view3;
        int i;
        android.view.View view4;
        androidx.fragment.app.C0276 c0276 = this;
        java.util.HashMap map = new java.util.HashMap();
        androidx.fragment.app.AbstractC0229 abstractC0229 = null;
        for (androidx.fragment.app.C0276.C0288 c0288 : list) {
            if (!c0288.m1340()) {
                androidx.fragment.app.AbstractC0229 abstractC0229M1346 = c0288.m1346();
                if (abstractC0229 == null) {
                    abstractC0229 = abstractC0229M1346;
                } else if (abstractC0229M1346 != null && abstractC0229 != abstractC0229M1346) {
                    throw new java.lang.IllegalArgumentException("Mixing framework transitions and AndroidX transitions is not allowed. Fragment " + c0288.m1337().m1149() + " returned Transition " + c0288.m1341() + " which uses a different Transition  type than other Fragments.");
                }
            }
        }
        if (abstractC0229 == null) {
            for (androidx.fragment.app.C0276.C0288 c0289 : list) {
                map.put(c0289.m1337(), java.lang.Boolean.FALSE);
                c0289.m1339();
            }
        } else {
            android.view.View view5 = new android.view.View(c0276.m1142().getContext());
            android.graphics.Rect rect2 = new android.graphics.Rect();
            java.util.ArrayList<android.view.View> arrayList5 = new java.util.ArrayList<>();
            java.util.ArrayList<android.view.View> arrayList6 = new java.util.ArrayList<>();
            p137.C2613 c2613 = new p137.C2613();
            java.lang.Object obj2 = null;
            android.view.View view6 = null;
            boolean z2 = false;
            for (androidx.fragment.app.C0276.C0288 c02810 : list) {
                if (!c02810.m1342() || c0242 == null || c0243 == null) {
                    rect = rect2;
                    arrayList4 = arrayList5;
                    view3 = view6;
                } else {
                    java.lang.Object objMo1116 = abstractC0229.mo1116(abstractC0229.mo1113(c02810.m1344()));
                    java.util.ArrayList<java.lang.String> arrayListM1023 = c0243.m1149().m1023();
                    java.util.ArrayList<java.lang.String> arrayListM1024 = c0242.m1149().m1023();
                    java.util.ArrayList<java.lang.String> arrayListM976 = c0242.m1149().m976();
                    int i2 = 0;
                    while (i2 < arrayListM976.size()) {
                        int iIndexOf = arrayListM1023.indexOf(arrayListM976.get(i2));
                        java.lang.Object obj3 = objMo1116;
                        if (iIndexOf != -1) {
                            arrayListM1023.set(iIndexOf, arrayListM1024.get(i2));
                        }
                        i2++;
                        objMo1116 = obj3;
                    }
                    java.lang.Object obj4 = objMo1116;
                    java.util.ArrayList<java.lang.String> arrayListM977 = c0243.m1149().m976();
                    if (z == 0) {
                        c0242.m1149().m1030();
                        c0243.m1149().m1057();
                    } else {
                        c0242.m1149().m1057();
                        c0243.m1149().m1030();
                    }
                    int size = arrayListM1023.size();
                    for (int i3 = 0; i3 < size; i3++) {
                        c2613.put(arrayListM1023.get(i3), arrayListM977.get(i3));
                    }
                    p137.C2613<java.lang.String, android.view.View> c2614 = new p137.C2613<>();
                    c0276.m1335(c2614, c0242.m1149().f1002);
                    c2614.m9385(arrayListM1023);
                    c2613.m9385(c2614.keySet());
                    p137.C2613<java.lang.String, android.view.View> c2615 = new p137.C2613<>();
                    c0276.m1335(c2615, c0243.m1149().f1002);
                    c2615.m9385(arrayListM977);
                    c2615.m9385(c2613.values());
                    androidx.fragment.app.C0298.m1356(c2613, c2615);
                    c0276.m1331(c2614, c2613.keySet());
                    c0276.m1331(c2615, c2613.values());
                    if (c2613.isEmpty()) {
                        arrayList5.clear();
                        arrayList6.clear();
                        view5 = view5;
                        rect = rect2;
                        arrayList4 = arrayList5;
                        c2613 = c2613;
                        arrayList6 = arrayList6;
                        obj2 = null;
                    } else {
                        androidx.fragment.app.C0298.m1363(c0243.m1149(), c0242.m1149(), z, c2614, true);
                        view3 = view6;
                        c0276 = this;
                        p116.ViewTreeObserverOnPreDrawListenerC2389.m8607(m1142(), c0276.new RunnableC0283(c0243, c0242, z, c2615));
                        arrayList5.addAll(c2614.values());
                        if (arrayListM1023.isEmpty()) {
                            i = 0;
                        } else {
                            i = 0;
                            android.view.View view7 = c2614.get(arrayListM1023.get(0));
                            abstractC0229.mo1106(obj4, view7);
                            view3 = view7;
                        }
                        arrayList6.addAll(c2615.values());
                        if (!arrayListM977.isEmpty() && (view4 = c2615.get(arrayListM977.get(i))) != null) {
                            p116.ViewTreeObserverOnPreDrawListenerC2389.m8607(c0276.m1142(), c0276.new RunnableC0277(abstractC0229, view4, rect2));
                            z2 = true;
                        }
                        abstractC0229.mo1098(obj4, view5, arrayList5);
                        rect = rect2;
                        abstractC0229.mo1112(obj4, null, null, null, null, obj4, arrayList6);
                        java.lang.Boolean bool = java.lang.Boolean.TRUE;
                        map.put(c0242, bool);
                        map.put(c0243, bool);
                        arrayList4 = arrayList5;
                        obj2 = obj4;
                    }
                    arrayList6 = arrayList6;
                    arrayList5 = arrayList4;
                    c2613 = c2613;
                    view5 = view5;
                    rect2 = rect;
                }
                view6 = view3;
                arrayList6 = arrayList6;
                arrayList5 = arrayList4;
                c2613 = c2613;
                view5 = view5;
                rect2 = rect;
            }
            androidx.fragment.app.AbstractC0237.C0242 c0245 = c0242;
            androidx.fragment.app.AbstractC0237.C0242 c0246 = c0243;
            android.view.View view8 = view5;
            android.graphics.Rect rect3 = rect2;
            java.util.ArrayList<android.view.View> arrayList7 = arrayList5;
            p137.C2613 c2616 = c2613;
            android.view.View view9 = view6;
            java.util.ArrayList<android.view.View> arrayList8 = arrayList6;
            boolean z3 = false;
            java.util.ArrayList arrayList9 = new java.util.ArrayList();
            java.lang.Object obj5 = null;
            java.lang.Object obj6 = null;
            for (androidx.fragment.app.C0276.C0288 c02811 : list) {
                if (c02811.m1340()) {
                    map.put(c02811.m1337(), java.lang.Boolean.FALSE);
                    c02811.m1339();
                } else {
                    java.lang.Object objMo1113 = abstractC0229.mo1113(c02811.m1341());
                    androidx.fragment.app.AbstractC0237.C0242 c0242M1337 = c02811.m1337();
                    boolean z4 = (obj2 == null || !(c0242M1337 == c0245 || c0242M1337 == c0246)) ? z3 : true;
                    if (objMo1113 == null) {
                        if (!z4) {
                            map.put(c0242M1337, java.lang.Boolean.FALSE);
                            c02811.m1339();
                        }
                        view = view8;
                        arrayList = arrayList7;
                        arrayList3 = arrayList9;
                        view2 = view9;
                        arrayList2 = arrayList8;
                    } else {
                        java.util.ArrayList arrayList10 = arrayList9;
                        java.util.ArrayList<android.view.View> arrayList11 = new java.util.ArrayList<>();
                        c0276.m1334(arrayList11, c0242M1337.m1149().f1002);
                        if (z4) {
                            if (c0242M1337 == c0245) {
                                arrayList11.removeAll(arrayList7);
                            } else {
                                arrayList11.removeAll(arrayList8);
                            }
                        }
                        if (arrayList11.isEmpty()) {
                            abstractC0229.mo1110(objMo1113, view8);
                            view = view8;
                            arrayList = arrayList7;
                            objMo1104 = obj5;
                            objMo1105 = obj6;
                            c0244 = c0242M1337;
                            view2 = view9;
                            arrayList3 = arrayList10;
                            arrayList2 = arrayList8;
                            obj = objMo1113;
                        } else {
                            abstractC0229.mo1105(objMo1113, arrayList11);
                            java.util.ArrayList<android.view.View> arrayList12 = arrayList8;
                            obj = objMo1113;
                            arrayList = arrayList7;
                            objMo1104 = obj5;
                            objMo1105 = obj6;
                            view = view8;
                            view2 = view9;
                            arrayList2 = arrayList12;
                            arrayList3 = arrayList10;
                            abstractC0229.mo1112(obj, obj, arrayList11, null, null, null, null);
                            if (c0242M1337.m1155() == androidx.fragment.app.AbstractC0237.C0242.EnumC0244.GONE) {
                                c0244 = c0242M1337;
                                list2.remove(c0244);
                                java.util.ArrayList<android.view.View> arrayList13 = new java.util.ArrayList<>(arrayList11);
                                arrayList13.remove(c0244.m1149().f1002);
                                abstractC0229.mo1101(obj, c0244.m1149().f1002, arrayList13);
                                p116.ViewTreeObserverOnPreDrawListenerC2389.m8607(c0276.m1142(), c0276.new RunnableC0278(arrayList11));
                            } else {
                                c0244 = c0242M1337;
                            }
                        }
                        if (c0244.m1155() == androidx.fragment.app.AbstractC0237.C0242.EnumC0244.VISIBLE) {
                            arrayList3.addAll(arrayList11);
                            if (z2) {
                                abstractC0229.mo1114(obj, rect3);
                            }
                        } else {
                            abstractC0229.mo1106(obj, view2);
                        }
                        map.put(c0244, java.lang.Boolean.TRUE);
                        if (c02811.m1345()) {
                            objMo1104 = abstractC0229.mo1104(objMo1104, obj, null);
                        } else {
                            objMo1105 = abstractC0229.mo1104(objMo1105, obj, null);
                        }
                        obj5 = objMo1104;
                        obj6 = objMo1105;
                    }
                    c0245 = c0242;
                    c0246 = c0243;
                    arrayList9 = arrayList3;
                    arrayList8 = arrayList2;
                    arrayList7 = arrayList;
                    z3 = false;
                    view9 = view2;
                    view8 = view;
                }
            }
            java.util.ArrayList<android.view.View> arrayList14 = arrayList8;
            java.util.ArrayList<android.view.View> arrayList15 = arrayList7;
            java.util.ArrayList arrayList16 = arrayList9;
            java.lang.Object objMo1119 = abstractC0229.mo1119(obj5, obj6, obj2);
            for (androidx.fragment.app.C0276.C0288 c02812 : list) {
                if (!c02812.m1340()) {
                    java.lang.Object objM1341 = c02812.m1341();
                    androidx.fragment.app.AbstractC0237.C0242 c0242M1338 = c02812.m1337();
                    boolean z5 = obj2 != null && (c0242M1338 == c0242 || c0242M1338 == c0243);
                    if (objM1341 != null || z5) {
                        if (p116.C2415.m8656(c0276.m1142())) {
                            abstractC0229.mo1109(c02812.m1337().m1149(), objMo1119, c02812.m1338(), c0276.new RunnableC0287(c02812));
                        } else {
                            if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                                java.util.Objects.toString(c0276.m1142());
                                java.util.Objects.toString(c0242M1338);
                            }
                            c02812.m1339();
                        }
                    }
                }
            }
            if (p116.C2415.m8656(c0276.m1142())) {
                androidx.fragment.app.C0298.m1377(arrayList16, 4);
                java.util.ArrayList<java.lang.String> arrayListM1103 = abstractC0229.m1103(arrayList14);
                abstractC0229.mo1107(c0276.m1142(), objMo1119);
                abstractC0229.m1099(c0276.m1142(), arrayList15, arrayList14, arrayListM1103, c2616);
                androidx.fragment.app.C0298.m1377(arrayList16, 0);
                abstractC0229.mo1120(obj2, arrayList15, arrayList14);
                return map;
            }
        }
        return map;
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public void m1331(p137.C2613<java.lang.String, android.view.View> c2613, java.util.Collection<java.lang.String> collection) {
        java.util.Iterator<java.util.Map.Entry<java.lang.String, android.view.View>> it = c2613.entrySet().iterator();
        while (it.hasNext()) {
            if (!collection.contains(p116.C2415.m8699(it.next().getValue()))) {
                it.remove();
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:27:0x0082  */
    @Override // androidx.fragment.app.AbstractC0237
    /* JADX INFO: renamed from: ⱍ */
    public void mo1134(java.util.List<androidx.fragment.app.AbstractC0237.C0242> list, boolean z) {
        int i;
        androidx.fragment.app.AbstractC0237.C0242 c0242 = null;
        androidx.fragment.app.AbstractC0237.C0242 c0243 = null;
        for (androidx.fragment.app.AbstractC0237.C0242 c0244 : list) {
            androidx.fragment.app.AbstractC0237.C0242.EnumC0244 enumC0244M1156 = androidx.fragment.app.AbstractC0237.C0242.EnumC0244.m1156(c0244.m1149().f1002);
            int i2 = androidx.fragment.app.C0276.C0282.f1246[c0244.m1155().ordinal()];
            if (i2 == 1 || i2 == 2 || i2 == 3) {
                if (enumC0244M1156 == androidx.fragment.app.AbstractC0237.C0242.EnumC0244.VISIBLE && c0242 == null) {
                    c0242 = c0244;
                }
            } else if (i2 == 4 && enumC0244M1156 != androidx.fragment.app.AbstractC0237.C0242.EnumC0244.VISIBLE) {
                c0243 = c0244;
            }
        }
        java.util.List<androidx.fragment.app.C0276.C0284> arrayList = new java.util.ArrayList<>();
        java.util.List<androidx.fragment.app.C0276.C0288> arrayList2 = new java.util.ArrayList<>();
        java.util.ArrayList arrayList3 = new java.util.ArrayList(list);
        java.util.Iterator<androidx.fragment.app.AbstractC0237.C0242> it = list.iterator();
        while (true) {
            i = 0;
            z = false;
            boolean z2 = false;
            if (!it.hasNext()) {
                break;
            }
            androidx.fragment.app.AbstractC0237.C0242 next = it.next();
            p129.C2571 c2571 = new p129.C2571();
            next.m1154(c2571);
            arrayList.add(new androidx.fragment.app.C0276.C0284(next, c2571, z));
            p129.C2571 c2572 = new p129.C2571();
            next.m1154(c2572);
            if (z) {
                if (next == c0242) {
                    z2 = true;
                }
            } else if (next == c0243) {
                z2 = true;
            }
            arrayList2.add(new androidx.fragment.app.C0276.C0288(next, c2572, z, z2));
            next.m1150(new androidx.fragment.app.C0276.RunnableC0279(arrayList3, next));
        }
        java.util.Map<androidx.fragment.app.AbstractC0237.C0242, java.lang.Boolean> mapM1330 = m1330(arrayList2, arrayList3, z, c0242, c0243);
        m1332(arrayList, arrayList3, mapM1330.containsValue(java.lang.Boolean.TRUE), mapM1330);
        int size = arrayList3.size();
        while (i < size) {
            java.lang.Object obj = arrayList3.get(i);
            i++;
            m1333((androidx.fragment.app.AbstractC0237.C0242) obj);
        }
        arrayList3.clear();
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public final void m1332(java.util.List<androidx.fragment.app.C0276.C0284> list, java.util.List<androidx.fragment.app.AbstractC0237.C0242> list2, boolean z, java.util.Map<androidx.fragment.app.AbstractC0237.C0242, java.lang.Boolean> map) {
        android.view.ViewGroup viewGroupM1142 = m1142();
        android.content.Context context = viewGroupM1142.getContext();
        java.util.ArrayList arrayList = new java.util.ArrayList();
        int i = 0;
        boolean z2 = false;
        for (androidx.fragment.app.C0276.C0284 c0284 : list) {
            if (c0284.m1340()) {
                c0284.m1339();
            } else {
                androidx.fragment.app.C0291.C0296 c0296M1336 = c0284.m1336(context);
                if (c0296M1336 == null) {
                    c0284.m1339();
                } else {
                    android.animation.Animator animator = c0296M1336.f1280;
                    if (animator == null) {
                        arrayList.add(c0284);
                    } else {
                        androidx.fragment.app.AbstractC0237.C0242 c0242M1337 = c0284.m1337();
                        androidx.fragment.app.Fragment fragmentM1149 = c0242M1337.m1149();
                        if (java.lang.Boolean.TRUE.equals(map.get(c0242M1337))) {
                            if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                                java.util.Objects.toString(fragmentM1149);
                            }
                            c0284.m1339();
                        } else {
                            boolean z3 = c0242M1337.m1155() == androidx.fragment.app.AbstractC0237.C0242.EnumC0244.GONE;
                            if (z3) {
                                list2.remove(c0242M1337);
                            }
                            android.view.View view = fragmentM1149.f1002;
                            viewGroupM1142.startViewTransition(view);
                            animator.addListener(new androidx.fragment.app.C0276.C0280(viewGroupM1142, view, z3, c0242M1337, c0284));
                            animator.setTarget(view);
                            animator.start();
                            c0284.m1338().m9279(new androidx.fragment.app.C0276.C0285(animator));
                            z2 = true;
                        }
                    }
                }
            }
        }
        int size = arrayList.size();
        while (i < size) {
            java.lang.Object obj = arrayList.get(i);
            i++;
            androidx.fragment.app.C0276.C0284 c0285 = (androidx.fragment.app.C0276.C0284) obj;
            androidx.fragment.app.AbstractC0237.C0242 c0242M1338 = c0285.m1337();
            androidx.fragment.app.Fragment fragmentM11410 = c0242M1338.m1149();
            if (z) {
                if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                    java.util.Objects.toString(fragmentM11410);
                }
                c0285.m1339();
            } else if (z2) {
                if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                    java.util.Objects.toString(fragmentM11410);
                }
                c0285.m1339();
            } else {
                android.view.View view2 = fragmentM11410.f1002;
                android.view.animation.Animation animation = (android.view.animation.Animation) p132.C2588.m9306(((androidx.fragment.app.C0291.C0296) p132.C2588.m9306(c0285.m1336(context))).f1281);
                if (c0242M1338.m1155() != androidx.fragment.app.AbstractC0237.C0242.EnumC0244.REMOVED) {
                    view2.startAnimation(animation);
                    c0285.m1339();
                } else {
                    viewGroupM1142.startViewTransition(view2);
                    androidx.fragment.app.C0291.RunnableC0297 runnableC0297 = new androidx.fragment.app.C0291.RunnableC0297(animation, viewGroupM1142, view2);
                    runnableC0297.setAnimationListener(new androidx.fragment.app.C0276.AnimationAnimationListenerC0289(viewGroupM1142, view2, c0285));
                    view2.startAnimation(runnableC0297);
                }
                c0285.m1338().m9279(new androidx.fragment.app.C0276.C0281(view2, viewGroupM1142, c0285));
            }
        }
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void m1333(androidx.fragment.app.AbstractC0237.C0242 c0242) {
        c0242.m1155().m1158(c0242.m1149().f1002);
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public void m1334(java.util.ArrayList<android.view.View> arrayList, android.view.View view) {
        if (!(view instanceof android.view.ViewGroup)) {
            if (arrayList.contains(view)) {
                return;
            }
            arrayList.add(view);
            return;
        }
        android.view.ViewGroup viewGroup = (android.view.ViewGroup) view;
        if (p116.C2404.m8623(viewGroup)) {
            if (arrayList.contains(view)) {
                return;
            }
            arrayList.add(viewGroup);
            return;
        }
        int childCount = viewGroup.getChildCount();
        for (int i = 0; i < childCount; i++) {
            android.view.View childAt = viewGroup.getChildAt(i);
            if (childAt.getVisibility() == 0) {
                m1334(arrayList, childAt);
            }
        }
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public void m1335(java.util.Map<java.lang.String, android.view.View> map, android.view.View view) {
        java.lang.String strM8699 = p116.C2415.m8699(view);
        if (strM8699 != null) {
            map.put(strM8699, view);
        }
        if (view instanceof android.view.ViewGroup) {
            android.view.ViewGroup viewGroup = (android.view.ViewGroup) view;
            int childCount = viewGroup.getChildCount();
            for (int i = 0; i < childCount; i++) {
                android.view.View childAt = viewGroup.getChildAt(i);
                if (childAt.getVisibility() == 0) {
                    m1335(map, childAt);
                }
            }
        }
    }
}
