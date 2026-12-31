package androidx.fragment.app;

/* JADX INFO: loaded from: classes.dex */
public class Fragment implements android.content.ComponentCallbacks, android.view.View.OnCreateContextMenuListener, androidx.lifecycle.InterfaceC0380, androidx.lifecycle.InterfaceC0350, androidx.savedstate.InterfaceC0511 {

    /* JADX INFO: renamed from: 㜿, reason: contains not printable characters */
    public static final java.lang.Object f966 = new java.lang.Object();

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public java.lang.String f967;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public android.os.Bundle f968;

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public int f969;

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public androidx.fragment.app.C0332 f970;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public boolean f971;

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public android.view.LayoutInflater f972;

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public boolean f973;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public boolean f974;

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public boolean f975;

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public int f977;

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public androidx.fragment.app.Fragment.C0228 f978;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean f980;

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public android.view.ViewGroup f981;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public androidx.fragment.app.Fragment f982;

    /* JADX INFO: renamed from: ឡ, reason: contains not printable characters */
    public int f983;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean f984;

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public boolean f988;

    /* JADX INFO: renamed from: Ὗ, reason: contains not printable characters */
    public androidx.savedstate.C0510 f991;

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public boolean f992;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.os.Bundle f993;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public java.lang.Boolean f994;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public androidx.fragment.app.Fragment f995;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public int f996;

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public boolean f997;

    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public androidx.lifecycle.C0355.InterfaceC0358 f998;

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public boolean f1000;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public androidx.fragment.app.AbstractC0254 f1001;

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public android.view.View f1002;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public androidx.fragment.app.AbstractC0316<?> f1004;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int f1005;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.util.SparseArray<android.os.Parcelable> f1007;

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public androidx.lifecycle.C0375 f1008;

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public boolean f1009;

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public boolean f1011;

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public boolean f1012;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public boolean f1013;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public boolean f1015;

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public float f1016;

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public boolean f1017;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.os.Bundle f1018;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f985 = -1;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public java.lang.String f1003 = java.util.UUID.randomUUID().toString();

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public java.lang.String f1014 = null;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public java.lang.Boolean f1010 = null;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public androidx.fragment.app.AbstractC0254 f990 = new androidx.fragment.app.C0252();

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public boolean f1006 = true;

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public boolean f976 = true;

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public java.lang.Runnable f999 = new androidx.fragment.app.Fragment.RunnableC0225();

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public androidx.lifecycle.AbstractC0360.EnumC0362 f987 = androidx.lifecycle.AbstractC0360.EnumC0362.RESUMED;

    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public androidx.lifecycle.C0351<androidx.lifecycle.InterfaceC0380> f986 = new androidx.lifecycle.C0351<>();

    /* JADX INFO: renamed from: ᓶ, reason: contains not printable characters */
    public final java.util.concurrent.atomic.AtomicInteger f979 = new java.util.concurrent.atomic.AtomicInteger();

