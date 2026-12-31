package androidx.fragment.app;

/* JADX INFO: renamed from: androidx.fragment.app.ᐂ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0246 extends androidx.fragment.app.AbstractC0229 {

    /* JADX INFO: renamed from: androidx.fragment.app.ᐂ$ᡋ, reason: contains not printable characters */
    public class C0247 implements android.transition.Transition.TransitionListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f1104;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f1106;

        public C0247(android.view.View view, java.util.ArrayList arrayList) {
            this.f1106 = view;
            this.f1104 = arrayList;
        }

        @Override // android.transition.Transition.TransitionListener
        public void onTransitionCancel(android.transition.Transition transition) {
        }

        @Override // android.transition.Transition.TransitionListener
        public void onTransitionEnd(android.transition.Transition transition) {
            transition.removeListener(this);
            this.f1106.setVisibility(8);
            int size = this.f1104.size();
            for (int i = 0; i < size; i++) {
                ((android.view.View) this.f1104.get(i)).setVisibility(0);
            }
        }

        @Override // android.transition.Transition.TransitionListener
        public void onTransitionPause(android.transition.Transition transition) {
        }

        @Override // android.transition.Transition.TransitionListener
        public void onTransitionResume(android.transition.Transition transition) {
        }

        @Override // android.transition.Transition.TransitionListener
        public void onTransitionStart(android.transition.Transition transition) {
            transition.removeListener(this);
            transition.addListener(this);
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ᐂ$ⰼ, reason: contains not printable characters */
    public class C0248 implements android.transition.Transition.TransitionListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f1107;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.Object f1108;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f1109;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.Object f1110;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ java.util.ArrayList f1112;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final /* synthetic */ java.lang.Object f1113;

        public C0248(java.lang.Object obj, java.util.ArrayList arrayList, java.lang.Object obj2, java.util.ArrayList arrayList2, java.lang.Object obj3, java.util.ArrayList arrayList3) {
            this.f1110 = obj;
            this.f1107 = arrayList;
            this.f1108 = obj2;
            this.f1112 = arrayList2;
            this.f1113 = obj3;
            this.f1109 = arrayList3;
        }

        @Override // android.transition.Transition.TransitionListener
        public void onTransitionCancel(android.transition.Transition transition) {
        }

        @Override // android.transition.Transition.TransitionListener
        public void onTransitionEnd(android.transition.Transition transition) {
            transition.removeListener(this);
        }

        @Override // android.transition.Transition.TransitionListener
        public void onTransitionPause(android.transition.Transition transition) {
        }

        @Override // android.transition.Transition.TransitionListener
        public void onTransitionResume(android.transition.Transition transition) {
        }

        @Override // android.transition.Transition.TransitionListener
        public void onTransitionStart(android.transition.Transition transition) {
            java.lang.Object obj = this.f1110;
            if (obj != null) {
                androidx.fragment.app.C0246.this.mo1117(obj, this.f1107, null);
            }
            java.lang.Object obj2 = this.f1108;
            if (obj2 != null) {
                androidx.fragment.app.C0246.this.mo1117(obj2, this.f1112, null);
            }
            java.lang.Object obj3 = this.f1113;
            if (obj3 != null) {
                androidx.fragment.app.C0246.this.mo1117(obj3, this.f1109, null);
            }
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ᐂ$Ⲩ, reason: contains not printable characters */
    public class C0249 extends android.transition.Transition.EpicenterCallback {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ android.graphics.Rect f1115;

        public C0249(android.graphics.Rect rect) {
            this.f1115 = rect;
        }

        @Override // android.transition.Transition.EpicenterCallback
        public android.graphics.Rect onGetEpicenter(android.transition.Transition transition) {
            return this.f1115;
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ᐂ$㷘, reason: contains not printable characters */
    public class C0250 implements android.transition.Transition.TransitionListener {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.Runnable f1117;

        public C0250(java.lang.Runnable runnable) {
            this.f1117 = runnable;
        }

        @Override // android.transition.Transition.TransitionListener
        public void onTransitionCancel(android.transition.Transition transition) {
        }

        @Override // android.transition.Transition.TransitionListener
        public void onTransitionEnd(android.transition.Transition transition) {
            this.f1117.run();
        }

        @Override // android.transition.Transition.TransitionListener
        public void onTransitionPause(android.transition.Transition transition) {
        }

        @Override // android.transition.Transition.TransitionListener
        public void onTransitionResume(android.transition.Transition transition) {
        }

        @Override // android.transition.Transition.TransitionListener
        public void onTransitionStart(android.transition.Transition transition) {
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ᐂ$䊌, reason: contains not printable characters */
    public class C0251 extends android.transition.Transition.EpicenterCallback {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ android.graphics.Rect f1119;

        public C0251(android.graphics.Rect rect) {
            this.f1119 = rect;
        }

        @Override // android.transition.Transition.EpicenterCallback
        public android.graphics.Rect onGetEpicenter(android.transition.Transition transition) {
            android.graphics.Rect rect = this.f1119;
            if (rect == null || rect.isEmpty()) {
                return null;
            }
            return this.f1119;
        }
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public static boolean m1159(android.transition.Transition transition) {
        return (androidx.fragment.app.AbstractC0229.m1097(transition.getTargetIds()) && androidx.fragment.app.AbstractC0229.m1097(transition.getTargetNames()) && androidx.fragment.app.AbstractC0229.m1097(transition.getTargetTypes())) ? false : true;
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: ϖ */
    public void mo1098(java.lang.Object obj, android.view.View view, java.util.ArrayList<android.view.View> arrayList) {
        android.transition.TransitionSet transitionSet = (android.transition.TransitionSet) obj;
        java.util.List<android.view.View> targets = transitionSet.getTargets();
        targets.clear();
        int size = arrayList.size();
        for (int i = 0; i < size; i++) {
            androidx.fragment.app.AbstractC0229.m1096(targets, arrayList.get(i));
        }
        targets.add(view);
        arrayList.add(view);
        mo1105(transitionSet, arrayList);
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: ܓ */
    public void mo1100(java.lang.Object obj, android.view.View view) {
        if (obj != null) {
            ((android.transition.Transition) obj).removeTarget(view);
        }
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: ฝ */
    public void mo1101(java.lang.Object obj, android.view.View view, java.util.ArrayList<android.view.View> arrayList) {
        ((android.transition.Transition) obj).addListener(new androidx.fragment.app.C0246.C0247(view, arrayList));
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: ᠰ */
    public java.lang.Object mo1104(java.lang.Object obj, java.lang.Object obj2, java.lang.Object obj3) {
        android.transition.TransitionSet transitionSet = new android.transition.TransitionSet();
        if (obj != null) {
            transitionSet.addTransition((android.transition.Transition) obj);
        }
        if (obj2 != null) {
            transitionSet.addTransition((android.transition.Transition) obj2);
        }
        if (obj3 != null) {
            transitionSet.addTransition((android.transition.Transition) obj3);
        }
        return transitionSet;
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: ᡋ */
    public void mo1105(java.lang.Object obj, java.util.ArrayList<android.view.View> arrayList) {
        android.transition.Transition transition = (android.transition.Transition) obj;
        if (transition == null) {
            return;
        }
        int i = 0;
        if (transition instanceof android.transition.TransitionSet) {
            android.transition.TransitionSet transitionSet = (android.transition.TransitionSet) transition;
            int transitionCount = transitionSet.getTransitionCount();
            while (i < transitionCount) {
                mo1105(transitionSet.getTransitionAt(i), arrayList);
                i++;
            }
            return;
        }
        if (m1159(transition) || !androidx.fragment.app.AbstractC0229.m1097(transition.getTargets())) {
            return;
        }
        int size = arrayList.size();
        while (i < size) {
            transition.addTarget(arrayList.get(i));
            i++;
        }
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: Ṝ */
    public void mo1106(java.lang.Object obj, android.view.View view) {
        if (view != null) {
            android.graphics.Rect rect = new android.graphics.Rect();
            m1115(view, rect);
            ((android.transition.Transition) obj).setEpicenterCallback(new androidx.fragment.app.C0246.C0249(rect));
        }
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: ⰼ */
    public void mo1107(android.view.ViewGroup viewGroup, java.lang.Object obj) {
        android.transition.TransitionManager.beginDelayedTransition(viewGroup, (android.transition.Transition) obj);
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: ⲏ */
    public void mo1109(androidx.fragment.app.Fragment fragment, java.lang.Object obj, p129.C2571 c2571, java.lang.Runnable runnable) {
        ((android.transition.Transition) obj).addListener(new androidx.fragment.app.C0246.C0250(runnable));
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: Ⲩ */
    public void mo1110(java.lang.Object obj, android.view.View view) {
        if (obj != null) {
            ((android.transition.Transition) obj).addTarget(view);
        }
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: 㧷 */
    public void mo1112(java.lang.Object obj, java.lang.Object obj2, java.util.ArrayList<android.view.View> arrayList, java.lang.Object obj3, java.util.ArrayList<android.view.View> arrayList2, java.lang.Object obj4, java.util.ArrayList<android.view.View> arrayList3) {
        ((android.transition.Transition) obj).addListener(new androidx.fragment.app.C0246.C0248(obj2, arrayList, obj3, arrayList2, obj4, arrayList3));
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: 㫗 */
    public java.lang.Object mo1113(java.lang.Object obj) {
        if (obj != null) {
            return ((android.transition.Transition) obj).clone();
        }
        return null;
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: 㬸 */
    public void mo1114(java.lang.Object obj, android.graphics.Rect rect) {
        if (obj != null) {
            ((android.transition.Transition) obj).setEpicenterCallback(new androidx.fragment.app.C0246.C0251(rect));
        }
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: 㾾 */
    public java.lang.Object mo1116(java.lang.Object obj) {
        if (obj == null) {
            return null;
        }
        android.transition.TransitionSet transitionSet = new android.transition.TransitionSet();
        transitionSet.addTransition((android.transition.Transition) obj);
        return transitionSet;
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: 䅗 */
    public void mo1117(java.lang.Object obj, java.util.ArrayList<android.view.View> arrayList, java.util.ArrayList<android.view.View> arrayList2) {
        java.util.List<android.view.View> targets;
        android.transition.Transition transition = (android.transition.Transition) obj;
        int i = 0;
        if (transition instanceof android.transition.TransitionSet) {
            android.transition.TransitionSet transitionSet = (android.transition.TransitionSet) transition;
            int transitionCount = transitionSet.getTransitionCount();
            while (i < transitionCount) {
                mo1117(transitionSet.getTransitionAt(i), arrayList, arrayList2);
                i++;
            }
            return;
        }
        if (m1159(transition) || (targets = transition.getTargets()) == null || targets.size() != arrayList.size() || !targets.containsAll(arrayList)) {
            return;
        }
        int size = arrayList2 == null ? 0 : arrayList2.size();
        while (i < size) {
            transition.addTarget(arrayList2.get(i));
            i++;
        }
        for (int size2 = arrayList.size() - 1; size2 >= 0; size2--) {
            transition.removeTarget(arrayList.get(size2));
        }
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: 䆛 */
    public java.lang.Object mo1119(java.lang.Object obj, java.lang.Object obj2, java.lang.Object obj3) {
        android.transition.Transition ordering = (android.transition.Transition) obj;
        android.transition.Transition transition = (android.transition.Transition) obj2;
        android.transition.Transition transition2 = (android.transition.Transition) obj3;
        if (ordering != null && transition != null) {
            ordering = new android.transition.TransitionSet().addTransition(ordering).addTransition(transition).setOrdering(1);
        } else if (ordering == null) {
            ordering = transition != null ? transition : null;
        }
        if (transition2 == null) {
            return ordering;
        }
        android.transition.TransitionSet transitionSet = new android.transition.TransitionSet();
        if (ordering != null) {
            transitionSet.addTransition(ordering);
        }
        transitionSet.addTransition(transition2);
        return transitionSet;
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: 䇄 */
    public void mo1120(java.lang.Object obj, java.util.ArrayList<android.view.View> arrayList, java.util.ArrayList<android.view.View> arrayList2) {
        android.transition.TransitionSet transitionSet = (android.transition.TransitionSet) obj;
        if (transitionSet != null) {
            transitionSet.getTargets().clear();
            transitionSet.getTargets().addAll(arrayList2);
            mo1117(transitionSet, arrayList, arrayList2);
        }
    }

    @Override // androidx.fragment.app.AbstractC0229
    /* JADX INFO: renamed from: 䊌 */
    public boolean mo1121(java.lang.Object obj) {
        return obj instanceof android.transition.Transition;
    }
}
