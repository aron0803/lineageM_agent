package androidx.fragment.app;

/* JADX INFO: renamed from: androidx.fragment.app.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class ActivityC0333 extends androidx.activity.ComponentActivity implements p113.C2346.InterfaceC2347 {

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean f1406;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean f1407;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final androidx.fragment.app.C0253 f1408 = androidx.fragment.app.C0253.m1160(new androidx.fragment.app.ActivityC0333.C0335());

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final androidx.lifecycle.C0375 f1409 = new androidx.lifecycle.C0375(this);

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public boolean f1405 = true;

    /* JADX INFO: renamed from: androidx.fragment.app.䊌$ᡋ, reason: contains not printable characters */
    public class C0334 implements p076.InterfaceC1679 {
        public C0334() {
        }

        @Override // p076.InterfaceC1679
        /* JADX INFO: renamed from: Ⲩ */
        public void mo128(android.content.Context context) {
            androidx.fragment.app.ActivityC0333.this.f1408.m1172(null);
            android.os.Bundle bundleM2474 = androidx.fragment.app.ActivityC0333.this.mo123().m2474("android:support:fragments");
            if (bundleM2474 != null) {
                androidx.fragment.app.ActivityC0333.this.f1408.m1171(bundleM2474.getParcelable("android:support:fragments"));
            }
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.䊌$ⰼ, reason: contains not printable characters */
    public class C0335 extends androidx.fragment.app.AbstractC0316<androidx.fragment.app.ActivityC0333> implements androidx.lifecycle.InterfaceC0350, androidx.activity.InterfaceC0050, androidx.activity.result.InterfaceC0048, androidx.fragment.app.InterfaceC0236 {
        public C0335() {
            super(androidx.fragment.app.ActivityC0333.this);
        }

        @Override // androidx.fragment.app.AbstractC0316, androidx.fragment.app.AbstractC0314
        /* JADX INFO: renamed from: Խ */
        public boolean mo1092() {
            android.view.Window window = androidx.fragment.app.ActivityC0333.this.getWindow();
            return (window == null || window.peekDecorView() == null) ? false : true;
        }

        @Override // androidx.fragment.app.AbstractC0316
        /* JADX INFO: renamed from: ܓ */
        public void mo1443() {
            androidx.fragment.app.ActivityC0333.this.mo185();
        }

        @Override // androidx.fragment.app.AbstractC0316
        /* JADX INFO: renamed from: ᔫ */
        public boolean mo1444(androidx.fragment.app.Fragment fragment) {
            return !androidx.fragment.app.ActivityC0333.this.isFinishing();
        }

        @Override // androidx.fragment.app.AbstractC0316
        /* JADX INFO: renamed from: ᠰ */
        public android.view.LayoutInflater mo1446() {
            return androidx.fragment.app.ActivityC0333.this.getLayoutInflater().cloneInContext(androidx.fragment.app.ActivityC0333.this);
        }

        @Override // androidx.fragment.app.InterfaceC0236
        /* JADX INFO: renamed from: ᡋ */
        public void mo1125(androidx.fragment.app.AbstractC0254 abstractC0254, androidx.fragment.app.Fragment fragment) {
            androidx.fragment.app.ActivityC0333.this.m1503(fragment);
        }

        @Override // androidx.activity.InterfaceC0050
        /* JADX INFO: renamed from: ⰼ */
        public androidx.activity.OnBackPressedDispatcher mo119() {
            return androidx.fragment.app.ActivityC0333.this.mo119();
        }

        @Override // androidx.fragment.app.AbstractC0316, androidx.fragment.app.AbstractC0314
        /* JADX INFO: renamed from: ⱍ */
        public android.view.View mo1093(int i) {
            return androidx.fragment.app.ActivityC0333.this.findViewById(i);
        }

        @Override // androidx.lifecycle.InterfaceC0380
        /* JADX INFO: renamed from: Ⲩ */
        public androidx.lifecycle.AbstractC0360 mo120() {
            return androidx.fragment.app.ActivityC0333.this.f1409;
        }

        @Override // androidx.activity.result.InterfaceC0048
        /* JADX INFO: renamed from: 㫗 */
        public androidx.activity.result.AbstractC0044 mo122() {
            return androidx.fragment.app.ActivityC0333.this.mo122();
        }

        @Override // androidx.fragment.app.AbstractC0316
        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public androidx.fragment.app.ActivityC0333 mo1449() {
            return androidx.fragment.app.ActivityC0333.this;
        }

        @Override // androidx.lifecycle.InterfaceC0350
        /* JADX INFO: renamed from: 䅮 */
        public androidx.lifecycle.C0364 mo125() {
            return androidx.fragment.app.ActivityC0333.this.mo125();
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.䊌$Ⲩ, reason: contains not printable characters */
    public class C0336 implements androidx.savedstate.SavedStateRegistry.InterfaceC0508 {
        public C0336() {
        }

        @Override // androidx.savedstate.SavedStateRegistry.InterfaceC0508
        /* JADX INFO: renamed from: Ⲩ */
        public android.os.Bundle mo127() {
            android.os.Bundle bundle = new android.os.Bundle();
            androidx.fragment.app.ActivityC0333.this.m1504();
            androidx.fragment.app.ActivityC0333.this.f1409.m1585(androidx.lifecycle.AbstractC0360.EnumC0361.ON_STOP);
            android.os.Parcelable parcelableM1164 = androidx.fragment.app.ActivityC0333.this.f1408.m1164();
            if (parcelableM1164 != null) {
                bundle.putParcelable("android:support:fragments", parcelableM1164);
            }
            return bundle;
        }
    }

    public ActivityC0333() {
        m1507();
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public static boolean m1502(androidx.fragment.app.AbstractC0254 abstractC0254, androidx.lifecycle.AbstractC0360.EnumC0362 enumC0362) {
        boolean zM1502 = false;
        for (androidx.fragment.app.Fragment fragment : abstractC0254.m1263()) {
            if (fragment != null) {
                if (fragment.m965() != null) {
                    zM1502 |= m1502(fragment.m970(), enumC0362);
                }
                androidx.fragment.app.C0332 c0332 = fragment.f970;
                if (c0332 != null && c0332.mo120().mo1552().m1558(androidx.lifecycle.AbstractC0360.EnumC0362.STARTED)) {
                    fragment.f970.m1497(enumC0362);
                    zM1502 = true;
                }
                if (fragment.f1008.mo1552().m1558(androidx.lifecycle.AbstractC0360.EnumC0362.STARTED)) {
                    fragment.f1008.m1587(enumC0362);
                    zM1502 = true;
                }
            }
        }
        return zM1502;
    }

    @Override // android.app.Activity
    public void dump(java.lang.String str, java.io.FileDescriptor fileDescriptor, java.io.PrintWriter printWriter, java.lang.String[] strArr) {
        super.dump(str, fileDescriptor, printWriter, strArr);
        printWriter.print(str);
        printWriter.print("Local FragmentActivity ");
        printWriter.print(java.lang.Integer.toHexString(java.lang.System.identityHashCode(this)));
        printWriter.println(" State:");
        java.lang.String str2 = str + "  ";
        printWriter.print(str2);
        printWriter.print("mCreated=");
        printWriter.print(this.f1407);
        printWriter.print(" mResumed=");
        printWriter.print(this.f1406);
        printWriter.print(" mStopped=");
        printWriter.print(this.f1405);
        if (getApplication() != null) {
            p055.AbstractC1332.m6132(this).mo6125(str2, fileDescriptor, printWriter, strArr);
        }
        this.f1408.m1174().m1223(str, fileDescriptor, printWriter, strArr);
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public void onActivityResult(int i, int i2, android.content.Intent intent) {
        this.f1408.m1176();
        super.onActivityResult(i, i2, intent);
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(android.content.res.Configuration configuration) {
        this.f1408.m1176();
        super.onConfigurationChanged(configuration);
        this.f1408.m1178(configuration);
    }

    @Override // androidx.activity.ComponentActivity, p113.ActivityC2365, android.app.Activity
    public void onCreate(android.os.Bundle bundle) {
        super.onCreate(bundle);
        this.f1409.m1585(androidx.lifecycle.AbstractC0360.EnumC0361.ON_CREATE);
        this.f1408.m1170();
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean onCreatePanelMenu(int i, android.view.Menu menu) {
        return i == 0 ? super.onCreatePanelMenu(i, menu) | this.f1408.m1175(menu, getMenuInflater()) : super.onCreatePanelMenu(i, menu);
    }

    @Override // android.app.Activity, android.view.LayoutInflater.Factory2
    public android.view.View onCreateView(android.view.View view, java.lang.String str, android.content.Context context, android.util.AttributeSet attributeSet) {
        android.view.View viewM1508 = m1508(view, str, context, attributeSet);
        return viewM1508 == null ? super.onCreateView(view, str, context, attributeSet) : viewM1508;
    }

    @Override // android.app.Activity
    public void onDestroy() {
        super.onDestroy();
        this.f1408.m1161();
        this.f1409.m1585(androidx.lifecycle.AbstractC0360.EnumC0361.ON_DESTROY);
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public void onLowMemory() {
        super.onLowMemory();
        this.f1408.m1166();
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean onMenuItemSelected(int i, android.view.MenuItem menuItem) {
        if (super.onMenuItemSelected(i, menuItem)) {
            return true;
        }
        if (i == 0) {
            return this.f1408.m1177(menuItem);
        }
        if (i != 6) {
            return false;
        }
        return this.f1408.m1183(menuItem);
    }

    @Override // android.app.Activity
    public void onMultiWindowModeChanged(boolean z) {
        this.f1408.m1181(z);
    }

    @Override // android.app.Activity
    public void onNewIntent(@android.annotation.SuppressLint({"UnknownNullness"}) android.content.Intent intent) {
        this.f1408.m1176();
        super.onNewIntent(intent);
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onPanelClosed(int i, android.view.Menu menu) {
        if (i == 0) {
            this.f1408.m1179(menu);
        }
        super.onPanelClosed(i, menu);
    }

    @Override // android.app.Activity
    public void onPause() {
        super.onPause();
        this.f1406 = false;
        this.f1408.m1182();
        this.f1409.m1585(androidx.lifecycle.AbstractC0360.EnumC0361.ON_PAUSE);
    }

    @Override // android.app.Activity
    public void onPictureInPictureModeChanged(boolean z) {
        this.f1408.m1167(z);
    }

    @Override // android.app.Activity
    public void onPostResume() {
        super.onPostResume();
        m1509();
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean onPreparePanel(int i, android.view.View view, android.view.Menu menu) {
        return i == 0 ? m1510(view, menu) | this.f1408.m1165(menu) : super.onPreparePanel(i, view, menu);
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public void onRequestPermissionsResult(int i, java.lang.String[] strArr, int[] iArr) {
        this.f1408.m1176();
        super.onRequestPermissionsResult(i, strArr, iArr);
    }

    @Override // android.app.Activity
    public void onResume() {
        this.f1408.m1176();
        super.onResume();
        this.f1406 = true;
        this.f1408.m1173();
    }

    @Override // android.app.Activity
    public void onStart() {
        this.f1408.m1176();
        super.onStart();
        this.f1405 = false;
        if (!this.f1407) {
            this.f1407 = true;
            this.f1408.m1169();
        }
        this.f1408.m1173();
        this.f1409.m1585(androidx.lifecycle.AbstractC0360.EnumC0361.ON_START);
        this.f1408.m1180();
    }

    @Override // android.app.Activity
    public void onStateNotSaved() {
        this.f1408.m1176();
    }

    @Override // android.app.Activity
    public void onStop() {
        super.onStop();
        this.f1405 = true;
        m1504();
        this.f1408.m1163();
        this.f1409.m1585(androidx.lifecycle.AbstractC0360.EnumC0361.ON_STOP);
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public void m1503(androidx.fragment.app.Fragment fragment) {
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: ཝ */
    public void mo185() {
        invalidateOptionsMenu();
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public void m1504() {
        while (m1502(m1506(), androidx.lifecycle.AbstractC0360.EnumC0362.CREATED)) {
        }
    }

    @Override // p113.C2346.InterfaceC2347
    @java.lang.Deprecated
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final void mo1505(int i) {
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public androidx.fragment.app.AbstractC0254 m1506() {
        return this.f1408.m1174();
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public final void m1507() {
        mo123().m2475("android:support:fragments", new androidx.fragment.app.ActivityC0333.C0336());
        m124(new androidx.fragment.app.ActivityC0333.C0334());
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public final android.view.View m1508(android.view.View view, java.lang.String str, android.content.Context context, android.util.AttributeSet attributeSet) {
        return this.f1408.m1168(view, str, context, attributeSet);
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public void m1509() {
        this.f1409.m1585(androidx.lifecycle.AbstractC0360.EnumC0361.ON_RESUME);
        this.f1408.m1162();
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public boolean m1510(android.view.View view, android.view.Menu menu) {
        return super.onPreparePanel(0, view, menu);
    }

    @Override // android.app.Activity, android.view.LayoutInflater.Factory
    public android.view.View onCreateView(java.lang.String str, android.content.Context context, android.util.AttributeSet attributeSet) {
        android.view.View viewM1508 = m1508(null, str, context, attributeSet);
        return viewM1508 == null ? super.onCreateView(str, context, attributeSet) : viewM1508;
    }
}
