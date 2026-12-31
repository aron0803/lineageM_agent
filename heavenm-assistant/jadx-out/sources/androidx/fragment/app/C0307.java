package androidx.fragment.app;

/* JADX INFO: renamed from: androidx.fragment.app.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C0307 extends androidx.fragment.app.AbstractC0274 implements androidx.fragment.app.AbstractC0254.InterfaceC0259 {

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public int f1330;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public final androidx.fragment.app.AbstractC0254 f1331;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public boolean f1332;

    public C0307(androidx.fragment.app.AbstractC0254 abstractC0254) {
        super(abstractC0254.m1248(), abstractC0254.m1194() != null ? abstractC0254.m1194().m1447().getClassLoader() : null);
        this.f1330 = -1;
        this.f1331 = abstractC0254;
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public static boolean m1379(androidx.fragment.app.AbstractC0274.C0275 c0275) {
        androidx.fragment.app.Fragment fragment = c0275.f1220;
        return (fragment == null || !fragment.f1015 || fragment.f1002 == null || fragment.f1009 || fragment.f1017 || !fragment.m995()) ? false : true;
    }

    public java.lang.String toString() {
        java.lang.StringBuilder sb = new java.lang.StringBuilder(128);
        sb.append("BackStackEntry{");
        sb.append(java.lang.Integer.toHexString(java.lang.System.identityHashCode(this)));
        if (this.f1330 >= 0) {
            sb.append(" #");
            sb.append(this.f1330);
        }
        if (this.f1212 != null) {
            sb.append(" ");
            sb.append(this.f1212);
        }
        sb.append("}");
        return sb.toString();
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public boolean m1380() {
        for (int i = 0; i < this.f1207.size(); i++) {
            if (m1379(this.f1207.get(i))) {
                return true;
            }
        }
        return false;
    }

    @Override // androidx.fragment.app.AbstractC0274
    /* JADX INFO: renamed from: Խ */
    public void mo1317() {
        m1318();
        this.f1331.m1235(this, true);
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public int m1381(boolean z) {
        if (this.f1332) {
            throw new java.lang.IllegalStateException("commit already called");
        }
        if (androidx.fragment.app.AbstractC0254.m1189(2)) {
            toString();
            java.io.PrintWriter printWriter = new java.io.PrintWriter(new androidx.fragment.app.C0323("FragmentManager"));
            m1392("  ", printWriter);
            printWriter.close();
        }
        this.f1332 = true;
        if (this.f1204) {
            this.f1330 = this.f1331.m1219();
        } else {
            this.f1330 = -1;
        }
        this.f1331.m1240(this, z);
        return this.f1330;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public void m1382(java.lang.String str, java.io.PrintWriter printWriter, boolean z) {
        java.lang.String str2;
        if (z) {
            printWriter.print(str);
            printWriter.print("mName=");
            printWriter.print(this.f1212);
            printWriter.print(" mIndex=");
            printWriter.print(this.f1330);
            printWriter.print(" mCommitted=");
            printWriter.println(this.f1332);
            if (this.f1200 != 0) {
                printWriter.print(str);
                printWriter.print("mTransition=#");
                printWriter.print(java.lang.Integer.toHexString(this.f1200));
            }
            if (this.f1213 != 0 || this.f1218 != 0) {
                printWriter.print(str);
                printWriter.print("mEnterAnim=#");
                printWriter.print(java.lang.Integer.toHexString(this.f1213));
                printWriter.print(" mExitAnim=#");
                printWriter.println(java.lang.Integer.toHexString(this.f1218));
            }
            if (this.f1208 != 0 || this.f1211 != 0) {
                printWriter.print(str);
                printWriter.print("mPopEnterAnim=#");
                printWriter.print(java.lang.Integer.toHexString(this.f1208));
                printWriter.print(" mPopExitAnim=#");
                printWriter.println(java.lang.Integer.toHexString(this.f1211));
            }
            if (this.f1214 != 0 || this.f1217 != null) {
                printWriter.print(str);
                printWriter.print("mBreadCrumbTitleRes=#");
                printWriter.print(java.lang.Integer.toHexString(this.f1214));
                printWriter.print(" mBreadCrumbTitleText=");
                printWriter.println(this.f1217);
            }
            if (this.f1205 != 0 || this.f1203 != null) {
                printWriter.print(str);
                printWriter.print("mBreadCrumbShortTitleRes=#");
                printWriter.print(java.lang.Integer.toHexString(this.f1205));
                printWriter.print(" mBreadCrumbShortTitleText=");
                printWriter.println(this.f1203);
            }
        }
        if (this.f1207.isEmpty()) {
            return;
        }
        printWriter.print(str);
        printWriter.println("Operations:");
        int size = this.f1207.size();
        for (int i = 0; i < size; i++) {
            androidx.fragment.app.AbstractC0274.C0275 c0275 = this.f1207.get(i);
            switch (c0275.f1223) {
                case 0:
                    str2 = "NULL";
                    break;
                case 1:
                    str2 = "ADD";
                    break;
                case 2:
                    str2 = "REPLACE";
                    break;
                case 3:
                    str2 = "REMOVE";
                    break;
                case 4:
                    str2 = "HIDE";
                    break;
                case 5:
                    str2 = "SHOW";
                    break;
                case 6:
                    str2 = "DETACH";
                    break;
                case 7:
                    str2 = "ATTACH";
                    break;
                case 8:
                    str2 = "SET_PRIMARY_NAV";
                    break;
                case 9:
                    str2 = "UNSET_PRIMARY_NAV";
                    break;
                case 10:
                    str2 = "OP_SET_MAX_LIFECYCLE";
                    break;
                default:
                    str2 = "cmd=" + c0275.f1223;
                    break;
            }
            printWriter.print(str);
            printWriter.print("  Op #");
            printWriter.print(i);
            printWriter.print(": ");
            printWriter.print(str2);
            printWriter.print(" ");
            printWriter.println(c0275.f1220);
            if (z) {
                if (c0275.f1221 != 0 || c0275.f1225 != 0) {
                    printWriter.print(str);
                    printWriter.print("enterAnim=#");
                    printWriter.print(java.lang.Integer.toHexString(c0275.f1221));
                    printWriter.print(" exitAnim=#");
                    printWriter.println(java.lang.Integer.toHexString(c0275.f1225));
                }
                if (c0275.f1226 != 0 || c0275.f1222 != 0) {
                    printWriter.print(str);
                    printWriter.print("popEnterAnim=#");
                    printWriter.print(java.lang.Integer.toHexString(c0275.f1226));
                    printWriter.print(" popExitAnim=#");
                    printWriter.println(java.lang.Integer.toHexString(c0275.f1222));
                }
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0027  */
    /* JADX WARN: Code duplicated, block: B:14:0x002d  */
    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public androidx.fragment.app.Fragment m1383(java.util.ArrayList<androidx.fragment.app.Fragment> arrayList, androidx.fragment.app.Fragment fragment) {
        for (int size = this.f1207.size() - 1; size >= 0; size--) {
            androidx.fragment.app.AbstractC0274.C0275 c0275 = this.f1207.get(size);
            int i = c0275.f1223;
            if (i == 1) {
                arrayList.remove(c0275.f1220);
            } else if (i != 3) {
                switch (i) {
                    case 6:
                        arrayList.add(c0275.f1220);
                        break;
                    case 7:
                        arrayList.remove(c0275.f1220);
                        break;
                    case 8:
                        fragment = null;
                        break;
                    case 9:
                        fragment = c0275.f1220;
                        break;
                    case 10:
                        c0275.f1219 = c0275.f1224;
                        break;
                }
            } else {
                arrayList.add(c0275.f1220);
            }
        }
        return fragment;
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public boolean m1384(java.util.ArrayList<androidx.fragment.app.C0307> arrayList, int i, int i2) {
        if (i2 == i) {
            return false;
        }
        int size = this.f1207.size();
        int i3 = -1;
        for (int i4 = 0; i4 < size; i4++) {
            androidx.fragment.app.Fragment fragment = this.f1207.get(i4).f1220;
            int i5 = fragment != null ? fragment.f969 : 0;
            if (i5 != 0 && i5 != i3) {
                for (int i6 = i; i6 < i2; i6++) {
                    androidx.fragment.app.C0307 c0307 = arrayList.get(i6);
                    int size2 = c0307.f1207.size();
                    for (int i7 = 0; i7 < size2; i7++) {
                        androidx.fragment.app.Fragment fragment2 = c0307.f1207.get(i7).f1220;
                        if ((fragment2 != null ? fragment2.f969 : 0) == i5) {
                            return true;
                        }
                    }
                }
                i3 = i5;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public void m1385(int i) {
        if (this.f1204) {
            if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                toString();
            }
            int size = this.f1207.size();
            for (int i2 = 0; i2 < size; i2++) {
                androidx.fragment.app.AbstractC0274.C0275 c0275 = this.f1207.get(i2);
                androidx.fragment.app.Fragment fragment = c0275.f1220;
                if (fragment != null) {
                    fragment.f996 += i;
                    if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                        java.util.Objects.toString(c0275.f1220);
                        int i3 = c0275.f1220.f996;
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public java.lang.String m1386() {
        return this.f1212;
    }

    @Override // androidx.fragment.app.AbstractC0274
    /* JADX INFO: renamed from: ⱍ */
    public int mo1322() {
        return m1381(true);
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public boolean m1387(int i) {
        int size = this.f1207.size();
        for (int i2 = 0; i2 < size; i2++) {
            androidx.fragment.app.Fragment fragment = this.f1207.get(i2).f1220;
            int i3 = fragment != null ? fragment.f969 : 0;
            if (i3 != 0 && i3 == i) {
                return true;
            }
        }
        return false;
    }

    @Override // androidx.fragment.app.AbstractC0254.InterfaceC0259
    /* JADX INFO: renamed from: Ⲩ */
    public boolean mo1302(java.util.ArrayList<androidx.fragment.app.C0307> arrayList, java.util.ArrayList<java.lang.Boolean> arrayList2) {
        if (androidx.fragment.app.AbstractC0254.m1189(2)) {
            toString();
        }
        arrayList.add(this);
        arrayList2.add(java.lang.Boolean.FALSE);
        if (!this.f1204) {
            return true;
        }
        this.f1331.m1296(this);
        return true;
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void m1388() {
        int size = this.f1207.size();
        for (int i = 0; i < size; i++) {
            androidx.fragment.app.AbstractC0274.C0275 c0275 = this.f1207.get(i);
            androidx.fragment.app.Fragment fragment = c0275.f1220;
            if (fragment != null) {
                fragment.m1077(false);
                fragment.m967(this.f1200);
                fragment.m973(this.f1201, this.f1215);
            }
            switch (c0275.f1223) {
                case 1:
                    fragment.m1040(c0275.f1221, c0275.f1225, c0275.f1226, c0275.f1222);
                    this.f1331.m1237(fragment, false);
                    this.f1331.m1269(fragment);
                    break;
                case 2:
                default:
                    throw new java.lang.IllegalArgumentException("Unknown cmd: " + c0275.f1223);
                case 3:
                    fragment.m1040(c0275.f1221, c0275.f1225, c0275.f1226, c0275.f1222);
                    this.f1331.m1229(fragment);
                    break;
                case 4:
                    fragment.m1040(c0275.f1221, c0275.f1225, c0275.f1226, c0275.f1222);
                    this.f1331.m1244(fragment);
                    break;
                case 5:
                    fragment.m1040(c0275.f1221, c0275.f1225, c0275.f1226, c0275.f1222);
                    this.f1331.m1237(fragment, false);
                    this.f1331.m1252(fragment);
                    break;
                case 6:
                    fragment.m1040(c0275.f1221, c0275.f1225, c0275.f1226, c0275.f1222);
                    this.f1331.m1247(fragment);
                    break;
                case 7:
                    fragment.m1040(c0275.f1221, c0275.f1225, c0275.f1226, c0275.f1222);
                    this.f1331.m1237(fragment, false);
                    this.f1331.m1271(fragment);
                    break;
                case 8:
                    this.f1331.m1232(fragment);
                    break;
                case 9:
                    this.f1331.m1232(null);
                    break;
                case 10:
                    this.f1331.m1203(fragment, c0275.f1219);
                    break;
            }
            if (!this.f1202 && c0275.f1223 != 1 && fragment != null && !androidx.fragment.app.AbstractC0254.f1122) {
                this.f1331.m1274(fragment);
            }
        }
        if (this.f1202 || androidx.fragment.app.AbstractC0254.f1122) {
            return;
        }
        androidx.fragment.app.AbstractC0254 abstractC0254 = this.f1331;
        abstractC0254.m1297(abstractC0254.f1158, true);
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public void m1389(boolean z) {
        for (int size = this.f1207.size() - 1; size >= 0; size--) {
            androidx.fragment.app.AbstractC0274.C0275 c0275 = this.f1207.get(size);
            androidx.fragment.app.Fragment fragment = c0275.f1220;
            if (fragment != null) {
                fragment.m1077(true);
                fragment.m967(androidx.fragment.app.AbstractC0254.m1184(this.f1200));
                fragment.m973(this.f1215, this.f1201);
            }
            switch (c0275.f1223) {
                case 1:
                    fragment.m1040(c0275.f1221, c0275.f1225, c0275.f1226, c0275.f1222);
                    this.f1331.m1237(fragment, true);
                    this.f1331.m1229(fragment);
                    break;
                case 2:
                default:
                    throw new java.lang.IllegalArgumentException("Unknown cmd: " + c0275.f1223);
                case 3:
                    fragment.m1040(c0275.f1221, c0275.f1225, c0275.f1226, c0275.f1222);
                    this.f1331.m1269(fragment);
                    break;
                case 4:
                    fragment.m1040(c0275.f1221, c0275.f1225, c0275.f1226, c0275.f1222);
                    this.f1331.m1252(fragment);
                    break;
                case 5:
                    fragment.m1040(c0275.f1221, c0275.f1225, c0275.f1226, c0275.f1222);
                    this.f1331.m1237(fragment, true);
                    this.f1331.m1244(fragment);
                    break;
                case 6:
                    fragment.m1040(c0275.f1221, c0275.f1225, c0275.f1226, c0275.f1222);
                    this.f1331.m1271(fragment);
                    break;
                case 7:
                    fragment.m1040(c0275.f1221, c0275.f1225, c0275.f1226, c0275.f1222);
                    this.f1331.m1237(fragment, true);
                    this.f1331.m1247(fragment);
                    break;
                case 8:
                    this.f1331.m1232(null);
                    break;
                case 9:
                    this.f1331.m1232(fragment);
                    break;
                case 10:
                    this.f1331.m1203(fragment, c0275.f1224);
                    break;
            }
            if (!this.f1202 && c0275.f1223 != 3 && fragment != null && !androidx.fragment.app.AbstractC0254.f1122) {
                this.f1331.m1274(fragment);
            }
        }
        if (this.f1202 || !z || androidx.fragment.app.AbstractC0254.f1122) {
            return;
        }
        androidx.fragment.app.AbstractC0254 abstractC0254 = this.f1331;
        abstractC0254.m1297(abstractC0254.f1158, true);
    }

    @Override // androidx.fragment.app.AbstractC0274
    /* JADX INFO: renamed from: 㫗 */
    public void mo1323() {
        m1318();
        this.f1331.m1235(this, false);
    }

    /* JADX WARN: Code duplicated, block: B:34:0x00b2  */
    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public androidx.fragment.app.Fragment m1390(java.util.ArrayList<androidx.fragment.app.Fragment> arrayList, androidx.fragment.app.Fragment fragment) {
        androidx.fragment.app.Fragment fragment2 = fragment;
        int i = 0;
        while (i < this.f1207.size()) {
            androidx.fragment.app.AbstractC0274.C0275 c0275 = this.f1207.get(i);
            int i2 = c0275.f1223;
            if (i2 == 1) {
                arrayList.add(c0275.f1220);
            } else if (i2 == 2) {
                androidx.fragment.app.Fragment fragment3 = c0275.f1220;
                int i3 = fragment3.f969;
                boolean z = false;
                for (int size = arrayList.size() - 1; size >= 0; size--) {
                    androidx.fragment.app.Fragment fragment4 = arrayList.get(size);
                    if (fragment4.f969 == i3) {
                        if (fragment4 == fragment3) {
                            z = true;
                        } else {
                            if (fragment4 == fragment2) {
                                this.f1207.add(i, new androidx.fragment.app.AbstractC0274.C0275(9, fragment4));
                                i++;
                                fragment2 = null;
                            }
                            androidx.fragment.app.AbstractC0274.C0275 c0276 = new androidx.fragment.app.AbstractC0274.C0275(3, fragment4);
                            c0276.f1221 = c0275.f1221;
                            c0276.f1226 = c0275.f1226;
                            c0276.f1225 = c0275.f1225;
                            c0276.f1222 = c0275.f1222;
                            this.f1207.add(i, c0276);
                            arrayList.remove(fragment4);
                            i++;
                        }
                    }
                }
                if (z) {
                    this.f1207.remove(i);
                    i--;
                } else {
                    c0275.f1223 = 1;
                    arrayList.add(fragment3);
                }
            } else if (i2 == 3 || i2 == 6) {
                arrayList.remove(c0275.f1220);
                androidx.fragment.app.Fragment fragment5 = c0275.f1220;
                if (fragment5 == fragment2) {
                    this.f1207.add(i, new androidx.fragment.app.AbstractC0274.C0275(9, fragment5));
                    i++;
                    fragment2 = null;
                }
            } else if (i2 == 7) {
                arrayList.add(c0275.f1220);
            } else if (i2 == 8) {
                this.f1207.add(i, new androidx.fragment.app.AbstractC0274.C0275(9, fragment2));
                i++;
                fragment2 = c0275.f1220;
            }
            i++;
        }
        return fragment2;
    }

    @Override // androidx.fragment.app.AbstractC0274
    /* JADX INFO: renamed from: 㭈 */
    public androidx.fragment.app.AbstractC0274 mo1324(androidx.fragment.app.Fragment fragment) {
        androidx.fragment.app.AbstractC0254 abstractC0254 = fragment.f1001;
        if (abstractC0254 == null || abstractC0254 == this.f1331) {
            return super.mo1324(fragment);
        }
        throw new java.lang.IllegalStateException("Cannot remove Fragment attached to a different FragmentManager. Fragment " + fragment.toString() + " is already attached to a FragmentManager.");
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public void m1391(androidx.fragment.app.Fragment.InterfaceC0221 interfaceC0221) {
        for (int i = 0; i < this.f1207.size(); i++) {
            androidx.fragment.app.AbstractC0274.C0275 c0275 = this.f1207.get(i);
            if (m1379(c0275)) {
                c0275.f1220.m990(interfaceC0221);
            }
        }
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public void m1392(java.lang.String str, java.io.PrintWriter printWriter) {
        m1382(str, printWriter, true);
    }

    @Override // androidx.fragment.app.AbstractC0274
    /* JADX INFO: renamed from: 䅮 */
    public void mo1327(int i, androidx.fragment.app.Fragment fragment, java.lang.String str, int i2) {
        super.mo1327(i, fragment, str, i2);
        fragment.f1001 = this.f1331;
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public void m1393() {
        if (this.f1210 != null) {
            for (int i = 0; i < this.f1210.size(); i++) {
                this.f1210.get(i).run();
            }
            this.f1210 = null;
        }
    }

    @Override // androidx.fragment.app.AbstractC0274
    /* JADX INFO: renamed from: 䊌 */
    public int mo1329() {
        return m1381(false);
    }
}
