package androidx.appcompat.app;

/* JADX INFO: renamed from: androidx.appcompat.app.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class ActivityC0060 extends androidx.fragment.app.ActivityC0333 implements p112.InterfaceC2280, p113.C2329.InterfaceC2330 {

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public android.content.res.Resources f228;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public p112.AbstractC2281 f229;

    /* JADX INFO: renamed from: androidx.appcompat.app.ᡋ$ᡋ, reason: contains not printable characters */
    public class C0061 implements p076.InterfaceC1679 {
        public C0061() {
        }

        @Override // p076.InterfaceC1679
        /* JADX INFO: renamed from: Ⲩ */
        public void mo128(android.content.Context context) {
            p112.AbstractC2281 abstractC2281M194 = androidx.appcompat.app.ActivityC0060.this.m194();
            abstractC2281M194.mo8299();
            abstractC2281M194.mo8312(androidx.appcompat.app.ActivityC0060.this.mo123().m2474("androidx:appcompat"));
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.app.ᡋ$Ⲩ, reason: contains not printable characters */
    public class C0062 implements androidx.savedstate.SavedStateRegistry.InterfaceC0508 {
        public C0062() {
        }

        @Override // androidx.savedstate.SavedStateRegistry.InterfaceC0508
        /* JADX INFO: renamed from: Ⲩ */
        public android.os.Bundle mo127() {
            android.os.Bundle bundle = new android.os.Bundle();
            androidx.appcompat.app.ActivityC0060.this.m194().mo8306(bundle);
            return bundle;
        }
    }

    public ActivityC0060() {
        m198();
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public void addContentView(android.view.View view, android.view.ViewGroup.LayoutParams layoutParams) {
        m193();
        m194().mo8308(view, layoutParams);
    }

    @Override // android.app.Activity, android.view.ContextThemeWrapper, android.content.ContextWrapper
    public void attachBaseContext(android.content.Context context) {
        super.attachBaseContext(m194().mo8301(context));
    }

    @Override // android.app.Activity
    public void closeOptionsMenu() {
        p112.AbstractC2283 abstractC2283M199 = m199();
        if (getWindow().hasFeature(0)) {
            if (abstractC2283M199 == null || !abstractC2283M199.m8325()) {
                super.closeOptionsMenu();
            }
        }
    }

    @Override // p113.ActivityC2365, android.app.Activity, android.view.Window.Callback
    public boolean dispatchKeyEvent(android.view.KeyEvent keyEvent) {
        int keyCode = keyEvent.getKeyCode();
        p112.AbstractC2283 abstractC2283M199 = m199();
        if (keyCode == 82 && abstractC2283M199 != null && abstractC2283M199.m8318(keyEvent)) {
            return true;
        }
        return super.dispatchKeyEvent(keyEvent);
    }

    @Override // android.app.Activity
    public <T extends android.view.View> T findViewById(int i) {
        return (T) m194().mo8298(i);
    }

    @Override // android.app.Activity
    public android.view.MenuInflater getMenuInflater() {
        return m194().mo8310();
    }

    @Override // android.view.ContextThemeWrapper, android.content.ContextWrapper, android.content.Context
    public android.content.res.Resources getResources() {
        if (this.f228 == null && p141.C2659.m9486()) {
            this.f228 = new p141.C2659(this, super.getResources());
        }
        android.content.res.Resources resources = this.f228;
        return resources == null ? super.getResources() : resources;
    }

    @Override // android.app.Activity
    public void invalidateOptionsMenu() {
        m194().mo8297();
    }

    @Override // androidx.fragment.app.ActivityC0333, android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(android.content.res.Configuration configuration) {
        super.onConfigurationChanged(configuration);
        if (this.f228 != null) {
            this.f228.updateConfiguration(configuration, super.getResources().getDisplayMetrics());
        }
        m194().mo8294(configuration);
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onContentChanged() {
        m190();
    }

    @Override // androidx.fragment.app.ActivityC0333, android.app.Activity
    public void onDestroy() {
        super.onDestroy();
        m194().mo8295();
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, android.view.KeyEvent keyEvent) {
        if (m187(keyEvent)) {
            return true;
        }
        return super.onKeyDown(i, keyEvent);
    }

    @Override // androidx.fragment.app.ActivityC0333, android.app.Activity, android.view.Window.Callback
    public final boolean onMenuItemSelected(int i, android.view.MenuItem menuItem) {
        if (super.onMenuItemSelected(i, menuItem)) {
            return true;
        }
        p112.AbstractC2283 abstractC2283M199 = m199();
        if (menuItem.getItemId() != 16908332 || abstractC2283M199 == null || (abstractC2283M199.mo8330() & 4) == 0) {
            return false;
        }
        return m186();
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean onMenuOpened(int i, android.view.Menu menu) {
        return super.onMenuOpened(i, menu);
    }

    @Override // androidx.fragment.app.ActivityC0333, android.app.Activity, android.view.Window.Callback
    public void onPanelClosed(int i, android.view.Menu menu) {
        super.onPanelClosed(i, menu);
    }

    @Override // android.app.Activity
    public void onPostCreate(android.os.Bundle bundle) {
        super.onPostCreate(bundle);
        m194().mo8303(bundle);
    }

    @Override // androidx.fragment.app.ActivityC0333, android.app.Activity
    public void onPostResume() {
        super.onPostResume();
        m194().mo8305();
    }

    @Override // androidx.fragment.app.ActivityC0333, android.app.Activity
    public void onStart() {
        super.onStart();
        m194().mo8300();
    }

    @Override // androidx.fragment.app.ActivityC0333, android.app.Activity
    public void onStop() {
        super.onStop();
        m194().mo8302();
    }

    @Override // android.app.Activity
    public void onTitleChanged(java.lang.CharSequence charSequence, int i) {
        super.onTitleChanged(charSequence, i);
        m194().mo8311(charSequence);
    }

    @Override // android.app.Activity
    public void openOptionsMenu() {
        p112.AbstractC2283 abstractC2283M199 = m199();
        if (getWindow().hasFeature(0)) {
            if (abstractC2283M199 == null || !abstractC2283M199.m8329()) {
                super.openOptionsMenu();
            }
        }
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public void setContentView(int i) {
        m193();
        m194().mo8314(i);
    }

    @Override // android.app.Activity, android.view.ContextThemeWrapper, android.content.ContextWrapper, android.content.Context
    public void setTheme(int i) {
        super.setTheme(i);
        m194().mo8304(i);
    }

    @Override // androidx.fragment.app.ActivityC0333
    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public void mo185() {
        m194().mo8297();
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public boolean m186() {
        android.content.Intent intentMo189 = mo189();
        if (intentMo189 == null) {
            return false;
        }
        if (!m191(intentMo189)) {
            m195(intentMo189);
            return true;
        }
        p113.C2329 c2329M8482 = p113.C2329.m8482(this);
        m196(c2329M8482);
        m197(c2329M8482);
        c2329M8482.m8487();
        try {
            p113.C2346.m8524(this);
            return true;
        } catch (java.lang.IllegalStateException unused) {
            finish();
            return true;
        }
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public final boolean m187(android.view.KeyEvent keyEvent) {
        android.view.Window window;
        return (android.os.Build.VERSION.SDK_INT >= 26 || keyEvent.isCtrlPressed() || android.view.KeyEvent.metaStateHasNoModifiers(keyEvent.getMetaState()) || keyEvent.getRepeatCount() != 0 || android.view.KeyEvent.isModifierKey(keyEvent.getKeyCode()) || (window = getWindow()) == null || window.getDecorView() == null || !window.getDecorView().dispatchKeyShortcutEvent(keyEvent)) ? false : true;
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public void m188(int i) {
    }

    @Override // p113.C2329.InterfaceC2330
    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public android.content.Intent mo189() {
        return p113.C2344.m8518(this);
    }

    @java.lang.Deprecated
    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public void m190() {
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public boolean m191(android.content.Intent intent) {
        return p113.C2344.m8517(this, intent);
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public final void m193() {
        androidx.lifecycle.C0342.m1530(getWindow().getDecorView(), this);
        androidx.lifecycle.C0382.m1605(getWindow().getDecorView(), this);
        androidx.savedstate.C0513.m2481(getWindow().getDecorView(), this);
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public p112.AbstractC2281 m194() {
        if (this.f229 == null) {
            this.f229 = p112.AbstractC2281.m8291(this, this);
        }
        return this.f229;
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public void m195(android.content.Intent intent) {
        p113.C2344.m8520(this, intent);
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public void m196(p113.C2329 c2329) {
        c2329.m8483(this);
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public final void m198() {
        mo123().m2475("androidx:appcompat", new androidx.appcompat.app.ActivityC0060.C0062());
        m124(new androidx.appcompat.app.ActivityC0060.C0061());
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public p112.AbstractC2283 m199() {
        return m194().mo8313();
    }

    @Override // p112.InterfaceC2280
    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public p114.AbstractC2369 mo200(p114.AbstractC2369.InterfaceC2370 interfaceC2370) {
        return null;
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public void setContentView(android.view.View view) {
        m193();
        m194().mo8309(view);
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public void setContentView(android.view.View view, android.view.ViewGroup.LayoutParams layoutParams) {
        m193();
        m194().mo8296(view, layoutParams);
    }

    @Override // p112.InterfaceC2280
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void mo184(p114.AbstractC2369 abstractC2369) {
    }

    @Override // p112.InterfaceC2280
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void mo192(p114.AbstractC2369 abstractC2369) {
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public void m197(p113.C2329 c2329) {
    }
}