    /* JADX INFO: renamed from: Ḙ, reason: contains not printable characters */
    public final java.util.ArrayList<androidx.fragment.app.Fragment.AbstractC0226> f989 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: androidx.fragment.app.Fragment$Խ, reason: contains not printable characters */
    public interface InterfaceC0221 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        void mo1089();

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        void mo1090();
    }

    /* JADX INFO: renamed from: androidx.fragment.app.Fragment$ᡋ, reason: contains not printable characters */
    public class RunnableC0222 implements java.lang.Runnable {
        public RunnableC0222() {
        }

        @Override // java.lang.Runnable
        public void run() {
            androidx.fragment.app.Fragment.this.m1004(false);
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.Fragment$ⰼ, reason: contains not printable characters */
    public class RunnableC0223 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.AbstractC0237 f1021;

        public RunnableC0223(androidx.fragment.app.AbstractC0237 abstractC0237) {
            this.f1021 = abstractC0237;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f1021.m1136();
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.Fragment$ⱍ, reason: contains not printable characters */
    public static class C0224 extends java.lang.RuntimeException {
        public C0224(java.lang.String str, java.lang.Exception exc) {
            super(str, exc);
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.Fragment$Ⲩ, reason: contains not printable characters */
    public class RunnableC0225 implements java.lang.Runnable {
        public RunnableC0225() {
        }

        @Override // java.lang.Runnable
        public void run() {
            androidx.fragment.app.Fragment.this.m1034();
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.Fragment$㫗, reason: contains not printable characters */
    public static abstract class AbstractC0226 {
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public abstract void m1091();
    }

    /* JADX INFO: renamed from: androidx.fragment.app.Fragment$㷘, reason: contains not printable characters */
    public class C0227 extends androidx.fragment.app.AbstractC0314 {
        public C0227() {
        }

        @Override // androidx.fragment.app.AbstractC0314
        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public boolean mo1092() {
            return androidx.fragment.app.Fragment.this.f1002 != null;
        }

        @Override // androidx.fragment.app.AbstractC0314
        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public android.view.View mo1093(int i) {
            android.view.View view = androidx.fragment.app.Fragment.this.f1002;
            if (view != null) {
                return view.findViewById(i);
            }
            throw new java.lang.IllegalStateException("Fragment " + androidx.fragment.app.Fragment.this + " does not have a view");
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.Fragment$䊌, reason: contains not printable characters */
    public static class C0228 {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public int f1025;

        /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
        public java.lang.Object f1026;

        /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
        public java.lang.Boolean f1027;

        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public java.lang.Object f1028;

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public java.util.ArrayList<java.lang.String> f1029;

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public java.lang.Object f1030;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public android.animation.Animator f1031;

        /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
        public androidx.fragment.app.Fragment.InterfaceC0221 f1032;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean f1033;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public int f1034;

        /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
        public boolean f1035;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public android.view.View f1036;

        /* JADX INFO: renamed from: わ, reason: contains not printable characters */
        public float f1037;

        /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
        public android.view.View f1038;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public int f1039;

        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public boolean f1040;

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public java.lang.Object f1041 = null;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f1042;

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public java.lang.Object f1043;

        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public java.lang.Boolean f1044;

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public java.util.ArrayList<java.lang.String> f1045;

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public java.lang.Object f1046;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int f1047;

        public C0228() {
            java.lang.Object obj = androidx.fragment.app.Fragment.f966;
            this.f1043 = obj;
            this.f1046 = null;
            this.f1030 = obj;
            this.f1028 = null;
            this.f1026 = obj;
            this.f1037 = 1.0f;
            this.f1038 = null;
        }
    }

    public Fragment() {
        m1068();
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public static androidx.fragment.app.Fragment m962(android.content.Context context, java.lang.String str, android.os.Bundle bundle) {
        try {
            androidx.fragment.app.Fragment fragmentNewInstance = androidx.fragment.app.C0329.m1481(context.getClassLoader(), str).getConstructor(null).newInstance(null);
            if (bundle == null) {
                return fragmentNewInstance;
            }
            bundle.setClassLoader(fragmentNewInstance.getClass().getClassLoader());
            fragmentNewInstance.m1048(bundle);
            return fragmentNewInstance;
        } catch (java.lang.IllegalAccessException e) {
            throw new androidx.fragment.app.Fragment.C0224("Unable to instantiate fragment " + str + ": make sure class name exists, is public, and has an empty constructor that is public", e);
        } catch (java.lang.InstantiationException e2) {
            throw new androidx.fragment.app.Fragment.C0224("Unable to instantiate fragment " + str + ": make sure class name exists, is public, and has an empty constructor that is public", e2);
        } catch (java.lang.NoSuchMethodException e3) {
            throw new androidx.fragment.app.Fragment.C0224("Unable to instantiate fragment " + str + ": could not find Fragment constructor", e3);
        } catch (java.lang.reflect.InvocationTargetException e4) {
            throw new androidx.fragment.app.Fragment.C0224("Unable to instantiate fragment " + str + ": calling Fragment constructor caused an exception", e4);
        }
    }

    public final boolean equals(java.lang.Object obj) {
        return super.equals(obj);
    }

    public final int hashCode() {
        return super.hashCode();
    }

    @Override // android.content.ComponentCallbacks
    public void onConfigurationChanged(android.content.res.Configuration configuration) {
        this.f1000 = true;
    }

    @Override // android.view.View.OnCreateContextMenuListener
    public void onCreateContextMenu(android.view.ContextMenu contextMenu, android.view.View view, android.view.ContextMenu.ContextMenuInfo contextMenuInfo) {
        m1039().onCreateContextMenu(contextMenu, view, contextMenuInfo);
    }

    @Override // android.content.ComponentCallbacks
    public void onLowMemory() {
        this.f1000 = true;
    }

    public java.lang.String toString() {
        java.lang.StringBuilder sb = new java.lang.StringBuilder(128);
        sb.append(getClass().getSimpleName());
        sb.append("{");
        sb.append(java.lang.Integer.toHexString(java.lang.System.identityHashCode(this)));
        sb.append("}");
        sb.append(" (");
        sb.append(this.f1003);
        if (this.f977 != 0) {
            sb.append(" id=0x");
            sb.append(java.lang.Integer.toHexString(this.f977));
        }
        if (this.f967 != null) {
            sb.append(" tag=");
            sb.append(this.f967);
        }
        sb.append(")");
        return sb.toString();
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public android.view.LayoutInflater m963(android.os.Bundle bundle) {
        androidx.fragment.app.AbstractC0316<?> abstractC0316 = this.f1004;
        if (abstractC0316 == null) {
            throw new java.lang.IllegalStateException("onGetLayoutInflater() cannot be executed until the Fragment is attached to the FragmentManager.");
        }
        android.view.LayoutInflater layoutInflaterMo1446 = abstractC0316.mo1446();
        p116.C2444.m8894(layoutInflaterMo1446, this.f990.m1238());
        return layoutInflaterMo1446;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public androidx.fragment.app.Fragment m964(java.lang.String str) {
        return str.equals(this.f1003) ? this : this.f990.m1213(str);
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final java.lang.Object m965() {
        androidx.fragment.app.AbstractC0316<?> abstractC0316 = this.f1004;
        if (abstractC0316 == null) {
            return null;
        }
        return abstractC0316.mo1449();
    }

    /* JADX INFO: renamed from: ؋, reason: contains not printable characters */
    public void mo966() {
        this.f1000 = true;
    }

    /* JADX INFO: renamed from: ر, reason: contains not printable characters */
    public void m967(int i) {
        if (this.f978 == null && i == 0) {
            return;
        }
        m1059();
        this.f978.f1025 = i;
    }

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public void m968() {
        m1068();
        this.f1003 = java.util.UUID.randomUUID().toString();
        this.f1015 = false;
        this.f984 = false;
        this.f980 = false;
        this.f971 = false;
        this.f1013 = false;
        this.f996 = 0;
        this.f1001 = null;
        this.f990 = new androidx.fragment.app.C0252();
        this.f1004 = null;
        this.f977 = 0;
        this.f969 = 0;
        this.f967 = null;
        this.f1017 = false;
        this.f1009 = false;
    }

    /* JADX INFO: renamed from: ڙ, reason: contains not printable characters */
    public boolean m969(android.view.MenuItem menuItem) {
        return false;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final androidx.fragment.app.AbstractC0254 m970() {
        if (this.f1004 != null) {
            return this.f990;
        }
        throw new java.lang.IllegalStateException("Fragment " + this + " has not been attached yet.");
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public final androidx.fragment.app.Fragment m971() {
        java.lang.String str;
        androidx.fragment.app.Fragment fragment = this.f982;
        if (fragment != null) {
            return fragment;
        }
        androidx.fragment.app.AbstractC0254 abstractC0254 = this.f1001;
        if (abstractC0254 == null || (str = this.f1014) == null) {
            return null;
        }
        return abstractC0254.m1201(str);
    }

    /* JADX INFO: renamed from: ܠ, reason: contains not printable characters */
    public void m972(android.view.Menu menu) {
    }

    /* JADX INFO: renamed from: ݻ, reason: contains not printable characters */
    public void m973(java.util.ArrayList<java.lang.String> arrayList, java.util.ArrayList<java.lang.String> arrayList2) {
        m1059();
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        c0228.f1029 = arrayList;
        c0228.f1045 = arrayList2;
    }

    /* JADX INFO: renamed from: ވ, reason: contains not printable characters */
    public android.view.LayoutInflater mo974(android.os.Bundle bundle) {
        return m963(bundle);
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: ࠇ, reason: contains not printable characters */
    public void m975(android.os.Bundle bundle) {
        this.f1000 = true;
    }

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public java.util.ArrayList<java.lang.String> m976() {
        java.util.ArrayList<java.lang.String> arrayList;
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        return (c0228 == null || (arrayList = c0228.f1045) == null) ? new java.util.ArrayList<>() : arrayList;
    }

    /* JADX INFO: renamed from: ॴ, reason: contains not printable characters */
    public void m977(android.os.Bundle bundle) {
        android.os.Parcelable parcelable;
        if (bundle == null || (parcelable = bundle.getParcelable("android:support:fragments")) == null) {
            return;
        }
        this.f990.m1227(parcelable);
        this.f990.m1283();
    }

    /* JADX INFO: renamed from: ଡ଼, reason: contains not printable characters */
    public void m978(android.os.Bundle bundle) {
        mo1070(bundle);
        this.f991.m2480(bundle);
        android.os.Parcelable parcelableM1250 = this.f990.m1250();
        if (parcelableM1250 != null) {
            bundle.putParcelable("android:support:fragments", parcelableM1250);
        }
    }

    /* JADX INFO: renamed from: எ, reason: contains not printable characters */
    public void m979() {
        this.f990.m1225();
        if (this.f1002 != null) {
            this.f970.m1498(androidx.lifecycle.AbstractC0360.EnumC0361.ON_STOP);
        }
        this.f1008.m1585(androidx.lifecycle.AbstractC0360.EnumC0361.ON_STOP);
        this.f985 = 4;
        this.f1000 = false;
        mo1015();
        if (this.f1000) {
            return;
        }
        throw new androidx.fragment.app.C0326("Fragment " + this + " did not call through to super.onStop()");
    }

    /* JADX INFO: renamed from: ఓ, reason: contains not printable characters */
    public void m980(boolean z) {
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public int m981() {
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        if (c0228 == null) {
            return 0;
        }
        return c0228.f1042;
    }

    /* JADX INFO: renamed from: མ, reason: contains not printable characters */
    public void m982() {
        this.f990.m1254();
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public final androidx.fragment.app.Fragment m983() {
        return this.f995;
    }

    /* JADX INFO: renamed from: Ⴢ, reason: contains not printable characters */
    public void m984(boolean z) {
        m1016(z);
        this.f990.m1260(z);
    }

    /* JADX INFO: renamed from: თ, reason: contains not printable characters */
    public void m985() {
        this.f985 = -1;
        this.f1000 = false;
        mo1020();
        this.f972 = null;
        if (this.f1000) {
            if (this.f990.m1215()) {
                return;
            }
            this.f990.m1256();
            this.f990 = new androidx.fragment.app.C0252();
            return;
        }
        throw new androidx.fragment.app.C0326("Fragment " + this + " did not call through to super.onDetach()");
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public java.lang.Object m986() {
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        if (c0228 == null) {
            return null;
        }
        java.lang.Object obj = c0228.f1043;
        return obj == f966 ? m1037() : obj;
    }

    /* JADX INFO: renamed from: በ, reason: contains not printable characters */
    public void m987(boolean z) {
        m1059().f1035 = z;
    }

    /* JADX INFO: renamed from: ጿ, reason: contains not printable characters */
    public boolean m988(android.view.Menu menu, android.view.MenuInflater menuInflater) {
        boolean z = false;
        if (this.f1017) {
            return false;
        }
        if (this.f1011 && this.f1006) {
            m1078(menu, menuInflater);
            z = true;
        }
        return this.f990.m1208(menu, menuInflater) | z;
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public android.view.View m989() {
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        if (c0228 == null) {
            return null;
        }
        return c0228.f1038;
    }

    /* JADX INFO: renamed from: ᐔ, reason: contains not printable characters */
    public void m990(androidx.fragment.app.Fragment.InterfaceC0221 interfaceC0221) {
        m1059();
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        androidx.fragment.app.Fragment.InterfaceC0221 interfaceC0222 = c0228.f1032;
        if (interfaceC0221 == interfaceC0222) {
            return;
        }
        if (interfaceC0221 != null && interfaceC0222 != null) {
            throw new java.lang.IllegalStateException("Trying to set a replacement startPostponedEnterTransition on " + this);
        }
        if (c0228.f1040) {
            c0228.f1032 = interfaceC0221;
        }
        if (interfaceC0221 != null) {
            interfaceC0221.mo1089();
        }
    }

    /* JADX INFO: renamed from: ᑭ, reason: contains not printable characters */
    public void m991(boolean z) {
    }

    /* JADX INFO: renamed from: ᑯ, reason: contains not printable characters */
    public void mo992(android.content.Context context) {
        this.f1000 = true;
        androidx.fragment.app.AbstractC0316<?> abstractC0316 = this.f1004;
        android.app.Activity activityM1445 = abstractC0316 == null ? null : abstractC0316.m1445();
        if (activityM1445 != null) {
            this.f1000 = false;
            m1081(activityM1445);
        }
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public java.lang.Object m993() {
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        if (c0228 == null) {
            return null;
        }
        return c0228.f1028;
    }

    /* JADX INFO: renamed from: ᓵ, reason: contains not printable characters */
    public void m994(android.view.Menu menu) {
    }

    /* JADX INFO: renamed from: ᓶ, reason: contains not printable characters */
    public boolean m995() {
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        if (c0228 == null) {
            return false;
        }
        return c0228.f1040;
    }

    /* JADX INFO: renamed from: ᓻ, reason: contains not printable characters */
    public final void m996(android.os.Bundle bundle) {
        android.util.SparseArray<android.os.Parcelable> sparseArray = this.f1007;
        if (sparseArray != null) {
            this.f1002.restoreHierarchyState(sparseArray);
            this.f1007 = null;
        }
        if (this.f1002 != null) {
            this.f970.m1500(this.f1018);
            this.f1018 = null;
        }
        this.f1000 = false;
        mo1064(bundle);
        if (this.f1000) {
            if (this.f1002 != null) {
                this.f970.m1498(androidx.lifecycle.AbstractC0360.EnumC0361.ON_CREATE);
            }
        } else {
            throw new androidx.fragment.app.C0326("Fragment " + this + " did not call through to super.onViewStateRestored()");
        }
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public final android.os.Bundle m997() {
        return this.f968;
    }

    /* JADX INFO: renamed from: ᙬ, reason: contains not printable characters */
    public void m998(android.view.View view) {
        m1059().f1036 = view;
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public float m999() {
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        if (c0228 == null) {
            return 1.0f;
        }
        return c0228.f1037;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final androidx.fragment.app.ActivityC0333 m1000() {
        androidx.fragment.app.AbstractC0316<?> abstractC0316 = this.f1004;
        if (abstractC0316 == null) {
            return null;
        }
        return (androidx.fragment.app.ActivityC0333) abstractC0316.m1445();
    }

    /* JADX INFO: renamed from: ᝫ, reason: contains not printable characters */
    public final void m1001() {
        if (androidx.fragment.app.AbstractC0254.m1189(3)) {
            toString();
        }
        if (this.f1002 != null) {
            m996(this.f993);
        }
        this.f993 = null;
    }

    /* JADX INFO: renamed from: ឡ, reason: contains not printable characters */
    public final boolean m1002() {
        if (!this.f1006) {
            return false;
        }
        androidx.fragment.app.AbstractC0254 abstractC0254 = this.f1001;
        return abstractC0254 == null || abstractC0254.m1298(this.f995);
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public android.animation.Animator m1003() {
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        if (c0228 == null) {
            return null;
        }
        return c0228.f1031;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m1004(boolean z) {
        android.view.ViewGroup viewGroup;
        androidx.fragment.app.AbstractC0254 abstractC0254;
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        androidx.fragment.app.Fragment.InterfaceC0221 interfaceC0221 = null;
        if (c0228 != null) {
            c0228.f1040 = false;
            androidx.fragment.app.Fragment.InterfaceC0221 interfaceC0222 = c0228.f1032;
            c0228.f1032 = null;
            interfaceC0221 = interfaceC0222;
        }
        if (interfaceC0221 != null) {
            interfaceC0221.mo1090();
            return;
        }
        if (!androidx.fragment.app.AbstractC0254.f1122 || this.f1002 == null || (viewGroup = this.f981) == null || (abstractC0254 = this.f1001) == null) {
            return;
        }
        androidx.fragment.app.AbstractC0237 abstractC0237M1127 = androidx.fragment.app.AbstractC0237.m1127(viewGroup, abstractC0254);
        abstractC0237M1127.m1129();
        if (z) {
            this.f1004.m1448().post(new androidx.fragment.app.Fragment.RunnableC0223(abstractC0237M1127));
        } else {
            abstractC0237M1127.m1136();
        }
    }

    /* JADX INFO: renamed from: ᣮ, reason: contains not printable characters */
    public boolean m1005(android.view.MenuItem menuItem) {
        return false;
    }

    /* JADX INFO: renamed from: ᦱ, reason: contains not printable characters */
    public void m1006() {
        boolean zM1281 = this.f1001.m1281(this);
        java.lang.Boolean bool = this.f1010;
        if (bool == null || bool.booleanValue() != zM1281) {
            this.f1010 = java.lang.Boolean.valueOf(zM1281);
            m1049(zM1281);
            this.f990.m1202();
        }
    }

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public androidx.lifecycle.LiveData<androidx.lifecycle.InterfaceC0380> m1007() {
        return this.f986;
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: ᨈ, reason: contains not printable characters */
    public void m1008(android.app.Activity activity, android.util.AttributeSet attributeSet, android.os.Bundle bundle) {
        this.f1000 = true;
    }

    /* JADX INFO: renamed from: ᨩ, reason: contains not printable characters */
    public void m1009() {
        this.f990.m1214();
        if (this.f1002 != null) {
            this.f970.m1498(androidx.lifecycle.AbstractC0360.EnumC0361.ON_PAUSE);
        }
        this.f1008.m1585(androidx.lifecycle.AbstractC0360.EnumC0361.ON_PAUSE);
        this.f985 = 6;
        this.f1000 = false;
        m1026();
        if (this.f1000) {
            return;
        }
        throw new androidx.fragment.app.C0326("Fragment " + this + " did not call through to super.onPause()");
    }

    /* JADX INFO: renamed from: ᬉ, reason: contains not printable characters */
    public void m1010() {
        java.util.ArrayList<androidx.fragment.app.Fragment.AbstractC0226> arrayList = this.f989;
        int size = arrayList.size();
        int i = 0;
        while (i < size) {
            androidx.fragment.app.Fragment.AbstractC0226 abstractC0226 = arrayList.get(i);
            i++;
            abstractC0226.m1091();
        }
        this.f989.clear();
        this.f990.m1290(this.f1004, mo1086(), this);
        this.f985 = 0;
        this.f1000 = false;
        mo992(this.f1004.m1447());
        if (this.f1000) {
            this.f1001.m1218(this);
            this.f990.m1193();
        } else {
            throw new androidx.fragment.app.C0326("Fragment " + this + " did not call through to super.onAttach()");
        }
    }

    /* JADX INFO: renamed from: ᮋ, reason: contains not printable characters */
    public void m1011(boolean z) {
        m991(z);
        this.f990.m1261(z);
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public final android.content.res.Resources m1012() {
        return m1044().getResources();
    }

    /* JADX INFO: renamed from: ᱼ, reason: contains not printable characters */
    public android.view.animation.Animation m1013(int i, boolean z, int i2) {
        return null;
    }

    /* JADX INFO: renamed from: ᱽ, reason: contains not printable characters */
    public void m1014() {
        this.f990.m1254();
        this.f990.m1216(true);
        this.f985 = 5;
        this.f1000 = false;
        mo1069();
        if (!this.f1000) {
            throw new androidx.fragment.app.C0326("Fragment " + this + " did not call through to super.onStart()");
        }
        androidx.lifecycle.C0375 c0375 = this.f1008;
        androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361 = androidx.lifecycle.AbstractC0360.EnumC0361.ON_START;
        c0375.m1585(enumC0361);
        if (this.f1002 != null) {
            this.f970.m1498(enumC0361);
        }
        this.f990.m1198();
    }

    /* JADX INFO: renamed from: Ჯ, reason: contains not printable characters */
    public void mo1015() {
        this.f1000 = true;
    }

    /* JADX INFO: renamed from: ᶳ, reason: contains not printable characters */
    public void m1016(boolean z) {
    }

    /* JADX INFO: renamed from: Ḙ, reason: contains not printable characters */
    public final boolean m1017() {
        return this.f984;
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public java.lang.Object m1018() {
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        if (c0228 == null) {
            return null;
        }
        return c0228.f1046;
    }

    /* JADX INFO: renamed from: Ổ, reason: contains not printable characters */
    public void m1019() {
        this.f990.m1254();
        this.f990.m1216(true);
        this.f985 = 7;
        this.f1000 = false;
        m1088();
        if (!this.f1000) {
            throw new androidx.fragment.app.C0326("Fragment " + this + " did not call through to super.onResume()");
        }
        androidx.lifecycle.C0375 c0375 = this.f1008;
        androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361 = androidx.lifecycle.AbstractC0360.EnumC0361.ON_RESUME;
        c0375.m1585(enumC0361);
        if (this.f1002 != null) {
            this.f970.m1498(enumC0361);
        }
        this.f990.m1293();
    }

    /* JADX INFO: renamed from: ỽ, reason: contains not printable characters */
    public void mo1020() {
        this.f1000 = true;
    }

    /* JADX INFO: renamed from: ἷ, reason: contains not printable characters */
    public void m1021() {
        this.f990.m1256();
        this.f1008.m1585(androidx.lifecycle.AbstractC0360.EnumC0361.ON_DESTROY);
        this.f985 = 0;
        this.f1000 = false;
        this.f1012 = false;
        m1035();
        if (this.f1000) {
            return;
        }
        throw new androidx.fragment.app.C0326("Fragment " + this + " did not call through to super.onDestroy()");
    }

    /* JADX INFO: renamed from: Ὗ, reason: contains not printable characters */
    public final boolean m1022() {
        return this.f996 > 0;
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public java.util.ArrayList<java.lang.String> m1023() {
        java.util.ArrayList<java.lang.String> arrayList;
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        return (c0228 == null || (arrayList = c0228.f1029) == null) ? new java.util.ArrayList<>() : arrayList;
    }

    /* JADX INFO: renamed from: ℏ, reason: contains not printable characters */
    public void m1024(android.view.Menu menu) {
        if (this.f1017) {
            return;
        }
        if (this.f1011 && this.f1006) {
            m972(menu);
        }
        this.f990.m1230(menu);
    }

    /* JADX INFO: renamed from: ℬ, reason: contains not printable characters */
    public void m1025(android.content.res.Configuration configuration) {
        onConfigurationChanged(configuration);
        this.f990.m1191(configuration);
    }

    /* JADX INFO: renamed from: ℭ, reason: contains not printable characters */
    public void m1026() {
        this.f1000 = true;
    }

    /* JADX INFO: renamed from: ⰱ, reason: contains not printable characters */
    public boolean m1027(android.view.MenuItem menuItem) {
        if (this.f1017) {
            return false;
        }
        if (this.f1011 && this.f1006 && m1005(menuItem)) {
            return true;
        }
        return this.f990.m1268(menuItem);
    }

    /* JADX INFO: renamed from: ⰿ, reason: contains not printable characters */
    public final android.view.View m1028() {
        android.view.View viewM1076 = m1076();
        if (viewM1076 != null) {
            return viewM1076;
        }
        throw new java.lang.IllegalStateException("Fragment " + this + " did not return a View from onCreateView() or this was called before onCreateView().");
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m1029(java.lang.String str, java.io.FileDescriptor fileDescriptor, java.io.PrintWriter printWriter, java.lang.String[] strArr) {
        printWriter.print(str);
        printWriter.print("mFragmentId=#");
        printWriter.print(java.lang.Integer.toHexString(this.f977));
        printWriter.print(" mContainerId=#");
        printWriter.print(java.lang.Integer.toHexString(this.f969));
        printWriter.print(" mTag=");
        printWriter.println(this.f967);
        printWriter.print(str);
        printWriter.print("mState=");
        printWriter.print(this.f985);
        printWriter.print(" mWho=");
        printWriter.print(this.f1003);
        printWriter.print(" mBackStackNesting=");
        printWriter.println(this.f996);
        printWriter.print(str);
        printWriter.print("mAdded=");
        printWriter.print(this.f1015);
        printWriter.print(" mRemoving=");
        printWriter.print(this.f984);
        printWriter.print(" mFromLayout=");
        printWriter.print(this.f980);
        printWriter.print(" mInLayout=");
        printWriter.println(this.f971);
        printWriter.print(str);
        printWriter.print("mHidden=");
        printWriter.print(this.f1017);
        printWriter.print(" mDetached=");
        printWriter.print(this.f1009);
        printWriter.print(" mMenuVisible=");
        printWriter.print(this.f1006);
        printWriter.print(" mHasMenu=");
        printWriter.println(this.f1011);
        printWriter.print(str);
        printWriter.print("mRetainInstance=");
        printWriter.print(this.f975);
        printWriter.print(" mUserVisibleHint=");
        printWriter.println(this.f976);
        if (this.f1001 != null) {
            printWriter.print(str);
            printWriter.print("mFragmentManager=");
            printWriter.println(this.f1001);
        }
        if (this.f1004 != null) {
            printWriter.print(str);
            printWriter.print("mHost=");
            printWriter.println(this.f1004);
        }
        if (this.f995 != null) {
            printWriter.print(str);
            printWriter.print("mParentFragment=");
            printWriter.println(this.f995);
        }
        if (this.f968 != null) {
            printWriter.print(str);
            printWriter.print("mArguments=");
            printWriter.println(this.f968);
        }
        if (this.f993 != null) {
            printWriter.print(str);
            printWriter.print("mSavedFragmentState=");
            printWriter.println(this.f993);
        }
        if (this.f1007 != null) {
            printWriter.print(str);
            printWriter.print("mSavedViewState=");
            printWriter.println(this.f1007);
        }
        if (this.f1018 != null) {
            printWriter.print(str);
            printWriter.print("mSavedViewRegistryState=");
            printWriter.println(this.f1018);
        }
        androidx.fragment.app.Fragment fragmentM971 = m971();
        if (fragmentM971 != null) {
            printWriter.print(str);
            printWriter.print("mTarget=");
            printWriter.print(fragmentM971);
            printWriter.print(" mTargetRequestCode=");
            printWriter.println(this.f1005);
        }
        printWriter.print(str);
        printWriter.print("mPopDirection=");
        printWriter.println(m1075());
        if (m981() != 0) {
            printWriter.print(str);
            printWriter.print("getEnterAnim=");
            printWriter.println(m981());
        }
        if (m1060() != 0) {
            printWriter.print(str);
            printWriter.print("getExitAnim=");
            printWriter.println(m1060());
        }
        if (m1063() != 0) {
            printWriter.print(str);
            printWriter.print("getPopEnterAnim=");
            printWriter.println(m1063());
        }
        if (m1047() != 0) {
            printWriter.print(str);
            printWriter.print("getPopExitAnim=");
            printWriter.println(m1047());
        }
        if (this.f981 != null) {
            printWriter.print(str);
            printWriter.print("mContainer=");
            printWriter.println(this.f981);
        }
        if (this.f1002 != null) {
            printWriter.print(str);
            printWriter.print("mView=");
            printWriter.println(this.f1002);
        }
        if (m1082() != null) {
            printWriter.print(str);
            printWriter.print("mAnimatingAway=");
            printWriter.println(m1082());
        }
        if (m1079() != null) {
            p055.AbstractC1332.m6132(this).mo6125(str, fileDescriptor, printWriter, strArr);
        }
        printWriter.print(str);
        printWriter.println("Child " + this.f990 + ":");
        this.f990.m1223(str + "  ", fileDescriptor, printWriter, strArr);
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public p113.AbstractC2327 m1030() {
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        if (c0228 == null) {
            return null;
        }
        c0228.getClass();
        return null;
    }

    @Override // androidx.lifecycle.InterfaceC0380
    /* JADX INFO: renamed from: Ⲩ */
    public androidx.lifecycle.AbstractC0360 mo120() {
        return this.f1008;
    }

    /* JADX INFO: renamed from: Ⲵ, reason: contains not printable characters */
    public android.view.View mo1031(android.view.LayoutInflater layoutInflater, android.view.ViewGroup viewGroup, android.os.Bundle bundle) {
        int i = this.f983;
        if (i != 0) {
            return layoutInflater.inflate(i, viewGroup, false);
        }
        return null;
    }

    /* JADX INFO: renamed from: ⲻ, reason: contains not printable characters */
    public final boolean m1032() {
        androidx.fragment.app.AbstractC0254 abstractC0254 = this.f1001;
        if (abstractC0254 == null) {
            return false;
        }
        return abstractC0254.m1233();
    }

    /* JADX INFO: renamed from: Ⳣ, reason: contains not printable characters */
    public boolean m1033(android.view.Menu menu) {
        boolean z = false;
        if (this.f1017) {
            return false;
        }
        if (this.f1011 && this.f1006) {
            m994(menu);
            z = true;
        }
        return this.f990.m1241(menu) | z;
    }

    /* JADX INFO: renamed from: ⵚ, reason: contains not printable characters */
    public void m1034() {
        if (this.f978 == null || !m1059().f1040) {
            return;
        }
        if (this.f1004 == null) {
            m1059().f1040 = false;
        } else if (android.os.Looper.myLooper() != this.f1004.m1448().getLooper()) {
            this.f1004.m1448().postAtFrontOfQueue(new androidx.fragment.app.Fragment.RunnableC0222());
        } else {
            m1004(true);
        }
    }

    /* JADX INFO: renamed from: ⷞ, reason: contains not printable characters */
    public void m1035() {
        this.f1000 = true;
    }

    /* JADX INFO: renamed from: 〡, reason: contains not printable characters */
    public void m1036() {
        m1050(this.f1002, this.f993);
        this.f990.m1279();
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public java.lang.Object m1037() {
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        if (c0228 == null) {
            return null;
        }
        return c0228.f1041;
    }

    /* JADX INFO: renamed from: レ, reason: contains not printable characters */
    public boolean m1038(android.view.MenuItem menuItem) {
        if (this.f1017) {
            return false;
        }
        if (m969(menuItem)) {
            return true;
        }
        return this.f990.m1294(menuItem);
    }

    /* JADX INFO: renamed from: ㄪ, reason: contains not printable characters */
    public final androidx.fragment.app.ActivityC0333 m1039() {
        androidx.fragment.app.ActivityC0333 activityC0333M1000 = m1000();
        if (activityC0333M1000 != null) {
            return activityC0333M1000;
        }
        throw new java.lang.IllegalStateException("Fragment " + this + " not attached to an activity.");
    }

    /* JADX INFO: renamed from: 㒌, reason: contains not printable characters */
    public void m1040(int i, int i2, int i3, int i4) {
        if (this.f978 == null && i == 0 && i2 == 0 && i3 == 0 && i4 == 0) {
            return;
        }
        m1059().f1042 = i;
        m1059().f1047 = i2;
        m1059().f1034 = i3;
        m1059().f1039 = i4;
    }

    /* JADX INFO: renamed from: 㓁, reason: contains not printable characters */
    public void m1041(android.view.View view) {
        m1059().f1038 = view;
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public final androidx.fragment.app.AbstractC0254 m1042() {
        androidx.fragment.app.AbstractC0254 abstractC0254 = this.f1001;
        if (abstractC0254 != null) {
            return abstractC0254;
        }
        throw new java.lang.IllegalStateException("Fragment " + this + " not associated with a fragment manager.");
    }

    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public boolean m1043() {
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        if (c0228 == null) {
            return false;
        }
        return c0228.f1035;
    }

    /* JADX INFO: renamed from: 㗇, reason: contains not printable characters */
    public final android.content.Context m1044() {
        android.content.Context contextM1079 = m1079();
        if (contextM1079 != null) {
            return contextM1079;
        }
        throw new java.lang.IllegalStateException("Fragment " + this + " not attached to a context.");
    }

    /* JADX INFO: renamed from: 㗪, reason: contains not printable characters */
    public void m1045(android.content.Context context, android.util.AttributeSet attributeSet, android.os.Bundle bundle) {
        this.f1000 = true;
        androidx.fragment.app.AbstractC0316<?> abstractC0316 = this.f1004;
        android.app.Activity activityM1445 = abstractC0316 == null ? null : abstractC0316.m1445();
        if (activityM1445 != null) {
            this.f1000 = false;
            m1008(activityM1445, attributeSet, bundle);
        }
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public java.lang.Object m1046() {
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        if (c0228 == null) {
            return null;
        }
        java.lang.Object obj = c0228.f1026;
        return obj == f966 ? m993() : obj;
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public int m1047() {
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        if (c0228 == null) {
            return 0;
        }
        return c0228.f1039;
    }

    /* JADX INFO: renamed from: 㚠, reason: contains not printable characters */
    public void m1048(android.os.Bundle bundle) {
        if (this.f1001 != null && m1032()) {
            throw new java.lang.IllegalStateException("Fragment already added and state has been saved");
        }
        this.f968 = bundle;
    }

    /* JADX INFO: renamed from: 㚽, reason: contains not printable characters */
    public void m1049(boolean z) {
    }

    /* JADX INFO: renamed from: 㛩, reason: contains not printable characters */
    public void m1050(android.view.View view, android.os.Bundle bundle) {
    }

    /* JADX INFO: renamed from: 㜿, reason: contains not printable characters */
    public final boolean m1051() {
        androidx.fragment.app.Fragment fragmentM983 = m983();
        if (fragmentM983 != null) {
            return fragmentM983.m1017() || fragmentM983.m1051();
        }
        return false;
    }

    /* JADX INFO: renamed from: 㝨, reason: contains not printable characters */
    public void m1052(float f) {
        m1059().f1037 = f;
    }

    /* JADX INFO: renamed from: 㝬, reason: contains not printable characters */
    public void m1053() {
    }

    /* JADX INFO: renamed from: 㠇, reason: contains not printable characters */
    public android.view.LayoutInflater m1054(android.os.Bundle bundle) {
        android.view.LayoutInflater layoutInflaterMo974 = mo974(bundle);
        this.f972 = layoutInflaterMo974;
        return layoutInflaterMo974;
    }

    /* JADX INFO: renamed from: 㠽, reason: contains not printable characters */
    public void m1055() {
        onLowMemory();
        this.f990.m1273();
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: 㡅, reason: contains not printable characters */
    public void m1056(androidx.fragment.app.Fragment fragment) {
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public p113.AbstractC2327 m1057() {
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        if (c0228 == null) {
            return null;
        }
        c0228.getClass();
        return null;
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public java.lang.Object m1058() {
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        if (c0228 == null) {
            return null;
        }
        java.lang.Object obj = c0228.f1030;
        return obj == f966 ? m1018() : obj;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final androidx.fragment.app.Fragment.C0228 m1059() {
        if (this.f978 == null) {
            this.f978 = new androidx.fragment.app.Fragment.C0228();
        }
        return this.f978;
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public int m1060() {
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        if (c0228 == null) {
            return 0;
        }
        return c0228.f1047;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public boolean m1061() {
        java.lang.Boolean bool;
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        if (c0228 == null || (bool = c0228.f1027) == null) {
            return true;
        }
        return bool.booleanValue();
    }

    /* JADX INFO: renamed from: 㱚, reason: contains not printable characters */
    public void mo1062(android.view.LayoutInflater layoutInflater, android.view.ViewGroup viewGroup, android.os.Bundle bundle) {
        this.f990.m1254();
        this.f974 = true;
        this.f970 = new androidx.fragment.app.C0332(this, mo125());
        android.view.View viewMo1031 = mo1031(layoutInflater, viewGroup, bundle);
        this.f1002 = viewMo1031;
        if (viewMo1031 == null) {
            if (this.f970.m1499()) {
                throw new java.lang.IllegalStateException("Called getViewLifecycleOwner() but onCreateView() returned null");
            }
            this.f970 = null;
        } else {
            this.f970.m1501();
            androidx.lifecycle.C0342.m1530(this.f1002, this.f970);
            androidx.lifecycle.C0382.m1605(this.f1002, this.f970);
            androidx.savedstate.C0513.m2481(this.f1002, this.f970);
            this.f986.mo1514(this.f970);
        }
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public int m1063() {
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        if (c0228 == null) {
            return 0;
        }
        return c0228.f1034;
    }

    /* JADX INFO: renamed from: 㳿, reason: contains not printable characters */
    public void mo1064(android.os.Bundle bundle) {
        this.f1000 = true;
    }

    /* JADX INFO: renamed from: 㴟, reason: contains not printable characters */
    public void m1065() {
        this.f990.m1286();
        if (this.f1002 != null && this.f970.mo120().mo1552().m1558(androidx.lifecycle.AbstractC0360.EnumC0362.CREATED)) {
            this.f970.m1498(androidx.lifecycle.AbstractC0360.EnumC0361.ON_DESTROY);
        }
        this.f985 = 1;
        this.f1000 = false;
        mo966();
        if (this.f1000) {
            p055.AbstractC1332.m6132(this).mo6124();
            this.f974 = false;
        } else {
            throw new androidx.fragment.app.C0326("Fragment " + this + " did not call through to super.onDestroyView()");
        }
    }

    /* JADX INFO: renamed from: 㵑, reason: contains not printable characters */
    public void mo1066(android.os.Bundle bundle) {
        this.f1000 = true;
        m977(bundle);
        if (this.f990.m1280(1)) {
            return;
        }
        this.f990.m1283();
    }

    @Override // androidx.savedstate.InterfaceC0511
    /* JADX INFO: renamed from: 㷘 */
    public final androidx.savedstate.SavedStateRegistry mo123() {
        return this.f991.m2478();
    }

    /* JADX INFO: renamed from: 㺹, reason: contains not printable characters */
    public void m1067(android.os.Bundle bundle) {
        this.f990.m1254();
        this.f985 = 1;
        this.f1000 = false;
        this.f1008.mo1554(new androidx.lifecycle.InterfaceC0343() { // from class: androidx.fragment.app.Fragment.5
            @Override // androidx.lifecycle.InterfaceC0343
            /* JADX INFO: renamed from: 㫗 */
            public void mo126(androidx.lifecycle.InterfaceC0380 interfaceC0380, androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361) {
                android.view.View view;
                if (enumC0361 != androidx.lifecycle.AbstractC0360.EnumC0361.ON_STOP || (view = androidx.fragment.app.Fragment.this.f1002) == null) {
                    return;
                }
                view.cancelPendingInputEvents();
            }
        });
        this.f991.m2479(bundle);
        mo1066(bundle);
        this.f1012 = true;
        if (this.f1000) {
            this.f1008.m1585(androidx.lifecycle.AbstractC0360.EnumC0361.ON_CREATE);
            return;
        }
        throw new androidx.fragment.app.C0326("Fragment " + this + " did not call through to super.onCreate()");
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public final void m1068() {
        this.f1008 = new androidx.lifecycle.C0375(this);
        this.f991 = androidx.savedstate.C0510.m2477(this);
        this.f998 = null;
    }

    /* JADX INFO: renamed from: 㽙, reason: contains not printable characters */
    public void mo1069() {
        this.f1000 = true;
    }

    /* JADX INFO: renamed from: 㾙, reason: contains not printable characters */
    public void mo1070(android.os.Bundle bundle) {
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: 㾪, reason: contains not printable characters */
    public void m1071(int i, int i2, android.content.Intent intent) {
        if (androidx.fragment.app.AbstractC0254.m1189(2)) {
            toString();
            java.util.Objects.toString(intent);
        }
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public int m1072() {
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        if (c0228 == null) {
            return 0;
        }
        return c0228.f1025;
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: 㿆, reason: contains not printable characters */
    public void m1073(int i, java.lang.String[] strArr, int[] iArr) {
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean m1074() {
        java.lang.Boolean bool;
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        if (c0228 == null || (bool = c0228.f1044) == null) {
            return true;
        }
        return bool.booleanValue();
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public boolean m1075() {
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        if (c0228 == null) {
            return false;
        }
        return c0228.f1033;
    }

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public android.view.View m1076() {
        return this.f1002;
    }

    /* JADX INFO: renamed from: 䄏, reason: contains not printable characters */
    public void m1077(boolean z) {
        if (this.f978 == null) {
            return;
        }
        m1059().f1033 = z;
    }

    /* JADX INFO: renamed from: 䄒, reason: contains not printable characters */
    public void m1078(android.view.Menu menu, android.view.MenuInflater menuInflater) {
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public android.content.Context m1079() {
        androidx.fragment.app.AbstractC0316<?> abstractC0316 = this.f1004;
        if (abstractC0316 == null) {
            return null;
        }
        return abstractC0316.m1447();
    }

    /* JADX INFO: renamed from: 䅪, reason: contains not printable characters */
    public void m1080(android.animation.Animator animator) {
        m1059().f1031 = animator;
    }

    @Override // androidx.lifecycle.InterfaceC0350
    /* JADX INFO: renamed from: 䅮 */
    public androidx.lifecycle.C0364 mo125() {
        if (this.f1001 == null) {
            throw new java.lang.IllegalStateException("Can't access ViewModels from detached fragment");
        }
        if (m1084() != androidx.lifecycle.AbstractC0360.EnumC0362.INITIALIZED.ordinal()) {
            return this.f1001.m1222(this);
        }
        throw new java.lang.IllegalStateException("Calling getViewModelStore() before a Fragment reaches onCreate() when using setMaxLifecycle(INITIALIZED) is not supported");
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: 䆚, reason: contains not printable characters */
    public void m1081(android.app.Activity activity) {
        this.f1000 = true;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public android.view.View m1082() {
        androidx.fragment.app.Fragment.C0228 c0228 = this.f978;
        if (c0228 == null) {
            return null;
        }
        return c0228.f1036;
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public final java.lang.String m1083(int i) {
        return m1012().getString(i);
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public final int m1084() {
        androidx.lifecycle.AbstractC0360.EnumC0362 enumC0362 = this.f987;
        return (enumC0362 == androidx.lifecycle.AbstractC0360.EnumC0362.INITIALIZED || this.f995 == null) ? enumC0362.ordinal() : java.lang.Math.min(enumC0362.ordinal(), this.f995.m1084());
    }

    /* JADX INFO: renamed from: 䈻, reason: contains not printable characters */
    public android.animation.Animator m1085(int i, boolean z, int i2) {
        return null;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public androidx.fragment.app.AbstractC0314 mo1086() {
        return new androidx.fragment.app.Fragment.C0227();
    }

    /* JADX INFO: renamed from: 䊮, reason: contains not printable characters */
    public void m1087(android.os.Bundle bundle) {
        this.f990.m1254();
        this.f985 = 3;
        this.f1000 = false;
        m975(bundle);
        if (this.f1000) {
            m1001();
            this.f990.m1212();
        } else {
            throw new androidx.fragment.app.C0326("Fragment " + this + " did not call through to super.onActivityCreated()");
        }
    }

    /* JADX INFO: renamed from: 䌁, reason: contains not printable characters */
    public void m1088() {
        this.f1000 = true;
    }
}
