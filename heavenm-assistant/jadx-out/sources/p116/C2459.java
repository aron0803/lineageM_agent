package p116;

/* JADX INFO: renamed from: 㳪.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2459 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final android.view.View.AccessibilityDelegate f11011 = new android.view.View.AccessibilityDelegate();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.view.View.AccessibilityDelegate f11012;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.view.View.AccessibilityDelegate f11013;

    /* JADX INFO: renamed from: 㳪.Ⲩ$Ⲩ, reason: contains not printable characters */
    public static final class C2460 extends android.view.View.AccessibilityDelegate {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final p116.C2459 f11014;

        public C2460(p116.C2459 c2459) {
            this.f11014 = c2459;
        }

        @Override // android.view.View.AccessibilityDelegate
        public boolean dispatchPopulateAccessibilityEvent(android.view.View view, android.view.accessibility.AccessibilityEvent accessibilityEvent) {
            return this.f11014.mo2210(view, accessibilityEvent);
        }

        @Override // android.view.View.AccessibilityDelegate
        public android.view.accessibility.AccessibilityNodeProvider getAccessibilityNodeProvider(android.view.View view) {
            p098.C2048 c2048Mo2209 = this.f11014.mo2209(view);
            if (c2048Mo2209 != null) {
                return (android.view.accessibility.AccessibilityNodeProvider) c2048Mo2209.m7427();
            }
            return null;
        }

        @Override // android.view.View.AccessibilityDelegate
        public void onInitializeAccessibilityEvent(android.view.View view, android.view.accessibility.AccessibilityEvent accessibilityEvent) {
            this.f11014.mo828(view, accessibilityEvent);
        }

        @Override // android.view.View.AccessibilityDelegate
        public void onInitializeAccessibilityNodeInfo(android.view.View view, android.view.accessibility.AccessibilityNodeInfo accessibilityNodeInfo) {
            p098.C2044 c2044M7347 = p098.C2044.m7347(accessibilityNodeInfo);
            c2044M7347.m7417(p116.C2415.m8716(view));
            c2044M7347.m7405(p116.C2415.m8698(view));
            c2044M7347.m7357(p116.C2415.m8672(view));
            c2044M7347.m7394(p116.C2415.m8708(view));
            this.f11014.mo829(view, c2044M7347);
            c2044M7347.m7418(accessibilityNodeInfo.getText(), view);
            java.util.List<p098.C2044.C2047> listM8919 = p116.C2459.m8919(view);
            for (int i = 0; i < listM8919.size(); i++) {
                c2044M7347.m7372(listM8919.get(i));
            }
        }

        @Override // android.view.View.AccessibilityDelegate
        public void onPopulateAccessibilityEvent(android.view.View view, android.view.accessibility.AccessibilityEvent accessibilityEvent) {
            this.f11014.mo2205(view, accessibilityEvent);
        }

        @Override // android.view.View.AccessibilityDelegate
        public boolean onRequestSendAccessibilityEvent(android.view.ViewGroup viewGroup, android.view.View view, android.view.accessibility.AccessibilityEvent accessibilityEvent) {
            return this.f11014.mo2207(viewGroup, view, accessibilityEvent);
        }

        @Override // android.view.View.AccessibilityDelegate
        public boolean performAccessibilityAction(android.view.View view, int i, android.os.Bundle bundle) {
            return this.f11014.mo830(view, i, bundle);
        }

        @Override // android.view.View.AccessibilityDelegate
        public void sendAccessibilityEvent(android.view.View view, int i) {
            this.f11014.mo2211(view, i);
        }

        @Override // android.view.View.AccessibilityDelegate
        public void sendAccessibilityEventUnchecked(android.view.View view, android.view.accessibility.AccessibilityEvent accessibilityEvent) {
            this.f11014.mo2212(view, accessibilityEvent);
        }
    }

    public C2459() {
        this(f11011);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.util.List<p098.C2044.C2047> m8919(android.view.View view) {
        java.util.List<p098.C2044.C2047> list = (java.util.List) view.getTag(p109.C2221.f10383);
        return list == null ? java.util.Collections.EMPTY_LIST : list;
    }

    /* JADX INFO: renamed from: Խ */
    public void mo2205(android.view.View view, android.view.accessibility.AccessibilityEvent accessibilityEvent) {
        this.f11013.onPopulateAccessibilityEvent(view, accessibilityEvent);
    }

    /* JADX INFO: renamed from: ᜩ */
    public boolean mo2207(android.view.ViewGroup viewGroup, android.view.View view, android.view.accessibility.AccessibilityEvent accessibilityEvent) {
        return this.f11013.onRequestSendAccessibilityEvent(viewGroup, view, accessibilityEvent);
    }

    /* JADX INFO: renamed from: ᡋ */
    public p098.C2048 mo2209(android.view.View view) {
        android.view.accessibility.AccessibilityNodeProvider accessibilityNodeProvider = this.f11013.getAccessibilityNodeProvider(view);
        if (accessibilityNodeProvider != null) {
            return new p098.C2048(accessibilityNodeProvider);
        }
        return null;
    }

    /* JADX INFO: renamed from: ⱍ */
    public void mo828(android.view.View view, android.view.accessibility.AccessibilityEvent accessibilityEvent) {
        this.f11013.onInitializeAccessibilityEvent(view, accessibilityEvent);
    }

    /* JADX INFO: renamed from: Ⲩ */
    public boolean mo2210(android.view.View view, android.view.accessibility.AccessibilityEvent accessibilityEvent) {
        return this.f11013.dispatchPopulateAccessibilityEvent(view, accessibilityEvent);
    }

    /* JADX INFO: renamed from: 㫗 */
    public void mo829(android.view.View view, p098.C2044 c2044) {
        this.f11013.onInitializeAccessibilityNodeInfo(view, c2044.m7359());
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final boolean m8920(int i, android.view.View view) {
        java.lang.ref.WeakReference weakReference;
        android.util.SparseArray sparseArray = (android.util.SparseArray) view.getTag(p109.C2221.f10400);
        if (sparseArray == null || (weakReference = (java.lang.ref.WeakReference) sparseArray.get(i)) == null) {
            return false;
        }
        android.text.style.ClickableSpan clickableSpan = (android.text.style.ClickableSpan) weakReference.get();
        if (!m8922(clickableSpan, view)) {
            return false;
        }
        clickableSpan.onClick(view);
        return true;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.view.View.AccessibilityDelegate m8921() {
        return this.f11012;
    }

    /* JADX INFO: renamed from: 㿊 */
    public void mo2211(android.view.View view, int i) {
        this.f11013.sendAccessibilityEvent(view, i);
    }

    /* JADX INFO: renamed from: 䅮 */
    public boolean mo830(android.view.View view, int i, android.os.Bundle bundle) {
        java.util.List<p098.C2044.C2047> listM8919 = m8919(view);
        boolean zPerformAccessibilityAction = false;
        for (int i2 = 0; i2 < listM8919.size(); i2++) {
            p098.C2044.C2047 c2047 = listM8919.get(i2);
            if (c2047.m7421() == i) {
                zPerformAccessibilityAction = c2047.m7424(view, bundle);
                break;
            }
        }
        if (!zPerformAccessibilityAction) {
            zPerformAccessibilityAction = this.f11013.performAccessibilityAction(view, i, bundle);
        }
        return (zPerformAccessibilityAction || i != p109.C2221.f10394) ? zPerformAccessibilityAction : m8920(bundle.getInt("ACCESSIBILITY_CLICKABLE_SPAN_ID", -1), view);
    }

    /* JADX INFO: renamed from: 䆛 */
    public void mo2212(android.view.View view, android.view.accessibility.AccessibilityEvent accessibilityEvent) {
        this.f11013.sendAccessibilityEventUnchecked(view, accessibilityEvent);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final boolean m8922(android.text.style.ClickableSpan clickableSpan, android.view.View view) {
        if (clickableSpan != null) {
            android.text.style.ClickableSpan[] clickableSpanArrM7346 = p098.C2044.m7346(view.createAccessibilityNodeInfo().getText());
            for (int i = 0; clickableSpanArrM7346 != null && i < clickableSpanArrM7346.length; i++) {
                if (clickableSpan.equals(clickableSpanArrM7346[i])) {
                    return true;
                }
            }
        }
        return false;
    }

    public C2459(android.view.View.AccessibilityDelegate accessibilityDelegate) {
        this.f11013 = accessibilityDelegate;
        this.f11012 = new p116.C2459.C2460(this);
    }
}
