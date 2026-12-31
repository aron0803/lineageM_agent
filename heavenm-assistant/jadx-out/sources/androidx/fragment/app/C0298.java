package androidx.fragment.app;

/* JADX INFO: renamed from: androidx.fragment.app.ⲏ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0298 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final int[] f1289 = {0, 3, 0, 1, 5, 4, 7, 6, 9, 8, 10};

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final androidx.fragment.app.AbstractC0229 f1287 = new androidx.fragment.app.C0246();

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final androidx.fragment.app.AbstractC0229 f1288 = m1364();

    /* JADX INFO: renamed from: androidx.fragment.app.ⲏ$Խ, reason: contains not printable characters */
    public static class C0299 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public boolean f1290;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public androidx.fragment.app.C0307 f1291;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public androidx.fragment.app.C0307 f1292;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public androidx.fragment.app.Fragment f1293;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public androidx.fragment.app.Fragment f1294;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public boolean f1295;
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ⲏ$ᡋ, reason: contains not printable characters */
    public class RunnableC0300 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f1296;

        public RunnableC0300(java.util.ArrayList arrayList) {
            this.f1296 = arrayList;
        }

        @Override // java.lang.Runnable
        public void run() {
            androidx.fragment.app.C0298.m1377(this.f1296, 4);
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ⲏ$ⰼ, reason: contains not printable characters */
    public class RunnableC0301 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.C0298.InterfaceC0304 f1297;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.Fragment f1298;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ p129.C2571 f1299;

        public RunnableC0301(androidx.fragment.app.C0298.InterfaceC0304 interfaceC0304, androidx.fragment.app.Fragment fragment, p129.C2571 c2571) {
            this.f1297 = interfaceC0304;
            this.f1298 = fragment;
            this.f1299 = c2571;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f1297.mo1308(this.f1298, this.f1299);
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ⲏ$ⱍ, reason: contains not printable characters */
    public class RunnableC0302 implements java.lang.Runnable {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.Fragment f1300;

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.Fragment f1301;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.AbstractC0229 f1302;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ p137.C2613 f1303;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f1304;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f1305;

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f1306;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ java.lang.Object f1307;

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public final /* synthetic */ java.lang.Object f1308;

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public final /* synthetic */ boolean f1309;

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public final /* synthetic */ android.graphics.Rect f1310;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.C0298.C0299 f1311;

        public RunnableC0302(androidx.fragment.app.AbstractC0229 abstractC0229, p137.C2613 c2613, java.lang.Object obj, androidx.fragment.app.C0298.C0299 c0299, java.util.ArrayList arrayList, android.view.View view, androidx.fragment.app.Fragment fragment, androidx.fragment.app.Fragment fragment2, boolean z, java.util.ArrayList arrayList2, java.lang.Object obj2, android.graphics.Rect rect) {
            this.f1302 = abstractC0229;
            this.f1303 = c2613;
            this.f1307 = obj;
            this.f1311 = c0299;
            this.f1304 = arrayList;
            this.f1305 = view;
            this.f1300 = fragment;
            this.f1301 = fragment2;
            this.f1309 = z;
            this.f1306 = arrayList2;
            this.f1308 = obj2;
            this.f1310 = rect;
        }

        @Override // java.lang.Runnable
        public void run() {
            p137.C2613<java.lang.String, android.view.View> c2613M1352 = androidx.fragment.app.C0298.m1352(this.f1302, this.f1303, this.f1307, this.f1311);
            if (c2613M1352 != null) {
                this.f1304.addAll(c2613M1352.values());
                this.f1304.add(this.f1305);
            }
            androidx.fragment.app.C0298.m1363(this.f1300, this.f1301, this.f1309, c2613M1352, false);
            java.lang.Object obj = this.f1307;
            if (obj != null) {
                this.f1302.mo1120(obj, this.f1306, this.f1304);
                android.view.View viewM1366 = androidx.fragment.app.C0298.m1366(c2613M1352, this.f1311, this.f1308, this.f1309);
                if (viewM1366 != null) {
                    this.f1302.m1115(viewM1366, this.f1310);
                }
            }
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ⲏ$Ⲩ, reason: contains not printable characters */
    public class RunnableC0303 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.C0298.InterfaceC0304 f1312;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.Fragment f1313;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ p129.C2571 f1314;

        public RunnableC0303(androidx.fragment.app.C0298.InterfaceC0304 interfaceC0304, androidx.fragment.app.Fragment fragment, p129.C2571 c2571) {
            this.f1312 = interfaceC0304;
            this.f1313 = fragment;
            this.f1314 = c2571;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f1312.mo1308(this.f1313, this.f1314);
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ⲏ$㫗, reason: contains not printable characters */
    public interface InterfaceC0304 {
        /* JADX INFO: renamed from: ᡋ */
        void mo1308(androidx.fragment.app.Fragment fragment, p129.C2571 c2571);

        /* JADX INFO: renamed from: Ⲩ */
        void mo1309(androidx.fragment.app.Fragment fragment, p129.C2571 c2571);
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ⲏ$㷘, reason: contains not printable characters */
    public class RunnableC0305 implements java.lang.Runnable {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f1315;

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.Object f1316;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.Object f1317;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.AbstractC0229 f1318;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f1319;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f1320;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f1321;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.Fragment f1322;

        public RunnableC0305(java.lang.Object obj, androidx.fragment.app.AbstractC0229 abstractC0229, android.view.View view, androidx.fragment.app.Fragment fragment, java.util.ArrayList arrayList, java.util.ArrayList arrayList2, java.util.ArrayList arrayList3, java.lang.Object obj2) {
            this.f1317 = obj;
            this.f1318 = abstractC0229;
            this.f1321 = view;
            this.f1322 = fragment;
            this.f1319 = arrayList;
            this.f1320 = arrayList2;
            this.f1315 = arrayList3;
            this.f1316 = obj2;
        }

        @Override // java.lang.Runnable
        public void run() {
            java.lang.Object obj = this.f1317;
            if (obj != null) {
                this.f1318.mo1100(obj, this.f1321);
                this.f1320.addAll(androidx.fragment.app.C0298.m1370(this.f1318, this.f1317, this.f1322, this.f1319, this.f1321));
            }
            if (this.f1315 != null) {
                if (this.f1316 != null) {
                    java.util.ArrayList<android.view.View> arrayList = new java.util.ArrayList<>();
                    arrayList.add(this.f1321);
                    this.f1318.mo1117(this.f1316, this.f1315, arrayList);
                }
                this.f1315.clear();
                this.f1315.add(this.f1321);
            }
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ⲏ$䊌, reason: contains not printable characters */
    public class RunnableC0306 implements java.lang.Runnable {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public final /* synthetic */ android.graphics.Rect f1323;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.Fragment f1324;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.Fragment f1325;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f1326;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.AbstractC0229 f1327;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ boolean f1328;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final /* synthetic */ p137.C2613 f1329;

        public RunnableC0306(androidx.fragment.app.Fragment fragment, androidx.fragment.app.Fragment fragment2, boolean z, p137.C2613 c2613, android.view.View view, androidx.fragment.app.AbstractC0229 abstractC0229, android.graphics.Rect rect) {
            this.f1324 = fragment;
            this.f1325 = fragment2;
            this.f1328 = z;
            this.f1329 = c2613;
            this.f1326 = view;
            this.f1327 = abstractC0229;
            this.f1323 = rect;
        }

        @Override // java.lang.Runnable
        public void run() {
            androidx.fragment.app.C0298.m1363(this.f1324, this.f1325, this.f1328, this.f1329, false);
            android.view.View view = this.f1326;
            if (view != null) {
                this.f1327.m1115(view, this.f1323);
            }
        }
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public static void m1351(androidx.fragment.app.AbstractC0229 abstractC0229, java.lang.Object obj, java.lang.Object obj2, p137.C2613<java.lang.String, android.view.View> c2613, boolean z, androidx.fragment.app.C0307 c0307) {
        java.util.ArrayList<java.lang.String> arrayList = c0307.f1201;
        if (arrayList == null || arrayList.isEmpty()) {
            return;
        }
        android.view.View view = c2613.get(z ? c0307.f1215.get(0) : c0307.f1201.get(0));
        abstractC0229.mo1106(obj, view);
        if (obj2 != null) {
            abstractC0229.mo1106(obj2, view);
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static p137.C2613<java.lang.String, android.view.View> m1352(androidx.fragment.app.AbstractC0229 abstractC0229, p137.C2613<java.lang.String, java.lang.String> c2613, java.lang.Object obj, androidx.fragment.app.C0298.C0299 c0299) {
        java.util.ArrayList<java.lang.String> arrayList;
        androidx.fragment.app.Fragment fragment = c0299.f1293;
        android.view.View viewM1076 = fragment.m1076();
        if (c2613.isEmpty() || obj == null || viewM1076 == null) {
            c2613.clear();
            return null;
        }
        p137.C2613<java.lang.String, android.view.View> c2614 = new p137.C2613<>();
        abstractC0229.m1118(c2614, viewM1076);
        androidx.fragment.app.C0307 c0307 = c0299.f1291;
        if (c0299.f1290) {
            fragment.m1030();
            arrayList = c0307.f1201;
        } else {
            fragment.m1057();
            arrayList = c0307.f1215;
        }
        if (arrayList != null) {
            c2614.m9385(arrayList);
            c2614.m9385(c2613.values());
        }
        m1356(c2613, c2614);
        return c2614;
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public static void m1353(androidx.fragment.app.AbstractC0229 abstractC0229, android.view.ViewGroup viewGroup, androidx.fragment.app.Fragment fragment, android.view.View view, java.util.ArrayList<android.view.View> arrayList, java.lang.Object obj, java.util.ArrayList<android.view.View> arrayList2, java.lang.Object obj2, java.util.ArrayList<android.view.View> arrayList3) {
        p116.ViewTreeObserverOnPreDrawListenerC2389.m8607(viewGroup, new androidx.fragment.app.C0298.RunnableC0305(obj, abstractC0229, view, fragment, arrayList, arrayList2, arrayList3, obj2));
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public static androidx.fragment.app.C0298.C0299 m1354(androidx.fragment.app.C0298.C0299 c0299, android.util.SparseArray<androidx.fragment.app.C0298.C0299> sparseArray, int i) {
        if (c0299 != null) {
            return c0299;
        }
        androidx.fragment.app.C0298.C0299 c02910 = new androidx.fragment.app.C0298.C0299();
        sparseArray.put(i, c02910);
        return c02910;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public static java.lang.Object m1355(androidx.fragment.app.AbstractC0229 abstractC0229, androidx.fragment.app.Fragment fragment, boolean z) {
        if (fragment == null) {
            return null;
        }
        return abstractC0229.mo1113(z ? fragment.m986() : fragment.m1018());
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public static void m1356(p137.C2613<java.lang.String, java.lang.String> c2613, p137.C2613<java.lang.String, android.view.View> c2614) {
        for (int size = c2613.size() - 1; size >= 0; size--) {
            if (!c2614.containsKey(c2613.m9398(size))) {
                c2613.m9395(size);
            }
        }
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public static void m1357(android.view.ViewGroup viewGroup, androidx.fragment.app.C0298.C0299 c0299, android.view.View view, p137.C2613<java.lang.String, java.lang.String> c2613, androidx.fragment.app.C0298.InterfaceC0304 interfaceC0304) {
        androidx.fragment.app.Fragment fragment = c0299.f1293;
        androidx.fragment.app.Fragment fragment2 = c0299.f1294;
        androidx.fragment.app.AbstractC0229 abstractC0229M1375 = m1375(fragment2, fragment);
        if (abstractC0229M1375 == null) {
            return;
        }
        boolean z = c0299.f1290;
        boolean z2 = c0299.f1295;
        java.util.ArrayList<android.view.View> arrayList = new java.util.ArrayList<>();
        java.util.ArrayList<android.view.View> arrayList2 = new java.util.ArrayList<>();
        java.lang.Object objM1374 = m1374(abstractC0229M1375, fragment, z);
        java.lang.Object objM1355 = m1355(abstractC0229M1375, fragment2, z2);
        java.lang.Object objM1376 = m1376(abstractC0229M1375, viewGroup, view, c2613, c0299, arrayList2, arrayList, objM1374, objM1355);
        if (objM1374 == null && objM1376 == null && objM1355 == null) {
            return;
        }
        java.util.ArrayList<android.view.View> arrayListM1370 = m1370(abstractC0229M1375, objM1355, fragment2, arrayList2, view);
        java.util.ArrayList<android.view.View> arrayListM1371 = m1370(abstractC0229M1375, objM1374, fragment, arrayList, view);
        m1377(arrayListM1371, 4);
        java.lang.Object objM1369 = m1369(abstractC0229M1375, objM1374, objM1355, objM1376, fragment, z);
        if (fragment2 != null && arrayListM1370 != null && (arrayListM1370.size() > 0 || arrayList2.size() > 0)) {
            p129.C2571 c2571 = new p129.C2571();
            interfaceC0304.mo1309(fragment2, c2571);
            abstractC0229M1375.mo1109(fragment2, objM1369, c2571, new androidx.fragment.app.C0298.RunnableC0303(interfaceC0304, fragment2, c2571));
        }
        if (objM1369 != null) {
            m1361(abstractC0229M1375, objM1355, fragment2, arrayListM1370);
            java.util.ArrayList<java.lang.String> arrayListM1103 = abstractC0229M1375.m1103(arrayList);
            abstractC0229M1375.mo1112(objM1369, objM1374, arrayListM1371, objM1355, arrayListM1370, objM1376, arrayList);
            abstractC0229M1375.mo1107(viewGroup, objM1369);
            abstractC0229M1375.m1099(viewGroup, arrayList2, arrayList, arrayListM1103, c2613);
            m1377(arrayListM1371, 0);
            abstractC0229M1375.mo1120(objM1376, arrayList2, arrayList);
        }
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static p137.C2613<java.lang.String, android.view.View> m1358(androidx.fragment.app.AbstractC0229 abstractC0229, p137.C2613<java.lang.String, java.lang.String> c2613, java.lang.Object obj, androidx.fragment.app.C0298.C0299 c0299) {
        java.util.ArrayList<java.lang.String> arrayList;
        if (c2613.isEmpty() || obj == null) {
            c2613.clear();
            return null;
        }
        androidx.fragment.app.Fragment fragment = c0299.f1294;
        p137.C2613<java.lang.String, android.view.View> c2614 = new p137.C2613<>();
        abstractC0229.m1118(c2614, fragment.m1028());
        androidx.fragment.app.C0307 c0307 = c0299.f1292;
        if (c0299.f1295) {
            fragment.m1057();
            arrayList = c0307.f1215;
        } else {
            fragment.m1030();
            arrayList = c0307.f1201;
        }
        if (arrayList != null) {
            c2614.m9385(arrayList);
        }
        c2613.m9385(c2614.keySet());
        return c2614;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static void m1359(android.view.ViewGroup viewGroup, androidx.fragment.app.C0298.C0299 c0299, android.view.View view, p137.C2613<java.lang.String, java.lang.String> c2613, androidx.fragment.app.C0298.InterfaceC0304 interfaceC0304) {
        androidx.fragment.app.Fragment fragment = c0299.f1293;
        androidx.fragment.app.Fragment fragment2 = c0299.f1294;
        androidx.fragment.app.AbstractC0229 abstractC0229M1375 = m1375(fragment2, fragment);
        if (abstractC0229M1375 == null) {
            return;
        }
        boolean z = c0299.f1290;
        boolean z2 = c0299.f1295;
        java.lang.Object objM1374 = m1374(abstractC0229M1375, fragment, z);
        java.lang.Object objM1355 = m1355(abstractC0229M1375, fragment2, z2);
        java.util.ArrayList arrayList = new java.util.ArrayList();
        java.util.ArrayList<android.view.View> arrayList2 = new java.util.ArrayList<>();
        java.lang.Object objM1373 = m1373(abstractC0229M1375, viewGroup, view, c2613, c0299, arrayList, arrayList2, objM1374, objM1355);
        if (objM1374 == null && objM1373 == null && objM1355 == null) {
            return;
        }
        java.util.ArrayList<android.view.View> arrayListM1370 = m1370(abstractC0229M1375, objM1355, fragment2, arrayList, view);
        if (arrayListM1370 == null || arrayListM1370.isEmpty()) {
            objM1355 = null;
        }
        java.lang.Object obj = objM1355;
        abstractC0229M1375.mo1110(objM1374, view);
        java.lang.Object objM1369 = m1369(abstractC0229M1375, objM1374, obj, objM1373, fragment, c0299.f1290);
        if (fragment2 != null && arrayListM1370 != null && (arrayListM1370.size() > 0 || arrayList.size() > 0)) {
            p129.C2571 c2571 = new p129.C2571();
            interfaceC0304.mo1309(fragment2, c2571);
            abstractC0229M1375.mo1109(fragment2, objM1369, c2571, new androidx.fragment.app.C0298.RunnableC0301(interfaceC0304, fragment2, c2571));
        }
        if (objM1369 != null) {
            java.util.ArrayList<android.view.View> arrayList3 = new java.util.ArrayList<>();
            abstractC0229M1375.mo1112(objM1369, objM1374, arrayList3, obj, arrayListM1370, objM1373, arrayList2);
            m1353(abstractC0229M1375, viewGroup, fragment, view, arrayList2, objM1374, arrayList3, obj, arrayListM1370);
            abstractC0229M1375.m1102(viewGroup, arrayList2, c2613);
            abstractC0229M1375.mo1107(viewGroup, objM1369);
            abstractC0229M1375.m1111(viewGroup, arrayList2, c2613);
        }
    }

    /* JADX WARN: Code duplicated, block: B:31:0x003d  */
    /* JADX WARN: Code duplicated, block: B:32:0x003f  */
    /* JADX WARN: Code duplicated, block: B:42:0x0055  */
    /* JADX WARN: Code duplicated, block: B:43:0x0057  */
    /* JADX WARN: Code duplicated, block: B:50:0x0066  */
    /* JADX WARN: Code duplicated, block: B:65:0x0087 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:66:0x0089  */
    /* JADX WARN: Code duplicated, block: B:67:0x008c  */
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m1360(androidx.fragment.app.C0307 c0307, androidx.fragment.app.AbstractC0274.C0275 c0275, android.util.SparseArray<androidx.fragment.app.C0298.C0299> sparseArray, boolean z, boolean z2) {
        int i;
        boolean z3;
        boolean z4;
        boolean z5;
        android.view.View view;
        boolean z6;
        androidx.fragment.app.Fragment fragment = c0275.f1220;
        if (fragment == null || (i = fragment.f969) == 0) {
            return;
        }
        int i2 = z ? f1289[c0275.f1223] : c0275.f1223;
        boolean z7 = false;
        boolean z8 = true;
        if (i2 == 1) {
            if (z2) {
                z3 = fragment.f992;
            } else if (!fragment.f1015 || fragment.f1017) {
                z3 = false;
            } else {
                z3 = true;
            }
            z4 = false;
            z7 = z3;
            z5 = false;
        } else if (i2 == 3) {
            if (z2 ? !fragment.f1015 || fragment.f1017 : fragment.f1015 || (view = fragment.f1002) == null || view.getVisibility() != 0 || fragment.f1016 < 0.0f) {
                z6 = false;
            } else {
                z6 = true;
            }
            z4 = z6;
            z5 = true;
            z8 = false;
        } else if (i2 == 4) {
            if (!z2 ? !(!fragment.f1015 || fragment.f1017) : fragment.f973 && fragment.f1015 && fragment.f1017) {
                z6 = false;
            } else {
                z6 = true;
            }
            z4 = z6;
            z5 = true;
            z8 = false;
        } else if (i2 == 5) {
            if (!z2) {
                z3 = fragment.f1017;
            } else if (fragment.f973 && !fragment.f1017 && fragment.f1015) {
                z3 = true;
            } else {
                z3 = false;
            }
            z4 = false;
            z7 = z3;
            z5 = false;
        } else if (i2 == 6) {
            if (z2) {
                z6 = false;
            } else {
                z6 = false;
            }
            z4 = z6;
            z5 = true;
            z8 = false;
        } else if (i2 != 7) {
            z5 = false;
            z8 = false;
            z4 = false;
        } else {
            if (z2) {
                z3 = fragment.f992;
            } else {
                if (fragment.f1015) {
                }
                z3 = false;
            }
            z4 = false;
            z7 = z3;
            z5 = false;
        }
        androidx.fragment.app.C0298.C0299 c0299M1354 = sparseArray.get(i);
        if (z7) {
            c0299M1354 = m1354(c0299M1354, sparseArray, i);
            c0299M1354.f1293 = fragment;
            c0299M1354.f1290 = z;
            c0299M1354.f1291 = c0307;
        }
        if (!z2 && z8) {
            if (c0299M1354 != null && c0299M1354.f1294 == fragment) {
                c0299M1354.f1294 = null;
            }
            if (!c0307.f1202) {
                androidx.fragment.app.AbstractC0254 abstractC0254 = c0307.f1331;
                abstractC0254.m1251().m1420(abstractC0254.m1270(fragment));
                abstractC0254.m1228(fragment);
            }
        }
        if (z4 && (c0299M1354 == null || c0299M1354.f1294 == null)) {
            c0299M1354 = m1354(c0299M1354, sparseArray, i);
            c0299M1354.f1294 = fragment;
            c0299M1354.f1295 = z;
            c0299M1354.f1292 = c0307;
        }
        if (z2 || !z5 || c0299M1354 == null || c0299M1354.f1293 != fragment) {
            return;
        }
        c0299M1354.f1293 = null;
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public static void m1361(androidx.fragment.app.AbstractC0229 abstractC0229, java.lang.Object obj, androidx.fragment.app.Fragment fragment, java.util.ArrayList<android.view.View> arrayList) {
        if (fragment != null && obj != null && fragment.f1015 && fragment.f1017 && fragment.f973) {
            fragment.m987(true);
            abstractC0229.mo1101(obj, fragment.m1076(), arrayList);
            p116.ViewTreeObserverOnPreDrawListenerC2389.m8607(fragment.f981, new androidx.fragment.app.C0298.RunnableC0300(arrayList));
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static void m1362(androidx.fragment.app.C0307 c0307, android.util.SparseArray<androidx.fragment.app.C0298.C0299> sparseArray, boolean z) {
        int size = c0307.f1207.size();
        for (int i = 0; i < size; i++) {
            m1360(c0307, c0307.f1207.get(i), sparseArray, false, z);
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static void m1363(androidx.fragment.app.Fragment fragment, androidx.fragment.app.Fragment fragment2, boolean z, p137.C2613<java.lang.String, android.view.View> c2613, boolean z2) {
        if (z) {
            fragment2.m1057();
        } else {
            fragment.m1057();
        }
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public static androidx.fragment.app.AbstractC0229 m1364() {
        try {
            return (androidx.fragment.app.AbstractC0229) p070.C1578.class.getDeclaredConstructor(null).newInstance(null);
        } catch (java.lang.Exception unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m1365(java.util.ArrayList<android.view.View> arrayList, p137.C2613<java.lang.String, android.view.View> c2613, java.util.Collection<java.lang.String> collection) {
        for (int size = c2613.size() - 1; size >= 0; size--) {
            android.view.View viewM9398 = c2613.m9398(size);
            if (collection.contains(p116.C2415.m8699(viewM9398))) {
                arrayList.add(viewM9398);
            }
        }
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public static android.view.View m1366(p137.C2613<java.lang.String, android.view.View> c2613, androidx.fragment.app.C0298.C0299 c0299, java.lang.Object obj, boolean z) {
        java.util.ArrayList<java.lang.String> arrayList;
        androidx.fragment.app.C0307 c0307 = c0299.f1291;
        if (obj == null || c2613 == null || (arrayList = c0307.f1201) == null || arrayList.isEmpty()) {
            return null;
        }
        return c2613.get(z ? c0307.f1201.get(0) : c0307.f1215.get(0));
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public static java.lang.Object m1367(androidx.fragment.app.AbstractC0229 abstractC0229, androidx.fragment.app.Fragment fragment, androidx.fragment.app.Fragment fragment2, boolean z) {
        if (fragment == null || fragment2 == null) {
            return null;
        }
        return abstractC0229.mo1116(abstractC0229.mo1113(z ? fragment2.m1046() : fragment.m993()));
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static boolean m1368(androidx.fragment.app.AbstractC0229 abstractC0229, java.util.List<java.lang.Object> list) {
        int size = list.size();
        for (int i = 0; i < size; i++) {
            if (!abstractC0229.mo1121(list.get(i))) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public static java.lang.Object m1369(androidx.fragment.app.AbstractC0229 abstractC0229, java.lang.Object obj, java.lang.Object obj2, java.lang.Object obj3, androidx.fragment.app.Fragment fragment, boolean z) {
        boolean zM1074;
        if (obj == null || obj2 == null || fragment == null) {
            zM1074 = true;
        } else {
            zM1074 = z ? fragment.m1074() : fragment.m1061();
        }
        return zM1074 ? abstractC0229.mo1104(obj2, obj, obj3) : abstractC0229.mo1119(obj2, obj, obj3);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static java.util.ArrayList<android.view.View> m1370(androidx.fragment.app.AbstractC0229 abstractC0229, java.lang.Object obj, androidx.fragment.app.Fragment fragment, java.util.ArrayList<android.view.View> arrayList, android.view.View view) {
        if (obj == null) {
            return null;
        }
        java.util.ArrayList<android.view.View> arrayList2 = new java.util.ArrayList<>();
        android.view.View viewM1076 = fragment.m1076();
        if (viewM1076 != null) {
            abstractC0229.m1108(arrayList2, viewM1076);
        }
        if (arrayList != null) {
            arrayList2.removeAll(arrayList);
        }
        if (!arrayList2.isEmpty()) {
            arrayList2.add(view);
            abstractC0229.mo1105(obj, arrayList2);
        }
        return arrayList2;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static p137.C2613<java.lang.String, java.lang.String> m1371(int i, java.util.ArrayList<androidx.fragment.app.C0307> arrayList, java.util.ArrayList<java.lang.Boolean> arrayList2, int i2, int i3) {
        java.util.ArrayList<java.lang.String> arrayList3;
        java.util.ArrayList<java.lang.String> arrayList4;
        p137.C2613<java.lang.String, java.lang.String> c2613 = new p137.C2613<>();
        for (int i4 = i3 - 1; i4 >= i2; i4--) {
            androidx.fragment.app.C0307 c0307 = arrayList.get(i4);
            if (c0307.m1387(i)) {
                boolean zBooleanValue = arrayList2.get(i4).booleanValue();
                java.util.ArrayList<java.lang.String> arrayList5 = c0307.f1201;
                if (arrayList5 != null) {
                    int size = arrayList5.size();
                    if (zBooleanValue) {
                        arrayList3 = c0307.f1201;
                        arrayList4 = c0307.f1215;
                    } else {
                        java.util.ArrayList<java.lang.String> arrayList6 = c0307.f1201;
                        arrayList3 = c0307.f1215;
                        arrayList4 = arrayList6;
                    }
                    for (int i5 = 0; i5 < size; i5++) {
                        java.lang.String str = arrayList4.get(i5);
                        java.lang.String str2 = arrayList3.get(i5);
                        java.lang.String strRemove = c2613.remove(str2);
                        if (strRemove != null) {
                            c2613.put(str, strRemove);
                        } else {
                            c2613.put(str, str2);
                        }
                    }
                }
            }
        }
        return c2613;
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public static void m1372(android.content.Context context, androidx.fragment.app.AbstractC0314 abstractC0314, java.util.ArrayList<androidx.fragment.app.C0307> arrayList, java.util.ArrayList<java.lang.Boolean> arrayList2, int i, int i2, boolean z, androidx.fragment.app.C0298.InterfaceC0304 interfaceC0304) {
        android.view.ViewGroup viewGroup;
        android.util.SparseArray sparseArray = new android.util.SparseArray();
        for (int i3 = i; i3 < i2; i3++) {
            androidx.fragment.app.C0307 c0307 = arrayList.get(i3);
            if (arrayList2.get(i3).booleanValue()) {
                m1378(c0307, sparseArray, z);
            } else {
                m1362(c0307, sparseArray, z);
            }
        }
        if (sparseArray.size() != 0) {
            android.view.View view = new android.view.View(context);
            int size = sparseArray.size();
            for (int i4 = 0; i4 < size; i4++) {
                int iKeyAt = sparseArray.keyAt(i4);
                p137.C2613<java.lang.String, java.lang.String> c2613M1371 = m1371(iKeyAt, arrayList, arrayList2, i, i2);
                androidx.fragment.app.C0298.C0299 c0299 = (androidx.fragment.app.C0298.C0299) sparseArray.valueAt(i4);
                if (abstractC0314.mo1092() && (viewGroup = (android.view.ViewGroup) abstractC0314.mo1093(iKeyAt)) != null) {
                    if (z) {
                        m1357(viewGroup, c0299, view, c2613M1371, interfaceC0304);
                    } else {
                        m1359(viewGroup, c0299, view, c2613M1371, interfaceC0304);
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static java.lang.Object m1373(androidx.fragment.app.AbstractC0229 abstractC0229, android.view.ViewGroup viewGroup, android.view.View view, p137.C2613<java.lang.String, java.lang.String> c2613, androidx.fragment.app.C0298.C0299 c0299, java.util.ArrayList<android.view.View> arrayList, java.util.ArrayList<android.view.View> arrayList2, java.lang.Object obj, java.lang.Object obj2) {
        android.view.View view2;
        java.lang.Object obj3;
        androidx.fragment.app.Fragment fragment = c0299.f1293;
        androidx.fragment.app.Fragment fragment2 = c0299.f1294;
        android.graphics.Rect rect = null;
        if (fragment == null || fragment2 == null) {
            return null;
        }
        boolean z = c0299.f1290;
        java.lang.Object objM1367 = c2613.isEmpty() ? null : m1367(abstractC0229, fragment, fragment2, z);
        p137.C2613<java.lang.String, android.view.View> c2613M1358 = m1358(abstractC0229, c2613, objM1367, c0299);
        if (c2613.isEmpty()) {
            objM1367 = null;
        } else {
            arrayList.addAll(c2613M1358.values());
        }
        if (obj == null && obj2 == null && objM1367 == null) {
            return null;
        }
        m1363(fragment, fragment2, z, c2613M1358, true);
        if (objM1367 != null) {
            android.graphics.Rect rect2 = new android.graphics.Rect();
            view2 = view;
            abstractC0229.mo1098(objM1367, view2, arrayList);
            java.lang.Object obj4 = objM1367;
            m1351(abstractC0229, obj4, obj2, c2613M1358, c0299.f1295, c0299.f1292);
            obj3 = obj4;
            if (obj != null) {
                abstractC0229.mo1114(obj, rect2);
            }
            rect = rect2;
        } else {
            view2 = view;
            obj3 = objM1367;
        }
        p116.ViewTreeObserverOnPreDrawListenerC2389.m8607(viewGroup, new androidx.fragment.app.C0298.RunnableC0302(abstractC0229, c2613, obj3, c0299, arrayList2, view2, fragment, fragment2, z, arrayList, obj, rect));
        return obj3;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public static java.lang.Object m1374(androidx.fragment.app.AbstractC0229 abstractC0229, androidx.fragment.app.Fragment fragment, boolean z) {
        if (fragment == null) {
            return null;
        }
        return abstractC0229.mo1113(z ? fragment.m1058() : fragment.m1037());
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static androidx.fragment.app.AbstractC0229 m1375(androidx.fragment.app.Fragment fragment, androidx.fragment.app.Fragment fragment2) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        if (fragment != null) {
            java.lang.Object objM1018 = fragment.m1018();
            if (objM1018 != null) {
                arrayList.add(objM1018);
            }
            java.lang.Object objM986 = fragment.m986();
            if (objM986 != null) {
                arrayList.add(objM986);
            }
            java.lang.Object objM1046 = fragment.m1046();
            if (objM1046 != null) {
                arrayList.add(objM1046);
            }
        }
        if (fragment2 != null) {
            java.lang.Object objM1037 = fragment2.m1037();
            if (objM1037 != null) {
                arrayList.add(objM1037);
            }
            java.lang.Object objM1058 = fragment2.m1058();
            if (objM1058 != null) {
                arrayList.add(objM1058);
            }
            java.lang.Object objM993 = fragment2.m993();
            if (objM993 != null) {
                arrayList.add(objM993);
            }
        }
        if (arrayList.isEmpty()) {
            return null;
        }
        androidx.fragment.app.AbstractC0229 abstractC0229 = f1287;
        if (abstractC0229 != null && m1368(abstractC0229, arrayList)) {
            return abstractC0229;
        }
        androidx.fragment.app.AbstractC0229 abstractC02210 = f1288;
        if (abstractC02210 != null && m1368(abstractC02210, arrayList)) {
            return abstractC02210;
        }
        if (abstractC0229 == null && abstractC02210 == null) {
            return null;
        }
        throw new java.lang.IllegalArgumentException("Invalid Transition types");
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public static java.lang.Object m1376(androidx.fragment.app.AbstractC0229 abstractC0229, android.view.ViewGroup viewGroup, android.view.View view, p137.C2613<java.lang.String, java.lang.String> c2613, androidx.fragment.app.C0298.C0299 c0299, java.util.ArrayList<android.view.View> arrayList, java.util.ArrayList<android.view.View> arrayList2, java.lang.Object obj, java.lang.Object obj2) {
        android.graphics.Rect rect;
        androidx.fragment.app.Fragment fragment = c0299.f1293;
        androidx.fragment.app.Fragment fragment2 = c0299.f1294;
        if (fragment != null) {
            fragment.m1028().setVisibility(0);
        }
        android.view.View view2 = null;
        if (fragment == null || fragment2 == null) {
            return null;
        }
        boolean z = c0299.f1290;
        java.lang.Object objM1367 = c2613.isEmpty() ? null : m1367(abstractC0229, fragment, fragment2, z);
        p137.C2613<java.lang.String, android.view.View> c2613M1358 = m1358(abstractC0229, c2613, objM1367, c0299);
        p137.C2613<java.lang.String, android.view.View> c2613M1352 = m1352(abstractC0229, c2613, objM1367, c0299);
        if (c2613.isEmpty()) {
            if (c2613M1358 != null) {
                c2613M1358.clear();
            }
            if (c2613M1352 != null) {
                c2613M1352.clear();
            }
            objM1367 = null;
        } else {
            m1365(arrayList, c2613M1358, c2613.keySet());
            m1365(arrayList2, c2613M1352, c2613.values());
        }
        if (obj == null && obj2 == null && objM1367 == null) {
            return null;
        }
        m1363(fragment, fragment2, z, c2613M1358, true);
        if (objM1367 != null) {
            arrayList2.add(view);
            abstractC0229.mo1098(objM1367, view, arrayList);
            m1351(abstractC0229, objM1367, obj2, c2613M1358, c0299.f1295, c0299.f1292);
            android.graphics.Rect rect2 = new android.graphics.Rect();
            android.view.View viewM1366 = m1366(c2613M1352, c0299, obj, z);
            if (viewM1366 != null) {
                abstractC0229.mo1114(obj, rect2);
            }
            rect = rect2;
            view2 = viewM1366;
        } else {
            rect = null;
        }
        p116.ViewTreeObserverOnPreDrawListenerC2389.m8607(viewGroup, new androidx.fragment.app.C0298.RunnableC0306(fragment, fragment2, z, c2613M1352, view2, abstractC0229, rect));
        return objM1367;
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public static void m1377(java.util.ArrayList<android.view.View> arrayList, int i) {
        if (arrayList == null) {
            return;
        }
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            arrayList.get(size).setVisibility(i);
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static void m1378(androidx.fragment.app.C0307 c0307, android.util.SparseArray<androidx.fragment.app.C0298.C0299> sparseArray, boolean z) {
        if (c0307.f1331.m1295().mo1092()) {
            for (int size = c0307.f1207.size() - 1; size >= 0; size--) {
                m1360(c0307, c0307.f1207.get(size), sparseArray, true, z);
            }
        }
    }
}
