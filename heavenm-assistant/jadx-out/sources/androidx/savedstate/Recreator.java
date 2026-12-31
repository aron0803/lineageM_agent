package androidx.savedstate;

/* JADX INFO: loaded from: classes.dex */
@android.annotation.SuppressLint({"RestrictedApi"})
final class Recreator implements androidx.lifecycle.InterfaceC0343 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final androidx.savedstate.InterfaceC0511 f2037;

    /* JADX INFO: renamed from: androidx.savedstate.Recreator$Ⲩ, reason: contains not printable characters */
    public static final class C0507 implements androidx.savedstate.SavedStateRegistry.InterfaceC0508 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.util.Set<java.lang.String> f2038 = new java.util.HashSet();

        public C0507(androidx.savedstate.SavedStateRegistry savedStateRegistry) {
            savedStateRegistry.m2475("androidx.savedstate.Restarter", this);
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void m2471(java.lang.String str) {
            this.f2038.add(str);
        }

        @Override // androidx.savedstate.SavedStateRegistry.InterfaceC0508
        /* JADX INFO: renamed from: Ⲩ */
        public android.os.Bundle mo127() {
            android.os.Bundle bundle = new android.os.Bundle();
            bundle.putStringArrayList("classes_to_restore", new java.util.ArrayList<>(this.f2038));
            return bundle;
        }
    }

    public Recreator(androidx.savedstate.InterfaceC0511 interfaceC0511) {
        this.f2037 = interfaceC0511;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final void m2470(java.lang.String str) {
        try {
            java.lang.Class<? extends U> clsAsSubclass = java.lang.Class.forName(str, false, androidx.savedstate.Recreator.class.getClassLoader()).asSubclass(androidx.savedstate.SavedStateRegistry.InterfaceC0509.class);
            try {
                java.lang.reflect.Constructor declaredConstructor = clsAsSubclass.getDeclaredConstructor(null);
                declaredConstructor.setAccessible(true);
                try {
                    ((androidx.savedstate.SavedStateRegistry.InterfaceC0509) declaredConstructor.newInstance(null)).mo1529(this.f2037);
                } catch (java.lang.Exception e) {
                    throw new java.lang.RuntimeException("Failed to instantiate " + str, e);
                }
            } catch (java.lang.NoSuchMethodException e2) {
                throw new java.lang.IllegalStateException("Class" + clsAsSubclass.getSimpleName() + " must have default constructor in order to be automatically recreated", e2);
            }
        } catch (java.lang.ClassNotFoundException e3) {
            throw new java.lang.RuntimeException("Class " + str + " wasn't found", e3);
        }
    }

    @Override // androidx.lifecycle.InterfaceC0343
    /* JADX INFO: renamed from: 㫗 */
    public void mo126(androidx.lifecycle.InterfaceC0380 interfaceC0380, androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361) {
        if (enumC0361 != androidx.lifecycle.AbstractC0360.EnumC0361.ON_CREATE) {
            throw new java.lang.AssertionError("Next event must be ON_CREATE");
        }
        interfaceC0380.mo120().mo1553(this);
        android.os.Bundle bundleM2474 = this.f2037.mo123().m2474("androidx.savedstate.Restarter");
        if (bundleM2474 == null) {
            return;
        }
        java.util.ArrayList<java.lang.String> stringArrayList = bundleM2474.getStringArrayList("classes_to_restore");
        if (stringArrayList == null) {
            throw new java.lang.IllegalStateException("Bundle with restored state for the component \"androidx.savedstate.Restarter\" must contain list of strings by the key \"classes_to_restore\"");
        }
        int size = stringArrayList.size();
        int i = 0;
        while (i < size) {
            java.lang.String str = stringArrayList.get(i);
            i++;
            m2470(str);
        }
    }
}
