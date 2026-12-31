package androidx.fragment.app;

/* JADX INFO: renamed from: androidx.fragment.app.㧷, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0311 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final androidx.fragment.app.C0315 f1346;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final androidx.fragment.app.Fragment f1347;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final androidx.fragment.app.C0330 f1348;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean f1349 = false;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f1350 = -1;

    /* JADX INFO: renamed from: androidx.fragment.app.㧷$ᡋ, reason: contains not printable characters */
    public static /* synthetic */ class C0312 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static final /* synthetic */ int[] f1351;

        static {
            int[] iArr = new int[androidx.lifecycle.AbstractC0360.EnumC0362.values().length];
            f1351 = iArr;
            try {
                iArr[androidx.lifecycle.AbstractC0360.EnumC0362.RESUMED.ordinal()] = 1;
            } catch (java.lang.NoSuchFieldError unused) {
            }
            try {
                f1351[androidx.lifecycle.AbstractC0360.EnumC0362.STARTED.ordinal()] = 2;
            } catch (java.lang.NoSuchFieldError unused2) {
            }
            try {
                f1351[androidx.lifecycle.AbstractC0360.EnumC0362.CREATED.ordinal()] = 3;
            } catch (java.lang.NoSuchFieldError unused3) {
            }
            try {
                f1351[androidx.lifecycle.AbstractC0360.EnumC0362.INITIALIZED.ordinal()] = 4;
            } catch (java.lang.NoSuchFieldError unused4) {
            }
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.㧷$Ⲩ, reason: contains not printable characters */
    public class ViewOnAttachStateChangeListenerC0313 implements android.view.View.OnAttachStateChangeListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f1352;

        public ViewOnAttachStateChangeListenerC0313(android.view.View view) {
            this.f1352 = view;
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewAttachedToWindow(android.view.View view) {
            this.f1352.removeOnAttachStateChangeListener(this);
            p116.C2415.m8720(this.f1352);
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewDetachedFromWindow(android.view.View view) {
        }
    }

    public C0311(androidx.fragment.app.C0330 c0330, androidx.fragment.app.C0315 c0315, androidx.fragment.app.Fragment fragment) {
        this.f1348 = c0330;
        this.f1346 = c0315;
        this.f1347 = fragment;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m1396() {
        android.view.View view;
        if (androidx.fragment.app.AbstractC0254.m1189(3)) {
            java.util.Objects.toString(this.f1347);
        }
        androidx.fragment.app.Fragment fragment = this.f1347;
        android.view.ViewGroup viewGroup = fragment.f981;
        if (viewGroup != null && (view = fragment.f1002) != null) {
            viewGroup.removeView(view);
        }
        this.f1347.m1065();
        this.f1348.m1484(this.f1347, false);
        androidx.fragment.app.Fragment fragment2 = this.f1347;
        fragment2.f981 = null;
        fragment2.f1002 = null;
        fragment2.f970 = null;
        fragment2.f986.mo1514(null);
        this.f1347.f971 = false;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public void m1397() {
        if (androidx.fragment.app.AbstractC0254.m1189(3)) {
            java.util.Objects.toString(this.f1347);
        }
        android.view.View viewM989 = this.f1347.m989();
        if (viewM989 != null && m1413(viewM989)) {
            viewM989.requestFocus();
            if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                viewM989.toString();
                java.util.Objects.toString(this.f1347);
                java.util.Objects.toString(this.f1347.f1002.findFocus());
            }
        }
        this.f1347.m1041(null);
        this.f1347.m1019();
        this.f1348.m1483(this.f1347, false);
        androidx.fragment.app.Fragment fragment = this.f1347;
        fragment.f993 = null;
        fragment.f1007 = null;
        fragment.f1018 = null;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public androidx.fragment.app.C0308 m1398() {
        androidx.fragment.app.C0308 c0308 = new androidx.fragment.app.C0308(this.f1347);
        androidx.fragment.app.Fragment fragment = this.f1347;
        if (fragment.f985 <= -1 || c0308.f1335 != null) {
            c0308.f1335 = fragment.f993;
            return c0308;
        }
        android.os.Bundle bundleM1414 = m1414();
        c0308.f1335 = bundleM1414;
        if (this.f1347.f1014 != null) {
            if (bundleM1414 == null) {
                c0308.f1335 = new android.os.Bundle();
            }
            c0308.f1335.putString("android:target_state", this.f1347.f1014);
            int i = this.f1347.f1005;
            if (i != 0) {
                c0308.f1335.putInt("android:target_req_state", i);
            }
        }
        return c0308;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public void m1399(java.lang.ClassLoader classLoader) {
        android.os.Bundle bundle = this.f1347.f993;
        if (bundle == null) {
            return;
        }
        bundle.setClassLoader(classLoader);
        androidx.fragment.app.Fragment fragment = this.f1347;
        fragment.f1007 = fragment.f993.getSparseParcelableArray("android:view_state");
        androidx.fragment.app.Fragment fragment2 = this.f1347;
        fragment2.f1018 = fragment2.f993.getBundle("android:view_registry_state");
        androidx.fragment.app.Fragment fragment3 = this.f1347;
        fragment3.f1014 = fragment3.f993.getString("android:target_state");
        androidx.fragment.app.Fragment fragment4 = this.f1347;
        if (fragment4.f1014 != null) {
            fragment4.f1005 = fragment4.f993.getInt("android:target_req_state", 0);
        }
        androidx.fragment.app.Fragment fragment5 = this.f1347;
        java.lang.Boolean bool = fragment5.f994;
        if (bool != null) {
            fragment5.f976 = bool.booleanValue();
            this.f1347.f994 = null;
        } else {
            fragment5.f976 = fragment5.f993.getBoolean("android:user_visible_hint", true);
        }
        androidx.fragment.app.Fragment fragment6 = this.f1347;
        if (fragment6.f976) {
            return;
        }
        fragment6.f988 = true;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public void m1400() {
        if (androidx.fragment.app.AbstractC0254.m1189(3)) {
            java.util.Objects.toString(this.f1347);
        }
        this.f1347.m985();
        this.f1348.m1495(this.f1347, false);
        androidx.fragment.app.Fragment fragment = this.f1347;
        fragment.f985 = -1;
        fragment.f1004 = null;
        fragment.f995 = null;
        fragment.f1001 = null;
        if ((!fragment.f984 || fragment.m1022()) && !this.f1346.m1423().m1468(this.f1347)) {
            return;
        }
        if (androidx.fragment.app.AbstractC0254.m1189(3)) {
            java.util.Objects.toString(this.f1347);
        }
        this.f1347.m968();
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public void m1401() {
        if (androidx.fragment.app.AbstractC0254.m1189(3)) {
            java.util.Objects.toString(this.f1347);
        }
        this.f1347.m1009();
        this.f1348.m1487(this.f1347, false);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m1402() {
        int iM1440 = this.f1346.m1440(this.f1347);
        androidx.fragment.app.Fragment fragment = this.f1347;
        fragment.f981.addView(fragment.f1002, iM1440);
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public void m1403() {
        if (androidx.fragment.app.AbstractC0254.m1189(3)) {
            java.util.Objects.toString(this.f1347);
        }
        this.f1347.m979();
        this.f1348.m1492(this.f1347, false);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m1404() {
        if (androidx.fragment.app.AbstractC0254.m1189(3)) {
            java.util.Objects.toString(this.f1347);
        }
        androidx.fragment.app.Fragment fragment = this.f1347;
        androidx.fragment.app.Fragment fragment2 = fragment.f982;
        androidx.fragment.app.C0311 c0311M1441 = null;
        if (fragment2 != null) {
            androidx.fragment.app.C0311 c0311M1442 = this.f1346.m1441(fragment2.f1003);
            if (c0311M1442 == null) {
                throw new java.lang.IllegalStateException("Fragment " + this.f1347 + " declared target fragment " + this.f1347.f982 + " that does not belong to this FragmentManager!");
            }
            androidx.fragment.app.Fragment fragment3 = this.f1347;
            fragment3.f1014 = fragment3.f982.f1003;
            fragment3.f982 = null;
            c0311M1441 = c0311M1442;
        } else {
            java.lang.String str = fragment.f1014;
            if (str != null && (c0311M1441 = this.f1346.m1441(str)) == null) {
                throw new java.lang.IllegalStateException("Fragment " + this.f1347 + " declared target fragment " + this.f1347.f1014 + " that does not belong to this FragmentManager!");
            }
        }
        if (c0311M1441 != null && (androidx.fragment.app.AbstractC0254.f1122 || c0311M1441.m1411().f985 < 1)) {
            c0311M1441.m1416();
        }
        androidx.fragment.app.Fragment fragment4 = this.f1347;
        fragment4.f1004 = fragment4.f1001.m1194();
        androidx.fragment.app.Fragment fragment5 = this.f1347;
        fragment5.f995 = fragment5.f1001.m1205();
        this.f1348.m1489(this.f1347, false);
        this.f1347.m1010();
        this.f1348.m1485(this.f1347, false);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m1405() {
        java.lang.String resourceName;
        if (this.f1347.f980) {
            return;
        }
        if (androidx.fragment.app.AbstractC0254.m1189(3)) {
            java.util.Objects.toString(this.f1347);
        }
        androidx.fragment.app.Fragment fragment = this.f1347;
        android.view.LayoutInflater layoutInflaterM1054 = fragment.m1054(fragment.f993);
        androidx.fragment.app.Fragment fragment2 = this.f1347;
        android.view.ViewGroup viewGroup = fragment2.f981;
        if (viewGroup == null) {
            int i = fragment2.f969;
            if (i == 0) {
                viewGroup = null;
            } else {
                if (i == -1) {
                    throw new java.lang.IllegalArgumentException("Cannot create fragment " + this.f1347 + " for a container view with no id");
                }
                viewGroup = (android.view.ViewGroup) fragment2.f1001.m1295().mo1093(this.f1347.f969);
                if (viewGroup == null) {
                    androidx.fragment.app.Fragment fragment3 = this.f1347;
                    if (!fragment3.f1013) {
                        try {
                            resourceName = fragment3.m1012().getResourceName(this.f1347.f969);
                        } catch (android.content.res.Resources.NotFoundException unused) {
                            resourceName = "unknown";
                        }
                        throw new java.lang.IllegalArgumentException("No view found for id 0x" + java.lang.Integer.toHexString(this.f1347.f969) + " (" + resourceName + ") for fragment " + this.f1347);
                    }
                }
            }
        }
        androidx.fragment.app.Fragment fragment4 = this.f1347;
        fragment4.f981 = viewGroup;
        fragment4.mo1062(layoutInflaterM1054, viewGroup, fragment4.f993);
        android.view.View view = this.f1347.f1002;
        if (view != null) {
            boolean z = false;
            view.setSaveFromParentEnabled(false);
            androidx.fragment.app.Fragment fragment5 = this.f1347;
            fragment5.f1002.setTag(p014.C0879.f4239, fragment5);
            if (viewGroup != null) {
                m1402();
            }
            androidx.fragment.app.Fragment fragment6 = this.f1347;
            if (fragment6.f1017) {
                fragment6.f1002.setVisibility(8);
            }
            if (p116.C2415.m8685(this.f1347.f1002)) {
                p116.C2415.m8720(this.f1347.f1002);
            } else {
                android.view.View view2 = this.f1347.f1002;
                view2.addOnAttachStateChangeListener(new androidx.fragment.app.C0311.ViewOnAttachStateChangeListenerC0313(view2));
            }
            this.f1347.m1036();
            androidx.fragment.app.C0330 c0330 = this.f1348;
            androidx.fragment.app.Fragment fragment7 = this.f1347;
            c0330.m1494(fragment7, fragment7.f1002, fragment7.f993, false);
            int visibility = this.f1347.f1002.getVisibility();
            float alpha = this.f1347.f1002.getAlpha();
            if (androidx.fragment.app.AbstractC0254.f1122) {
                this.f1347.m1052(alpha);
                androidx.fragment.app.Fragment fragment8 = this.f1347;
                if (fragment8.f981 != null && visibility == 0) {
                    android.view.View viewFindFocus = fragment8.f1002.findFocus();
                    if (viewFindFocus != null) {
                        this.f1347.m1041(viewFindFocus);
                        if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                            viewFindFocus.toString();
                            java.util.Objects.toString(this.f1347);
                        }
                    }
                    this.f1347.f1002.setAlpha(0.0f);
                }
            } else {
                androidx.fragment.app.Fragment fragment9 = this.f1347;
                if (visibility == 0 && fragment9.f981 != null) {
                    z = true;
                }
                fragment9.f992 = z;
            }
        }
        this.f1347.f985 = 2;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m1406() {
        if (androidx.fragment.app.AbstractC0254.m1189(3)) {
            java.util.Objects.toString(this.f1347);
        }
        androidx.fragment.app.Fragment fragment = this.f1347;
        fragment.m1087(fragment.f993);
        androidx.fragment.app.C0330 c0330 = this.f1348;
        androidx.fragment.app.Fragment fragment2 = this.f1347;
        c0330.m1488(fragment2, fragment2.f993, false);
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void m1407() {
        if (this.f1347.f1002 == null) {
            return;
        }
        android.util.SparseArray<android.os.Parcelable> sparseArray = new android.util.SparseArray<>();
        this.f1347.f1002.saveHierarchyState(sparseArray);
        if (sparseArray.size() > 0) {
            this.f1347.f1007 = sparseArray;
        }
        android.os.Bundle bundle = new android.os.Bundle();
        this.f1347.f970.m1496(bundle);
        if (bundle.isEmpty()) {
            return;
        }
        this.f1347.f1018 = bundle;
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public void m1408(int i) {
        this.f1350 = i;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m1409() {
        androidx.fragment.app.Fragment fragmentM1429;
        if (androidx.fragment.app.AbstractC0254.m1189(3)) {
            java.util.Objects.toString(this.f1347);
        }
        androidx.fragment.app.Fragment fragment = this.f1347;
        boolean zIsChangingConfigurations = true;
        boolean z = fragment.f984 && !fragment.m1022();
        if (!z && !this.f1346.m1423().m1468(this.f1347)) {
            java.lang.String str = this.f1347.f1014;
            if (str != null && (fragmentM1429 = this.f1346.m1429(str)) != null && fragmentM1429.f975) {
                this.f1347.f982 = fragmentM1429;
            }
            this.f1347.f985 = 0;
            return;
        }
        androidx.fragment.app.AbstractC0316<?> abstractC0316 = this.f1347.f1004;
        if (abstractC0316 instanceof androidx.lifecycle.InterfaceC0350) {
            zIsChangingConfigurations = this.f1346.m1423().m1474();
        } else if (abstractC0316.m1447() instanceof android.app.Activity) {
            zIsChangingConfigurations = true ^ ((android.app.Activity) abstractC0316.m1447()).isChangingConfigurations();
        }
        if (z || zIsChangingConfigurations) {
            this.f1346.m1423().m1470(this.f1347);
        }
        this.f1347.m1021();
        this.f1348.m1491(this.f1347, false);
        for (androidx.fragment.app.C0311 c0311 : this.f1346.m1436()) {
            if (c0311 != null) {
                androidx.fragment.app.Fragment fragmentM1411 = c0311.m1411();
                if (this.f1347.f1003.equals(fragmentM1411.f1014)) {
                    fragmentM1411.f982 = this.f1347;
                    fragmentM1411.f1014 = null;
                }
            }
        }
        androidx.fragment.app.Fragment fragment2 = this.f1347;
        java.lang.String str2 = fragment2.f1014;
        if (str2 != null) {
            fragment2.f982 = this.f1346.m1429(str2);
        }
        this.f1346.m1439(this);
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public void m1410() {
        if (androidx.fragment.app.AbstractC0254.m1189(3)) {
            java.util.Objects.toString(this.f1347);
        }
        this.f1347.m1014();
        this.f1348.m1490(this.f1347, false);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public androidx.fragment.app.Fragment m1411() {
        return this.f1347;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int m1412() {
        androidx.fragment.app.Fragment fragment;
        android.view.ViewGroup viewGroup;
        androidx.fragment.app.Fragment fragment2 = this.f1347;
        if (fragment2.f1001 == null) {
            return fragment2.f985;
        }
        int iMin = this.f1350;
        int i = androidx.fragment.app.C0311.C0312.f1351[fragment2.f987.ordinal()];
        if (i != 1) {
            if (i == 2) {
                iMin = java.lang.Math.min(iMin, 5);
            } else if (i != 3) {
                iMin = i != 4 ? java.lang.Math.min(iMin, -1) : java.lang.Math.min(iMin, 0);
            } else {
                iMin = java.lang.Math.min(iMin, 1);
            }
        }
        androidx.fragment.app.Fragment fragment3 = this.f1347;
        if (fragment3.f980) {
            if (fragment3.f971) {
                iMin = java.lang.Math.max(this.f1350, 2);
                android.view.View view = this.f1347.f1002;
                if (view != null && view.getParent() == null) {
                    iMin = java.lang.Math.min(iMin, 2);
                }
            } else {
                iMin = this.f1350 < 4 ? java.lang.Math.min(iMin, fragment3.f985) : java.lang.Math.min(iMin, 1);
            }
        }
        if (!this.f1347.f1015) {
            iMin = java.lang.Math.min(iMin, 1);
        }
        androidx.fragment.app.AbstractC0237.C0242.EnumC0243 enumC0243M1139 = (!androidx.fragment.app.AbstractC0254.f1122 || (viewGroup = (fragment = this.f1347).f981) == null) ? null : androidx.fragment.app.AbstractC0237.m1127(viewGroup, fragment.m1042()).m1139(this);
        if (enumC0243M1139 == androidx.fragment.app.AbstractC0237.C0242.EnumC0243.ADDING) {
            iMin = java.lang.Math.min(iMin, 6);
        } else if (enumC0243M1139 == androidx.fragment.app.AbstractC0237.C0242.EnumC0243.REMOVING) {
            iMin = java.lang.Math.max(iMin, 3);
        } else {
            androidx.fragment.app.Fragment fragment4 = this.f1347;
            if (fragment4.f984) {
                iMin = fragment4.m1022() ? java.lang.Math.min(iMin, 1) : java.lang.Math.min(iMin, -1);
            }
        }
        androidx.fragment.app.Fragment fragment5 = this.f1347;
        if (fragment5.f988 && fragment5.f985 < 5) {
            iMin = java.lang.Math.min(iMin, 4);
        }
        if (androidx.fragment.app.AbstractC0254.m1189(2)) {
            java.util.Objects.toString(this.f1347);
        }
        return iMin;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final boolean m1413(android.view.View view) {
        if (view == this.f1347.f1002) {
            return true;
        }
        for (android.view.ViewParent parent = view.getParent(); parent != null; parent = parent.getParent()) {
            if (parent == this.f1347.f1002) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public final android.os.Bundle m1414() {
        android.os.Bundle bundle = new android.os.Bundle();
        this.f1347.m978(bundle);
        this.f1348.m1493(this.f1347, bundle, false);
        if (bundle.isEmpty()) {
            bundle = null;
        }
        if (this.f1347.f1002 != null) {
            m1407();
        }
        if (this.f1347.f1007 != null) {
            if (bundle == null) {
                bundle = new android.os.Bundle();
            }
            bundle.putSparseParcelableArray("android:view_state", this.f1347.f1007);
        }
        if (this.f1347.f1018 != null) {
            if (bundle == null) {
                bundle = new android.os.Bundle();
            }
            bundle.putBundle("android:view_registry_state", this.f1347.f1018);
        }
        if (!this.f1347.f976) {
            if (bundle == null) {
                bundle = new android.os.Bundle();
            }
            bundle.putBoolean("android:user_visible_hint", this.f1347.f976);
        }
        return bundle;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m1415() {
        androidx.fragment.app.Fragment fragment = this.f1347;
        if (fragment.f980 && fragment.f971 && !fragment.f974) {
            if (androidx.fragment.app.AbstractC0254.m1189(3)) {
                java.util.Objects.toString(this.f1347);
            }
            androidx.fragment.app.Fragment fragment2 = this.f1347;
            fragment2.mo1062(fragment2.m1054(fragment2.f993), null, this.f1347.f993);
            android.view.View view = this.f1347.f1002;
            if (view != null) {
                view.setSaveFromParentEnabled(false);
                androidx.fragment.app.Fragment fragment3 = this.f1347;
                fragment3.f1002.setTag(p014.C0879.f4239, fragment3);
                androidx.fragment.app.Fragment fragment4 = this.f1347;
                if (fragment4.f1017) {
                    fragment4.f1002.setVisibility(8);
                }
                this.f1347.m1036();
                androidx.fragment.app.C0330 c0330 = this.f1348;
                androidx.fragment.app.Fragment fragment5 = this.f1347;
                c0330.m1494(fragment5, fragment5.f1002, fragment5.f993, false);
                this.f1347.f985 = 2;
            }
        }
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public void m1416() {
        android.view.ViewGroup viewGroup;
        android.view.ViewGroup viewGroup2;
        android.view.ViewGroup viewGroup3;
        if (this.f1349) {
            if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                java.util.Objects.toString(m1411());
                return;
            }
            return;
        }
        try {
            this.f1349 = true;
            while (true) {
                int iM1412 = m1412();
                androidx.fragment.app.Fragment fragment = this.f1347;
                int i = fragment.f985;
                if (iM1412 == i) {
                    if (androidx.fragment.app.AbstractC0254.f1122 && fragment.f973) {
                        if (fragment.f1002 != null && (viewGroup = fragment.f981) != null) {
                            androidx.fragment.app.AbstractC0237 abstractC0237M1127 = androidx.fragment.app.AbstractC0237.m1127(viewGroup, fragment.m1042());
                            if (this.f1347.f1017) {
                                abstractC0237M1127.m1133(this);
                            } else {
                                abstractC0237M1127.m1143(this);
                            }
                        }
                        androidx.fragment.app.Fragment fragment2 = this.f1347;
                        androidx.fragment.app.AbstractC0254 abstractC0254 = fragment2.f1001;
                        if (abstractC0254 != null) {
                            abstractC0254.m1234(fragment2);
                        }
                        androidx.fragment.app.Fragment fragment3 = this.f1347;
                        fragment3.f973 = false;
                        fragment3.m980(fragment3.f1017);
                    }
                    return;
                }
                if (iM1412 <= i) {
                    switch (i - 1) {
                        case -1:
                            m1400();
                            break;
                        case 0:
                            m1409();
                            break;
                        case 1:
                            m1396();
                            this.f1347.f985 = 1;
                            break;
                        case 2:
                            fragment.f971 = false;
                            fragment.f985 = 2;
                            break;
                        case 3:
                            if (androidx.fragment.app.AbstractC0254.m1189(3)) {
                                java.util.Objects.toString(this.f1347);
                            }
                            androidx.fragment.app.Fragment fragment4 = this.f1347;
                            if (fragment4.f1002 != null && fragment4.f1007 == null) {
                                m1407();
                            }
                            androidx.fragment.app.Fragment fragment5 = this.f1347;
                            if (fragment5.f1002 != null && (viewGroup3 = fragment5.f981) != null) {
                                androidx.fragment.app.AbstractC0237.m1127(viewGroup3, fragment5.m1042()).m1138(this);
                            }
                            this.f1347.f985 = 3;
                            break;
                        case 4:
                            m1403();
                            break;
                        case 5:
                            fragment.f985 = 5;
                            break;
                        case 6:
                            m1401();
                            break;
                    }
                } else {
                    switch (i + 1) {
                        case 0:
                            m1404();
                            break;
                        case 1:
                            m1417();
                            break;
                        case 2:
                            m1415();
                            m1405();
                            break;
                        case 3:
                            m1406();
                            break;
                        case 4:
                            if (fragment.f1002 != null && (viewGroup2 = fragment.f981) != null) {
                                androidx.fragment.app.AbstractC0237.m1127(viewGroup2, fragment.m1042()).m1132(androidx.fragment.app.AbstractC0237.C0242.EnumC0244.m1157(this.f1347.f1002.getVisibility()), this);
                            }
                            this.f1347.f985 = 4;
                            break;
                        case 5:
                            m1410();
                            break;
                        case 6:
                            fragment.f985 = 6;
                            break;
                        case 7:
                            m1397();
                            break;
                    }
                }
            }
        } finally {
            this.f1349 = false;
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m1417() {
        if (androidx.fragment.app.AbstractC0254.m1189(3)) {
            java.util.Objects.toString(this.f1347);
        }
        androidx.fragment.app.Fragment fragment = this.f1347;
        if (fragment.f1012) {
            fragment.m977(fragment.f993);
            this.f1347.f985 = 1;
            return;
        }
        this.f1348.m1482(fragment, fragment.f993, false);
        androidx.fragment.app.Fragment fragment2 = this.f1347;
        fragment2.m1067(fragment2.f993);
        androidx.fragment.app.C0330 c0330 = this.f1348;
        androidx.fragment.app.Fragment fragment3 = this.f1347;
        c0330.m1486(fragment3, fragment3.f993, false);
    }

    public C0311(androidx.fragment.app.C0330 c0330, androidx.fragment.app.C0315 c0315, java.lang.ClassLoader classLoader, androidx.fragment.app.C0329 c0329, androidx.fragment.app.C0308 c0308) {
        this.f1348 = c0330;
        this.f1346 = c0315;
        androidx.fragment.app.Fragment fragmentMo1313 = c0329.mo1313(classLoader, c0308.f1336);
        this.f1347 = fragmentMo1313;
        android.os.Bundle bundle = c0308.f1340;
        if (bundle != null) {
            bundle.setClassLoader(classLoader);
        }
        fragmentMo1313.m1048(c0308.f1340);
        fragmentMo1313.f1003 = c0308.f1337;
        fragmentMo1313.f980 = c0308.f1341;
        fragmentMo1313.f1013 = true;
        fragmentMo1313.f977 = c0308.f1345;
        fragmentMo1313.f969 = c0308.f1338;
        fragmentMo1313.f967 = c0308.f1339;
        fragmentMo1313.f975 = c0308.f1333;
        fragmentMo1313.f984 = c0308.f1334;
        fragmentMo1313.f1009 = c0308.f1343;
        fragmentMo1313.f1017 = c0308.f1342;
        fragmentMo1313.f987 = androidx.lifecycle.AbstractC0360.EnumC0362.values()[c0308.f1344];
        android.os.Bundle bundle2 = c0308.f1335;
        if (bundle2 != null) {
            fragmentMo1313.f993 = bundle2;
        } else {
            fragmentMo1313.f993 = new android.os.Bundle();
        }
        if (androidx.fragment.app.AbstractC0254.m1189(2)) {
            java.util.Objects.toString(fragmentMo1313);
        }
    }

    public C0311(androidx.fragment.app.C0330 c0330, androidx.fragment.app.C0315 c0315, androidx.fragment.app.Fragment fragment, androidx.fragment.app.C0308 c0308) {
        this.f1348 = c0330;
        this.f1346 = c0315;
        this.f1347 = fragment;
        fragment.f1007 = null;
        fragment.f1018 = null;
        fragment.f996 = 0;
        fragment.f971 = false;
        fragment.f1015 = false;
        androidx.fragment.app.Fragment fragment2 = fragment.f982;
        fragment.f1014 = fragment2 != null ? fragment2.f1003 : null;
        fragment.f982 = null;
        android.os.Bundle bundle = c0308.f1335;
        if (bundle != null) {
            fragment.f993 = bundle;
        } else {
            fragment.f993 = new android.os.Bundle();
        }
    }
}
