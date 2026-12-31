package androidx.fragment.app;

/* JADX INFO: renamed from: androidx.fragment.app.䅗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C0327 extends androidx.lifecycle.AbstractC0374 {

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static final androidx.lifecycle.C0355.InterfaceC0358 f1389 = new androidx.fragment.app.C0327.C0328();

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final boolean f1393;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.util.HashMap<java.lang.String, androidx.fragment.app.Fragment> f1392 = new java.util.HashMap<>();

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final java.util.HashMap<java.lang.String, androidx.fragment.app.C0327> f1395 = new java.util.HashMap<>();

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final java.util.HashMap<java.lang.String, androidx.lifecycle.C0364> f1396 = new java.util.HashMap<>();

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean f1394 = false;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean f1390 = false;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean f1391 = false;

    /* JADX INFO: renamed from: androidx.fragment.app.䅗$Ⲩ, reason: contains not printable characters */
    public class C0328 implements androidx.lifecycle.C0355.InterfaceC0358 {
        @Override // androidx.lifecycle.C0355.InterfaceC0358
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public <T extends androidx.lifecycle.AbstractC0374> T mo1478(java.lang.Class<T> cls) {
            return new androidx.fragment.app.C0327(true);
        }
    }

    public C0327(boolean z) {
        this.f1393 = z;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static androidx.fragment.app.C0327 m1466(androidx.lifecycle.C0364 c0364) {
        return (androidx.fragment.app.C0327) new androidx.lifecycle.C0355(c0364, f1389).m1549(androidx.fragment.app.C0327.class);
    }

    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && androidx.fragment.app.C0327.class == obj.getClass()) {
            androidx.fragment.app.C0327 c0327 = (androidx.fragment.app.C0327) obj;
            if (this.f1392.equals(c0327.f1392) && this.f1395.equals(c0327.f1395) && this.f1396.equals(c0327.f1396)) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        return (((this.f1392.hashCode() * 31) + this.f1395.hashCode()) * 31) + this.f1396.hashCode();
    }

    public java.lang.String toString() {
        java.lang.StringBuilder sb = new java.lang.StringBuilder("FragmentManagerViewModel{");
        sb.append(java.lang.Integer.toHexString(java.lang.System.identityHashCode(this)));
        sb.append("} Fragments (");
        java.util.Iterator<androidx.fragment.app.Fragment> it = this.f1392.values().iterator();
        while (it.hasNext()) {
            sb.append(it.next());
            if (it.hasNext()) {
                sb.append(", ");
            }
        }
        sb.append(") Child Non Config (");
        java.util.Iterator<java.lang.String> it2 = this.f1395.keySet().iterator();
        while (it2.hasNext()) {
            sb.append(it2.next());
            if (it2.hasNext()) {
                sb.append(", ");
            }
        }
        sb.append(") ViewModelStores (");
        java.util.Iterator<java.lang.String> it3 = this.f1396.keySet().iterator();
        while (it3.hasNext()) {
            sb.append(it3.next());
            if (it3.hasNext()) {
                sb.append(", ");
            }
        }
        sb.append(')');
        return sb.toString();
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public androidx.fragment.app.C0327 m1467(androidx.fragment.app.Fragment fragment) {
        androidx.fragment.app.C0327 c0327 = this.f1395.get(fragment.f1003);
        if (c0327 != null) {
            return c0327;
        }
        androidx.fragment.app.C0327 c0328 = new androidx.fragment.app.C0327(this.f1393);
        this.f1395.put(fragment.f1003, c0328);
        return c0328;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean m1468(androidx.fragment.app.Fragment fragment) {
        if (this.f1392.containsKey(fragment.f1003)) {
            return this.f1393 ? this.f1394 : !this.f1390;
        }
        return true;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public void m1469(boolean z) {
        this.f1391 = z;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m1470(androidx.fragment.app.Fragment fragment) {
        if (androidx.fragment.app.AbstractC0254.m1189(3)) {
            java.util.Objects.toString(fragment);
        }
        androidx.fragment.app.C0327 c0327 = this.f1395.get(fragment.f1003);
        if (c0327 != null) {
            c0327.mo1473();
            this.f1395.remove(fragment.f1003);
        }
        androidx.lifecycle.C0364 c0364 = this.f1396.get(fragment.f1003);
        if (c0364 != null) {
            c0364.m1561();
            this.f1396.remove(fragment.f1003);
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public androidx.fragment.app.Fragment m1471(java.lang.String str) {
        return this.f1392.get(str);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public androidx.lifecycle.C0364 m1472(androidx.fragment.app.Fragment fragment) {
        androidx.lifecycle.C0364 c0364 = this.f1396.get(fragment.f1003);
        if (c0364 != null) {
            return c0364;
        }
        androidx.lifecycle.C0364 c0365 = new androidx.lifecycle.C0364();
        this.f1396.put(fragment.f1003, c0365);
        return c0365;
    }

    @Override // androidx.lifecycle.AbstractC0374
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void mo1473() {
        if (androidx.fragment.app.AbstractC0254.m1189(3)) {
            toString();
        }
        this.f1394 = true;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean m1474() {
        return this.f1394;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public java.util.Collection<androidx.fragment.app.Fragment> m1475() {
        return new java.util.ArrayList(this.f1392.values());
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public void m1476(androidx.fragment.app.Fragment fragment) {
        if (this.f1391) {
            androidx.fragment.app.AbstractC0254.m1189(2);
        } else {
            if (this.f1392.remove(fragment.f1003) == null || !androidx.fragment.app.AbstractC0254.m1189(2)) {
                return;
            }
            fragment.toString();
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m1477(androidx.fragment.app.Fragment fragment) {
        if (this.f1391) {
            androidx.fragment.app.AbstractC0254.m1189(2);
        } else {
            if (this.f1392.containsKey(fragment.f1003)) {
                return;
            }
            this.f1392.put(fragment.f1003, fragment);
            if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                fragment.toString();
            }
        }
    }
}
