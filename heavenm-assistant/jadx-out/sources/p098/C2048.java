package p098;

/* JADX INFO: renamed from: 㙼.㧷, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2048 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.Object f9800;

    /* JADX INFO: renamed from: 㙼.㧷$ᡋ, reason: contains not printable characters */
    public static class C2049 extends p098.C2048.C2051 {
        public C2049(p098.C2048 c2048) {
            super(c2048);
        }

        @Override // android.view.accessibility.AccessibilityNodeProvider
        public android.view.accessibility.AccessibilityNodeInfo findFocus(int i) {
            p098.C2044 c2044Mo5652 = this.f9801.mo5652(i);
            if (c2044Mo5652 == null) {
                return null;
            }
            return c2044Mo5652.m7359();
        }
    }

    /* JADX INFO: renamed from: 㙼.㧷$ⰼ, reason: contains not printable characters */
    public static class C2050 extends p098.C2048.C2049 {
        public C2050(p098.C2048 c2048) {
            super(c2048);
        }

        @Override // android.view.accessibility.AccessibilityNodeProvider
        public void addExtraDataToAccessibilityNodeInfo(int i, android.view.accessibility.AccessibilityNodeInfo accessibilityNodeInfo, java.lang.String str, android.os.Bundle bundle) {
            this.f9801.m7426(i, p098.C2044.m7347(accessibilityNodeInfo), str, bundle);
        }
    }

    /* JADX INFO: renamed from: 㙼.㧷$Ⲩ, reason: contains not printable characters */
    public static class C2051 extends android.view.accessibility.AccessibilityNodeProvider {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final p098.C2048 f9801;

        public C2051(p098.C2048 c2048) {
            this.f9801 = c2048;
        }

        @Override // android.view.accessibility.AccessibilityNodeProvider
        public android.view.accessibility.AccessibilityNodeInfo createAccessibilityNodeInfo(int i) {
            p098.C2044 c2044Mo5650 = this.f9801.mo5650(i);
            if (c2044Mo5650 == null) {
                return null;
            }
            return c2044Mo5650.m7359();
        }

        @Override // android.view.accessibility.AccessibilityNodeProvider
        public java.util.List<android.view.accessibility.AccessibilityNodeInfo> findAccessibilityNodeInfosByText(java.lang.String str, int i) {
            java.util.List<p098.C2044> listM7425 = this.f9801.m7425(str, i);
            if (listM7425 == null) {
                return null;
            }
            java.util.ArrayList arrayList = new java.util.ArrayList();
            int size = listM7425.size();
            for (int i2 = 0; i2 < size; i2++) {
                arrayList.add(listM7425.get(i2).m7359());
            }
            return arrayList;
        }

        @Override // android.view.accessibility.AccessibilityNodeProvider
        public boolean performAction(int i, int i2, android.os.Bundle bundle) {
            return this.f9801.mo5651(i, i2, bundle);
        }
    }

    public C2048() {
        if (android.os.Build.VERSION.SDK_INT >= 26) {
            this.f9800 = new p098.C2048.C2050(this);
        } else {
            this.f9800 = new p098.C2048.C2049(this);
        }
    }

    /* JADX INFO: renamed from: ᡋ */
    public p098.C2044 mo5650(int i) {
        return null;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.util.List<p098.C2044> m7425(java.lang.String str, int i) {
        return null;
    }

    /* JADX INFO: renamed from: ⱍ */
    public boolean mo5651(int i, int i2, android.os.Bundle bundle) {
        return false;
    }

    /* JADX INFO: renamed from: 㷘 */
    public p098.C2044 mo5652(int i) {
        return null;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.lang.Object m7427() {
        return this.f9800;
    }

    public C2048(java.lang.Object obj) {
        this.f9800 = obj;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m7426(int i, p098.C2044 c2044, java.lang.String str, android.os.Bundle bundle) {
    }
}
