package p036;

/* JADX INFO: renamed from: ᓕ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC1185 extends p116.C2459 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final android.view.accessibility.AccessibilityManager f5116;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final android.view.View f5117;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public p036.AbstractC1185.C1187 f5123;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static final android.graphics.Rect f5115 = new android.graphics.Rect(Integer.MAX_VALUE, Integer.MAX_VALUE, Integer.MIN_VALUE, Integer.MIN_VALUE);

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public static final p036.C1177.InterfaceC1180<p098.C2044> f5114 = new p036.AbstractC1185.C1188();

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public static final p036.C1177.InterfaceC1178<p137.C2603<p098.C2044>, p098.C2044> f5113 = new p036.AbstractC1185.C1186();

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final android.graphics.Rect f5121 = new android.graphics.Rect();

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final android.graphics.Rect f5125 = new android.graphics.Rect();

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final android.graphics.Rect f5118 = new android.graphics.Rect();

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final int[] f5119 = new int[2];

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int f5120 = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public int f5122 = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public int f5124 = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: ᓕ.Ⲩ$ᡋ, reason: contains not printable characters */
    public static class C1186 implements p036.C1177.InterfaceC1178<p137.C2603<p098.C2044>, p098.C2044> {
        @Override // p036.C1177.InterfaceC1178
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public p098.C2044 mo5578(p137.C2603<p098.C2044> c2603, int i) {
            return c2603.m9348(i);
        }

        @Override // p036.C1177.InterfaceC1178
        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public int mo5577(p137.C2603<p098.C2044> c2603) {
            return c2603.m9346();
        }
    }

    /* JADX INFO: renamed from: ᓕ.Ⲩ$ⰼ, reason: contains not printable characters */
    public class C1187 extends p098.C2048 {
        public C1187() {
        }

        @Override // p098.C2048
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p098.C2044 mo5650(int i) {
            return p098.C2044.m7351(p036.AbstractC1185.this.m5631(i));
        }

        @Override // p098.C2048
        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public boolean mo5651(int i, int i2, android.os.Bundle bundle) {
            return p036.AbstractC1185.this.m5646(i, i2, bundle);
        }

        @Override // p098.C2048
        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public p098.C2044 mo5652(int i) {
            int i2 = i == 2 ? p036.AbstractC1185.this.f5120 : p036.AbstractC1185.this.f5122;
            if (i2 == Integer.MIN_VALUE) {
                return null;
            }
            return mo5650(i2);
        }
    }

    /* JADX INFO: renamed from: ᓕ.Ⲩ$Ⲩ, reason: contains not printable characters */
    public static class C1188 implements p036.C1177.InterfaceC1180<p098.C2044> {
        @Override // p036.C1177.InterfaceC1180
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void mo5579(p098.C2044 c2044, android.graphics.Rect rect) {
            c2044.m7407(rect);
        }
    }

    public AbstractC1185(android.view.View view) {
        if (view == null) {
            throw new java.lang.IllegalArgumentException("View may not be null");
        }
        this.f5117 = view;
        this.f5116 = (android.view.accessibility.AccessibilityManager) view.getContext().getSystemService("accessibility");
        view.setFocusable(true);
        if (p116.C2415.m8689(view) == 0) {
            p116.C2415.m8654(view, 1);
        }
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public static android.graphics.Rect m5619(android.view.View view, int i, android.graphics.Rect rect) {
        int width = view.getWidth();
        int height = view.getHeight();
        if (i == 17) {
            rect.set(width, 0, width, height);
            return rect;
        }
        if (i == 33) {
            rect.set(0, height, width, height);
            return rect;
        }
        if (i == 66) {
            rect.set(-1, 0, -1, height);
            return rect;
        }
        if (i != 130) {
            throw new java.lang.IllegalArgumentException("direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
        }
        rect.set(0, -1, width, -1);
        return rect;
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public static int m5620(int i) {
        if (i == 19) {
            return 33;
        }
        if (i != 21) {
            return i != 22 ? 130 : 66;
        }
        return 17;
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final void m5621(int i, android.graphics.Rect rect) {
        m5631(i).m7407(rect);
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final p137.C2603<p098.C2044> m5622() {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        mo2991(arrayList);
        p137.C2603<p098.C2044> c2603 = new p137.C2603<>();
        for (int i = 0; i < arrayList.size(); i++) {
            c2603.m9349(i, m5639(i));
        }
        return c2603;
    }

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public final boolean m5623(int i, int i2) {
        android.view.ViewParent parent;
        if (i == Integer.MIN_VALUE || !this.f5116.isEnabled() || (parent = this.f5117.getParent()) == null) {
            return false;
        }
        return p116.C2443.m8886(parent, this.f5117, m5645(i, i2));
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final boolean m5624() {
        int i = this.f5122;
        return i != Integer.MIN_VALUE && mo2992(i, 16, null);
    }

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public final boolean m5625(int i, int i2, android.os.Bundle bundle) {
        if (i2 == 1) {
            return m5642(i);
        }
        if (i2 == 2) {
            return m5630(i);
        }
        if (i2 != 64) {
            return i2 != 128 ? mo2992(i, i2, bundle) : m5632(i);
        }
        return m5634(i);
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public final android.view.accessibility.AccessibilityEvent m5626(int i, int i2) {
        android.view.accessibility.AccessibilityEvent accessibilityEventObtain = android.view.accessibility.AccessibilityEvent.obtain(i2);
        p098.C2044 c2044M5631 = m5631(i);
        accessibilityEventObtain.getText().add(c2044M5631.m7378());
        accessibilityEventObtain.setContentDescription(c2044M5631.m7411());
        accessibilityEventObtain.setScrollable(c2044M5631.m7369());
        accessibilityEventObtain.setPassword(c2044M5631.m7392());
        accessibilityEventObtain.setEnabled(c2044M5631.m7364());
        accessibilityEventObtain.setChecked(c2044M5631.m7416());
        m5629(i, accessibilityEventObtain);
        if (accessibilityEventObtain.getText().isEmpty() && accessibilityEventObtain.getContentDescription() == null) {
            throw new java.lang.RuntimeException("Callbacks must add text or a content description in populateEventForVirtualViewId()");
        }
        accessibilityEventObtain.setClassName(c2044M5631.m7368());
        p098.C2053.m7430(accessibilityEventObtain, this.f5117, i);
        accessibilityEventObtain.setPackageName(this.f5117.getContext().getPackageName());
        return accessibilityEventObtain;
    }

    /* JADX INFO: renamed from: ཝ */
    public abstract void mo2991(java.util.List<java.lang.Integer> list);

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public final int m5628() {
        return this.f5120;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public final boolean m5630(int i) {
        if (this.f5122 != i) {
            return false;
        }
        this.f5122 = Integer.MIN_VALUE;
        mo2990(i, false);
        m5623(i, 8);
        return true;
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public p098.C2044 m5631(int i) {
        return i == -1 ? m5641() : m5639(i);
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public final boolean m5632(int i) {
        if (this.f5120 != i) {
            return false;
        }
        this.f5120 = Integer.MIN_VALUE;
        this.f5117.invalidate();
        m5623(i, 65536);
        return true;
    }

    @Override // p116.C2459
    /* JADX INFO: renamed from: ᡋ */
    public p098.C2048 mo2209(android.view.View view) {
        if (this.f5123 == null) {
            this.f5123 = new p036.AbstractC1185.C1187();
        }
        return this.f5123;
    }

    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public final void m5633(int i) {
        int i2 = this.f5124;
        if (i2 == i) {
            return;
        }
        this.f5124 = i;
        m5623(i, 128);
        m5623(i2, 256);
    }

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public final boolean m5634(int i) {
        int i2;
        if (!this.f5116.isEnabled() || !this.f5116.isTouchExplorationEnabled() || (i2 = this.f5120) == i) {
            return false;
        }
        if (i2 != Integer.MIN_VALUE) {
            m5632(i2);
        }
        this.f5120 = i;
        this.f5117.invalidate();
        m5623(i, 32768);
        return true;
    }

    /* JADX INFO: renamed from: ᯤ */
    public abstract boolean mo2992(int i, int i2, android.os.Bundle bundle);

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public final boolean m5635(android.view.MotionEvent motionEvent) {
        if (this.f5116.isEnabled() && this.f5116.isTouchExplorationEnabled()) {
            int action = motionEvent.getAction();
            if (action != 7 && action != 9) {
                if (action != 10 || this.f5124 == Integer.MIN_VALUE) {
                    return false;
                }
                m5633(Integer.MIN_VALUE);
                return true;
            }
            int iMo2995 = mo2995(motionEvent.getX(), motionEvent.getY());
            m5633(iMo2995);
            if (iMo2995 != Integer.MIN_VALUE) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: ₪ */
    public abstract void mo2993(int i, p098.C2044 c2044);

    @Override // p116.C2459
    /* JADX INFO: renamed from: ⱍ */
    public void mo828(android.view.View view, android.view.accessibility.AccessibilityEvent accessibilityEvent) {
        super.mo828(view, accessibilityEvent);
        m5627(accessibilityEvent);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:18:0x0036  */
    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public final boolean m5636(android.view.KeyEvent keyEvent) {
        int i = 0;
        if (keyEvent.getAction() != 1) {
            int keyCode = keyEvent.getKeyCode();
            if (keyCode != 61) {
                if (keyCode != 66) {
                    switch (keyCode) {
                        case 19:
                        case 20:
                        case 21:
                        case 22:
                            if (keyEvent.hasNoModifiers()) {
                                int iM5620 = m5620(keyCode);
                                int repeatCount = keyEvent.getRepeatCount() + 1;
                                boolean z = false;
                                while (i < repeatCount && m5638(iM5620, null)) {
                                    i++;
                                    z = true;
                                }
                                return z;
                            }
                            break;
                        case 23:
                            if (keyEvent.hasNoModifiers() && keyEvent.getRepeatCount() == 0) {
                                m5624();
                                return true;
                            }
                            break;
                    }
                } else if (keyEvent.hasNoModifiers()) {
                    m5624();
                    return true;
                }
            } else {
                if (keyEvent.hasNoModifiers()) {
                    return m5638(2, null);
                }
                if (keyEvent.hasModifiers(1)) {
                    return m5638(1, null);
                }
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public final android.view.accessibility.AccessibilityEvent m5637(int i) {
        android.view.accessibility.AccessibilityEvent accessibilityEventObtain = android.view.accessibility.AccessibilityEvent.obtain(i);
        this.f5117.onInitializeAccessibilityEvent(accessibilityEventObtain);
        return accessibilityEventObtain;
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public final boolean m5638(int i, android.graphics.Rect rect) {
        p098.C2044 c2044;
        p137.C2603<p098.C2044> c2603M5622 = m5622();
        int i2 = this.f5122;
        p098.C2044 c2044M9350 = i2 == Integer.MIN_VALUE ? null : c2603M5622.m9350(i2);
        if (i == 1 || i == 2) {
            c2044 = (p098.C2044) p036.C1177.m5572(c2603M5622, f5113, f5114, c2044M9350, i, p116.C2415.m8647(this.f5117) == 1, false);
        } else {
            if (i != 17 && i != 33 && i != 66 && i != 130) {
                throw new java.lang.IllegalArgumentException("direction must be one of {FOCUS_FORWARD, FOCUS_BACKWARD, FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
            }
            android.graphics.Rect rect2 = new android.graphics.Rect();
            int i3 = this.f5122;
            if (i3 != Integer.MIN_VALUE) {
                m5621(i3, rect2);
            } else if (rect != null) {
                rect2.set(rect);
            } else {
                m5619(this.f5117, i, rect2);
            }
            c2044 = (p098.C2044) p036.C1177.m5567(c2603M5622, f5113, f5114, c2044M9350, rect2, i);
        }
        return m5642(c2044 != null ? c2603M5622.m9340(c2603M5622.m9345(c2044)) : Integer.MIN_VALUE);
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public final p098.C2044 m5639(int i) {
        p098.C2044 c2044M7348 = p098.C2044.m7348();
        c2044M7348.m7393(true);
        c2044M7348.m7363(true);
        c2044M7348.m7391("android.view.View");
        android.graphics.Rect rect = f5115;
        c2044M7348.m7374(rect);
        c2044M7348.m7404(rect);
        c2044M7348.m7402(this.f5117);
        mo2993(i, c2044M7348);
        if (c2044M7348.m7378() == null && c2044M7348.m7411() == null) {
            throw new java.lang.RuntimeException("Callbacks must add text or a content description in populateNodeForVirtualViewId()");
        }
        c2044M7348.m7407(this.f5125);
        if (this.f5125.equals(rect)) {
            throw new java.lang.RuntimeException("Callbacks must set parent bounds in populateNodeForVirtualViewId()");
        }
        int iM7412 = c2044M7348.m7412();
        if ((iM7412 & 64) != 0) {
            throw new java.lang.RuntimeException("Callbacks must not add ACTION_ACCESSIBILITY_FOCUS in populateNodeForVirtualViewId()");
        }
        if ((iM7412 & 128) != 0) {
            throw new java.lang.RuntimeException("Callbacks must not add ACTION_CLEAR_ACCESSIBILITY_FOCUS in populateNodeForVirtualViewId()");
        }
        c2044M7348.m7395(this.f5117.getContext().getPackageName());
        c2044M7348.m7388(this.f5117, i);
        if (this.f5120 == i) {
            c2044M7348.m7358(true);
            c2044M7348.m7385(128);
        } else {
            c2044M7348.m7358(false);
            c2044M7348.m7385(64);
        }
        boolean z = this.f5122 == i;
        if (z) {
            c2044M7348.m7385(2);
        } else if (c2044M7348.m7390()) {
            c2044M7348.m7385(1);
        }
        c2044M7348.m7360(z);
        this.f5117.getLocationOnScreen(this.f5119);
        c2044M7348.m7414(this.f5121);
        if (this.f5121.equals(rect)) {
            c2044M7348.m7407(this.f5121);
            if (c2044M7348.f9752 != -1) {
                p098.C2044 c2044M7349 = p098.C2044.m7348();
                for (int i2 = c2044M7348.f9752; i2 != -1; i2 = c2044M7349.f9752) {
                    c2044M7349.m7376(this.f5117, -1);
                    c2044M7349.m7374(f5115);
                    mo2993(i2, c2044M7349);
                    c2044M7349.m7407(this.f5125);
                    android.graphics.Rect rect2 = this.f5121;
                    android.graphics.Rect rect3 = this.f5125;
                    rect2.offset(rect3.left, rect3.top);
                }
                c2044M7349.m7361();
            }
            this.f5121.offset(this.f5119[0] - this.f5117.getScrollX(), this.f5119[1] - this.f5117.getScrollY());
        }
        if (this.f5117.getLocalVisibleRect(this.f5118)) {
            this.f5118.offset(this.f5119[0] - this.f5117.getScrollX(), this.f5119[1] - this.f5117.getScrollY());
            if (this.f5121.intersect(this.f5118)) {
                c2044M7348.m7404(this.f5121);
                if (m5643(this.f5121)) {
                    c2044M7348.m7379(true);
                }
            }
        }
        return c2044M7348;
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public final void m5640(boolean z, int i, android.graphics.Rect rect) {
        int i2 = this.f5122;
        if (i2 != Integer.MIN_VALUE) {
            m5630(i2);
        }
        if (z) {
            m5638(i, rect);
        }
    }

    @Override // p116.C2459
    /* JADX INFO: renamed from: 㫗 */
    public void mo829(android.view.View view, p098.C2044 c2044) {
        super.mo829(view, c2044);
        mo2994(c2044);
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public final p098.C2044 m5641() {
        p098.C2044 c2044M7349 = p098.C2044.m7349(this.f5117);
        p116.C2415.m8696(this.f5117, c2044M7349);
        java.util.ArrayList arrayList = new java.util.ArrayList();
        mo2991(arrayList);
        if (c2044M7349.m7371() > 0 && arrayList.size() > 0) {
            throw new java.lang.RuntimeException("Views cannot have both real and virtual children");
        }
        int size = arrayList.size();
        for (int i = 0; i < size; i++) {
            c2044M7349.m7382(this.f5117, ((java.lang.Integer) arrayList.get(i)).intValue());
        }
        return c2044M7349;
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public final boolean m5642(int i) {
        int i2;
        if ((!this.f5117.isFocused() && !this.f5117.requestFocus()) || (i2 = this.f5122) == i) {
            return false;
        }
        if (i2 != Integer.MIN_VALUE) {
            m5630(i2);
        }
        this.f5122 = i;
        mo2990(i, true);
        m5623(i, 8);
        return true;
    }

    /* JADX INFO: renamed from: 㾾 */
    public abstract int mo2995(float f, float f2);

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public final boolean m5643(android.graphics.Rect rect) {
        if (rect == null || rect.isEmpty() || this.f5117.getWindowVisibility() != 0) {
            return false;
        }
        java.lang.Object parent = this.f5117.getParent();
        while (parent instanceof android.view.View) {
            android.view.View view = (android.view.View) parent;
            if (view.getAlpha() <= 0.0f || view.getVisibility() != 0) {
                return false;
            }
            parent = view.getParent();
        }
        return parent != null;
    }

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public final boolean m5644(int i, android.os.Bundle bundle) {
        return p116.C2415.m8671(this.f5117, i, bundle);
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public final android.view.accessibility.AccessibilityEvent m5645(int i, int i2) {
        return i != -1 ? m5626(i, i2) : m5637(i2);
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public boolean m5646(int i, int i2, android.os.Bundle bundle) {
        return i != -1 ? m5625(i, i2, bundle) : m5644(i2, bundle);
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public final int m5647() {
        return this.f5122;
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public void m5627(android.view.accessibility.AccessibilityEvent accessibilityEvent) {
    }

    /* JADX INFO: renamed from: 㘣 */
    public void mo2994(p098.C2044 c2044) {
    }

    /* JADX INFO: renamed from: ࡗ */
    public void mo2990(int i, boolean z) {
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public void m5629(int i, android.view.accessibility.AccessibilityEvent accessibilityEvent) {
    }
}
