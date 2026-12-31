package p070;

/* JADX INFO: renamed from: Ὗ.㿊, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC1565 implements java.lang.Cloneable {

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public java.util.ArrayList<p070.C1549> f8197;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public java.util.ArrayList<p070.C1549> f8206;

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public p137.C2613<java.lang.String, java.lang.String> f8208;

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public p070.AbstractC1565.AbstractC1571 f8212;

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public static final int[] f8183 = {2, 1, 3, 4};

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public static final p070.AbstractC1555 f8185 = new p070.AbstractC1565.C1569();

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public static java.lang.ThreadLocal<p137.C2613<android.animation.Animator, p070.AbstractC1565.C1570>> f8184 = new java.lang.ThreadLocal<>();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.String f8196 = getClass().getName();

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public long f8198 = -1;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public long f8209 = -1;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.animation.TimeInterpolator f8217 = null;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public java.util.ArrayList<java.lang.Integer> f8199 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public java.util.ArrayList<android.view.View> f8205 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public java.util.ArrayList<java.lang.String> f8187 = null;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public java.util.ArrayList<java.lang.Class<?>> f8194 = null;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public java.util.ArrayList<java.lang.Integer> f8214 = null;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public java.util.ArrayList<android.view.View> f8207 = null;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public java.util.ArrayList<java.lang.Class<?>> f8211 = null;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public java.util.ArrayList<java.lang.String> f8215 = null;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public java.util.ArrayList<java.lang.Integer> f8195 = null;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public java.util.ArrayList<android.view.View> f8193 = null;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public java.util.ArrayList<java.lang.Class<?>> f8189 = null;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public p070.C1553 f8213 = new p070.C1553();

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public p070.C1553 f8190 = new p070.C1553();

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public p070.C1511 f8201 = null;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public int[] f8204 = f8183;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public android.view.ViewGroup f8200 = null;

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public boolean f8192 = false;

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public java.util.ArrayList<android.animation.Animator> f8188 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public int f8186 = 0;

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public boolean f8216 = false;

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public boolean f8210 = false;

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public java.util.ArrayList<p070.AbstractC1565.InterfaceC1568> f8191 = null;

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public java.util.ArrayList<android.animation.Animator> f8202 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public p070.AbstractC1555 f8203 = f8185;

    /* JADX INFO: renamed from: Ὗ.㿊$ᡋ, reason: contains not printable characters */
    public class C1566 extends android.animation.AnimatorListenerAdapter {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ p137.C2613 f8219;

        public C1566(p137.C2613 c2613) {
            this.f8219 = c2613;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            this.f8219.remove(animator);
            p070.AbstractC1565.this.f8188.remove(animator);
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(android.animation.Animator animator) {
            p070.AbstractC1565.this.f8188.add(animator);
        }
    }

    /* JADX INFO: renamed from: Ὗ.㿊$ⰼ, reason: contains not printable characters */
    public class C1567 extends android.animation.AnimatorListenerAdapter {
        public C1567() {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            p070.AbstractC1565.this.m6734();
            animator.removeListener(this);
        }
    }

    /* JADX INFO: renamed from: Ὗ.㿊$ⱍ, reason: contains not printable characters */
    public interface InterfaceC1568 {
        /* JADX INFO: renamed from: ᡋ */
        void mo6632(p070.AbstractC1565 abstractC1565);

        /* JADX INFO: renamed from: ⰼ */
        void mo6620(p070.AbstractC1565 abstractC1565);

        /* JADX INFO: renamed from: Ⲩ */
        void mo6634(p070.AbstractC1565 abstractC1565);

        /* JADX INFO: renamed from: 㷘 */
        void mo6636(p070.AbstractC1565 abstractC1565);

        /* JADX INFO: renamed from: 䊌 */
        void mo6621(p070.AbstractC1565 abstractC1565);
    }

    /* JADX INFO: renamed from: Ὗ.㿊$Ⲩ, reason: contains not printable characters */
    public static class C1569 extends p070.AbstractC1555 {
        @Override // p070.AbstractC1555
        /* JADX INFO: renamed from: Ⲩ */
        public android.graphics.Path mo6686(float f, float f2, float f3, float f4) {
            android.graphics.Path path = new android.graphics.Path();
            path.moveTo(f, f2);
            path.lineTo(f3, f4);
            return path;
        }
    }

    /* JADX INFO: renamed from: Ὗ.㿊$㷘, reason: contains not printable characters */
    public static class C1570 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public java.lang.String f8221;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p070.C1549 f8222;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public android.view.View f8223;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public p070.InterfaceC1514 f8224;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public p070.AbstractC1565 f8225;

        public C1570(android.view.View view, java.lang.String str, p070.AbstractC1565 abstractC1565, p070.InterfaceC1514 interfaceC1514, p070.C1549 c1549) {
            this.f8223 = view;
            this.f8221 = str;
            this.f8222 = c1549;
            this.f8224 = interfaceC1514;
            this.f8225 = abstractC1565;
        }
    }

    /* JADX INFO: renamed from: Ὗ.㿊$䊌, reason: contains not printable characters */
    public static abstract class AbstractC1571 {
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public static p137.C2613<android.animation.Animator, p070.AbstractC1565.C1570> m6707() {
        p137.C2613<android.animation.Animator, p070.AbstractC1565.C1570> c2613 = f8184.get();
        if (c2613 != null) {
            return c2613;
        }
        p137.C2613<android.animation.Animator, p070.AbstractC1565.C1570> c2614 = new p137.C2613<>();
        f8184.set(c2614);
        return c2614;
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public static boolean m6708(p070.C1549 c1549, p070.C1549 c15410, java.lang.String str) {
        java.lang.Object obj = c1549.f8168.get(str);
        java.lang.Object obj2 = c15410.f8168.get(str);
        if (obj == null && obj2 == null) {
            return false;
        }
        if (obj == null || obj2 == null) {
            return true;
        }
        return !obj.equals(obj2);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static void m6709(p070.C1553 c1553, android.view.View view, p070.C1549 c1549) {
        c1553.f8171.put(view, c1549);
        int id = view.getId();
        if (id >= 0) {
            if (c1553.f8169.indexOfKey(id) >= 0) {
                c1553.f8169.put(id, null);
            } else {
                c1553.f8169.put(id, view);
            }
        }
        java.lang.String strM8699 = p116.C2415.m8699(view);
        if (strM8699 != null) {
            if (c1553.f8172.containsKey(strM8699)) {
                c1553.f8172.put(strM8699, null);
            } else {
                c1553.f8172.put(strM8699, view);
            }
        }
        if (view.getParent() instanceof android.widget.ListView) {
            android.widget.ListView listView = (android.widget.ListView) view.getParent();
            if (listView.getAdapter().hasStableIds()) {
                long itemIdAtPosition = listView.getItemIdAtPosition(listView.getPositionForView(view));
                if (c1553.f8170.m9403(itemIdAtPosition) < 0) {
                    p116.C2415.m8683(view, true);
                    c1553.f8170.m9400(itemIdAtPosition, view);
                    return;
                }
                android.view.View viewM9407 = c1553.f8170.m9407(itemIdAtPosition);
                if (viewM9407 != null) {
                    p116.C2415.m8683(viewM9407, false);
                    c1553.f8170.m9400(itemIdAtPosition, null);
                }
            }
        }
    }

    public java.lang.String toString() {
        return mo6607("");
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public long m6710() {
        return this.f8198;
    }

    /* JADX INFO: renamed from: ٵ */
    public void mo6588() {
        m6727();
        p137.C2613<android.animation.Animator, p070.AbstractC1565.C1570> c2613M6707 = m6707();
        java.util.ArrayList<android.animation.Animator> arrayList = this.f8202;
        int size = arrayList.size();
        int i = 0;
        while (i < size) {
            android.animation.Animator animator = arrayList.get(i);
            i++;
            android.animation.Animator animator2 = animator;
            if (c2613M6707.containsKey(animator2)) {
                m6727();
                m6731(animator2, c2613M6707);
            }
        }
        this.f8202.clear();
        m6734();
    }

    /* JADX INFO: renamed from: ܓ */
    public void mo6590(android.view.ViewGroup viewGroup, p070.C1553 c1553, p070.C1553 c1554, java.util.ArrayList<p070.C1549> arrayList, java.util.ArrayList<p070.C1549> arrayList2) {
        android.view.View view;
        android.animation.Animator animator;
        p070.C1549 c1549;
        android.view.View view2;
        android.animation.Animator animator2;
        p137.C2613<android.animation.Animator, p070.AbstractC1565.C1570> c2613M6707 = m6707();
        android.util.SparseIntArray sparseIntArray = new android.util.SparseIntArray();
        int size = arrayList.size();
        for (int i = 0; i < size; i++) {
            p070.C1549 c15410 = arrayList.get(i);
            p070.C1549 c15411 = arrayList2.get(i);
            if (c15410 != null && !c15410.f8167.contains(this)) {
                c15410 = null;
            }
            if (c15411 != null && !c15411.f8167.contains(this)) {
                c15411 = null;
            }
            if ((c15410 != null || c15411 != null) && (c15410 == null || c15411 == null || mo6627(c15410, c15411))) {
                android.animation.Animator animatorMo6626 = mo6626(viewGroup, c15410, c15411);
                if (animatorMo6626 != null) {
                    if (c15411 != null) {
                        android.view.View view3 = c15411.f8166;
                        java.lang.String[] strArrMo6630 = mo6630();
                        if (strArrMo6630 != null && strArrMo6630.length > 0) {
                            c1549 = new p070.C1549(view3);
                            p070.C1549 c15412 = c1554.f8171.get(view3);
                            if (c15412 != null) {
                                int i2 = 0;
                                while (i2 < strArrMo6630.length) {
                                    java.util.Map<java.lang.String, java.lang.Object> map = c1549.f8168;
                                    java.lang.String[] strArr = strArrMo6630;
                                    java.lang.String str = strArr[i2];
                                    map.put(str, c15412.f8168.get(str));
                                    i2++;
                                    strArrMo6630 = strArr;
                                }
                            }
                            int size2 = c2613M6707.size();
                            int i3 = 0;
                            while (true) {
                                if (i3 >= size2) {
                                    view2 = view3;
                                    animator2 = animatorMo6626;
                                    break;
                                }
                                p070.AbstractC1565.C1570 c1570 = c2613M6707.get(c2613M6707.m9390(i3));
                                if (c1570.f8222 != null && c1570.f8223 == view3) {
                                    view2 = view3;
                                    if (c1570.f8221.equals(m6719()) && c1570.f8222.equals(c1549)) {
                                        animator2 = null;
                                        break;
                                    }
                                } else {
                                    view2 = view3;
                                }
                                i3++;
                                view3 = view2;
                            }
                        } else {
                            view2 = view3;
                            animator2 = animatorMo6626;
                            c1549 = null;
                        }
                        animator = animator2;
                        view = view2;
                    } else {
                        view = c15410.f8166;
                        animator = animatorMo6626;
                        c1549 = null;
                    }
                    if (animator != null) {
                        c2613M6707.put(animator, new p070.AbstractC1565.C1570(view, m6719(), this, p070.C1562.m6700(viewGroup), c1549));
                        this.f8202.add(animator);
                    }
                }
            }
        }
        if (sparseIntArray.size() != 0) {
            for (int i4 = 0; i4 < sparseIntArray.size(); i4++) {
                android.animation.Animator animator3 = this.f8202.get(sparseIntArray.keyAt(i4));
                animator3.setStartDelay((((long) sparseIntArray.valueAt(i4)) - Long.MAX_VALUE) + animator3.getStartDelay());
            }
        }
    }

    /* JADX INFO: renamed from: ܟ */
    public p070.AbstractC1565 mo6591(p070.AbstractC1565.InterfaceC1568 interfaceC1568) {
        java.util.ArrayList<p070.AbstractC1565.InterfaceC1568> arrayList = this.f8191;
        if (arrayList != null) {
            arrayList.remove(interfaceC1568);
            if (this.f8191.size() == 0) {
                this.f8191 = null;
            }
        }
        return this;
    }

    /* JADX INFO: renamed from: ࡗ */
    public void mo6593(android.view.View view) {
        if (this.f8210) {
            return;
        }
        p137.C2613<android.animation.Animator, p070.AbstractC1565.C1570> c2613M6707 = m6707();
        int size = c2613M6707.size();
        p070.InterfaceC1514 interfaceC1514M6700 = p070.C1562.m6700(view);
        for (int i = size - 1; i >= 0; i--) {
            p070.AbstractC1565.C1570 c1570M9398 = c2613M6707.m9398(i);
            if (c1570M9398.f8223 != null && interfaceC1514M6700.equals(c1570M9398.f8224)) {
                p070.C1548.m6680(c2613M6707.m9390(i));
            }
        }
        java.util.ArrayList<p070.AbstractC1565.InterfaceC1568> arrayList = this.f8191;
        if (arrayList != null && arrayList.size() > 0) {
            java.util.ArrayList arrayList2 = (java.util.ArrayList) this.f8191.clone();
            int size2 = arrayList2.size();
            for (int i2 = 0; i2 < size2; i2++) {
                ((p070.AbstractC1565.InterfaceC1568) arrayList2.get(i2)).mo6636(this);
            }
        }
        this.f8216 = true;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public long m6711() {
        return this.f8209;
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public java.util.List<java.lang.Class<?>> m6712() {
        return this.f8194;
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public final void m6713(p137.C2613<android.view.View, p070.C1549> c2613, p137.C2613<android.view.View, p070.C1549> c2614) {
        p070.C1549 c1549Remove;
        for (int size = c2613.size() - 1; size >= 0; size--) {
            android.view.View viewM9390 = c2613.m9390(size);
            if (viewM9390 != null && m6716(viewM9390) && (c1549Remove = c2614.remove(viewM9390)) != null && m6716(c1549Remove.f8166)) {
                this.f8206.add(c2613.m9395(size));
                this.f8197.add(c1549Remove);
            }
        }
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public p070.AbstractC1524 m6714() {
        return null;
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public final void m6715(p137.C2613<android.view.View, p070.C1549> c2613, p137.C2613<android.view.View, p070.C1549> c2614, p137.C2616<android.view.View> c2616, p137.C2616<android.view.View> c2617) {
        android.view.View viewM9407;
        int iM9408 = c2616.m9408();
        for (int i = 0; i < iM9408; i++) {
            android.view.View viewM9410 = c2616.m9410(i);
            if (viewM9410 != null && m6716(viewM9410) && (viewM9407 = c2617.m9407(c2616.m9405(i))) != null && m6716(viewM9407)) {
                p070.C1549 c1549 = c2613.get(viewM9410);
                p070.C1549 c15410 = c2614.get(viewM9407);
                if (c1549 != null && c15410 != null) {
                    this.f8206.add(c1549);
                    this.f8197.add(c15410);
                    c2613.remove(viewM9410);
                    c2614.remove(viewM9407);
                }
            }
        }
    }

    /* JADX INFO: renamed from: ᔫ */
    public android.animation.Animator mo6626(android.view.ViewGroup viewGroup, p070.C1549 c1549, p070.C1549 c15410) {
        return null;
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public boolean m6716(android.view.View view) {
        java.util.ArrayList<java.lang.Class<?>> arrayList;
        java.util.ArrayList<java.lang.String> arrayList2;
        int id = view.getId();
        java.util.ArrayList<java.lang.Integer> arrayList3 = this.f8214;
        if (arrayList3 != null && arrayList3.contains(java.lang.Integer.valueOf(id))) {
            return false;
        }
        java.util.ArrayList<android.view.View> arrayList4 = this.f8207;
        if (arrayList4 != null && arrayList4.contains(view)) {
            return false;
        }
        java.util.ArrayList<java.lang.Class<?>> arrayList5 = this.f8211;
        if (arrayList5 != null) {
            int size = arrayList5.size();
            for (int i = 0; i < size; i++) {
                if (this.f8211.get(i).isInstance(view)) {
                    return false;
                }
            }
        }
        if (this.f8215 != null && p116.C2415.m8699(view) != null && this.f8215.contains(p116.C2415.m8699(view))) {
            return false;
        }
        if ((this.f8199.size() == 0 && this.f8205.size() == 0 && (((arrayList = this.f8194) == null || arrayList.isEmpty()) && ((arrayList2 = this.f8187) == null || arrayList2.isEmpty()))) || this.f8199.contains(java.lang.Integer.valueOf(id)) || this.f8205.contains(view)) {
            return true;
        }
        java.util.ArrayList<java.lang.String> arrayList6 = this.f8187;
        if (arrayList6 != null && arrayList6.contains(p116.C2415.m8699(view))) {
            return true;
        }
        if (this.f8194 != null) {
            for (int i2 = 0; i2 < this.f8194.size(); i2++) {
                if (this.f8194.get(i2).isInstance(view)) {
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final void m6717(android.view.View view, boolean z) {
        if (view == null) {
            return;
        }
        int id = view.getId();
        java.util.ArrayList<java.lang.Integer> arrayList = this.f8214;
        if (arrayList == null || !arrayList.contains(java.lang.Integer.valueOf(id))) {
            java.util.ArrayList<android.view.View> arrayList2 = this.f8207;
            if (arrayList2 == null || !arrayList2.contains(view)) {
                java.util.ArrayList<java.lang.Class<?>> arrayList3 = this.f8211;
                if (arrayList3 != null) {
                    int size = arrayList3.size();
                    for (int i = 0; i < size; i++) {
                        if (this.f8211.get(i).isInstance(view)) {
                            return;
                        }
                    }
                }
                if (view.getParent() instanceof android.view.ViewGroup) {
                    p070.C1549 c1549 = new p070.C1549(view);
                    if (z) {
                        mo6612(c1549);
                    } else {
                        mo6611(c1549);
                    }
                    c1549.f8167.add(this);
                    mo6617(c1549);
                    if (z) {
                        m6709(this.f8213, view, c1549);
                    } else {
                        m6709(this.f8190, view, c1549);
                    }
                }
                if (view instanceof android.view.ViewGroup) {
                    java.util.ArrayList<java.lang.Integer> arrayList4 = this.f8195;
                    if (arrayList4 == null || !arrayList4.contains(java.lang.Integer.valueOf(id))) {
                        java.util.ArrayList<android.view.View> arrayList5 = this.f8193;
                        if (arrayList5 == null || !arrayList5.contains(view)) {
                            java.util.ArrayList<java.lang.Class<?>> arrayList6 = this.f8189;
                            if (arrayList6 != null) {
                                int size2 = arrayList6.size();
                                for (int i2 = 0; i2 < size2; i2++) {
                                    if (this.f8189.get(i2).isInstance(view)) {
                                        return;
                                    }
                                }
                            }
                            android.view.ViewGroup viewGroup = (android.view.ViewGroup) view;
                            for (int i3 = 0; i3 < viewGroup.getChildCount(); i3++) {
                                m6717(viewGroup.getChildAt(i3), z);
                            }
                        }
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: ឡ */
    public void mo6597(p070.AbstractC1555 abstractC1555) {
        if (abstractC1555 == null) {
            this.f8203 = f8185;
        } else {
            this.f8203 = abstractC1555;
        }
    }

    @Override // 
    /* JADX INFO: renamed from: ᠰ, reason: merged with bridge method [inline-methods] */
    public p070.AbstractC1565 clone() {
        try {
            p070.AbstractC1565 abstractC1565 = (p070.AbstractC1565) super.clone();
            abstractC1565.f8202 = new java.util.ArrayList<>();
            abstractC1565.f8213 = new p070.C1553();
            abstractC1565.f8190 = new p070.C1553();
            abstractC1565.f8206 = null;
            abstractC1565.f8197 = null;
            return abstractC1565;
        } catch (java.lang.CloneNotSupportedException unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: ᡋ */
    public p070.AbstractC1565 mo6599(android.view.View view) {
        this.f8205.add(view);
        return this;
    }

    /* JADX INFO: renamed from: ᤖ */
    public p070.AbstractC1565 mo6600(long j) {
        this.f8209 = j;
        return this;
    }

    /* JADX INFO: renamed from: ᨅ */
    public void mo6601(android.view.View view) {
        if (this.f8216) {
            if (!this.f8210) {
                p137.C2613<android.animation.Animator, p070.AbstractC1565.C1570> c2613M6707 = m6707();
                int size = c2613M6707.size();
                p070.InterfaceC1514 interfaceC1514M6700 = p070.C1562.m6700(view);
                for (int i = size - 1; i >= 0; i--) {
                    p070.AbstractC1565.C1570 c1570M9398 = c2613M6707.m9398(i);
                    if (c1570M9398.f8223 != null && interfaceC1514M6700.equals(c1570M9398.f8224)) {
                        p070.C1548.m6681(c2613M6707.m9390(i));
                    }
                }
                java.util.ArrayList<p070.AbstractC1565.InterfaceC1568> arrayList = this.f8191;
                if (arrayList != null && arrayList.size() > 0) {
                    java.util.ArrayList arrayList2 = (java.util.ArrayList) this.f8191.clone();
                    int size2 = arrayList2.size();
                    for (int i2 = 0; i2 < size2; i2++) {
                        ((p070.AbstractC1565.InterfaceC1568) arrayList2.get(i2)).mo6632(this);
                    }
                }
            }
            this.f8216 = false;
        }
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public final void m6718(p137.C2613<android.view.View, p070.C1549> c2613, p137.C2613<android.view.View, p070.C1549> c2614, android.util.SparseArray<android.view.View> sparseArray, android.util.SparseArray<android.view.View> sparseArray2) {
        android.view.View view;
        int size = sparseArray.size();
        for (int i = 0; i < size; i++) {
            android.view.View viewValueAt = sparseArray.valueAt(i);
            if (viewValueAt != null && m6716(viewValueAt) && (view = sparseArray2.get(sparseArray.keyAt(i))) != null && m6716(view)) {
                p070.C1549 c1549 = c2613.get(viewValueAt);
                p070.C1549 c15410 = c2614.get(view);
                if (c1549 != null && c15410 != null) {
                    this.f8206.add(c1549);
                    this.f8197.add(c15410);
                    c2613.remove(viewValueAt);
                    c2614.remove(view);
                }
            }
        }
    }

    /* JADX INFO: renamed from: Ḙ */
    public p070.AbstractC1565 mo6603(long j) {
        this.f8198 = j;
        return this;
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public java.lang.String m6719() {
        return this.f8196;
    }

    /* JADX INFO: renamed from: Ὗ */
    public p070.AbstractC1565 mo6604(android.animation.TimeInterpolator timeInterpolator) {
        this.f8217 = timeInterpolator;
        return this;
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public final void m6720(p070.C1553 c1553, p070.C1553 c1554) {
        p137.C2613<android.view.View, p070.C1549> c2613 = new p137.C2613<>(c1553.f8171);
        p137.C2613<android.view.View, p070.C1549> c2614 = new p137.C2613<>(c1554.f8171);
        int i = 0;
        while (true) {
            int[] iArr = this.f8204;
            if (i >= iArr.length) {
                m6721(c2613, c2614);
                return;
            }
            int i2 = iArr[i];
            if (i2 == 1) {
                m6713(c2613, c2614);
            } else if (i2 == 2) {
                m6726(c2613, c2614, c1553.f8172, c1554.f8172);
            } else if (i2 == 3) {
                m6718(c2613, c2614, c1553.f8169, c1554.f8169);
            } else if (i2 == 4) {
                m6715(c2613, c2614, c1553.f8170, c1554.f8170);
            }
            i++;
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final void m6721(p137.C2613<android.view.View, p070.C1549> c2613, p137.C2613<android.view.View, p070.C1549> c2614) {
        for (int i = 0; i < c2613.size(); i++) {
            p070.C1549 c1549M9398 = c2613.m9398(i);
            if (m6716(c1549M9398.f8166)) {
                this.f8206.add(c1549M9398);
                this.f8197.add(null);
            }
        }
        for (int i2 = 0; i2 < c2614.size(); i2++) {
            p070.C1549 c1549M9399 = c2614.m9398(i2);
            if (m6716(c1549M9399.f8166)) {
                this.f8197.add(c1549M9399);
                this.f8206.add(null);
            }
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m6722() {
        for (int size = this.f8188.size() - 1; size >= 0; size--) {
            this.f8188.get(size).cancel();
        }
        java.util.ArrayList<p070.AbstractC1565.InterfaceC1568> arrayList = this.f8191;
        if (arrayList == null || arrayList.size() <= 0) {
            return;
        }
        java.util.ArrayList arrayList2 = (java.util.ArrayList) this.f8191.clone();
        int size2 = arrayList2.size();
        for (int i = 0; i < size2; i++) {
            ((p070.AbstractC1565.InterfaceC1568) arrayList2.get(i)).mo6634(this);
        }
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public p070.AbstractC1555 m6723() {
        return this.f8203;
    }

    /* JADX INFO: renamed from: Ⲩ */
    public p070.AbstractC1565 mo6605(p070.AbstractC1565.InterfaceC1568 interfaceC1568) {
        if (this.f8191 == null) {
            this.f8191 = new java.util.ArrayList<>();
        }
        this.f8191.add(interfaceC1568);
        return this;
    }

    /* JADX INFO: renamed from: ⲻ */
    public java.lang.String mo6607(java.lang.String str) {
        java.lang.String str2 = str + getClass().getSimpleName() + "@" + java.lang.Integer.toHexString(hashCode()) + ": ";
        if (this.f8209 != -1) {
            str2 = str2 + "dur(" + this.f8209 + ") ";
        }
        if (this.f8198 != -1) {
            str2 = str2 + "dly(" + this.f8198 + ") ";
        }
        if (this.f8217 != null) {
            str2 = str2 + "interp(" + this.f8217 + ") ";
        }
        if (this.f8199.size() <= 0 && this.f8205.size() <= 0) {
            return str2;
        }
        java.lang.String str3 = str2 + "tgts(";
        if (this.f8199.size() > 0) {
            for (int i = 0; i < this.f8199.size(); i++) {
                if (i > 0) {
                    str3 = str3 + ", ";
                }
                str3 = str3 + this.f8199.get(i);
            }
        }
        if (this.f8205.size() > 0) {
            for (int i2 = 0; i2 < this.f8205.size(); i2++) {
                if (i2 > 0) {
                    str3 = str3 + ", ";
                }
                str3 = str3 + this.f8205.get(i2);
            }
        }
        return str3 + ")";
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public p070.AbstractC1565.AbstractC1571 m6724() {
        return this.f8212;
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public java.util.List<android.view.View> m6725() {
        return this.f8205;
    }

    /* JADX INFO: renamed from: 㖝 */
    public void mo6609(p070.AbstractC1565.AbstractC1571 abstractC1571) {
        this.f8212 = abstractC1571;
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public final void m6726(p137.C2613<android.view.View, p070.C1549> c2613, p137.C2613<android.view.View, p070.C1549> c2614, p137.C2613<java.lang.String, android.view.View> c2615, p137.C2613<java.lang.String, android.view.View> c2616) {
        android.view.View view;
        int size = c2615.size();
        for (int i = 0; i < size; i++) {
            android.view.View viewM9398 = c2615.m9398(i);
            if (viewM9398 != null && m6716(viewM9398) && (view = c2616.get(c2615.m9390(i))) != null && m6716(view)) {
                p070.C1549 c1549 = c2613.get(viewM9398);
                p070.C1549 c15410 = c2614.get(view);
                if (c1549 != null && c15410 != null) {
                    this.f8206.add(c1549);
                    this.f8197.add(c15410);
                    c2613.remove(viewM9398);
                    c2614.remove(view);
                }
            }
        }
    }

    /* JADX INFO: renamed from: 㙼 */
    public boolean mo6627(p070.C1549 c1549, p070.C1549 c15410) {
        if (c1549 != null && c15410 != null) {
            java.lang.String[] strArrMo6630 = mo6630();
            if (strArrMo6630 != null) {
                for (java.lang.String str : strArrMo6630) {
                    if (m6708(c1549, c15410, str)) {
                        return true;
                    }
                }
            } else {
                java.util.Iterator<java.lang.String> it = c1549.f8168.keySet().iterator();
                while (it.hasNext()) {
                    if (m6708(c1549, c15410, it.next())) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: 㜿, reason: contains not printable characters */
    public void m6727() {
        if (this.f8186 == 0) {
            java.util.ArrayList<p070.AbstractC1565.InterfaceC1568> arrayList = this.f8191;
            if (arrayList != null && arrayList.size() > 0) {
                java.util.ArrayList arrayList2 = (java.util.ArrayList) this.f8191.clone();
                int size = arrayList2.size();
                for (int i = 0; i < size; i++) {
                    ((p070.AbstractC1565.InterfaceC1568) arrayList2.get(i)).mo6620(this);
                }
            }
            this.f8210 = false;
        }
        this.f8186++;
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public android.animation.TimeInterpolator m6728() {
        return this.f8217;
    }

    /* JADX INFO: renamed from: 㫗 */
    public abstract void mo6611(p070.C1549 c1549);

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public p070.C1549 m6729(android.view.View view, boolean z) {
        p070.C1511 c1511 = this.f8201;
        if (c1511 != null) {
            return c1511.m6729(view, z);
        }
        java.util.ArrayList<p070.C1549> arrayList = z ? this.f8206 : this.f8197;
        if (arrayList == null) {
            return null;
        }
        int size = arrayList.size();
        int i = 0;
        while (true) {
            if (i >= size) {
                i = -1;
                break;
            }
            p070.C1549 c1549 = arrayList.get(i);
            if (c1549 == null) {
                return null;
            }
            if (c1549.f8166 == view) {
                break;
            }
            i++;
        }
        if (i >= 0) {
            return (z ? this.f8197 : this.f8206).get(i);
        }
        return null;
    }

    /* JADX INFO: renamed from: 㭈 */
    public abstract void mo6612(p070.C1549 c1549);

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public p070.C1549 m6730(android.view.View view, boolean z) {
        p070.C1511 c1511 = this.f8201;
        if (c1511 != null) {
            return c1511.m6730(view, z);
        }
        return (z ? this.f8213 : this.f8190).f8171.get(view);
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public final void m6731(android.animation.Animator animator, p137.C2613<android.animation.Animator, p070.AbstractC1565.C1570> c2613) {
        if (animator != null) {
            animator.addListener(new p070.AbstractC1565.C1566(c2613));
            m6738(animator);
        }
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public java.util.List<java.lang.String> m6732() {
        return this.f8187;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public void m6733(android.view.ViewGroup viewGroup, boolean z) {
        java.util.ArrayList<java.lang.String> arrayList;
        java.util.ArrayList<java.lang.Class<?>> arrayList2;
        p137.C2613<java.lang.String, java.lang.String> c2613;
        m6735(z);
        if ((this.f8199.size() > 0 || this.f8205.size() > 0) && (((arrayList = this.f8187) == null || arrayList.isEmpty()) && ((arrayList2 = this.f8194) == null || arrayList2.isEmpty()))) {
            for (int i = 0; i < this.f8199.size(); i++) {
                android.view.View viewFindViewById = viewGroup.findViewById(this.f8199.get(i).intValue());
                if (viewFindViewById != null) {
                    p070.C1549 c1549 = new p070.C1549(viewFindViewById);
                    if (z) {
                        mo6612(c1549);
                    } else {
                        mo6611(c1549);
                    }
                    c1549.f8167.add(this);
                    mo6617(c1549);
                    if (z) {
                        m6709(this.f8213, viewFindViewById, c1549);
                    } else {
                        m6709(this.f8190, viewFindViewById, c1549);
                    }
                }
            }
            for (int i2 = 0; i2 < this.f8205.size(); i2++) {
                android.view.View view = this.f8205.get(i2);
                p070.C1549 c15410 = new p070.C1549(view);
                if (z) {
                    mo6612(c15410);
                } else {
                    mo6611(c15410);
                }
                c15410.f8167.add(this);
                mo6617(c15410);
                if (z) {
                    m6709(this.f8213, view, c15410);
                } else {
                    m6709(this.f8190, view, c15410);
                }
            }
        } else {
            m6717(viewGroup, z);
        }
        if (z || (c2613 = this.f8208) == null) {
            return;
        }
        int size = c2613.size();
        java.util.ArrayList arrayList3 = new java.util.ArrayList(size);
        for (int i3 = 0; i3 < size; i3++) {
            arrayList3.add(this.f8213.f8172.remove(this.f8208.m9390(i3)));
        }
        for (int i4 = 0; i4 < size; i4++) {
            android.view.View view2 = (android.view.View) arrayList3.get(i4);
            if (view2 != null) {
                this.f8213.f8172.put(this.f8208.m9398(i4), view2);
            }
        }
    }

    /* JADX INFO: renamed from: 䀻 */
    public java.lang.String[] mo6630() {
        return null;
    }

    /* JADX INFO: renamed from: 䂼 */
    public p070.AbstractC1565 mo6615(android.view.View view) {
        this.f8205.remove(view);
        return this;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public void m6734() {
        int i = this.f8186 - 1;
        this.f8186 = i;
        if (i == 0) {
            java.util.ArrayList<p070.AbstractC1565.InterfaceC1568> arrayList = this.f8191;
            if (arrayList != null && arrayList.size() > 0) {
                java.util.ArrayList arrayList2 = (java.util.ArrayList) this.f8191.clone();
                int size = arrayList2.size();
                for (int i2 = 0; i2 < size; i2++) {
                    ((p070.AbstractC1565.InterfaceC1568) arrayList2.get(i2)).mo6621(this);
                }
            }
            for (int i3 = 0; i3 < this.f8213.f8170.m9408(); i3++) {
                android.view.View viewM9410 = this.f8213.f8170.m9410(i3);
                if (viewM9410 != null) {
                    p116.C2415.m8683(viewM9410, false);
                }
            }
            for (int i4 = 0; i4 < this.f8190.f8170.m9408(); i4++) {
                android.view.View viewM9411 = this.f8190.f8170.m9410(i4);
                if (viewM9411 != null) {
                    p116.C2415.m8683(viewM9411, false);
                }
            }
            this.f8210 = true;
        }
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public void m6735(boolean z) {
        if (z) {
            this.f8213.f8171.clear();
            this.f8213.f8169.clear();
            this.f8213.f8170.m9404();
        } else {
            this.f8190.f8171.clear();
            this.f8190.f8169.clear();
            this.f8190.f8170.m9404();
        }
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public void m6736(android.view.ViewGroup viewGroup) {
        p070.AbstractC1565.C1570 c1570;
        this.f8206 = new java.util.ArrayList<>();
        this.f8197 = new java.util.ArrayList<>();
        m6720(this.f8213, this.f8190);
        p137.C2613<android.animation.Animator, p070.AbstractC1565.C1570> c2613M6707 = m6707();
        int size = c2613M6707.size();
        p070.InterfaceC1514 interfaceC1514M6700 = p070.C1562.m6700(viewGroup);
        for (int i = size - 1; i >= 0; i--) {
            android.animation.Animator animatorM9390 = c2613M6707.m9390(i);
            if (animatorM9390 != null && (c1570 = c2613M6707.get(animatorM9390)) != null && c1570.f8223 != null && interfaceC1514M6700.equals(c1570.f8224)) {
                p070.C1549 c1549 = c1570.f8222;
                android.view.View view = c1570.f8223;
                p070.C1549 c1549M6730 = m6730(view, true);
                p070.C1549 c1549M6729 = m6729(view, true);
                if (c1549M6730 == null && c1549M6729 == null) {
                    c1549M6729 = this.f8190.f8171.get(view);
                }
                if ((c1549M6730 != null || c1549M6729 != null) && c1570.f8225.mo6627(c1549, c1549M6729)) {
                    if (animatorM9390.isRunning() || animatorM9390.isStarted()) {
                        animatorM9390.cancel();
                    } else {
                        c2613M6707.remove(animatorM9390);
                    }
                }
            }
        }
        mo6590(viewGroup, this.f8213, this.f8190, this.f8206, this.f8197);
        mo6588();
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public java.util.List<java.lang.Integer> m6737() {
        return this.f8199;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m6738(android.animation.Animator animator) {
        if (animator == null) {
            m6734();
            return;
        }
        if (m6711() >= 0) {
            animator.setDuration(m6711());
        }
        if (m6710() >= 0) {
            animator.setStartDelay(m6710() + animator.getStartDelay());
        }
        if (m6728() != null) {
            animator.setInterpolator(m6728());
        }
        animator.addListener(new p070.AbstractC1565.C1567());
        animator.start();
    }

    /* JADX INFO: renamed from: ᓶ */
    public void mo6596(p070.AbstractC1524 abstractC1524) {
    }

    /* JADX INFO: renamed from: 䅮 */
    public void mo6617(p070.C1549 c1549) {
    }
}
