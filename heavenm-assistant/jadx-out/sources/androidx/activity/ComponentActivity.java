package androidx.activity;

/* JADX INFO: loaded from: classes.dex */
public class ComponentActivity extends p113.ActivityC2365 implements androidx.lifecycle.InterfaceC0380, androidx.lifecycle.InterfaceC0350, androidx.savedstate.InterfaceC0511, androidx.activity.InterfaceC0050, androidx.activity.result.InterfaceC0048 {

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int f73;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public androidx.lifecycle.C0364 f75;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p076.C1680 f77 = new p076.C1680();

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final androidx.lifecycle.C0375 f79 = new androidx.lifecycle.C0375(this);

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final androidx.savedstate.C0510 f74 = androidx.savedstate.C0510.m2477(this);

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final androidx.activity.OnBackPressedDispatcher f72 = new androidx.activity.OnBackPressedDispatcher(new androidx.activity.ComponentActivity.RunnableC0036());

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final java.util.concurrent.atomic.AtomicInteger f78 = new java.util.concurrent.atomic.AtomicInteger();

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final androidx.activity.result.AbstractC0044 f76 = new androidx.activity.ComponentActivity.C0034();

    /* JADX INFO: renamed from: androidx.activity.ComponentActivity$ᡋ, reason: contains not printable characters */
    public class C0034 extends androidx.activity.result.AbstractC0044 {
        public C0034() {
        }
    }

    /* JADX INFO: renamed from: androidx.activity.ComponentActivity$ⰼ, reason: contains not printable characters */
    public class C0035 implements androidx.savedstate.SavedStateRegistry.InterfaceC0508 {
        public C0035() {
        }

        @Override // androidx.savedstate.SavedStateRegistry.InterfaceC0508
        @android.annotation.SuppressLint({"SyntheticAccessor"})
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public android.os.Bundle mo127() {
            android.os.Bundle bundle = new android.os.Bundle();
            androidx.activity.ComponentActivity.this.f76.m144(bundle);
            return bundle;
        }
    }

