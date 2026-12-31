package androidx.lifecycle;

/* JADX INFO: loaded from: classes.dex */
final class SavedStateHandleController implements androidx.lifecycle.InterfaceC0343 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public boolean f1439;

    /* JADX INFO: renamed from: androidx.lifecycle.SavedStateHandleController$Ⲩ, reason: contains not printable characters */
    public static final class C0341 implements androidx.savedstate.SavedStateRegistry.InterfaceC0509 {
        @Override // androidx.savedstate.SavedStateRegistry.InterfaceC0509
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo1529(androidx.savedstate.InterfaceC0511 interfaceC0511) {
            if (!(interfaceC0511 instanceof androidx.lifecycle.InterfaceC0350)) {
                throw new java.lang.IllegalStateException("Internal error: OnRecreation should be registered only on componentsthat implement ViewModelStoreOwner");
            }
            androidx.lifecycle.C0364 c0364Mo125 = ((androidx.lifecycle.InterfaceC0350) interfaceC0511).mo125();
            androidx.savedstate.SavedStateRegistry savedStateRegistryMo123 = interfaceC0511.mo123();
            java.util.Iterator<java.lang.String> it = c0364Mo125.m1560().iterator();
            while (it.hasNext()) {
                androidx.lifecycle.SavedStateHandleController.m1525(c0364Mo125.m1559(it.next()), savedStateRegistryMo123, interfaceC0511.mo120());
            }
            if (c0364Mo125.m1560().isEmpty()) {
                return;
            }
            savedStateRegistryMo123.m2476(androidx.lifecycle.SavedStateHandleController.C0341.class);
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static void m1525(androidx.lifecycle.AbstractC0374 abstractC0374, androidx.savedstate.SavedStateRegistry savedStateRegistry, androidx.lifecycle.AbstractC0360 abstractC0360) {
        androidx.lifecycle.SavedStateHandleController savedStateHandleController = (androidx.lifecycle.SavedStateHandleController) abstractC0374.m1582("androidx.lifecycle.savedstate.vm.tag");
        if (savedStateHandleController == null || savedStateHandleController.m1528()) {
            return;
        }
        savedStateHandleController.m1527(savedStateRegistry, abstractC0360);
        m1526(savedStateRegistry, abstractC0360);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static void m1526(final androidx.savedstate.SavedStateRegistry savedStateRegistry, final androidx.lifecycle.AbstractC0360 abstractC0360) {
        androidx.lifecycle.AbstractC0360.EnumC0362 enumC0362Mo1552 = abstractC0360.mo1552();
        if (enumC0362Mo1552 == androidx.lifecycle.AbstractC0360.EnumC0362.INITIALIZED || enumC0362Mo1552.m1558(androidx.lifecycle.AbstractC0360.EnumC0362.STARTED)) {
            savedStateRegistry.m2476(androidx.lifecycle.SavedStateHandleController.C0341.class);
        } else {
            abstractC0360.mo1554(new androidx.lifecycle.InterfaceC0343() { // from class: androidx.lifecycle.SavedStateHandleController.1
                @Override // androidx.lifecycle.InterfaceC0343
                /* JADX INFO: renamed from: 㫗 */
                public void mo126(androidx.lifecycle.InterfaceC0380 interfaceC0380, androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361) {
                    if (enumC0361 == androidx.lifecycle.AbstractC0360.EnumC0361.ON_START) {
                        abstractC0360.mo1553(this);
                        savedStateRegistry.m2476(androidx.lifecycle.SavedStateHandleController.C0341.class);
                    }
                }
            });
        }
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public void m1527(androidx.savedstate.SavedStateRegistry savedStateRegistry, androidx.lifecycle.AbstractC0360 abstractC0360) {
        if (this.f1439) {
            throw new java.lang.IllegalStateException("Already attached to lifecycleOwner");
        }
        this.f1439 = true;
        abstractC0360.mo1554(this);
        throw null;
    }

    @Override // androidx.lifecycle.InterfaceC0343
    /* JADX INFO: renamed from: 㫗 */
    public void mo126(androidx.lifecycle.InterfaceC0380 interfaceC0380, androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361) {
        if (enumC0361 == androidx.lifecycle.AbstractC0360.EnumC0361.ON_DESTROY) {
            this.f1439 = false;
            interfaceC0380.mo120().mo1553(this);
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean m1528() {
        return this.f1439;
    }
}
