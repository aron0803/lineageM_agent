package androidx.fragment.app;

/* JADX INFO: renamed from: androidx.fragment.app.ཝ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0237 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.view.ViewGroup f1077;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.util.ArrayList<androidx.fragment.app.AbstractC0237.C0242> f1075 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.util.ArrayList<androidx.fragment.app.AbstractC0237.C0242> f1076 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean f1078 = false;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean f1079 = false;

    /* JADX INFO: renamed from: androidx.fragment.app.ཝ$ᡋ, reason: contains not printable characters */
    public class RunnableC0238 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.AbstractC0237.C0241 f1080;

        public RunnableC0238(androidx.fragment.app.AbstractC0237.C0241 c0241) {
            this.f1080 = c0241;
        }

        @Override // java.lang.Runnable
        public void run() {
            androidx.fragment.app.AbstractC0237.this.f1075.remove(this.f1080);
            androidx.fragment.app.AbstractC0237.this.f1076.remove(this.f1080);
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ཝ$ⰼ, reason: contains not printable characters */
    public static /* synthetic */ class C0239 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static final /* synthetic */ int[] f1082;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static final /* synthetic */ int[] f1083;

        static {
            int[] iArr = new int[androidx.fragment.app.AbstractC0237.C0242.EnumC0243.values().length];
            f1082 = iArr;
            try {
                iArr[androidx.fragment.app.AbstractC0237.C0242.EnumC0243.ADDING.ordinal()] = 1;
            } catch (java.lang.NoSuchFieldError unused) {
            }
            try {
                f1082[androidx.fragment.app.AbstractC0237.C0242.EnumC0243.REMOVING.ordinal()] = 2;
            } catch (java.lang.NoSuchFieldError unused2) {
            }
            try {
                f1082[androidx.fragment.app.AbstractC0237.C0242.EnumC0243.NONE.ordinal()] = 3;
            } catch (java.lang.NoSuchFieldError unused3) {
            }
            int[] iArr2 = new int[androidx.fragment.app.AbstractC0237.C0242.EnumC0244.values().length];
            f1083 = iArr2;
            try {
                iArr2[androidx.fragment.app.AbstractC0237.C0242.EnumC0244.REMOVED.ordinal()] = 1;
            } catch (java.lang.NoSuchFieldError unused4) {
            }
            try {
                f1083[androidx.fragment.app.AbstractC0237.C0242.EnumC0244.VISIBLE.ordinal()] = 2;
            } catch (java.lang.NoSuchFieldError unused5) {
            }
            try {
                f1083[androidx.fragment.app.AbstractC0237.C0242.EnumC0244.GONE.ordinal()] = 3;
            } catch (java.lang.NoSuchFieldError unused6) {
            }
            try {
                f1083[androidx.fragment.app.AbstractC0237.C0242.EnumC0244.INVISIBLE.ordinal()] = 4;
            } catch (java.lang.NoSuchFieldError unused7) {
            }
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ཝ$Ⲩ, reason: contains not printable characters */
    public class RunnableC0240 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.AbstractC0237.C0241 f1084;

        public RunnableC0240(androidx.fragment.app.AbstractC0237.C0241 c0241) {
            this.f1084 = c0241;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (androidx.fragment.app.AbstractC0237.this.f1075.contains(this.f1084)) {
                this.f1084.m1155().m1158(this.f1084.m1149().f1002);
            }
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ཝ$㷘, reason: contains not printable characters */
    public static class C0241 extends androidx.fragment.app.AbstractC0237.C0242 {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public final androidx.fragment.app.C0311 f1086;

        public C0241(androidx.fragment.app.AbstractC0237.C0242.EnumC0244 enumC0244, androidx.fragment.app.AbstractC0237.C0242.EnumC0243 enumC0243, androidx.fragment.app.C0311 c0311, p129.C2571 c2571) {
            super(enumC0244, enumC0243, c0311.m1411(), c2571);
            this.f1086 = c0311;
        }

        @Override // androidx.fragment.app.AbstractC0237.C0242
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void mo1144() {
            super.mo1144();
            this.f1086.m1416();
        }

        @Override // androidx.fragment.app.AbstractC0237.C0242
        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public void mo1145() {
            if (m1151() == androidx.fragment.app.AbstractC0237.C0242.EnumC0243.ADDING) {
                androidx.fragment.app.Fragment fragmentM1411 = this.f1086.m1411();
                android.view.View viewFindFocus = fragmentM1411.f1002.findFocus();
                if (viewFindFocus != null) {
                    fragmentM1411.m1041(viewFindFocus);
                    if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                        viewFindFocus.toString();
                        fragmentM1411.toString();
                    }
                }
                android.view.View viewM1028 = m1149().m1028();
                if (viewM1028.getParent() == null) {
                    this.f1086.m1402();
                    viewM1028.setAlpha(0.0f);
                }
                if (viewM1028.getAlpha() == 0.0f && viewM1028.getVisibility() == 0) {
                    viewM1028.setVisibility(4);
                }
                viewM1028.setAlpha(fragmentM1411.m999());
            }
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.ཝ$䊌, reason: contains not printable characters */
    public static class C0242 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public androidx.fragment.app.AbstractC0237.C0242.EnumC0243 f1087;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final androidx.fragment.app.Fragment f1088;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public androidx.fragment.app.AbstractC0237.C0242.EnumC0244 f1090;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final java.util.List<java.lang.Runnable> f1092 = new java.util.ArrayList();

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final java.util.HashSet<p129.C2571> f1093 = new java.util.HashSet<>();

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public boolean f1089 = false;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public boolean f1091 = false;

        /* JADX INFO: renamed from: androidx.fragment.app.ཝ$䊌$ᡋ, reason: contains not printable characters */
        public enum EnumC0243 {
            NONE,
            ADDING,
            REMOVING
        }

        /* JADX INFO: renamed from: androidx.fragment.app.ཝ$䊌$ⰼ, reason: contains not printable characters */
        public enum EnumC0244 {
            REMOVED,
            VISIBLE,
            GONE,
            INVISIBLE;

            /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
            public static androidx.fragment.app.AbstractC0237.C0242.EnumC0244 m1156(android.view.View view) {
                return (view.getAlpha() == 0.0f && view.getVisibility() == 0) ? INVISIBLE : m1157(view.getVisibility());
            }

            /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
            public static androidx.fragment.app.AbstractC0237.C0242.EnumC0244 m1157(int i) {
                if (i == 0) {
                    return VISIBLE;
                }
                if (i == 4) {
                    return INVISIBLE;
                }
                if (i == 8) {
                    return GONE;
                }
                throw new java.lang.IllegalArgumentException("Unknown visibility " + i);
            }

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public void m1158(android.view.View view) {
                int i = androidx.fragment.app.AbstractC0237.C0239.f1083[ordinal()];
                if (i == 1) {
                    android.view.ViewGroup viewGroup = (android.view.ViewGroup) view.getParent();
                    if (viewGroup != null) {
                        if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                            view.toString();
                            viewGroup.toString();
                        }
                        viewGroup.removeView(view);
                        return;
                    }
                    return;
                }
                if (i == 2) {
                    if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                        java.util.Objects.toString(view);
                    }
                    view.setVisibility(0);
                } else if (i == 3) {
                    if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                        java.util.Objects.toString(view);
                    }
                    view.setVisibility(8);
                } else {
                    if (i != 4) {
                        return;
                    }
                    if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                        java.util.Objects.toString(view);
                    }
                    view.setVisibility(4);
                }
            }
        }

        /* JADX INFO: renamed from: androidx.fragment.app.ཝ$䊌$Ⲩ, reason: contains not printable characters */
        public class C0245 implements p129.C2571.InterfaceC2572 {
            public C0245() {
            }

            @Override // p129.C2571.InterfaceC2572
            public void onCancel() {
                androidx.fragment.app.AbstractC0237.C0242.this.m1148();
            }
        }

        public C0242(androidx.fragment.app.AbstractC0237.C0242.EnumC0244 enumC0244, androidx.fragment.app.AbstractC0237.C0242.EnumC0243 enumC0243, androidx.fragment.app.Fragment fragment, p129.C2571 c2571) {
            this.f1090 = enumC0244;
            this.f1087 = enumC0243;
            this.f1088 = fragment;
            c2571.m9279(new androidx.fragment.app.AbstractC0237.C0242.C0245());
        }

        public java.lang.String toString() {
            return "Operation {" + java.lang.Integer.toHexString(java.lang.System.identityHashCode(this)) + "} {mFinalState = " + this.f1090 + "} {mLifecycleImpact = " + this.f1087 + "} {mFragment = " + this.f1088 + "}";
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public final boolean m1146() {
            return this.f1089;
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public final boolean m1147() {
            return this.f1091;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final void m1148() {
            if (m1146()) {
                return;
            }
            this.f1089 = true;
            if (this.f1093.isEmpty()) {
                mo1144();
                return;
            }
            java.util.ArrayList arrayList = new java.util.ArrayList(this.f1093);
            int size = arrayList.size();
            int i = 0;
            while (i < size) {
                java.lang.Object obj = arrayList.get(i);
                i++;
                ((p129.C2571) obj).m9280();
            }
        }

        /* JADX INFO: renamed from: ⰼ */
        public void mo1144() {
            if (this.f1091) {
                return;
            }
            if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                toString();
            }
            this.f1091 = true;
            java.util.Iterator<java.lang.Runnable> it = this.f1092.iterator();
            while (it.hasNext()) {
                it.next().run();
            }
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final androidx.fragment.app.Fragment m1149() {
            return this.f1088;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final void m1150(java.lang.Runnable runnable) {
            this.f1092.add(runnable);
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public androidx.fragment.app.AbstractC0237.C0242.EnumC0243 m1151() {
            return this.f1087;
        }

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public final void m1152(androidx.fragment.app.AbstractC0237.C0242.EnumC0244 enumC0244, androidx.fragment.app.AbstractC0237.C0242.EnumC0243 enumC0243) {
            int i = androidx.fragment.app.AbstractC0237.C0239.f1082[enumC0243.ordinal()];
            if (i == 1) {
                if (this.f1090 == androidx.fragment.app.AbstractC0237.C0242.EnumC0244.REMOVED) {
                    if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                        java.util.Objects.toString(this.f1088);
                        java.util.Objects.toString(this.f1087);
                    }
                    this.f1090 = androidx.fragment.app.AbstractC0237.C0242.EnumC0244.VISIBLE;
                    this.f1087 = androidx.fragment.app.AbstractC0237.C0242.EnumC0243.ADDING;
                    return;
                }
                return;
            }
            if (i == 2) {
                if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                    java.util.Objects.toString(this.f1088);
                    java.util.Objects.toString(this.f1090);
                    java.util.Objects.toString(this.f1087);
                }
                this.f1090 = androidx.fragment.app.AbstractC0237.C0242.EnumC0244.REMOVED;
                this.f1087 = androidx.fragment.app.AbstractC0237.C0242.EnumC0243.REMOVING;
                return;
            }
            if (i == 3 && this.f1090 != androidx.fragment.app.AbstractC0237.C0242.EnumC0244.REMOVED) {
                if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                    java.util.Objects.toString(this.f1088);
                    java.util.Objects.toString(this.f1090);
                    java.util.Objects.toString(enumC0244);
                }
                this.f1090 = enumC0244;
            }
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final void m1153(p129.C2571 c2571) {
            if (this.f1093.remove(c2571) && this.f1093.isEmpty()) {
                mo1144();
            }
        }

        /* JADX INFO: renamed from: 㿊 */
        public void mo1145() {
        }

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public final void m1154(p129.C2571 c2571) {
            mo1145();
            this.f1093.add(c2571);
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public androidx.fragment.app.AbstractC0237.C0242.EnumC0244 m1155() {
            return this.f1090;
        }
    }

    public AbstractC0237(android.view.ViewGroup viewGroup) {
        this.f1077 = viewGroup;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public static androidx.fragment.app.AbstractC0237 m1126(android.view.ViewGroup viewGroup, androidx.fragment.app.InterfaceC0310 interfaceC0310) {
        int i = p014.C0879.f4237;
        java.lang.Object tag = viewGroup.getTag(i);
        if (tag instanceof androidx.fragment.app.AbstractC0237) {
            return (androidx.fragment.app.AbstractC0237) tag;
        }
        androidx.fragment.app.AbstractC0237 abstractC0237Mo1304 = interfaceC0310.mo1304(viewGroup);
        viewGroup.setTag(i, abstractC0237Mo1304);
        return abstractC0237Mo1304;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static androidx.fragment.app.AbstractC0237 m1127(android.view.ViewGroup viewGroup, androidx.fragment.app.AbstractC0254 abstractC0254) {
        return m1126(viewGroup, abstractC0254.m1259());
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final androidx.fragment.app.AbstractC0237.C0242 m1128(androidx.fragment.app.Fragment fragment) {
        java.util.ArrayList<androidx.fragment.app.AbstractC0237.C0242> arrayList = this.f1075;
        int size = arrayList.size();
        int i = 0;
        while (i < size) {
            androidx.fragment.app.AbstractC0237.C0242 c0242 = arrayList.get(i);
            i++;
            androidx.fragment.app.AbstractC0237.C0242 c0243 = c0242;
            if (c0243.m1149().equals(fragment) && !c0243.m1146()) {
                return c0243;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public void m1129() {
        synchronized (this.f1075) {
            try {
                m1140();
                this.f1079 = false;
                for (int size = this.f1075.size() - 1; size >= 0; size--) {
                    androidx.fragment.app.AbstractC0237.C0242 c0242 = this.f1075.get(size);
                    androidx.fragment.app.AbstractC0237.C0242.EnumC0244 enumC0244M1156 = androidx.fragment.app.AbstractC0237.C0242.EnumC0244.m1156(c0242.m1149().f1002);
                    androidx.fragment.app.AbstractC0237.C0242.EnumC0244 enumC0244M1155 = c0242.m1155();
                    androidx.fragment.app.AbstractC0237.C0242.EnumC0244 enumC0244 = androidx.fragment.app.AbstractC0237.C0242.EnumC0244.VISIBLE;
                    if (enumC0244M1155 == enumC0244 && enumC0244M1156 != enumC0244) {
                        this.f1079 = c0242.m1149().m995();
                        break;
                    }
                }
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public void m1130(boolean z) {
        this.f1078 = z;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final androidx.fragment.app.AbstractC0237.C0242 m1131(androidx.fragment.app.Fragment fragment) {
        java.util.ArrayList<androidx.fragment.app.AbstractC0237.C0242> arrayList = this.f1076;
        int size = arrayList.size();
        int i = 0;
        while (i < size) {
            androidx.fragment.app.AbstractC0237.C0242 c0242 = arrayList.get(i);
            i++;
            androidx.fragment.app.AbstractC0237.C0242 c0243 = c0242;
            if (c0243.m1149().equals(fragment) && !c0243.m1146()) {
                return c0243;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m1132(androidx.fragment.app.AbstractC0237.C0242.EnumC0244 enumC0244, androidx.fragment.app.C0311 c0311) {
        if (androidx.fragment.app.AbstractC0254.m1189(2)) {
            java.util.Objects.toString(c0311.m1411());
        }
        m1135(enumC0244, androidx.fragment.app.AbstractC0237.C0242.EnumC0243.ADDING, c0311);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m1133(androidx.fragment.app.C0311 c0311) {
        if (androidx.fragment.app.AbstractC0254.m1189(2)) {
            java.util.Objects.toString(c0311.m1411());
        }
        m1135(androidx.fragment.app.AbstractC0237.C0242.EnumC0244.GONE, androidx.fragment.app.AbstractC0237.C0242.EnumC0243.NONE, c0311);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public abstract void mo1134(java.util.List<androidx.fragment.app.AbstractC0237.C0242> list, boolean z);

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m1135(androidx.fragment.app.AbstractC0237.C0242.EnumC0244 enumC0244, androidx.fragment.app.AbstractC0237.C0242.EnumC0243 enumC0243, androidx.fragment.app.C0311 c0311) {
        synchronized (this.f1075) {
            try {
                p129.C2571 c2571 = new p129.C2571();
                androidx.fragment.app.AbstractC0237.C0242 c0242M1128 = m1128(c0311.m1411());
                if (c0242M1128 != null) {
                    c0242M1128.m1152(enumC0244, enumC0243);
                    return;
                }
                androidx.fragment.app.AbstractC0237.C0241 c0241 = new androidx.fragment.app.AbstractC0237.C0241(enumC0244, enumC0243, c0311, c2571);
                this.f1075.add(c0241);
                c0241.m1150(new androidx.fragment.app.AbstractC0237.RunnableC0240(c0241));
                c0241.m1150(new androidx.fragment.app.AbstractC0237.RunnableC0238(c0241));
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m1136() {
        if (this.f1079) {
            return;
        }
        if (!p116.C2415.m8685(this.f1077)) {
            m1141();
            this.f1078 = false;
            return;
        }
        synchronized (this.f1075) {
            try {
                if (!this.f1075.isEmpty()) {
                    java.util.ArrayList arrayList = new java.util.ArrayList(this.f1076);
                    this.f1076.clear();
                    int size = arrayList.size();
                    int i = 0;
                    while (i < size) {
                        java.lang.Object obj = arrayList.get(i);
                        i++;
                        androidx.fragment.app.AbstractC0237.C0242 c0242 = (androidx.fragment.app.AbstractC0237.C0242) obj;
                        if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                            java.util.Objects.toString(c0242);
                        }
                        c0242.m1148();
                        if (!c0242.m1147()) {
                            this.f1076.add(c0242);
                        }
                    }
                    m1140();
                    java.util.ArrayList arrayList2 = new java.util.ArrayList(this.f1075);
                    this.f1075.clear();
                    this.f1076.addAll(arrayList2);
                    int size2 = arrayList2.size();
                    int i2 = 0;
                    while (i2 < size2) {
                        java.lang.Object obj2 = arrayList2.get(i2);
                        i2++;
                        ((androidx.fragment.app.AbstractC0237.C0242) obj2).mo1145();
                    }
                    mo1134(arrayList2, this.f1078);
                    this.f1078 = false;
                }
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public void m1137() {
        if (this.f1079) {
            this.f1079 = false;
            m1136();
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m1138(androidx.fragment.app.C0311 c0311) {
        if (androidx.fragment.app.AbstractC0254.m1189(2)) {
            java.util.Objects.toString(c0311.m1411());
        }
        m1135(androidx.fragment.app.AbstractC0237.C0242.EnumC0244.REMOVED, androidx.fragment.app.AbstractC0237.C0242.EnumC0243.REMOVING, c0311);
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public androidx.fragment.app.AbstractC0237.C0242.EnumC0243 m1139(androidx.fragment.app.C0311 c0311) {
        androidx.fragment.app.AbstractC0237.C0242 c0242M1128 = m1128(c0311.m1411());
        androidx.fragment.app.AbstractC0237.C0242.EnumC0243 enumC0243M1151 = c0242M1128 != null ? c0242M1128.m1151() : null;
        androidx.fragment.app.AbstractC0237.C0242 c0242M1131 = m1131(c0311.m1411());
        return (c0242M1131 == null || !(enumC0243M1151 == null || enumC0243M1151 == androidx.fragment.app.AbstractC0237.C0242.EnumC0243.NONE)) ? enumC0243M1151 : c0242M1131.m1151();
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public final void m1140() {
        java.util.ArrayList<androidx.fragment.app.AbstractC0237.C0242> arrayList = this.f1075;
        int size = arrayList.size();
        int i = 0;
        while (i < size) {
            androidx.fragment.app.AbstractC0237.C0242 c0242 = arrayList.get(i);
            i++;
            androidx.fragment.app.AbstractC0237.C0242 c0243 = c0242;
            if (c0243.m1151() == androidx.fragment.app.AbstractC0237.C0242.EnumC0243.ADDING) {
                c0243.m1152(androidx.fragment.app.AbstractC0237.C0242.EnumC0244.m1157(c0243.m1149().m1028().getVisibility()), androidx.fragment.app.AbstractC0237.C0242.EnumC0243.NONE);
            }
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m1141() {
        boolean zM8685 = p116.C2415.m8685(this.f1077);
        synchronized (this.f1075) {
            try {
                m1140();
                java.util.ArrayList<androidx.fragment.app.AbstractC0237.C0242> arrayList = this.f1075;
                int size = arrayList.size();
                int i = 0;
                int i2 = 0;
                while (i2 < size) {
                    androidx.fragment.app.AbstractC0237.C0242 c0242 = arrayList.get(i2);
                    i2++;
                    c0242.mo1145();
                }
                java.util.ArrayList arrayList2 = new java.util.ArrayList(this.f1076);
                int size2 = arrayList2.size();
                int i3 = 0;
                while (i3 < size2) {
                    java.lang.Object obj = arrayList2.get(i3);
                    i3++;
                    androidx.fragment.app.AbstractC0237.C0242 c0243 = (androidx.fragment.app.AbstractC0237.C0242) obj;
                    if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                        if (!zM8685) {
                            java.lang.StringBuilder sb = new java.lang.StringBuilder();
                            sb.append("Container ");
                            sb.append(this.f1077);
                            sb.append(" is not attached to window. ");
                        }
                        java.util.Objects.toString(c0243);
                    }
                    c0243.m1148();
                }
                java.util.ArrayList arrayList3 = new java.util.ArrayList(this.f1075);
                int size3 = arrayList3.size();
                while (i < size3) {
                    java.lang.Object obj2 = arrayList3.get(i);
                    i++;
                    androidx.fragment.app.AbstractC0237.C0242 c0244 = (androidx.fragment.app.AbstractC0237.C0242) obj2;
                    if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                        if (!zM8685) {
                            java.lang.StringBuilder sb2 = new java.lang.StringBuilder();
                            sb2.append("Container ");
                            sb2.append(this.f1077);
                            sb2.append(" is not attached to window. ");
                        }
                        java.util.Objects.toString(c0244);
                    }
                    c0244.m1148();
                }
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public android.view.ViewGroup m1142() {
        return this.f1077;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m1143(androidx.fragment.app.C0311 c0311) {
        if (androidx.fragment.app.AbstractC0254.m1189(2)) {
            java.util.Objects.toString(c0311.m1411());
        }
        m1135(androidx.fragment.app.AbstractC0237.C0242.EnumC0244.VISIBLE, androidx.fragment.app.AbstractC0237.C0242.EnumC0243.NONE, c0311);
    }
}
