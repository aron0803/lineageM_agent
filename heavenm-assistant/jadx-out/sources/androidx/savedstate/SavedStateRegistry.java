package androidx.savedstate;

/* JADX INFO: loaded from: classes.dex */
@android.annotation.SuppressLint({"RestrictedApi"})
public final class SavedStateRegistry {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.os.Bundle f2039;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean f2040;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public androidx.savedstate.Recreator.C0507 f2042;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p041.C1202<java.lang.String, androidx.savedstate.SavedStateRegistry.InterfaceC0508> f2041 = new p041.C1202<>();

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean f2043 = true;

    /* JADX INFO: renamed from: androidx.savedstate.SavedStateRegistry$ᡋ, reason: contains not printable characters */
    public interface InterfaceC0508 {
        /* JADX INFO: renamed from: Ⲩ */
        android.os.Bundle mo127();
    }

    /* JADX INFO: renamed from: androidx.savedstate.SavedStateRegistry$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC0509 {
        /* JADX INFO: renamed from: Ⲩ */
        void mo1529(androidx.savedstate.InterfaceC0511 interfaceC0511);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m2472(androidx.lifecycle.AbstractC0360 abstractC0360, android.os.Bundle bundle) {
        if (this.f2040) {
            throw new java.lang.IllegalStateException("SavedStateRegistry was already restored.");
        }
        if (bundle != null) {
            this.f2039 = bundle.getBundle("androidx.lifecycle.BundlableSavedStateRegistry.key");
        }
        abstractC0360.mo1554(new androidx.lifecycle.InterfaceC0343() { // from class: androidx.savedstate.SavedStateRegistry.1
            @Override // androidx.lifecycle.InterfaceC0343
            /* JADX INFO: renamed from: 㫗 */
            public void mo126(androidx.lifecycle.InterfaceC0380 interfaceC0380, androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361) {
                if (enumC0361 == androidx.lifecycle.AbstractC0360.EnumC0361.ON_START) {
                    androidx.savedstate.SavedStateRegistry.this.f2043 = true;
                } else if (enumC0361 == androidx.lifecycle.AbstractC0360.EnumC0361.ON_STOP) {
                    androidx.savedstate.SavedStateRegistry.this.f2043 = false;
                }
            }
        });
        this.f2040 = true;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m2473(android.os.Bundle bundle) {
        android.os.Bundle bundle2 = new android.os.Bundle();
        android.os.Bundle bundle3 = this.f2039;
        if (bundle3 != null) {
            bundle2.putAll(bundle3);
        }
        p041.C1202<java.lang.String, androidx.savedstate.SavedStateRegistry.InterfaceC0508>.C1207 c1207M5709 = this.f2041.m5709();
        while (c1207M5709.hasNext()) {
            java.util.Map.Entry next = c1207M5709.next();
            bundle2.putBundle((java.lang.String) next.getKey(), ((androidx.savedstate.SavedStateRegistry.InterfaceC0508) next.getValue()).mo127());
        }
        bundle.putBundle("androidx.lifecycle.BundlableSavedStateRegistry.key", bundle2);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.os.Bundle m2474(java.lang.String str) {
        if (!this.f2040) {
            throw new java.lang.IllegalStateException("You can consumeRestoredStateForKey only after super.onCreate of corresponding component");
        }
        android.os.Bundle bundle = this.f2039;
        if (bundle == null) {
            return null;
        }
        android.os.Bundle bundle2 = bundle.getBundle(str);
        this.f2039.remove(str);
        if (this.f2039.isEmpty()) {
            this.f2039 = null;
        }
        return bundle2;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m2475(java.lang.String str, androidx.savedstate.SavedStateRegistry.InterfaceC0508 interfaceC0508) {
        if (this.f2041.mo5710(str, interfaceC0508) != null) {
            throw new java.lang.IllegalArgumentException("SavedStateProvider with the given key is already registered");
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m2476(java.lang.Class<? extends androidx.savedstate.SavedStateRegistry.InterfaceC0509> cls) {
        if (!this.f2043) {
            throw new java.lang.IllegalStateException("Can not perform this action after onSaveInstanceState");
        }
        if (this.f2042 == null) {
            this.f2042 = new androidx.savedstate.Recreator.C0507(this);
        }
        try {
            cls.getDeclaredConstructor(null);
            this.f2042.m2471(cls.getName());
        } catch (java.lang.NoSuchMethodException e) {
            throw new java.lang.IllegalArgumentException("Class" + cls.getSimpleName() + " must have default constructor in order to be automatically recreated", e);
        }
    }
}
