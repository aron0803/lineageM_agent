package androidx.activity;

/* JADX INFO: loaded from: classes.dex */
final class ImmLeaksCleaner implements androidx.lifecycle.InterfaceC0343 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static int f89;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.lang.reflect.Field f90;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.lang.reflect.Field f91;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static java.lang.reflect.Field f92;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.app.Activity f93;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static void m129() {
        try {
            f89 = 2;
            java.lang.reflect.Field declaredField = android.view.inputmethod.InputMethodManager.class.getDeclaredField("mServedView");
            f91 = declaredField;
            declaredField.setAccessible(true);
            java.lang.reflect.Field declaredField2 = android.view.inputmethod.InputMethodManager.class.getDeclaredField("mNextServedView");
            f92 = declaredField2;
            declaredField2.setAccessible(true);
            java.lang.reflect.Field declaredField3 = android.view.inputmethod.InputMethodManager.class.getDeclaredField("mH");
            f90 = declaredField3;
            declaredField3.setAccessible(true);
            f89 = 1;
        } catch (java.lang.NoSuchFieldException unused) {
        }
    }

    @Override // androidx.lifecycle.InterfaceC0343
    /* JADX INFO: renamed from: 㫗 */
    public void mo126(androidx.lifecycle.InterfaceC0380 interfaceC0380, androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361) {
        if (enumC0361 != androidx.lifecycle.AbstractC0360.EnumC0361.ON_DESTROY) {
            return;
        }
        if (f89 == 0) {
            m129();
        }
        if (f89 == 1) {
            android.view.inputmethod.InputMethodManager inputMethodManager = (android.view.inputmethod.InputMethodManager) this.f93.getSystemService("input_method");
            try {
                java.lang.Object obj = f90.get(inputMethodManager);
                if (obj == null) {
                    return;
                }
                synchronized (obj) {
                    try {
                        try {
                            try {
                                android.view.View view = (android.view.View) f91.get(inputMethodManager);
                                if (view == null) {
                                    return;
                                }
                                if (view.isAttachedToWindow()) {
                                    return;
                                }
                                try {
                                    f92.set(inputMethodManager, null);
                                    inputMethodManager.isActive();
                                } catch (java.lang.IllegalAccessException unused) {
                                }
                            } catch (java.lang.ClassCastException unused2) {
                            }
                        } catch (java.lang.IllegalAccessException unused3) {
                        }
                    } catch (java.lang.Throwable th) {
                        throw th;
                    }
                }
            } catch (java.lang.IllegalAccessException unused4) {
            }
        }
    }
}
