package androidx.lifecycle;

/* JADX INFO: loaded from: classes.dex */
class FullLifecycleObserverAdapter implements androidx.lifecycle.InterfaceC0343 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final androidx.lifecycle.InterfaceC0343 f1414;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final androidx.lifecycle.InterfaceC0377 f1415;

    /* JADX INFO: renamed from: androidx.lifecycle.FullLifecycleObserverAdapter$Ⲩ, reason: contains not printable characters */
    public static /* synthetic */ class C0337 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static final /* synthetic */ int[] f1416;

        static {
            int[] iArr = new int[androidx.lifecycle.AbstractC0360.EnumC0361.values().length];
            f1416 = iArr;
            try {
                iArr[androidx.lifecycle.AbstractC0360.EnumC0361.ON_CREATE.ordinal()] = 1;
            } catch (java.lang.NoSuchFieldError unused) {
            }
            try {
                f1416[androidx.lifecycle.AbstractC0360.EnumC0361.ON_START.ordinal()] = 2;
            } catch (java.lang.NoSuchFieldError unused2) {
            }
            try {
                f1416[androidx.lifecycle.AbstractC0360.EnumC0361.ON_RESUME.ordinal()] = 3;
            } catch (java.lang.NoSuchFieldError unused3) {
            }
            try {
                f1416[androidx.lifecycle.AbstractC0360.EnumC0361.ON_PAUSE.ordinal()] = 4;
            } catch (java.lang.NoSuchFieldError unused4) {
            }
            try {
                f1416[androidx.lifecycle.AbstractC0360.EnumC0361.ON_STOP.ordinal()] = 5;
            } catch (java.lang.NoSuchFieldError unused5) {
            }
            try {
                f1416[androidx.lifecycle.AbstractC0360.EnumC0361.ON_DESTROY.ordinal()] = 6;
            } catch (java.lang.NoSuchFieldError unused6) {
            }
            try {
                f1416[androidx.lifecycle.AbstractC0360.EnumC0361.ON_ANY.ordinal()] = 7;
            } catch (java.lang.NoSuchFieldError unused7) {
            }
        }
    }

    public FullLifecycleObserverAdapter(androidx.lifecycle.InterfaceC0377 interfaceC0377, androidx.lifecycle.InterfaceC0343 interfaceC0343) {
        this.f1415 = interfaceC0377;
        this.f1414 = interfaceC0343;
    }

    @Override // androidx.lifecycle.InterfaceC0343
    /* JADX INFO: renamed from: 㫗 */
    public void mo126(androidx.lifecycle.InterfaceC0380 interfaceC0380, androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361) {
        switch (androidx.lifecycle.FullLifecycleObserverAdapter.C0337.f1416[enumC0361.ordinal()]) {
            case 1:
                this.f1415.mo1543(interfaceC0380);
                break;
            case 2:
                this.f1415.mo1546(interfaceC0380);
                break;
            case 3:
                this.f1415.mo836(interfaceC0380);
                break;
            case 4:
                this.f1415.mo1544(interfaceC0380);
                break;
            case 5:
                this.f1415.mo1547(interfaceC0380);
                break;
            case 6:
                this.f1415.mo1545(interfaceC0380);
                break;
            case 7:
                throw new java.lang.IllegalArgumentException("ON_ANY must not been send by anybody");
        }
        androidx.lifecycle.InterfaceC0343 interfaceC0343 = this.f1414;
        if (interfaceC0343 != null) {
            interfaceC0343.mo126(interfaceC0380, enumC0361);
        }
    }
}