    /* JADX INFO: renamed from: androidx.activity.ComponentActivity$Ⲩ, reason: contains not printable characters */
    public class RunnableC0036 implements java.lang.Runnable {
        public RunnableC0036() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                androidx.activity.ComponentActivity.super.onBackPressed();
            } catch (java.lang.IllegalStateException e) {
                if (!android.text.TextUtils.equals(e.getMessage(), "Can not perform this action after onSaveInstanceState")) {
                    throw e;
                }
            }
        }
    }

    /* JADX INFO: renamed from: androidx.activity.ComponentActivity$㷘, reason: contains not printable characters */
    public class C0037 implements p076.InterfaceC1679 {
        public C0037() {
        }

        @Override // p076.InterfaceC1679
        @android.annotation.SuppressLint({"SyntheticAccessor"})
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo128(android.content.Context context) {
            android.os.Bundle bundleM2474 = androidx.activity.ComponentActivity.this.mo123().m2474("android:support:activity-result");
            if (bundleM2474 != null) {
                androidx.activity.ComponentActivity.this.f76.m148(bundleM2474);
            }
        }
    }

    /* JADX INFO: renamed from: androidx.activity.ComponentActivity$䊌, reason: contains not printable characters */
    public static final class C0038 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public androidx.lifecycle.C0364 f87;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public java.lang.Object f88;
    }

    public ComponentActivity() {
        if (mo120() == null) {
            throw new java.lang.IllegalStateException("getLifecycle() returned null in ComponentActivity's constructor. Please make sure you are lazily constructing your Lifecycle in the first call to getLifecycle() rather than relying on field initialization.");
        }
        mo120().mo1554(new androidx.lifecycle.InterfaceC0343() { // from class: androidx.activity.ComponentActivity.3
            @Override // androidx.lifecycle.InterfaceC0343
            /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
            public void mo126(androidx.lifecycle.InterfaceC0380 interfaceC0380, androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361) {
                if (enumC0361 == androidx.lifecycle.AbstractC0360.EnumC0361.ON_STOP) {
                    android.view.Window window = androidx.activity.ComponentActivity.this.getWindow();
                    android.view.View viewPeekDecorView = window != null ? window.peekDecorView() : null;
                    if (viewPeekDecorView != null) {
                        viewPeekDecorView.cancelPendingInputEvents();
                    }
                }
            }
        });
        mo120().mo1554(new androidx.lifecycle.InterfaceC0343() { // from class: androidx.activity.ComponentActivity.4
            @Override // androidx.lifecycle.InterfaceC0343
            /* JADX INFO: renamed from: 㫗 */
            public void mo126(androidx.lifecycle.InterfaceC0380 interfaceC0380, androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361) {
                if (enumC0361 == androidx.lifecycle.AbstractC0360.EnumC0361.ON_DESTROY) {
                    androidx.activity.ComponentActivity.this.f77.m6897();
                    if (androidx.activity.ComponentActivity.this.isChangingConfigurations()) {
                        return;
                    }
                    androidx.activity.ComponentActivity.this.mo125().m1561();
                }
            }
        });
        mo120().mo1554(new androidx.lifecycle.InterfaceC0343() { // from class: androidx.activity.ComponentActivity.5
            @Override // androidx.lifecycle.InterfaceC0343
            /* JADX INFO: renamed from: 㫗 */
            public void mo126(androidx.lifecycle.InterfaceC0380 interfaceC0380, androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361) {
                androidx.activity.ComponentActivity.this.m118();
                androidx.activity.ComponentActivity.this.mo120().mo1553(this);
            }
        });
        mo123().m2475("android:support:activity-result", new androidx.activity.ComponentActivity.C0035());
        m124(new androidx.activity.ComponentActivity.C0037());
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    private void m117() {
        androidx.lifecycle.C0342.m1530(getWindow().getDecorView(), this);
        androidx.lifecycle.C0382.m1605(getWindow().getDecorView(), this);
        androidx.savedstate.C0513.m2481(getWindow().getDecorView(), this);
    }

    @Override // android.app.Activity
    public void addContentView(@android.annotation.SuppressLint({"UnknownNullness", "MissingNullability"}) android.view.View view, @android.annotation.SuppressLint({"UnknownNullness", "MissingNullability"}) android.view.ViewGroup.LayoutParams layoutParams) {
        m117();
        super.addContentView(view, layoutParams);
    }

    @Override // android.app.Activity
    @java.lang.Deprecated
    public void onActivityResult(int i, int i2, android.content.Intent intent) {
        if (this.f76.m142(i, i2, intent)) {
            return;
        }
        super.onActivityResult(i, i2, intent);
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        this.f72.m131();
    }

    @Override // p113.ActivityC2365, android.app.Activity
    public void onCreate(android.os.Bundle bundle) {
        this.f74.m2479(bundle);
        this.f77.m6898(this);
        super.onCreate(bundle);
        androidx.lifecycle.FragmentC0369.m1574(this);
        int i = this.f73;
        if (i != 0) {
            setContentView(i);
        }
    }

    @Override // android.app.Activity
    @java.lang.Deprecated
    public void onRequestPermissionsResult(int i, java.lang.String[] strArr, int[] iArr) {
        if (this.f76.m142(i, -1, new android.content.Intent().putExtra("androidx.activity.result.contract.extra.PERMISSIONS", strArr).putExtra("androidx.activity.result.contract.extra.PERMISSION_GRANT_RESULTS", iArr))) {
            return;
        }
        super.onRequestPermissionsResult(i, strArr, iArr);
    }

    @Override // android.app.Activity
    public final java.lang.Object onRetainNonConfigurationInstance() {
        androidx.activity.ComponentActivity.C0038 c0038;
        java.lang.Object objM121 = m121();
        androidx.lifecycle.C0364 c0364 = this.f75;
        if (c0364 == null && (c0038 = (androidx.activity.ComponentActivity.C0038) getLastNonConfigurationInstance()) != null) {
            c0364 = c0038.f87;
        }
        if (c0364 == null && objM121 == null) {
            return null;
        }
        androidx.activity.ComponentActivity.C0038 c0039 = new androidx.activity.ComponentActivity.C0038();
        c0039.f88 = objM121;
        c0039.f87 = c0364;
        return c0039;
    }

    @Override // p113.ActivityC2365, android.app.Activity
    public void onSaveInstanceState(android.os.Bundle bundle) {
        androidx.lifecycle.AbstractC0360 abstractC0360Mo120 = mo120();
        if (abstractC0360Mo120 instanceof androidx.lifecycle.C0375) {
            ((androidx.lifecycle.C0375) abstractC0360Mo120).m1587(androidx.lifecycle.AbstractC0360.EnumC0362.CREATED);
        }
        super.onSaveInstanceState(bundle);
        this.f74.m2480(bundle);
    }

    @Override // android.app.Activity
    public void reportFullyDrawn() {
        try {
            if (p094.C2003.m7238()) {
                p094.C2003.m7237("reportFullyDrawn() for " + getComponentName());
            }
            super.reportFullyDrawn();
        } finally {
            p094.C2003.m7235();
        }
    }

    @Override // android.app.Activity
    public void setContentView(int i) {
        m117();
        super.setContentView(i);
    }

    @Override // android.app.Activity
    @java.lang.Deprecated
    public void startActivityForResult(@android.annotation.SuppressLint({"UnknownNullness"}) android.content.Intent intent, int i) {
        super.startActivityForResult(intent, i);
    }

    @Override // android.app.Activity
    @java.lang.Deprecated
    public void startIntentSenderForResult(@android.annotation.SuppressLint({"UnknownNullness"}) android.content.IntentSender intentSender, int i, android.content.Intent intent, int i2, int i3, int i4) throws android.content.IntentSender.SendIntentException {
        super.startIntentSenderForResult(intentSender, i, intent, i2, i3, i4);
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public void m118() {
        if (this.f75 == null) {
            androidx.activity.ComponentActivity.C0038 c0038 = (androidx.activity.ComponentActivity.C0038) getLastNonConfigurationInstance();
            if (c0038 != null) {
                this.f75 = c0038.f87;
            }
            if (this.f75 == null) {
                this.f75 = new androidx.lifecycle.C0364();
            }
        }
    }

    @Override // androidx.activity.InterfaceC0050
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final androidx.activity.OnBackPressedDispatcher mo119() {
        return this.f72;
    }

    @Override // p113.ActivityC2365, androidx.lifecycle.InterfaceC0380
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public androidx.lifecycle.AbstractC0360 mo120() {
        return this.f79;
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public java.lang.Object m121() {
        return null;
    }

    @Override // androidx.activity.result.InterfaceC0048
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final androidx.activity.result.AbstractC0044 mo122() {
        return this.f76;
    }

    @Override // androidx.savedstate.InterfaceC0511
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final androidx.savedstate.SavedStateRegistry mo123() {
        return this.f74.m2478();
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public final void m124(p076.InterfaceC1679 interfaceC1679) {
        this.f77.m6899(interfaceC1679);
    }

    @Override // androidx.lifecycle.InterfaceC0350
    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public androidx.lifecycle.C0364 mo125() {
        if (getApplication() == null) {
            throw new java.lang.IllegalStateException("Your activity is not yet attached to the Application instance. You can't request ViewModel before onCreate call.");
        }
        m118();
        return this.f75;
    }

    @Override // android.app.Activity
    @java.lang.Deprecated
    public void startActivityForResult(@android.annotation.SuppressLint({"UnknownNullness"}) android.content.Intent intent, int i, android.os.Bundle bundle) {
        super.startActivityForResult(intent, i, bundle);
    }

    @Override // android.app.Activity
    @java.lang.Deprecated
    public void startIntentSenderForResult(@android.annotation.SuppressLint({"UnknownNullness"}) android.content.IntentSender intentSender, int i, android.content.Intent intent, int i2, int i3, int i4, android.os.Bundle bundle) throws android.content.IntentSender.SendIntentException {
        super.startIntentSenderForResult(intentSender, i, intent, i2, i3, i4, bundle);
    }

    @Override // android.app.Activity
    public void setContentView(@android.annotation.SuppressLint({"UnknownNullness", "MissingNullability"}) android.view.View view) {
        m117();
        super.setContentView(view);
    }

    @Override // android.app.Activity
    public void setContentView(@android.annotation.SuppressLint({"UnknownNullness", "MissingNullability"}) android.view.View view, @android.annotation.SuppressLint({"UnknownNullness", "MissingNullability"}) android.view.ViewGroup.LayoutParams layoutParams) {
        m117();
        super.setContentView(view, layoutParams);
    }
}
