package p116;

/* JADX INFO: renamed from: 㳪.ᨅ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
@android.annotation.SuppressLint({"PrivateConstructorForUtilityClass"})
public class C2415 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.lang.reflect.Field f10973;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.util.concurrent.atomic.AtomicInteger f10975 = new java.util.concurrent.atomic.AtomicInteger(1);

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.util.WeakHashMap<android.view.View, p116.C2473> f10972 = null;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static boolean f10977 = false;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final int[] f10978 = {p109.C2221.f10386, p109.C2221.f10391, p109.C2221.f10385, p109.C2221.f10373, p109.C2221.f10406, p109.C2221.f10378, p109.C2221.f10396, p109.C2221.f10408, p109.C2221.f10404, p109.C2221.f10398, p109.C2221.f10405, p109.C2221.f10415, p109.C2221.f10392, p109.C2221.f10401, p109.C2221.f10372, p109.C2221.f10384, p109.C2221.f10411, p109.C2221.f10403, p109.C2221.f10407, p109.C2221.f10412, p109.C2221.f10382, p109.C2221.f10374, p109.C2221.f10410, p109.C2221.f10377, p109.C2221.f10395, p109.C2221.f10399, p109.C2221.f10402, p109.C2221.f10389, p109.C2221.f10393, p109.C2221.f10380, p109.C2221.f10371, p109.C2221.f10414};

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final p116.InterfaceC2512 f10974 = new p116.InterfaceC2512() { // from class: 㳪.䂼
        @Override // p116.InterfaceC2512
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final p116.C2449 mo9033(p116.C2449 c2449) {
            return p116.C2415.m8690(c2449);
        }
    };

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static final p116.C2415.ViewTreeObserverOnGlobalLayoutListenerC2438 f10976 = new p116.C2415.ViewTreeObserverOnGlobalLayoutListenerC2438();

    /* JADX INFO: renamed from: 㳪.ᨅ$Խ, reason: contains not printable characters */
    public static class C2416 {
        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public static boolean m8726(android.view.View view) {
            return view.hasOverlappingRendering();
        }

        /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
        public static void m8727(android.view.View view) {
            view.requestFitSystemWindows();
        }

        /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
        public static void m8728(android.view.View view, boolean z) {
            view.setHasTransientState(z);
        }

        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public static void m8729(android.view.ViewTreeObserver viewTreeObserver, android.view.ViewTreeObserver.OnGlobalLayoutListener onGlobalLayoutListener) {
            viewTreeObserver.removeOnGlobalLayoutListener(onGlobalLayoutListener);
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public static boolean m8730(android.view.View view) {
            return view.hasTransientState();
        }

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public static void m8731(android.view.View view, java.lang.Runnable runnable, long j) {
            view.postOnAnimationDelayed(runnable, j);
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static boolean m8732(android.view.View view) {
            return view.getFitsSystemWindows();
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static int m8733(android.view.View view) {
            return view.getImportantForAccessibility();
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public static android.view.ViewParent m8734(android.view.View view) {
            return view.getParentForAccessibility();
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static android.view.accessibility.AccessibilityNodeProvider m8735(android.view.View view) {
            return view.getAccessibilityNodeProvider();
        }

        /* JADX INFO: renamed from: わ, reason: contains not printable characters */
        public static void m8736(android.view.View view, int i) {
            view.setImportantForAccessibility(i);
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public static int m8737(android.view.View view) {
            return view.getWindowSystemUiVisibility();
        }

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public static void m8738(android.view.View view) {
            view.postInvalidateOnAnimation();
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public static int m8739(android.view.View view) {
            return view.getMinimumHeight();
        }

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public static void m8740(android.view.View view, int i, int i2, int i3, int i4) {
            view.postInvalidateOnAnimation(i, i2, i3, i4);
        }

        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public static void m8741(android.view.View view, android.graphics.drawable.Drawable drawable) {
            view.setBackground(drawable);
        }

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public static boolean m8742(android.view.View view, int i, android.os.Bundle bundle) {
            return view.performAccessibilityAction(i, bundle);
        }

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public static void m8743(android.view.View view, java.lang.Runnable runnable) {
            view.postOnAnimation(runnable);
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public static int m8744(android.view.View view) {
            return view.getMinimumWidth();
        }
    }

    /* JADX INFO: renamed from: 㳪.ᨅ$ܓ, reason: contains not printable characters */
    public static class C2417 {
        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public static void m8745(android.view.View view, java.lang.CharSequence charSequence) {
            view.setAccessibilityPaneTitle(charSequence);
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public static void m8746(android.view.View view, boolean z) {
            view.setScreenReaderFocusable(z);
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static java.lang.CharSequence m8747(android.view.View view) {
            return view.getAccessibilityPaneTitle();
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static boolean m8748(android.view.View view) {
            return view.isAccessibilityHeading();
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public static <T> T m8749(android.view.View view, int i) {
            return (T) view.requireViewById(i);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static void m8750(android.view.View view, final p116.C2415.InterfaceC2430 interfaceC2430) {
            int i = p109.C2221.f10409;
            p137.C2615 c2615 = (p137.C2615) view.getTag(i);
            if (c2615 == null) {
                c2615 = new p137.C2615();
                view.setTag(i, c2615);
            }
            java.util.Objects.requireNonNull(interfaceC2430);
            android.view.View.OnUnhandledKeyEventListener onUnhandledKeyEventListener = new android.view.View.OnUnhandledKeyEventListener() { // from class: 㳪.㻷
                @Override // android.view.View.OnUnhandledKeyEventListener
                public final boolean onUnhandledKeyEvent(android.view.View view2, android.view.KeyEvent keyEvent) {
                    return interfaceC2430.onUnhandledKeyEvent(view2, keyEvent);
                }
            };
            c2615.put(interfaceC2430, onUnhandledKeyEventListener);
            view.addOnUnhandledKeyEventListener(onUnhandledKeyEventListener);
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public static void m8751(android.view.View view, boolean z) {
            view.setAccessibilityHeading(z);
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public static boolean m8752(android.view.View view) {
            return view.isScreenReaderFocusable();
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public static void m8753(android.view.View view, p116.C2415.InterfaceC2430 interfaceC2430) {
            android.view.View.OnUnhandledKeyEventListener onUnhandledKeyEventListener;
            p137.C2615 c2615 = (p137.C2615) view.getTag(p109.C2221.f10409);
            if (c2615 == null || (onUnhandledKeyEventListener = (android.view.View.OnUnhandledKeyEventListener) c2615.get(interfaceC2430)) == null) {
                return;
            }
            view.removeOnUnhandledKeyEventListener(onUnhandledKeyEventListener);
        }
    }

    /* JADX INFO: renamed from: 㳪.ᨅ$ฝ, reason: contains not printable characters */
    public static class C2418 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static void m8754(android.view.View view, java.lang.CharSequence charSequence) {
            view.setStateDescription(charSequence);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static java.lang.CharSequence m8755(android.view.View view) {
            return view.getStateDescription();
        }
    }

    /* JADX INFO: renamed from: 㳪.ᨅ$ᔫ, reason: contains not printable characters */
    public static class C2419 {
        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public static android.view.View m8756(android.view.View view, android.view.View view2, int i) {
            return view.keyboardNavigationClusterSearch(view2, i);
        }

        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public static void m8757(android.view.View view, java.lang.CharSequence charSequence) {
            view.setTooltipText(charSequence);
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public static boolean m8758(android.view.View view) {
            return view.restoreDefaultFocus();
        }

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public static void m8759(android.view.View view, int i) {
            view.setNextClusterForwardId(i);
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static int m8760(android.view.View view) {
            return view.getImportantForAutofill();
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static int m8761(android.view.View view) {
            return view.getNextClusterForwardId();
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public static boolean m8762(android.view.View view) {
            return view.isImportantForAutofill();
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static void m8763(android.view.View view, java.util.Collection<android.view.View> collection, int i) {
            view.addKeyboardNavigationClusters(collection, i);
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public static boolean m8764(android.view.View view) {
            return view.isKeyboardNavigationCluster();
        }

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public static void m8765(android.view.View view, boolean z) {
            view.setFocusedByDefault(z);
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public static boolean m8766(android.view.View view) {
            return view.hasExplicitFocusable();
        }

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public static void m8767(android.view.View view, int i) {
            view.setImportantForAutofill(i);
        }

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public static void m8768(android.view.View view, java.lang.String... strArr) {
            view.setAutofillHints(strArr);
        }

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public static void m8769(android.view.View view, boolean z) {
            view.setKeyboardNavigationCluster(z);
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public static boolean m8770(android.view.View view) {
            return view.isFocusedByDefault();
        }
    }

    /* JADX INFO: renamed from: 㳪.ᨅ$ᜩ, reason: contains not printable characters */
    public static class C2420 {
        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public static void m8771(android.view.View view, int i) {
            view.setLabelFor(i);
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public static void m8772(android.view.View view, android.graphics.Paint paint) {
            view.setLayerPaint(paint);
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static android.view.Display m8773(android.view.View view) {
            return view.getDisplay();
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static int m8774(android.view.View view) {
            return view.getLabelFor();
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public static int m8775(android.view.View view) {
            return view.getPaddingStart();
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static int m8776() {
            return android.view.View.generateViewId();
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public static boolean m8777(android.view.View view) {
            return view.isPaddingRelative();
        }

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public static void m8778(android.view.View view, int i, int i2, int i3, int i4) {
            view.setPaddingRelative(i, i2, i3, i4);
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public static int m8779(android.view.View view) {
            return view.getLayoutDirection();
        }

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public static void m8780(android.view.View view, int i) {
            view.setLayoutDirection(i);
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public static int m8781(android.view.View view) {
            return view.getPaddingEnd();
        }
    }

    /* JADX INFO: renamed from: 㳪.ᨅ$ᠰ, reason: contains not printable characters */
    public static class C2421 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static int m8782(android.view.View view) {
            return view.getScrollIndicators();
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static void m8783(android.view.View view, int i) {
            view.setScrollIndicators(i);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static p116.C2488 m8784(android.view.View view) {
            android.view.WindowInsets rootWindowInsets = view.getRootWindowInsets();
            if (rootWindowInsets == null) {
                return null;
            }
            p116.C2488 c2488M8970 = p116.C2488.m8970(rootWindowInsets);
            c2488M8970.m8981(c2488M8970);
            c2488M8970.m8986(view.getRootView());
            return c2488M8970;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public static void m8785(android.view.View view, int i, int i2) {
            view.setScrollIndicators(i, i2);
        }
    }

    /* JADX INFO: renamed from: 㳪.ᨅ$ᡋ, reason: contains not printable characters */
    public class C2422 extends p116.C2415.AbstractC2425<java.lang.CharSequence> {
        public C2422(int i, java.lang.Class cls, int i2, int i3) {
            super(i, cls, i2, i3);
        }

        @Override // p116.C2415.AbstractC2425
        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public java.lang.CharSequence mo8789(android.view.View view) {
            return p116.C2415.C2417.m8747(view);
        }

        @Override // p116.C2415.AbstractC2425
        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public boolean mo8786(java.lang.CharSequence charSequence, java.lang.CharSequence charSequence2) {
            return !android.text.TextUtils.equals(charSequence, charSequence2);
        }

        @Override // p116.C2415.AbstractC2425
        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void mo8791(android.view.View view, java.lang.CharSequence charSequence) {
            p116.C2415.C2417.m8745(view, charSequence);
        }
    }

    /* JADX INFO: renamed from: 㳪.ᨅ$Ṝ, reason: contains not printable characters */
    public static class C2423 {

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public static final java.util.ArrayList<java.lang.ref.WeakReference<android.view.View>> f10979 = new java.util.ArrayList<>();

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public java.util.WeakHashMap<android.view.View, java.lang.Boolean> f10982 = null;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public android.util.SparseArray<java.lang.ref.WeakReference<android.view.View>> f10980 = null;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public java.lang.ref.WeakReference<android.view.KeyEvent> f10981 = null;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static p116.C2415.C2423 m8792(android.view.View view) {
            int i = p109.C2221.f10375;
            p116.C2415.C2423 c2423 = (p116.C2415.C2423) view.getTag(i);
            if (c2423 != null) {
                return c2423;
            }
            p116.C2415.C2423 c2424 = new p116.C2415.C2423();
            view.setTag(i, c2424);
            return c2424;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public boolean m8793(android.view.View view, android.view.KeyEvent keyEvent) {
            if (keyEvent.getAction() == 0) {
                m8796();
            }
            android.view.View viewM8794 = m8794(view, keyEvent);
            if (keyEvent.getAction() == 0) {
                int keyCode = keyEvent.getKeyCode();
                if (viewM8794 != null && !android.view.KeyEvent.isModifierKey(keyCode)) {
                    m8797().put(keyCode, new java.lang.ref.WeakReference<>(viewM8794));
                }
            }
            return viewM8794 != null;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final android.view.View m8794(android.view.View view, android.view.KeyEvent keyEvent) {
            java.util.WeakHashMap<android.view.View, java.lang.Boolean> weakHashMap = this.f10982;
            if (weakHashMap != null && weakHashMap.containsKey(view)) {
                if (view instanceof android.view.ViewGroup) {
                    android.view.ViewGroup viewGroup = (android.view.ViewGroup) view;
                    for (int childCount = viewGroup.getChildCount() - 1; childCount >= 0; childCount--) {
                        android.view.View viewM8794 = m8794(viewGroup.getChildAt(childCount), keyEvent);
                        if (viewM8794 != null) {
                            return viewM8794;
                        }
                    }
                }
                if (m8798(view, keyEvent)) {
                    return view;
                }
            }
            return null;
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public boolean m8795(android.view.KeyEvent keyEvent) {
            java.lang.ref.WeakReference<android.view.View> weakReferenceValueAt;
            int iIndexOfKey;
            java.lang.ref.WeakReference<android.view.KeyEvent> weakReference = this.f10981;
            if (weakReference != null && weakReference.get() == keyEvent) {
                return false;
            }
            this.f10981 = new java.lang.ref.WeakReference<>(keyEvent);
            android.util.SparseArray<java.lang.ref.WeakReference<android.view.View>> sparseArrayM8797 = m8797();
            if (keyEvent.getAction() != 1 || (iIndexOfKey = sparseArrayM8797.indexOfKey(keyEvent.getKeyCode())) < 0) {
                weakReferenceValueAt = null;
            } else {
                weakReferenceValueAt = sparseArrayM8797.valueAt(iIndexOfKey);
                sparseArrayM8797.removeAt(iIndexOfKey);
            }
            if (weakReferenceValueAt == null) {
                weakReferenceValueAt = sparseArrayM8797.get(keyEvent.getKeyCode());
            }
            if (weakReferenceValueAt == null) {
                return false;
            }
            android.view.View view = weakReferenceValueAt.get();
            if (view != null && p116.C2415.m8685(view)) {
                m8798(view, keyEvent);
            }
            return true;
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public final void m8796() {
            java.util.WeakHashMap<android.view.View, java.lang.Boolean> weakHashMap = this.f10982;
            if (weakHashMap != null) {
                weakHashMap.clear();
            }
            java.util.ArrayList<java.lang.ref.WeakReference<android.view.View>> arrayList = f10979;
            if (arrayList.isEmpty()) {
                return;
            }
            synchronized (arrayList) {
                try {
                    if (this.f10982 == null) {
                        this.f10982 = new java.util.WeakHashMap<>();
                    }
                    for (int size = arrayList.size() - 1; size >= 0; size--) {
                        java.util.ArrayList<java.lang.ref.WeakReference<android.view.View>> arrayList2 = f10979;
                        android.view.View view = arrayList2.get(size).get();
                        if (view == null) {
                            arrayList2.remove(size);
                        } else {
                            this.f10982.put(view, java.lang.Boolean.TRUE);
                            for (android.view.ViewParent parent = view.getParent(); parent instanceof android.view.View; parent = parent.getParent()) {
                                this.f10982.put((android.view.View) parent, java.lang.Boolean.TRUE);
                            }
                        }
                    }
                } catch (java.lang.Throwable th) {
                    throw th;
                }
            }
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final android.util.SparseArray<java.lang.ref.WeakReference<android.view.View>> m8797() {
            if (this.f10980 == null) {
                this.f10980 = new android.util.SparseArray<>();
            }
            return this.f10980;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final boolean m8798(android.view.View view, android.view.KeyEvent keyEvent) {
            java.util.ArrayList arrayList = (java.util.ArrayList) view.getTag(p109.C2221.f10409);
            if (arrayList == null) {
                return false;
            }
            for (int size = arrayList.size() - 1; size >= 0; size--) {
                if (((p116.C2415.InterfaceC2430) arrayList.get(size)).onUnhandledKeyEvent(view, keyEvent)) {
                    return true;
                }
            }
            return false;
        }
    }

    /* JADX INFO: renamed from: 㳪.ᨅ$ⰼ, reason: contains not printable characters */
    public class C2424 extends p116.C2415.AbstractC2425<java.lang.CharSequence> {
        public C2424(int i, java.lang.Class cls, int i2, int i3) {
            super(i, cls, i2, i3);
        }

        @Override // p116.C2415.AbstractC2425
        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public java.lang.CharSequence mo8789(android.view.View view) {
            return p116.C2415.C2418.m8755(view);
        }

        @Override // p116.C2415.AbstractC2425
        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public boolean mo8786(java.lang.CharSequence charSequence, java.lang.CharSequence charSequence2) {
            return !android.text.TextUtils.equals(charSequence, charSequence2);
        }

        @Override // p116.C2415.AbstractC2425
        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void mo8791(android.view.View view, java.lang.CharSequence charSequence) {
            p116.C2415.C2418.m8754(view, charSequence);
        }
    }

    /* JADX INFO: renamed from: 㳪.ᨅ$ⱍ, reason: contains not printable characters */
    public static abstract class AbstractC2425<T> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.lang.Class<T> f10983;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final int f10984;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final int f10985;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final int f10986;

        public AbstractC2425(int i, java.lang.Class<T> cls, int i2) {
            this(i, cls, 0, i2);
        }

        /* JADX INFO: renamed from: Խ */
        public abstract boolean mo8786(T t, T t2);

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final boolean m8802() {
            return true;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final boolean m8803() {
            return android.os.Build.VERSION.SDK_INT >= this.f10984;
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public T m8804(android.view.View view) {
            if (m8803()) {
                return mo8789(view);
            }
            if (!m8802()) {
                return null;
            }
            T t = (T) view.getTag(this.f10985);
            if (this.f10983.isInstance(t)) {
                return t;
            }
            return null;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean m8805(java.lang.Boolean bool, java.lang.Boolean bool2) {
            return (bool != null && bool.booleanValue()) == (bool2 != null && bool2.booleanValue());
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public void m8806(android.view.View view, T t) {
            if (m8803()) {
                mo8791(view, t);
            } else if (m8802() && mo8786(m8804(view), t)) {
                p116.C2415.m8670(view);
                view.setTag(this.f10985, t);
                p116.C2415.m8676(view, this.f10986);
            }
        }

        /* JADX INFO: renamed from: 㷘 */
        public abstract T mo8789(android.view.View view);

        /* JADX INFO: renamed from: 䊌 */
        public abstract void mo8791(android.view.View view, T t);

        public AbstractC2425(int i, java.lang.Class<T> cls, int i2, int i3) {
            this.f10985 = i;
            this.f10983 = cls;
            this.f10986 = i2;
            this.f10984 = i3;
        }
    }

    /* JADX INFO: renamed from: 㳪.ᨅ$Ⲩ, reason: contains not printable characters */
    public class C2426 extends p116.C2415.AbstractC2425<java.lang.Boolean> {
        public C2426(int i, java.lang.Class cls, int i2) {
            super(i, cls, i2);
        }

        @Override // p116.C2415.AbstractC2425
        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public java.lang.Boolean mo8789(android.view.View view) {
            return java.lang.Boolean.valueOf(p116.C2415.C2417.m8752(view));
        }

        @Override // p116.C2415.AbstractC2425
        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public boolean mo8786(java.lang.Boolean bool, java.lang.Boolean bool2) {
            return !m8805(bool, bool2);
        }

        @Override // p116.C2415.AbstractC2425
        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void mo8791(android.view.View view, java.lang.Boolean bool) {
            p116.C2415.C2417.m8746(view, bool.booleanValue());
        }
    }

    /* JADX INFO: renamed from: 㳪.ᨅ$わ, reason: contains not printable characters */
    public static final class C2427 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static p116.C2449 m8810(android.view.View view, p116.C2449 c2449) {
            android.view.ContentInfo contentInfoM8903 = c2449.m8903();
            android.view.ContentInfo contentInfoPerformReceiveContent = view.performReceiveContent(contentInfoM8903);
            if (contentInfoPerformReceiveContent == null) {
                return null;
            }
            return contentInfoPerformReceiveContent == contentInfoM8903 ? c2449 : p116.C2449.m8899(contentInfoPerformReceiveContent);
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static void m8811(android.view.View view, java.lang.String[] strArr, p116.InterfaceC2393 interfaceC2393) {
            if (interfaceC2393 == null) {
                view.setOnReceiveContentListener(strArr, null);
            } else {
                view.setOnReceiveContentListener(strArr, new p116.C2415.OnReceiveContentListenerC2428(interfaceC2393));
            }
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static java.lang.String[] m8812(android.view.View view) {
            return view.getReceiveContentMimeTypes();
        }
    }

    /* JADX INFO: renamed from: 㳪.ᨅ$㧷, reason: contains not printable characters */
    public static final class OnReceiveContentListenerC2428 implements android.view.OnReceiveContentListener {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final p116.InterfaceC2393 f10987;

        public OnReceiveContentListenerC2428(p116.InterfaceC2393 interfaceC2393) {
            this.f10987 = interfaceC2393;
        }

        public android.view.ContentInfo onReceiveContent(android.view.View view, android.view.ContentInfo contentInfo) {
            p116.C2449 c2449M8899 = p116.C2449.m8899(contentInfo);
            p116.C2449 c2449Mo7979 = this.f10987.mo7979(view, c2449M8899);
            if (c2449Mo7979 == null) {
                return null;
            }
            return c2449Mo7979 == c2449M8899 ? contentInfo : c2449Mo7979.m8903();
        }
    }

    /* JADX INFO: renamed from: 㳪.ᨅ$㫗, reason: contains not printable characters */
    public static class C2429 {
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static boolean m8813(android.view.View view) {
            return view.hasOnClickListeners();
        }
    }

    /* JADX INFO: renamed from: 㳪.ᨅ$㬸, reason: contains not printable characters */
    public interface InterfaceC2430 {
        boolean onUnhandledKeyEvent(android.view.View view, android.view.KeyEvent keyEvent);
    }

    /* JADX INFO: renamed from: 㳪.ᨅ$㭈, reason: contains not printable characters */
    public static class C2431 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static boolean m8814(android.view.View view) {
            return view.isAttachedToWindow();
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static boolean m8815(android.view.View view) {
            return view.isLaidOut();
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public static void m8816(android.view.View view, int i) {
            view.setAccessibilityLiveRegion(i);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static int m8817(android.view.View view) {
            return view.getAccessibilityLiveRegion();
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public static void m8818(android.view.accessibility.AccessibilityEvent accessibilityEvent, int i) {
            accessibilityEvent.setContentChangeTypes(i);
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public static boolean m8819(android.view.View view) {
            return view.isLayoutDirectionResolved();
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public static void m8820(android.view.ViewParent viewParent, android.view.View view, android.view.View view2, int i) {
            viewParent.notifySubtreeAccessibilityStateChanged(view, view2, i);
        }
    }

    /* JADX INFO: renamed from: 㳪.ᨅ$㷘, reason: contains not printable characters */
    public class C2432 extends p116.C2415.AbstractC2425<java.lang.Boolean> {
        public C2432(int i, java.lang.Class cls, int i2) {
            super(i, cls, i2);
        }

        @Override // p116.C2415.AbstractC2425
        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public java.lang.Boolean mo8789(android.view.View view) {
            return java.lang.Boolean.valueOf(p116.C2415.C2417.m8748(view));
        }

        @Override // p116.C2415.AbstractC2425
        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public boolean mo8786(java.lang.Boolean bool, java.lang.Boolean bool2) {
            return !m8805(bool, bool2);
        }

        @Override // p116.C2415.AbstractC2425
        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void mo8791(android.view.View view, java.lang.Boolean bool) {
            p116.C2415.C2417.m8751(view, bool.booleanValue());
        }
    }

    /* JADX INFO: renamed from: 㳪.ᨅ$㿊, reason: contains not printable characters */
    public static class C2433 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static android.view.WindowInsets m8824(android.view.View view, android.view.WindowInsets windowInsets) {
            return view.onApplyWindowInsets(windowInsets);
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static void m8825(android.view.View view) {
            view.requestApplyInsets();
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static android.view.WindowInsets m8826(android.view.View view, android.view.WindowInsets windowInsets) {
            return view.dispatchApplyWindowInsets(windowInsets);
        }
    }

    /* JADX INFO: renamed from: 㳪.ᨅ$䅗, reason: contains not printable characters */
    public static class C2434 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static java.util.List<android.graphics.Rect> m8827(android.view.View view) {
            return view.getSystemGestureExclusionRects();
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static void m8828(android.view.View view, android.content.Context context, int[] iArr, android.util.AttributeSet attributeSet, android.content.res.TypedArray typedArray, int i, int i2) {
            view.saveAttributeDataForStyleable(context, iArr, attributeSet, typedArray, i, i2);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static android.view.View.AccessibilityDelegate m8829(android.view.View view) {
            return view.getAccessibilityDelegate();
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public static void m8830(android.view.View view, java.util.List<android.graphics.Rect> list) {
            view.setSystemGestureExclusionRects(list);
        }
    }

    /* JADX INFO: renamed from: 㳪.ᨅ$䅮, reason: contains not printable characters */
    public static class C2435 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static boolean m8831(android.view.View view) {
            return view.isInLayout();
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static void m8832(android.view.View view, android.graphics.Rect rect) {
            view.setClipBounds(rect);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static android.graphics.Rect m8833(android.view.View view) {
            return view.getClipBounds();
        }
    }

    /* JADX INFO: renamed from: 㳪.ᨅ$䆛, reason: contains not printable characters */
    public static class C2436 {

        /* JADX INFO: renamed from: 㳪.ᨅ$䆛$Ⲩ, reason: contains not printable characters */
        public class ViewOnApplyWindowInsetsListenerC2437 implements android.view.View.OnApplyWindowInsetsListener {

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public final /* synthetic */ android.view.View f10988;

            /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
            public final /* synthetic */ p116.InterfaceC2447 f10989;

            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
            public p116.C2488 f10990 = null;

            public ViewOnApplyWindowInsetsListenerC2437(android.view.View view, p116.InterfaceC2447 interfaceC2447) {
                this.f10988 = view;
                this.f10989 = interfaceC2447;
            }

            @Override // android.view.View.OnApplyWindowInsetsListener
            public android.view.WindowInsets onApplyWindowInsets(android.view.View view, android.view.WindowInsets windowInsets) {
                p116.C2488 c2488M8971 = p116.C2488.m8971(windowInsets, view);
                int i = android.os.Build.VERSION.SDK_INT;
                if (i < 30) {
                    p116.C2415.C2436.m8848(windowInsets, this.f10988);
                    if (c2488M8971.equals(this.f10990)) {
                        return this.f10989.mo759(view, c2488M8971).m8984();
                    }
                }
                this.f10990 = c2488M8971;
                p116.C2488 c2488Mo759 = this.f10989.mo759(view, c2488M8971);
                if (i >= 30) {
                    return c2488Mo759.m8984();
                }
                p116.C2415.m8720(view);
                return c2488Mo759.m8984();
            }
        }

        /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
        public static void m8834(android.view.View view) {
            view.stopNestedScroll();
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public static android.graphics.PorterDuff.Mode m8835(android.view.View view) {
            return view.getBackgroundTintMode();
        }

        /* JADX INFO: renamed from: խ, reason: contains not printable characters */
        public static boolean m8836(android.view.View view, int i) {
            return view.startNestedScroll(i);
        }

        /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
        public static boolean m8837(android.view.View view) {
            return view.isNestedScrollingEnabled();
        }

        /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
        public static void m8838(android.view.View view, android.graphics.PorterDuff.Mode mode) {
            view.setBackgroundTintMode(mode);
        }

        /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
        public static void m8839(android.view.View view, float f) {
            view.setZ(f);
        }

        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public static boolean m8840(android.view.View view) {
            return view.isImportantForAccessibility();
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public static float m8841(android.view.View view) {
            return view.getElevation();
        }

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public static boolean m8842(android.view.View view) {
            return view.hasNestedScrollingParent();
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static p116.C2488 m8843(android.view.View view, p116.C2488 c2488, android.graphics.Rect rect) {
            android.view.WindowInsets windowInsetsM8984 = c2488.m8984();
            if (windowInsetsM8984 != null) {
                return p116.C2488.m8971(view.computeSystemWindowInsets(windowInsetsM8984, rect), view);
            }
            rect.setEmpty();
            return c2488;
        }

        /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
        public static void m8844(android.view.View view, java.lang.String str) {
            view.setTransitionName(str);
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static boolean m8845(android.view.View view, float f, float f2, boolean z) {
            return view.dispatchNestedFling(f, f2, z);
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public static boolean m8846(android.view.View view, int i, int i2, int i3, int i4, int[] iArr) {
            return view.dispatchNestedScroll(i, i2, i3, i4, iArr);
        }

        /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
        public static void m8847(android.view.View view, float f) {
            view.setTranslationZ(f);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static void m8848(android.view.WindowInsets windowInsets, android.view.View view) {
            android.view.View.OnApplyWindowInsetsListener onApplyWindowInsetsListener = (android.view.View.OnApplyWindowInsetsListener) view.getTag(p109.C2221.f10387);
            if (onApplyWindowInsetsListener != null) {
                onApplyWindowInsetsListener.onApplyWindowInsets(view, windowInsets);
            }
        }

        /* JADX INFO: renamed from: わ, reason: contains not printable characters */
        public static void m8849(android.view.View view, float f) {
            view.setElevation(f);
        }

        /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
        public static void m8850(android.view.View view, boolean z) {
            view.setNestedScrollingEnabled(z);
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public static android.content.res.ColorStateList m8851(android.view.View view) {
            return view.getBackgroundTintList();
        }

        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public static void m8852(android.view.View view, p116.InterfaceC2447 interfaceC2447) {
            if (android.os.Build.VERSION.SDK_INT < 30) {
                view.setTag(p109.C2221.f10381, interfaceC2447);
            }
            if (interfaceC2447 == null) {
                view.setOnApplyWindowInsetsListener((android.view.View.OnApplyWindowInsetsListener) view.getTag(p109.C2221.f10387));
            } else {
                view.setOnApplyWindowInsetsListener(new p116.C2415.C2436.ViewOnApplyWindowInsetsListenerC2437(view, interfaceC2447));
            }
        }

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public static java.lang.String m8853(android.view.View view) {
            return view.getTransitionName();
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public static boolean m8854(android.view.View view, float f, float f2) {
            return view.dispatchNestedPreFling(f, f2);
        }

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public static float m8855(android.view.View view) {
            return view.getTranslationZ();
        }

        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public static void m8856(android.view.View view, android.content.res.ColorStateList colorStateList) {
            view.setBackgroundTintList(colorStateList);
        }

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public static p116.C2488 m8857(android.view.View view) {
            return p116.C2488.C2495.m9011(view);
        }

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public static float m8858(android.view.View view) {
            return view.getZ();
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public static boolean m8859(android.view.View view, int i, int i2, int[] iArr, int[] iArr2) {
            return view.dispatchNestedPreScroll(i, i2, iArr, iArr2);
        }
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public static int m8645(android.view.View view) {
        return p116.C2415.C2416.m8739(view);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static boolean m8646(android.view.View view, android.view.KeyEvent keyEvent) {
        if (android.os.Build.VERSION.SDK_INT >= 28) {
            return false;
        }
        return p116.C2415.C2423.m8792(view).m8795(keyEvent);
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public static int m8647(android.view.View view) {
        return p116.C2415.C2420.m8779(view);
    }

    /* JADX INFO: renamed from: ؋, reason: contains not printable characters */
    public static void m8648(android.view.View view, float f) {
        p116.C2415.C2436.m8849(view, f);
    }

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public static void m8649(android.view.View view, int i) {
        view.offsetTopAndBottom(i);
    }

    /* JADX INFO: renamed from: ڙ, reason: contains not printable characters */
    public static void m8650(android.view.View view, p116.C2459 c2459) {
        if (c2459 == null && (m8707(view) instanceof p116.C2459.C2460)) {
            c2459 = new p116.C2459();
        }
        view.setAccessibilityDelegate(c2459 == null ? null : c2459.m8921());
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public static android.content.res.ColorStateList m8651(android.view.View view) {
        return p116.C2415.C2436.m8851(view);
    }

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public static boolean m8652(android.view.View view) {
        return p116.C2415.C2420.m8777(view);
    }

    /* JADX INFO: renamed from: ܠ, reason: contains not printable characters */
    public static void m8653(android.view.View view, java.lang.String str) {
        p116.C2415.C2436.m8844(view, str);
    }

    /* JADX INFO: renamed from: ވ, reason: contains not printable characters */
    public static void m8654(android.view.View view, int i) {
        p116.C2415.C2416.m8736(view, i);
    }

    /* JADX INFO: renamed from: ࠇ, reason: contains not printable characters */
    public static void m8655(int i, android.view.View view) {
        java.util.List<p098.C2044.C2047> listM8668 = m8668(view);
        for (int i2 = 0; i2 < listM8668.size(); i2++) {
            if (listM8668.get(i2).m7421() == i) {
                listM8668.remove(i2);
                return;
            }
        }
    }

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public static boolean m8656(android.view.View view) {
        return p116.C2415.C2431.m8815(view);
    }

    /* JADX INFO: renamed from: ఓ, reason: contains not printable characters */
    public static void m8657(android.view.View view, int i) {
        if (android.os.Build.VERSION.SDK_INT >= 26) {
            p116.C2415.C2419.m8767(view, i);
        }
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public static android.graphics.Rect m8658(android.view.View view) {
        return p116.C2415.C2435.m8833(view);
    }

    /* JADX INFO: renamed from: མ, reason: contains not printable characters */
    public static void m8659(android.view.View view, int i) {
        m8655(i, view);
        m8676(view, 0);
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public static int m8660(android.view.View view) {
        return p116.C2415.C2420.m8781(view);
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public static boolean m8661(android.view.View view) {
        return p116.C2415.C2416.m8726(view);
    }

    @android.annotation.SuppressLint({"InlinedApi"})
    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public static int m8662(android.view.View view) {
        if (android.os.Build.VERSION.SDK_INT >= 26) {
            return p116.C2415.C2419.m8760(view);
        }
        return 0;
    }

    /* JADX INFO: renamed from: ᑭ, reason: contains not printable characters */
    public static void m8663(android.view.View view, boolean z) {
        m8702().m8806(view, java.lang.Boolean.valueOf(z));
    }

    /* JADX INFO: renamed from: ᑯ, reason: contains not printable characters */
    public static void m8664(android.view.View view, @android.annotation.SuppressLint({"ContextFirst"}) android.content.Context context, int[] iArr, android.util.AttributeSet attributeSet, android.content.res.TypedArray typedArray, int i, int i2) {
        if (android.os.Build.VERSION.SDK_INT >= 29) {
            p116.C2415.C2434.m8828(view, context, iArr, attributeSet, typedArray, i, i2);
        }
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public static boolean m8665(android.view.View view) {
        return p116.C2415.C2416.m8730(view);
    }

    /* JADX INFO: renamed from: ᓵ, reason: contains not printable characters */
    public static void m8666(android.view.View view) {
        p116.C2415.C2436.m8834(view);
    }

    /* JADX INFO: renamed from: ᓶ, reason: contains not printable characters */
    public static p116.C2449 m8667(android.view.View view, p116.C2449 c2449) {
        if (android.util.Log.isLoggable("ViewCompat", 3)) {
            java.util.Objects.toString(c2449);
            view.getClass();
            view.getId();
        }
        if (android.os.Build.VERSION.SDK_INT >= 31) {
            return p116.C2415.C2427.m8810(view, c2449);
        }
        p116.InterfaceC2393 interfaceC2393 = (p116.InterfaceC2393) view.getTag(p109.C2221.f10397);
        if (interfaceC2393 == null) {
            return m8706(view).mo9033(c2449);
        }
        p116.C2449 c2449Mo7979 = interfaceC2393.mo7979(view, c2449);
        if (c2449Mo7979 == null) {
            return null;
        }
        return m8706(view).mo9033(c2449Mo7979);
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public static java.util.List<p098.C2044.C2047> m8668(android.view.View view) {
        int i = p109.C2221.f10383;
        java.util.ArrayList arrayList = (java.util.ArrayList) view.getTag(i);
        if (arrayList != null) {
            return arrayList;
        }
        java.util.ArrayList arrayList2 = new java.util.ArrayList();
        view.setTag(i, arrayList2);
        return arrayList2;
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public static int m8669(android.view.View view) {
        return p116.C2415.C2416.m8737(view);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static void m8670(android.view.View view) {
        p116.C2459 c2459M8719 = m8719(view);
        if (c2459M8719 == null) {
            c2459M8719 = new p116.C2459();
        }
        m8650(view, c2459M8719);
    }

    /* JADX INFO: renamed from: ឡ, reason: contains not printable characters */
    public static boolean m8671(android.view.View view, int i, android.os.Bundle bundle) {
        return p116.C2415.C2416.m8742(view, i, bundle);
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static java.lang.CharSequence m8672(android.view.View view) {
        return m8684().m8804(view);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p116.C2415.AbstractC2425<java.lang.Boolean> m8673() {
        return new p116.C2415.C2432(p109.C2221.f10388, java.lang.Boolean.class, 28);
    }

    /* JADX INFO: renamed from: ᣮ, reason: contains not printable characters */
    public static void m8674(android.view.View view, int i, int i2) {
        p116.C2415.C2421.m8785(view, i, i2);
    }

    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public static p116.C2488 m8675(android.view.View view, p116.C2488 c2488) {
        android.view.WindowInsets windowInsetsM8984 = c2488.m8984();
        if (windowInsetsM8984 != null) {
            android.view.WindowInsets windowInsetsM8824 = p116.C2415.C2433.m8824(view, windowInsetsM8984);
            if (!windowInsetsM8824.equals(windowInsetsM8984)) {
                return p116.C2488.m8971(windowInsetsM8824, view);
            }
        }
        return c2488;
    }

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public static void m8676(android.view.View view, int i) {
        android.view.accessibility.AccessibilityManager accessibilityManager = (android.view.accessibility.AccessibilityManager) view.getContext().getSystemService("accessibility");
        if (accessibilityManager.isEnabled()) {
            boolean z = m8672(view) != null && view.getVisibility() == 0;
            if (m8721(view) != 0 || z) {
                android.view.accessibility.AccessibilityEvent accessibilityEventObtain = android.view.accessibility.AccessibilityEvent.obtain();
                accessibilityEventObtain.setEventType(z ? 32 : 2048);
                p116.C2415.C2431.m8818(accessibilityEventObtain, i);
                if (z) {
                    accessibilityEventObtain.getText().add(m8672(view));
                    m8686(view);
                }
                view.sendAccessibilityEventUnchecked(accessibilityEventObtain);
                return;
            }
            if (i != 32) {
                if (view.getParent() != null) {
                    try {
                        p116.C2415.C2431.m8820(view.getParent(), view, view, i);
                        return;
                    } catch (java.lang.AbstractMethodError unused) {
                        view.getParent().getClass();
                        return;
                    }
                }
                return;
            }
            android.view.accessibility.AccessibilityEvent accessibilityEventObtain2 = android.view.accessibility.AccessibilityEvent.obtain();
            view.onInitializeAccessibilityEvent(accessibilityEventObtain2);
            accessibilityEventObtain2.setEventType(32);
            p116.C2415.C2431.m8818(accessibilityEventObtain2, i);
            accessibilityEventObtain2.setSource(view);
            view.onPopulateAccessibilityEvent(accessibilityEventObtain2);
            accessibilityEventObtain2.getText().add(m8672(view));
            accessibilityManager.sendAccessibilityEvent(accessibilityEventObtain2);
        }
    }

    /* JADX INFO: renamed from: ᨈ, reason: contains not printable characters */
    public static void m8677(android.view.View view, p116.InterfaceC2447 interfaceC2447) {
        p116.C2415.C2436.m8852(view, interfaceC2447);
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public static boolean m8678(android.view.View view) {
        return p116.C2415.C2429.m8813(view);
    }

    /* JADX INFO: renamed from: ᱼ, reason: contains not printable characters */
    public static void m8679(android.view.View view, int i) {
        p116.C2415.C2431.m8816(view, i);
    }

    /* JADX INFO: renamed from: ᶳ, reason: contains not printable characters */
    public static p116.C2415.AbstractC2425<java.lang.CharSequence> m8680() {
        return new p116.C2415.C2424(p109.C2221.f10413, java.lang.CharSequence.class, 64, 30);
    }

    /* JADX INFO: renamed from: Ḙ, reason: contains not printable characters */
    public static void m8681(android.view.View view) {
        p116.C2415.C2416.m8738(view);
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public static boolean m8682(android.view.View view) {
        return p116.C2415.C2416.m8732(view);
    }

    /* JADX INFO: renamed from: ỽ, reason: contains not printable characters */
    public static void m8683(android.view.View view, boolean z) {
        p116.C2415.C2416.m8728(view, z);
    }

    /* JADX INFO: renamed from: Ὗ, reason: contains not printable characters */
    public static p116.C2415.AbstractC2425<java.lang.CharSequence> m8684() {
        return new p116.C2415.C2422(p109.C2221.f10379, java.lang.CharSequence.class, 8, 28);
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public static boolean m8685(android.view.View view) {
        return p116.C2415.C2431.m8814(view);
    }

    /* JADX INFO: renamed from: ℭ, reason: contains not printable characters */
    public static void m8686(android.view.View view) {
        if (m8689(view) == 0) {
            m8654(view, 1);
        }
        for (android.view.ViewParent parent = view.getParent(); parent instanceof android.view.View; parent = parent.getParent()) {
            if (m8689((android.view.View) parent) == 4) {
                m8654(view, 2);
                return;
            }
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static void m8687(android.view.View view, p098.C2044.C2047 c2047) {
        m8670(view);
        m8655(c2047.m7421(), view);
        m8668(view).add(c2047);
        m8676(view, 0);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static p116.C2488 m8688(android.view.View view, p116.C2488 c2488) {
        android.view.WindowInsets windowInsetsM8984 = c2488.m8984();
        if (windowInsetsM8984 != null) {
            android.view.WindowInsets windowInsetsM8826 = p116.C2415.C2433.m8826(view, windowInsetsM8984);
            if (!windowInsetsM8826.equals(windowInsetsM8984)) {
                return p116.C2488.m8971(windowInsetsM8826, view);
            }
        }
        return c2488;
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public static int m8689(android.view.View view) {
        return p116.C2415.C2416.m8733(view);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static /* synthetic */ p116.C2449 m8690(p116.C2449 c2449) {
        return c2449;
    }

    /* JADX INFO: renamed from: Ⲵ, reason: contains not printable characters */
    public static void m8691(android.view.View view, android.content.res.ColorStateList colorStateList) {
        p116.C2415.C2436.m8856(view, colorStateList);
    }

    @android.annotation.SuppressLint({"LambdaLast"})
    /* JADX INFO: renamed from: ⲻ, reason: contains not printable characters */
    public static void m8692(android.view.View view, java.lang.Runnable runnable, long j) {
        p116.C2415.C2416.m8731(view, runnable, j);
    }

    /* JADX INFO: renamed from: ⷞ, reason: contains not printable characters */
    public static void m8693(android.view.View view, android.graphics.PorterDuff.Mode mode) {
        p116.C2415.C2436.m8838(view, mode);
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public static android.view.Display m8694(android.view.View view) {
        return p116.C2415.C2420.m8773(view);
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public static int m8695(android.view.View view) {
        return p116.C2415.C2420.m8775(view);
    }

    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public static void m8696(android.view.View view, p098.C2044 c2044) {
        view.onInitializeAccessibilityNodeInfo(c2044.m7359());
    }

    /* JADX INFO: renamed from: 㗪, reason: contains not printable characters */
    public static void m8697(android.view.View view, int i, int i2, int i3, int i4) {
        p116.C2415.C2420.m8778(view, i, i2, i3, i4);
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public static boolean m8698(android.view.View view) {
        java.lang.Boolean boolM8804 = m8673().m8804(view);
        return boolM8804 != null && boolM8804.booleanValue();
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public static java.lang.String m8699(android.view.View view) {
        return p116.C2415.C2436.m8853(view);
    }

    /* JADX INFO: renamed from: 㜿, reason: contains not printable characters */
    public static void m8700(android.view.View view, java.lang.Runnable runnable) {
        p116.C2415.C2416.m8743(view, runnable);
    }

    /* JADX INFO: renamed from: 㝬, reason: contains not printable characters */
    public static void m8701(android.view.View view, android.graphics.Rect rect) {
        p116.C2415.C2435.m8832(view, rect);
    }

    /* JADX INFO: renamed from: 㡅, reason: contains not printable characters */
    public static p116.C2415.AbstractC2425<java.lang.Boolean> m8702() {
        return new p116.C2415.C2426(p109.C2221.f10376, java.lang.Boolean.class, 28);
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public static float m8703(android.view.View view) {
        return p116.C2415.C2436.m8841(view);
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public static float m8704(android.view.View view) {
        return p116.C2415.C2436.m8858(view);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static boolean m8705(android.view.View view, android.view.KeyEvent keyEvent) {
        if (android.os.Build.VERSION.SDK_INT >= 28) {
            return false;
        }
        return p116.C2415.C2423.m8792(view).m8793(view, keyEvent);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public static p116.InterfaceC2512 m8706(android.view.View view) {
        return view instanceof p116.InterfaceC2512 ? (p116.InterfaceC2512) view : f10974;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static android.view.View.AccessibilityDelegate m8707(android.view.View view) {
        return android.os.Build.VERSION.SDK_INT >= 29 ? p116.C2415.C2434.m8829(view) : m8714(view);
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public static java.lang.CharSequence m8708(android.view.View view) {
        return m8680().m8804(view);
    }

    /* JADX INFO: renamed from: 㵑, reason: contains not printable characters */
    public static void m8709(android.view.View view, boolean z) {
        m8673().m8806(view, java.lang.Boolean.valueOf(z));
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static p116.C2473 m8710(android.view.View view) {
        if (f10972 == null) {
            f10972 = new java.util.WeakHashMap<>();
        }
        p116.C2473 c2473 = f10972.get(view);
        if (c2473 != null) {
            return c2473;
        }
        p116.C2473 c2474 = new p116.C2473(view);
        f10972.put(view, c2474);
        return c2474;
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public static void m8711(android.view.View view, int i) {
        view.offsetLeftAndRight(i);
    }

    /* JADX INFO: renamed from: 㾪, reason: contains not printable characters */
    public static void m8712(android.view.View view, p098.C2044.C2047 c2047, java.lang.CharSequence charSequence, p098.InterfaceC2032 interfaceC2032) {
        if (interfaceC2032 == null && charSequence == null) {
            m8659(view, c2047.m7421());
        } else {
            m8687(view, c2047.m7423(charSequence, interfaceC2032));
        }
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public static java.lang.String[] m8713(android.view.View view) {
        return android.os.Build.VERSION.SDK_INT >= 31 ? p116.C2415.C2427.m8812(view) : (java.lang.String[]) view.getTag(p109.C2221.f10390);
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static android.view.View.AccessibilityDelegate m8714(android.view.View view) {
        if (f10977) {
            return null;
        }
        if (f10973 == null) {
            try {
                java.lang.reflect.Field declaredField = android.view.View.class.getDeclaredField("mAccessibilityDelegate");
                f10973 = declaredField;
                declaredField.setAccessible(true);
            } catch (java.lang.Throwable unused) {
                f10977 = true;
                return null;
            }
        }
        try {
            java.lang.Object obj = f10973.get(view);
            if (obj instanceof android.view.View.AccessibilityDelegate) {
                return (android.view.View.AccessibilityDelegate) obj;
            }
            return null;
        } catch (java.lang.Throwable unused2) {
            f10977 = true;
            return null;
        }
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public static p116.C2488 m8715(android.view.View view) {
        return p116.C2415.C2421.m8784(view);
    }

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public static boolean m8716(android.view.View view) {
        java.lang.Boolean boolM8804 = m8702().m8804(view);
        return boolM8804 != null && boolM8804.booleanValue();
    }

    /* JADX INFO: renamed from: 䄒, reason: contains not printable characters */
    public static void m8717(android.view.View view, android.graphics.drawable.Drawable drawable) {
        p116.C2415.C2416.m8741(view, drawable);
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public static android.graphics.PorterDuff.Mode m8718(android.view.View view) {
        return p116.C2415.C2436.m8835(view);
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static p116.C2459 m8719(android.view.View view) {
        android.view.View.AccessibilityDelegate accessibilityDelegateM8707 = m8707(view);
        if (accessibilityDelegateM8707 == null) {
            return null;
        }
        return accessibilityDelegateM8707 instanceof p116.C2459.C2460 ? ((p116.C2459.C2460) accessibilityDelegateM8707).f11014 : new p116.C2459(accessibilityDelegateM8707);
    }

    /* JADX INFO: renamed from: 䆚, reason: contains not printable characters */
    public static void m8720(android.view.View view) {
        p116.C2415.C2433.m8825(view);
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public static int m8721(android.view.View view) {
        return p116.C2415.C2431.m8817(view);
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public static boolean m8722(android.view.View view) {
        return p116.C2415.C2436.m8837(view);
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public static int m8723(android.view.View view) {
        return p116.C2415.C2416.m8744(view);
    }

    /* JADX INFO: renamed from: 䈻, reason: contains not printable characters */
    public static void m8724(android.view.View view, java.lang.CharSequence charSequence) {
        m8684().m8806(view, charSequence);
        if (charSequence != null) {
            f10976.m8862(view);
        } else {
            f10976.m8863(view);
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static p116.C2488 m8725(android.view.View view, p116.C2488 c2488, android.graphics.Rect rect) {
        return p116.C2415.C2436.m8843(view, c2488, rect);
    }

    /* JADX INFO: renamed from: 㳪.ᨅ$䊌, reason: contains not printable characters */
    public static class ViewTreeObserverOnGlobalLayoutListenerC2438 implements android.view.ViewTreeObserver.OnGlobalLayoutListener, android.view.View.OnAttachStateChangeListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.util.WeakHashMap<android.view.View, java.lang.Boolean> f10991 = new java.util.WeakHashMap<>();

        @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
        public void onGlobalLayout() {
            if (android.os.Build.VERSION.SDK_INT < 28) {
                for (java.util.Map.Entry<android.view.View, java.lang.Boolean> entry : this.f10991.entrySet()) {
                    m8860(entry.getKey(), entry.getValue().booleanValue());
                }
            }
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewAttachedToWindow(android.view.View view) {
            m8861(view);
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final void m8860(android.view.View view, boolean z) {
            boolean z2 = view.getVisibility() == 0;
            if (z != z2) {
                p116.C2415.m8676(view, z2 ? 16 : 32);
                this.f10991.put(view, java.lang.Boolean.valueOf(z2));
            }
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final void m8861(android.view.View view) {
            view.getViewTreeObserver().addOnGlobalLayoutListener(this);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m8862(android.view.View view) {
            this.f10991.put(view, java.lang.Boolean.valueOf(view.getVisibility() == 0));
            view.addOnAttachStateChangeListener(this);
            if (p116.C2415.C2431.m8814(view)) {
                m8861(view);
            }
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public void m8863(android.view.View view) {
            this.f10991.remove(view);
            view.removeOnAttachStateChangeListener(this);
            m8864(view);
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final void m8864(android.view.View view) {
            p116.C2415.C2416.m8729(view.getViewTreeObserver(), this);
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewDetachedFromWindow(android.view.View view) {
        }
    }
}
