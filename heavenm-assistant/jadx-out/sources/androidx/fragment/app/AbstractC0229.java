package androidx.fragment.app;

/* JADX INFO: renamed from: androidx.fragment.app.ϖ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
@android.annotation.SuppressLint({"UnknownNullness"})
public abstract class AbstractC0229 {

    /* JADX INFO: renamed from: androidx.fragment.app.ϖ$ᡋ, reason: contains not printable characters */
    public class RunnableC0230 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f1051;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ java.util.Map f1052;

        public RunnableC0230(java.util.ArrayList arrayList, java.util.Map map) {
            this.f1051 = arrayList;
            this.f1052 = map;
        }

        @Override // java.lang.Runnable
        public void run() {
            int size = this.f1051.size();
            for (int i = 0; i < size; i++) {
                android.view.View view = (android.view.View) this.f1051.get(i);
                java.lang.String strM8699 = p116.C2415.m8699(view);
                if (strM8699 != null) {
                    p116.C2415.m8653(view, androidx.fragment.app.AbstractC0229.m1095(this.f1052, strM8699));
                }
            }
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ϖ$ⰼ, reason: contains not printable characters */
    public class RunnableC0231 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f1054;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ java.util.Map f1055;

        public RunnableC0231(java.util.ArrayList arrayList, java.util.Map map) {
            this.f1054 = arrayList;
            this.f1055 = map;
        }

        @Override // java.lang.Runnable
        public void run() {
            int size = this.f1054.size();
            for (int i = 0; i < size; i++) {
                android.view.View view = (android.view.View) this.f1054.get(i);
                p116.C2415.m8653(view, (java.lang.String) this.f1055.get(p116.C2415.m8699(view)));
            }
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ϖ$Ⲩ, reason: contains not printable characters */
    public class RunnableC0232 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ int f1057;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f1058;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f1059;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f1061;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f1062;

        public RunnableC0232(int i, java.util.ArrayList arrayList, java.util.ArrayList arrayList2, java.util.ArrayList arrayList3, java.util.ArrayList arrayList4) {
            this.f1057 = i;
            this.f1058 = arrayList;
            this.f1061 = arrayList2;
            this.f1062 = arrayList3;
            this.f1059 = arrayList4;
        }

        @Override // java.lang.Runnable
        public void run() {
            for (int i = 0; i < this.f1057; i++) {
                p116.C2415.m8653((android.view.View) this.f1058.get(i), (java.lang.String) this.f1061.get(i));
                p116.C2415.m8653((android.view.View) this.f1062.get(i), (java.lang.String) this.f1059.get(i));
            }
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static boolean m1094(java.util.List<android.view.View> list, android.view.View view, int i) {
        for (int i2 = 0; i2 < i; i2++) {
            if (list.get(i2) == view) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static java.lang.String m1095(java.util.Map<java.lang.String, java.lang.String> map, java.lang.String str) {
        for (java.util.Map.Entry<java.lang.String, java.lang.String> entry : map.entrySet()) {
            if (str.equals(entry.getValue())) {
                return entry.getKey();
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static void m1096(java.util.List<android.view.View> list, android.view.View view) {
        int size = list.size();
        if (m1094(list, view, size)) {
            return;
        }
        if (p116.C2415.m8699(view) != null) {
            list.add(view);
        }
        for (int i = size; i < list.size(); i++) {
            android.view.View view2 = list.get(i);
            if (view2 instanceof android.view.ViewGroup) {
                android.view.ViewGroup viewGroup = (android.view.ViewGroup) view2;
                int childCount = viewGroup.getChildCount();
                for (int i2 = 0; i2 < childCount; i2++) {
                    android.view.View childAt = viewGroup.getChildAt(i2);
                    if (!m1094(list, childAt, size) && p116.C2415.m8699(childAt) != null) {
                        list.add(childAt);
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static boolean m1097(java.util.List list) {
        return list == null || list.isEmpty();
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public abstract void mo1098(java.lang.Object obj, android.view.View view, java.util.ArrayList<android.view.View> arrayList);

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public void m1099(android.view.View view, java.util.ArrayList<android.view.View> arrayList, java.util.ArrayList<android.view.View> arrayList2, java.util.ArrayList<java.lang.String> arrayList3, java.util.Map<java.lang.String, java.lang.String> map) {
        int size = arrayList2.size();
        java.util.ArrayList arrayList4 = new java.util.ArrayList();
        for (int i = 0; i < size; i++) {
            android.view.View view2 = arrayList.get(i);
            java.lang.String strM8699 = p116.C2415.m8699(view2);
            arrayList4.add(strM8699);
            if (strM8699 != null) {
                p116.C2415.m8653(view2, null);
                java.lang.String str = map.get(strM8699);
                for (int i2 = 0; i2 < size; i2++) {
                    if (str.equals(arrayList3.get(i2))) {
                        p116.C2415.m8653(arrayList2.get(i2), strM8699);
                        break;
                    }
                }
            }
        }
        p116.ViewTreeObserverOnPreDrawListenerC2389.m8607(view, new androidx.fragment.app.AbstractC0229.RunnableC0232(size, arrayList2, arrayList3, arrayList, arrayList4));
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public abstract void mo1100(java.lang.Object obj, android.view.View view);

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public abstract void mo1101(java.lang.Object obj, android.view.View view, java.util.ArrayList<android.view.View> arrayList);

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public void m1102(android.view.View view, java.util.ArrayList<android.view.View> arrayList, java.util.Map<java.lang.String, java.lang.String> map) {
        p116.ViewTreeObserverOnPreDrawListenerC2389.m8607(view, new androidx.fragment.app.AbstractC0229.RunnableC0230(arrayList, map));
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public java.util.ArrayList<java.lang.String> m1103(java.util.ArrayList<android.view.View> arrayList) {
        java.util.ArrayList<java.lang.String> arrayList2 = new java.util.ArrayList<>();
        int size = arrayList.size();
        for (int i = 0; i < size; i++) {
            android.view.View view = arrayList.get(i);
            arrayList2.add(p116.C2415.m8699(view));
            p116.C2415.m8653(view, null);
        }
        return arrayList2;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public abstract java.lang.Object mo1104(java.lang.Object obj, java.lang.Object obj2, java.lang.Object obj3);

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public abstract void mo1105(java.lang.Object obj, java.util.ArrayList<android.view.View> arrayList);

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public abstract void mo1106(java.lang.Object obj, android.view.View view);

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public abstract void mo1107(android.view.ViewGroup viewGroup, java.lang.Object obj);

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m1108(java.util.ArrayList<android.view.View> arrayList, android.view.View view) {
        if (view.getVisibility() == 0) {
            if (!(view instanceof android.view.ViewGroup)) {
                arrayList.add(view);
                return;
            }
            android.view.ViewGroup viewGroup = (android.view.ViewGroup) view;
            if (p116.C2404.m8623(viewGroup)) {
                arrayList.add(viewGroup);
                return;
            }
            int childCount = viewGroup.getChildCount();
            for (int i = 0; i < childCount; i++) {
                m1108(arrayList, viewGroup.getChildAt(i));
            }
        }
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public void mo1109(androidx.fragment.app.Fragment fragment, java.lang.Object obj, p129.C2571 c2571, java.lang.Runnable runnable) {
        runnable.run();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public abstract void mo1110(java.lang.Object obj, android.view.View view);

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void m1111(android.view.ViewGroup viewGroup, java.util.ArrayList<android.view.View> arrayList, java.util.Map<java.lang.String, java.lang.String> map) {
        p116.ViewTreeObserverOnPreDrawListenerC2389.m8607(viewGroup, new androidx.fragment.app.AbstractC0229.RunnableC0231(arrayList, map));
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public abstract void mo1112(java.lang.Object obj, java.lang.Object obj2, java.util.ArrayList<android.view.View> arrayList, java.lang.Object obj3, java.util.ArrayList<android.view.View> arrayList2, java.lang.Object obj4, java.util.ArrayList<android.view.View> arrayList3);

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public abstract java.lang.Object mo1113(java.lang.Object obj);

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public abstract void mo1114(java.lang.Object obj, android.graphics.Rect rect);

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public void m1115(android.view.View view, android.graphics.Rect rect) {
        if (p116.C2415.m8685(view)) {
            android.graphics.RectF rectF = new android.graphics.RectF();
            rectF.set(0.0f, 0.0f, view.getWidth(), view.getHeight());
            view.getMatrix().mapRect(rectF);
            rectF.offset(view.getLeft(), view.getTop());
            java.lang.Object parent = view.getParent();
            while (parent instanceof android.view.View) {
                android.view.View view2 = (android.view.View) parent;
                rectF.offset(-view2.getScrollX(), -view2.getScrollY());
                view2.getMatrix().mapRect(rectF);
                rectF.offset(view2.getLeft(), view2.getTop());
                parent = view2.getParent();
            }
            int[] iArr = new int[2];
            view.getRootView().getLocationOnScreen(iArr);
            rectF.offset(iArr[0], iArr[1]);
            rect.set(java.lang.Math.round(rectF.left), java.lang.Math.round(rectF.top), java.lang.Math.round(rectF.right), java.lang.Math.round(rectF.bottom));
        }
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public abstract java.lang.Object mo1116(java.lang.Object obj);

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public abstract void mo1117(java.lang.Object obj, java.util.ArrayList<android.view.View> arrayList, java.util.ArrayList<android.view.View> arrayList2);

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m1118(java.util.Map<java.lang.String, android.view.View> map, android.view.View view) {
        if (view.getVisibility() == 0) {
            java.lang.String strM8699 = p116.C2415.m8699(view);
            if (strM8699 != null) {
                map.put(strM8699, view);
            }
            if (view instanceof android.view.ViewGroup) {
                android.view.ViewGroup viewGroup = (android.view.ViewGroup) view;
                int childCount = viewGroup.getChildCount();
                for (int i = 0; i < childCount; i++) {
                    m1118(map, viewGroup.getChildAt(i));
                }
            }
        }
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public abstract java.lang.Object mo1119(java.lang.Object obj, java.lang.Object obj2, java.lang.Object obj3);

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public abstract void mo1120(java.lang.Object obj, java.util.ArrayList<android.view.View> arrayList, java.util.ArrayList<android.view.View> arrayList2);

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public abstract boolean mo1121(java.lang.Object obj);
}
