package androidx.recyclerview.widget;

/* JADX INFO: renamed from: androidx.recyclerview.widget.ᔫ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0449 extends p116.C2459 {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final androidx.recyclerview.widget.RecyclerView f1812;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final androidx.recyclerview.widget.C0449.C0450 f1813;

    /* JADX INFO: renamed from: androidx.recyclerview.widget.ᔫ$Ⲩ, reason: contains not printable characters */
    public static class C0450 extends p116.C2459 {

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final androidx.recyclerview.widget.C0449 f1814;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public java.util.Map<android.view.View, p116.C2459> f1815 = new java.util.WeakHashMap();

        public C0450(androidx.recyclerview.widget.C0449 c0449) {
            this.f1814 = c0449;
        }

        @Override // p116.C2459
        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public void mo2205(android.view.View view, android.view.accessibility.AccessibilityEvent accessibilityEvent) {
            p116.C2459 c2459 = this.f1815.get(view);
            if (c2459 != null) {
                c2459.mo2205(view, accessibilityEvent);
            } else {
                super.mo2205(view, accessibilityEvent);
            }
        }

        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public void m2206(android.view.View view) {
            p116.C2459 c2459M8719 = p116.C2415.m8719(view);
            if (c2459M8719 == null || c2459M8719 == this) {
                return;
            }
            this.f1815.put(view, c2459M8719);
        }

        @Override // p116.C2459
        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public boolean mo2207(android.view.ViewGroup viewGroup, android.view.View view, android.view.accessibility.AccessibilityEvent accessibilityEvent) {
            p116.C2459 c2459 = this.f1815.get(viewGroup);
            return c2459 != null ? c2459.mo2207(viewGroup, view, accessibilityEvent) : super.mo2207(viewGroup, view, accessibilityEvent);
        }

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public p116.C2459 m2208(android.view.View view) {
            return this.f1815.remove(view);
        }

        @Override // p116.C2459
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p098.C2048 mo2209(android.view.View view) {
            p116.C2459 c2459 = this.f1815.get(view);
            return c2459 != null ? c2459.mo2209(view) : super.mo2209(view);
        }

        @Override // p116.C2459
        /* JADX INFO: renamed from: ⱍ */
        public void mo828(android.view.View view, android.view.accessibility.AccessibilityEvent accessibilityEvent) {
            p116.C2459 c2459 = this.f1815.get(view);
            if (c2459 != null) {
                c2459.mo828(view, accessibilityEvent);
            } else {
                super.mo828(view, accessibilityEvent);
            }
        }

        @Override // p116.C2459
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean mo2210(android.view.View view, android.view.accessibility.AccessibilityEvent accessibilityEvent) {
            p116.C2459 c2459 = this.f1815.get(view);
            return c2459 != null ? c2459.mo2210(view, accessibilityEvent) : super.mo2210(view, accessibilityEvent);
        }

        @Override // p116.C2459
        /* JADX INFO: renamed from: 㫗 */
        public void mo829(android.view.View view, p098.C2044 c2044) {
            if (this.f1814.m2203() || this.f1814.f1812.getLayoutManager() == null) {
                super.mo829(view, c2044);
                return;
            }
            this.f1814.f1812.getLayoutManager().onInitializeAccessibilityNodeInfoForItem(view, c2044);
            p116.C2459 c2459 = this.f1815.get(view);
            if (c2459 != null) {
                c2459.mo829(view, c2044);
            } else {
                super.mo829(view, c2044);
            }
        }

        @Override // p116.C2459
        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public void mo2211(android.view.View view, int i) {
            p116.C2459 c2459 = this.f1815.get(view);
            if (c2459 != null) {
                c2459.mo2211(view, i);
            } else {
                super.mo2211(view, i);
            }
        }

        @Override // p116.C2459
        /* JADX INFO: renamed from: 䅮 */
        public boolean mo830(android.view.View view, int i, android.os.Bundle bundle) {
            if (this.f1814.m2203() || this.f1814.f1812.getLayoutManager() == null) {
                return super.mo830(view, i, bundle);
            }
            p116.C2459 c2459 = this.f1815.get(view);
            if (c2459 != null) {
                if (c2459.mo830(view, i, bundle)) {
                    return true;
                }
            } else if (super.mo830(view, i, bundle)) {
                return true;
            }
            return this.f1814.f1812.getLayoutManager().performAccessibilityActionForItem(view, i, bundle);
        }

        @Override // p116.C2459
        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public void mo2212(android.view.View view, android.view.accessibility.AccessibilityEvent accessibilityEvent) {
            p116.C2459 c2459 = this.f1815.get(view);
            if (c2459 != null) {
                c2459.mo2212(view, accessibilityEvent);
            } else {
                super.mo2212(view, accessibilityEvent);
            }
        }
    }

    public C0449(androidx.recyclerview.widget.RecyclerView recyclerView) {
        this.f1812 = recyclerView;
        p116.C2459 c2459M2204 = m2204();
        if (c2459M2204 == null || !(c2459M2204 instanceof androidx.recyclerview.widget.C0449.C0450)) {
            this.f1813 = new androidx.recyclerview.widget.C0449.C0450(this);
        } else {
            this.f1813 = (androidx.recyclerview.widget.C0449.C0450) c2459M2204;
        }
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean m2203() {
        return this.f1812.m1795();
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public p116.C2459 m2204() {
        return this.f1813;
    }

    @Override // p116.C2459
    /* JADX INFO: renamed from: ⱍ */
    public void mo828(android.view.View view, android.view.accessibility.AccessibilityEvent accessibilityEvent) {
        super.mo828(view, accessibilityEvent);
        if (!(view instanceof androidx.recyclerview.widget.RecyclerView) || m2203()) {
            return;
        }
        androidx.recyclerview.widget.RecyclerView recyclerView = (androidx.recyclerview.widget.RecyclerView) view;
        if (recyclerView.getLayoutManager() != null) {
            recyclerView.getLayoutManager().onInitializeAccessibilityEvent(accessibilityEvent);
        }
    }

    @Override // p116.C2459
    /* JADX INFO: renamed from: 㫗 */
    public void mo829(android.view.View view, p098.C2044 c2044) {
        super.mo829(view, c2044);
        if (m2203() || this.f1812.getLayoutManager() == null) {
            return;
        }
        this.f1812.getLayoutManager().onInitializeAccessibilityNodeInfo(c2044);
    }

    @Override // p116.C2459
    /* JADX INFO: renamed from: 䅮 */
    public boolean mo830(android.view.View view, int i, android.os.Bundle bundle) {
        if (super.mo830(view, i, bundle)) {
            return true;
        }
        if (m2203() || this.f1812.getLayoutManager() == null) {
            return false;
        }
        return this.f1812.getLayoutManager().performAccessibilityAction(i, bundle);
    }
}
