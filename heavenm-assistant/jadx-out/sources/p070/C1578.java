package p070;

/* JADX INFO: renamed from: Ὗ.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
@android.annotation.SuppressLint({"RestrictedApi"})
public class C1578 extends androidx.fragment.app.AbstractC0229 {

    /* JADX INFO: renamed from: Ὗ.䊌$ⰼ, reason: contains not printable characters */
    public class C1580 extends p070.C1575 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f8232;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.Object f8233;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f8234;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.Object f8235;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f8237;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final /* synthetic */ java.lang.Object f8238;

        public C1580(java.lang.Object obj, java.util.ArrayList arrayList, java.lang.Object obj2, java.util.ArrayList arrayList2, java.lang.Object obj3, java.util.ArrayList arrayList3) {
            this.f8235 = obj;
            this.f8232 = arrayList;
            this.f8233 = obj2;
            this.f8237 = arrayList2;
            this.f8238 = obj3;
            this.f8234 = arrayList3;
        }

        @Override // p070.C1575, p070.AbstractC1565.InterfaceC1568
        /* JADX INFO: renamed from: ⰼ */
        public void mo6620(p070.AbstractC1565 abstractC1565) {
            java.lang.Object obj = this.f8235;
            if (obj != null) {
                p070.C1578.this.mo1117(obj, this.f8232, null);
            }
            java.lang.Object obj2 = this.f8233;
            if (obj2 != null) {
                p070.C1578.this.mo1117(obj2, this.f8237, null);
            }
            java.lang.Object obj3 = this.f8238;
            if (obj3 != null) {
                p070.C1578.this.mo1117(obj3, this.f8234, null);
            }
        }

        @Override // p070.AbstractC1565.InterfaceC1568
        /* JADX INFO: renamed from: 䊌 */
        public void mo6621(p070.AbstractC1565 abstractC1565) {
            abstractC1565.mo6591(this);
        }
    }

    /* JADX INFO: renamed from: Ὗ.䊌$Ⲩ, reason: contains not printable characters */
    public class C1581 extends p070.AbstractC1565.AbstractC1571 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ android.graphics.Rect f8240;

        public C1581(android.graphics.Rect rect) {
            this.f8240 = rect;
        }
    }

    /* JADX INFO: renamed from: Ὗ.䊌$㷘, reason: contains not printable characters */
    public class C1582 extends p070.AbstractC1565.AbstractC1571 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ android.graphics.Rect f8242;

        public C1582(android.graphics.Rect rect) {
            this.f8242 = rect;
        }
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public static boolean m6741(p070.AbstractC1565 abstractC1565) {
        return (androidx.fragment.app.AbstractC0229.m1097(abstractC1565.m6737()) && androidx.fragment.app.AbstractC0229.m1097(abstractC1565.m6732()) && androidx.fragment.app.AbstractC0229.m1097(abstractC1565.m6712())) ? false : true;
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: ϖ */
    public void mo1098(java.lang.Object obj, android.view.View view, java.util.ArrayList<android.view.View> arrayList) {
        p070.C1511 c1511 = (p070.C1511) obj;
        java.util.List<android.view.View> listM6725 = c1511.m6725();
        listM6725.clear();
        int size = arrayList.size();
        for (int i = 0; i < size; i++) {
            androidx.fragment.app.AbstractC0229.m1096(listM6725, arrayList.get(i));
        }
        listM6725.add(view);
        arrayList.add(view);
        mo1105(c1511, arrayList);
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: ܓ */
    public void mo1100(java.lang.Object obj, android.view.View view) {
        if (obj != null) {
            ((p070.AbstractC1565) obj).mo6615(view);
        }
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: ฝ */
    public void mo1101(java.lang.Object obj, android.view.View view, java.util.ArrayList<android.view.View> arrayList) {
        ((p070.AbstractC1565) obj).mo6605(new p070.C1578.C1579(view, arrayList));
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: ᠰ */
    public java.lang.Object mo1104(java.lang.Object obj, java.lang.Object obj2, java.lang.Object obj3) {
        p070.C1511 c1511 = new p070.C1511();
        if (obj != null) {
            c1511.m6614((p070.AbstractC1565) obj);
        }
        if (obj2 != null) {
            c1511.m6614((p070.AbstractC1565) obj2);
        }
        if (obj3 != null) {
            c1511.m6614((p070.AbstractC1565) obj3);
        }
        return c1511;
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: ᡋ */
    public void mo1105(java.lang.Object obj, java.util.ArrayList<android.view.View> arrayList) {
        p070.AbstractC1565 abstractC1565 = (p070.AbstractC1565) obj;
        if (abstractC1565 == null) {
            return;
        }
        int i = 0;
        if (abstractC1565 instanceof p070.C1511) {
            p070.C1511 c1511 = (p070.C1511) abstractC1565;
            int iM6610 = c1511.m6610();
            while (i < iM6610) {
                mo1105(c1511.m6595(i), arrayList);
                i++;
            }
            return;
        }
        if (m6741(abstractC1565) || !androidx.fragment.app.AbstractC0229.m1097(abstractC1565.m6725())) {
            return;
        }
        int size = arrayList.size();
        while (i < size) {
            abstractC1565.mo6599(arrayList.get(i));
            i++;
        }
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: Ṝ */
    public void mo1106(java.lang.Object obj, android.view.View view) {
        if (view != null) {
            android.graphics.Rect rect = new android.graphics.Rect();
            m1115(view, rect);
            ((p070.AbstractC1565) obj).mo6609(new p070.C1578.C1581(rect));
        }
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: ⰼ */
    public void mo1107(android.view.ViewGroup viewGroup, java.lang.Object obj) {
        p070.C1527.m6650(viewGroup, (p070.AbstractC1565) obj);
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: Ⲩ */
    public void mo1110(java.lang.Object obj, android.view.View view) {
        if (obj != null) {
            ((p070.AbstractC1565) obj).mo6599(view);
        }
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: 㧷 */
    public void mo1112(java.lang.Object obj, java.lang.Object obj2, java.util.ArrayList<android.view.View> arrayList, java.lang.Object obj3, java.util.ArrayList<android.view.View> arrayList2, java.lang.Object obj4, java.util.ArrayList<android.view.View> arrayList3) {
        ((p070.AbstractC1565) obj).mo6605(new p070.C1578.C1580(obj2, arrayList, obj3, arrayList2, obj4, arrayList3));
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: 㫗 */
    public java.lang.Object mo1113(java.lang.Object obj) {
        if (obj != null) {
            return ((p070.AbstractC1565) obj).clone();
        }
        return null;
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: 㬸 */
    public void mo1114(java.lang.Object obj, android.graphics.Rect rect) {
        if (obj != null) {
            ((p070.AbstractC1565) obj).mo6609(new p070.C1578.C1582(rect));
        }
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: 㾾 */
    public java.lang.Object mo1116(java.lang.Object obj) {
        if (obj == null) {
            return null;
        }
        p070.C1511 c1511 = new p070.C1511();
        c1511.m6614((p070.AbstractC1565) obj);
        return c1511;
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: 䅗 */
    public void mo1117(java.lang.Object obj, java.util.ArrayList<android.view.View> arrayList, java.util.ArrayList<android.view.View> arrayList2) {
        p070.AbstractC1565 abstractC1565 = (p070.AbstractC1565) obj;
        int i = 0;
        if (abstractC1565 instanceof p070.C1511) {
            p070.C1511 c1511 = (p070.C1511) abstractC1565;
            int iM6610 = c1511.m6610();
            while (i < iM6610) {
                mo1117(c1511.m6595(i), arrayList, arrayList2);
                i++;
            }
            return;
        }
        if (m6741(abstractC1565)) {
            return;
        }
        java.util.List<android.view.View> listM6725 = abstractC1565.m6725();
        if (listM6725.size() == arrayList.size() && listM6725.containsAll(arrayList)) {
            int size = arrayList2 == null ? 0 : arrayList2.size();
            while (i < size) {
                abstractC1565.mo6599(arrayList2.get(i));
                i++;
            }
            for (int size2 = arrayList.size() - 1; size2 >= 0; size2--) {
                abstractC1565.mo6615(arrayList.get(size2));
            }
        }
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: 䆛 */
    public java.lang.Object mo1119(java.lang.Object obj, java.lang.Object obj2, java.lang.Object obj3) {
        p070.AbstractC1565 abstractC1565M6616 = (p070.AbstractC1565) obj;
        p070.AbstractC1565 abstractC1565 = (p070.AbstractC1565) obj2;
        p070.AbstractC1565 abstractC1566 = (p070.AbstractC1565) obj3;
        if (abstractC1565M6616 != null && abstractC1565 != null) {
            abstractC1565M6616 = new p070.C1511().m6614(abstractC1565M6616).m6614(abstractC1565).m6616(1);
        } else if (abstractC1565M6616 == null) {
            abstractC1565M6616 = abstractC1565 != null ? abstractC1565 : null;
        }
        if (abstractC1566 == null) {
            return abstractC1565M6616;
        }
        p070.C1511 c1511 = new p070.C1511();
        if (abstractC1565M6616 != null) {
            c1511.m6614(abstractC1565M6616);
        }
        c1511.m6614(abstractC1566);
        return c1511;
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: 䇄 */
    public void mo1120(java.lang.Object obj, java.util.ArrayList<android.view.View> arrayList, java.util.ArrayList<android.view.View> arrayList2) {
        p070.C1511 c1511 = (p070.C1511) obj;
        if (c1511 != null) {
            c1511.m6725().clear();
            c1511.m6725().addAll(arrayList2);
            mo1117(c1511, arrayList, arrayList2);
        }
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: 䊌 */
    public boolean mo1121(java.lang.Object obj) {
        return obj instanceof p070.AbstractC1565;
    }

    /* JADX INFO: renamed from: Ὗ.䊌$ᡋ, reason: contains not printable characters */
    public class C1579 implements p070.AbstractC1565.InterfaceC1568 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f8229;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f8231;

        public C1579(android.view.View view, java.util.ArrayList arrayList) {
            this.f8231 = view;
            this.f8229 = arrayList;
        }

        @Override // p070.AbstractC1565.InterfaceC1568
        /* JADX INFO: renamed from: 䊌 */
        public void mo6621(p070.AbstractC1565 abstractC1565) {
            abstractC1565.mo6591(this);
            this.f8231.setVisibility(8);
            int size = this.f8229.size();
            for (int i = 0; i < size; i++) {
                ((android.view.View) this.f8229.get(i)).setVisibility(0);
            }
        }

        @Override // p070.AbstractC1565.InterfaceC1568
        /* JADX INFO: renamed from: ᡋ */
        public void mo6632(p070.AbstractC1565 abstractC1565) {
        }

        @Override // p070.AbstractC1565.InterfaceC1568
        /* JADX INFO: renamed from: ⰼ */
        public void mo6620(p070.AbstractC1565 abstractC1565) {
        }

        @Override // p070.AbstractC1565.InterfaceC1568
        /* JADX INFO: renamed from: Ⲩ */
        public void mo6634(p070.AbstractC1565 abstractC1565) {
        }

        @Override // p070.AbstractC1565.InterfaceC1568
        /* JADX INFO: renamed from: 㷘 */
        public void mo6636(p070.AbstractC1565 abstractC1565) {
        }
    }
}
