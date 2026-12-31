package androidx.fragment.app;

/* JADX INFO: renamed from: androidx.fragment.app.㬸, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0315 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public androidx.fragment.app.C0327 f1355;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.util.ArrayList<androidx.fragment.app.Fragment> f1356 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.util.HashMap<java.lang.String, androidx.fragment.app.C0311> f1354 = new java.util.HashMap<>();

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public androidx.fragment.app.Fragment m1419(java.lang.String str) {
        if (str != null) {
            for (int size = this.f1356.size() - 1; size >= 0; size--) {
                androidx.fragment.app.Fragment fragment = this.f1356.get(size);
                if (fragment != null && str.equals(fragment.f967)) {
                    return fragment;
                }
            }
        }
        if (str == null) {
            return null;
        }
        for (androidx.fragment.app.C0311 c0311 : this.f1354.values()) {
            if (c0311 != null) {
                androidx.fragment.app.Fragment fragmentM1411 = c0311.m1411();
                if (str.equals(fragmentM1411.f967)) {
                    return fragmentM1411;
                }
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public void m1420(androidx.fragment.app.C0311 c0311) {
        androidx.fragment.app.Fragment fragmentM1411 = c0311.m1411();
        if (m1428(fragmentM1411.f1003)) {
            return;
        }
        this.f1354.put(fragmentM1411.f1003, c0311);
        if (fragmentM1411.f997) {
            if (fragmentM1411.f975) {
                this.f1355.m1477(fragmentM1411);
            } else {
                this.f1355.m1476(fragmentM1411);
            }
            fragmentM1411.f997 = false;
        }
        if (androidx.fragment.app.AbstractC0254.m1189(2)) {
            fragmentM1411.toString();
        }
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public void m1421() {
        java.util.ArrayList<androidx.fragment.app.Fragment> arrayList = this.f1356;
        int size = arrayList.size();
        int i = 0;
        while (i < size) {
            androidx.fragment.app.Fragment fragment = arrayList.get(i);
            i++;
            androidx.fragment.app.C0311 c0311 = this.f1354.get(fragment.f1003);
            if (c0311 != null) {
                c0311.m1416();
            }
        }
        for (androidx.fragment.app.C0311 c0312 : this.f1354.values()) {
            if (c0312 != null) {
                c0312.m1416();
                androidx.fragment.app.Fragment fragmentM1411 = c0312.m1411();
                if (fragmentM1411.f984 && !fragmentM1411.m1022()) {
                    m1439(c0312);
                }
            }
        }
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public void m1422(androidx.fragment.app.C0327 c0327) {
        this.f1355 = c0327;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public androidx.fragment.app.C0327 m1423() {
        return this.f1355;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public androidx.fragment.app.Fragment m1424(java.lang.String str) {
        androidx.fragment.app.Fragment fragmentM964;
        for (androidx.fragment.app.C0311 c0311 : this.f1354.values()) {
            if (c0311 != null && (fragmentM964 = c0311.m1411().m964(str)) != null) {
                return fragmentM964;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public java.util.List<androidx.fragment.app.Fragment> m1425() {
        java.util.ArrayList arrayList;
        if (this.f1356.isEmpty()) {
            return java.util.Collections.EMPTY_LIST;
        }
        synchronized (this.f1356) {
            arrayList = new java.util.ArrayList(this.f1356);
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m1426() {
        this.f1354.values().removeAll(java.util.Collections.singleton(null));
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public java.util.ArrayList<androidx.fragment.app.C0308> m1427() {
        java.util.ArrayList<androidx.fragment.app.C0308> arrayList = new java.util.ArrayList<>(this.f1354.size());
        for (androidx.fragment.app.C0311 c0311 : this.f1354.values()) {
            if (c0311 != null) {
                androidx.fragment.app.Fragment fragmentM1411 = c0311.m1411();
                androidx.fragment.app.C0308 c0308M1398 = c0311.m1398();
                arrayList.add(c0308M1398);
                if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                    java.util.Objects.toString(fragmentM1411);
                    java.util.Objects.toString(c0308M1398.f1335);
                }
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean m1428(java.lang.String str) {
        return this.f1354.get(str) != null;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public androidx.fragment.app.Fragment m1429(java.lang.String str) {
        androidx.fragment.app.C0311 c0311 = this.f1354.get(str);
        if (c0311 != null) {
            return c0311.m1411();
        }
        return null;
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public java.util.ArrayList<java.lang.String> m1430() {
        synchronized (this.f1356) {
            try {
                if (this.f1356.isEmpty()) {
                    return null;
                }
                java.util.ArrayList<java.lang.String> arrayList = new java.util.ArrayList<>(this.f1356.size());
                java.util.ArrayList<androidx.fragment.app.Fragment> arrayList2 = this.f1356;
                int size = arrayList2.size();
                int i = 0;
                while (i < size) {
                    androidx.fragment.app.Fragment fragment = arrayList2.get(i);
                    i++;
                    androidx.fragment.app.Fragment fragment2 = fragment;
                    arrayList.add(fragment2.f1003);
                    if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                        fragment2.toString();
                    }
                }
                return arrayList;
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m1431(androidx.fragment.app.Fragment fragment) {
        if (this.f1356.contains(fragment)) {
            throw new java.lang.IllegalStateException("Fragment already added: " + fragment);
        }
        synchronized (this.f1356) {
            this.f1356.add(fragment);
        }
        fragment.f1015 = true;
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void m1432(androidx.fragment.app.Fragment fragment) {
        synchronized (this.f1356) {
            this.f1356.remove(fragment);
        }
        fragment.f1015 = false;
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public void m1433() {
        this.f1354.clear();
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public androidx.fragment.app.Fragment m1434(int i) {
        for (int size = this.f1356.size() - 1; size >= 0; size--) {
            androidx.fragment.app.Fragment fragment = this.f1356.get(size);
            if (fragment != null && fragment.f977 == i) {
                return fragment;
            }
        }
        for (androidx.fragment.app.C0311 c0311 : this.f1354.values()) {
            if (c0311 != null) {
                androidx.fragment.app.Fragment fragmentM1411 = c0311.m1411();
                if (fragmentM1411.f977 == i) {
                    return fragmentM1411;
                }
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public void m1435(java.util.List<java.lang.String> list) {
        this.f1356.clear();
        if (list != null) {
            for (java.lang.String str : list) {
                androidx.fragment.app.Fragment fragmentM1429 = m1429(str);
                if (fragmentM1429 == null) {
                    throw new java.lang.IllegalStateException("No instantiated fragment for (" + str + ")");
                }
                if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                    fragmentM1429.toString();
                }
                m1431(fragmentM1429);
            }
        }
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public java.util.List<androidx.fragment.app.C0311> m1436() {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        for (androidx.fragment.app.C0311 c0311 : this.f1354.values()) {
            if (c0311 != null) {
                arrayList.add(c0311);
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m1437(int i) {
        for (androidx.fragment.app.C0311 c0311 : this.f1354.values()) {
            if (c0311 != null) {
                c0311.m1408(i);
            }
        }
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public java.util.List<androidx.fragment.app.Fragment> m1438() {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        for (androidx.fragment.app.C0311 c0311 : this.f1354.values()) {
            if (c0311 != null) {
                arrayList.add(c0311.m1411());
            } else {
                arrayList.add(null);
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public void m1439(androidx.fragment.app.C0311 c0311) {
        androidx.fragment.app.Fragment fragmentM1411 = c0311.m1411();
        if (fragmentM1411.f975) {
            this.f1355.m1476(fragmentM1411);
        }
        if (this.f1354.put(fragmentM1411.f1003, null) != null && androidx.fragment.app.AbstractC0254.m1189(2)) {
            fragmentM1411.toString();
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public int m1440(androidx.fragment.app.Fragment fragment) {
        android.view.View view;
        android.view.View view2;
        android.view.ViewGroup viewGroup = fragment.f981;
        if (viewGroup == null) {
            return -1;
        }
        int iIndexOf = this.f1356.indexOf(fragment);
        for (int i = iIndexOf - 1; i >= 0; i--) {
            androidx.fragment.app.Fragment fragment2 = this.f1356.get(i);
            if (fragment2.f981 == viewGroup && (view2 = fragment2.f1002) != null) {
                return viewGroup.indexOfChild(view2) + 1;
            }
        }
        while (true) {
            iIndexOf++;
            if (iIndexOf >= this.f1356.size()) {
                return -1;
            }
            androidx.fragment.app.Fragment fragment3 = this.f1356.get(iIndexOf);
            if (fragment3.f981 == viewGroup && (view = fragment3.f1002) != null) {
                return viewGroup.indexOfChild(view);
            }
        }
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public androidx.fragment.app.C0311 m1441(java.lang.String str) {
        return this.f1354.get(str);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m1442(java.lang.String str, java.io.FileDescriptor fileDescriptor, java.io.PrintWriter printWriter, java.lang.String[] strArr) {
        java.lang.String str2 = str + "    ";
        if (!this.f1354.isEmpty()) {
            printWriter.print(str);
            printWriter.println("Active Fragments:");
            for (androidx.fragment.app.C0311 c0311 : this.f1354.values()) {
                printWriter.print(str);
                if (c0311 != null) {
                    androidx.fragment.app.Fragment fragmentM1411 = c0311.m1411();
                    printWriter.println(fragmentM1411);
                    fragmentM1411.m1029(str2, fileDescriptor, printWriter, strArr);
                } else {
                    printWriter.println("null");
                }
            }
        }
        int size = this.f1356.size();
        if (size > 0) {
            printWriter.print(str);
            printWriter.println("Added Fragments:");
            for (int i = 0; i < size; i++) {
                androidx.fragment.app.Fragment fragment = this.f1356.get(i);
                printWriter.print(str);
                printWriter.print("  #");
                printWriter.print(i);
                printWriter.print(": ");
                printWriter.println(fragment.toString());
            }
        }
    }
}
