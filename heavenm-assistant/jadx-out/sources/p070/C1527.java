package p070;

/* JADX INFO: renamed from: Ὗ.ᠰ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1527 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static p070.AbstractC1565 f8121 = new p070.C1530();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.lang.ThreadLocal<java.lang.ref.WeakReference<p137.C2613<android.view.ViewGroup, java.util.ArrayList<p070.AbstractC1565>>>> f8119 = new java.lang.ThreadLocal<>();

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.util.ArrayList<android.view.ViewGroup> f8120 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p137.C2613<android.view.ViewGroup, java.util.ArrayList<p070.AbstractC1565>> m6648() {
        p137.C2613<android.view.ViewGroup, java.util.ArrayList<p070.AbstractC1565>> c2613;
        java.lang.ref.WeakReference<p137.C2613<android.view.ViewGroup, java.util.ArrayList<p070.AbstractC1565>>> weakReference = f8119.get();
        if (weakReference != null && (c2613 = weakReference.get()) != null) {
            return c2613;
        }
        p137.C2613<android.view.ViewGroup, java.util.ArrayList<p070.AbstractC1565>> c2614 = new p137.C2613<>();
        f8119.set(new java.lang.ref.WeakReference<>(c2614));
        return c2614;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static void m6649(android.view.ViewGroup viewGroup, p070.AbstractC1565 abstractC1565) {
        if (abstractC1565 == null || viewGroup == null) {
            return;
        }
        p070.C1527.ViewTreeObserverOnPreDrawListenerC1528 viewTreeObserverOnPreDrawListenerC1528 = new p070.C1527.ViewTreeObserverOnPreDrawListenerC1528(abstractC1565, viewGroup);
        viewGroup.addOnAttachStateChangeListener(viewTreeObserverOnPreDrawListenerC1528);
        viewGroup.getViewTreeObserver().addOnPreDrawListener(viewTreeObserverOnPreDrawListenerC1528);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m6650(android.view.ViewGroup viewGroup, p070.AbstractC1565 abstractC1565) {
        if (f8120.contains(viewGroup) || !p116.C2415.m8656(viewGroup)) {
            return;
        }
        f8120.add(viewGroup);
        if (abstractC1565 == null) {
            abstractC1565 = f8121;
        }
        p070.AbstractC1565 abstractC1565Clone = abstractC1565.clone();
        m6651(viewGroup, abstractC1565Clone);
        p070.C1557.m6688(viewGroup, null);
        m6649(viewGroup, abstractC1565Clone);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static void m6651(android.view.ViewGroup viewGroup, p070.AbstractC1565 abstractC1565) {
        java.util.ArrayList<p070.AbstractC1565> arrayList = m6648().get(viewGroup);
        if (arrayList != null && arrayList.size() > 0) {
            int size = arrayList.size();
            int i = 0;
            while (i < size) {
                p070.AbstractC1565 abstractC1566 = arrayList.get(i);
                i++;
                abstractC1566.mo6593(viewGroup);
            }
        }
        if (abstractC1565 != null) {
            abstractC1565.m6733(viewGroup, true);
        }
        p070.C1557 c1557M6687 = p070.C1557.m6687(viewGroup);
        if (c1557M6687 != null) {
            c1557M6687.m6689();
        }
    }

    /* JADX INFO: renamed from: Ὗ.ᠰ$Ⲩ, reason: contains not printable characters */
    public static class ViewTreeObserverOnPreDrawListenerC1528 implements android.view.ViewTreeObserver.OnPreDrawListener, android.view.View.OnAttachStateChangeListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p070.AbstractC1565 f8122;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public android.view.ViewGroup f8123;

        /* JADX INFO: renamed from: Ὗ.ᠰ$Ⲩ$Ⲩ, reason: contains not printable characters */
        public class C1529 extends p070.C1575 {

            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
            public final /* synthetic */ p137.C2613 f8125;

            public C1529(p137.C2613 c2613) {
                this.f8125 = c2613;
            }

            /* JADX WARN: Multi-variable type inference failed */
            @Override // p070.AbstractC1565.InterfaceC1568
            /* JADX INFO: renamed from: 䊌 */
            public void mo6621(p070.AbstractC1565 abstractC1565) {
                ((java.util.ArrayList) this.f8125.get(p070.C1527.ViewTreeObserverOnPreDrawListenerC1528.this.f8123)).remove(abstractC1565);
                abstractC1565.mo6591(this);
            }
        }

        public ViewTreeObserverOnPreDrawListenerC1528(p070.AbstractC1565 abstractC1565, android.view.ViewGroup viewGroup) {
            this.f8122 = abstractC1565;
            this.f8123 = viewGroup;
        }

        @Override // android.view.ViewTreeObserver.OnPreDrawListener
        public boolean onPreDraw() {
            m6652();
            if (!p070.C1527.f8120.remove(this.f8123)) {
                return true;
            }
            p137.C2613<android.view.ViewGroup, java.util.ArrayList<p070.AbstractC1565>> c2613M6648 = p070.C1527.m6648();
            java.util.ArrayList<p070.AbstractC1565> arrayList = c2613M6648.get(this.f8123);
            java.util.ArrayList arrayList2 = null;
            if (arrayList == null) {
                arrayList = new java.util.ArrayList<>();
                c2613M6648.put(this.f8123, arrayList);
            } else if (arrayList.size() > 0) {
                arrayList2 = new java.util.ArrayList(arrayList);
            }
            arrayList.add(this.f8122);
            this.f8122.mo6605(new p070.C1527.ViewTreeObserverOnPreDrawListenerC1528.C1529(c2613M6648));
            int i = 0;
            this.f8122.m6733(this.f8123, false);
            if (arrayList2 != null) {
                int size = arrayList2.size();
                while (i < size) {
                    java.lang.Object obj = arrayList2.get(i);
                    i++;
                    ((p070.AbstractC1565) obj).mo6601(this.f8123);
                }
            }
            this.f8122.m6736(this.f8123);
            return true;
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewDetachedFromWindow(android.view.View view) {
            m6652();
            p070.C1527.f8120.remove(this.f8123);
            java.util.ArrayList<p070.AbstractC1565> arrayList = p070.C1527.m6648().get(this.f8123);
            if (arrayList != null && arrayList.size() > 0) {
                int size = arrayList.size();
                int i = 0;
                while (i < size) {
                    p070.AbstractC1565 abstractC1565 = arrayList.get(i);
                    i++;
                    abstractC1565.mo6601(this.f8123);
                }
            }
            this.f8122.m6735(true);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final void m6652() {
            this.f8123.getViewTreeObserver().removeOnPreDrawListener(this);
            this.f8123.removeOnAttachStateChangeListener(this);
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewAttachedToWindow(android.view.View view) {
        }
    }
}
