package p114;

/* JADX INFO: renamed from: 㭈.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2378 extends android.content.ContextWrapper {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.content.res.Resources.Theme f10947;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.view.LayoutInflater f10948;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int f10949;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.content.res.Configuration f10950;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.content.res.Resources f10951;

    public C2378() {
        super(null);
    }

    @Override // android.content.ContextWrapper
    public void attachBaseContext(android.content.Context context) {
        super.attachBaseContext(context);
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public android.content.res.AssetManager getAssets() {
        return getResources().getAssets();
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public android.content.res.Resources getResources() {
        return m8592();
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public java.lang.Object getSystemService(java.lang.String str) {
        if (!"layout_inflater".equals(str)) {
            return getBaseContext().getSystemService(str);
        }
        if (this.f10948 == null) {
            this.f10948 = android.view.LayoutInflater.from(getBaseContext()).cloneInContext(this);
        }
        return this.f10948;
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public android.content.res.Resources.Theme getTheme() {
        android.content.res.Resources.Theme theme = this.f10947;
        if (theme != null) {
            return theme;
        }
        if (this.f10949 == 0) {
            this.f10949 = p078.C1684.f8458;
        }
        m8595();
        return this.f10947;
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public void setTheme(int i) {
        if (this.f10949 != i) {
            this.f10949 = i;
            m8595();
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.content.res.Resources m8592() {
        if (this.f10951 == null) {
            android.content.res.Configuration configuration = this.f10950;
            if (configuration == null) {
                this.f10951 = super.getResources();
            } else {
                this.f10951 = createConfigurationContext(configuration).getResources();
            }
        }
        return this.f10951;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int m8593() {
        return this.f10949;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m8594(android.content.res.Configuration configuration) {
        if (this.f10951 != null) {
            throw new java.lang.IllegalStateException("getResources() or getAssets() has already been called");
        }
        if (this.f10950 != null) {
            throw new java.lang.IllegalStateException("Override configuration has already been set");
        }
        this.f10950 = new android.content.res.Configuration(configuration);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final void m8595() {
        boolean z = this.f10947 == null;
        if (z) {
            this.f10947 = getResources().newTheme();
            android.content.res.Resources.Theme theme = getBaseContext().getTheme();
            if (theme != null) {
                this.f10947.setTo(theme);
            }
        }
        m8596(this.f10947, this.f10949, z);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m8596(android.content.res.Resources.Theme theme, int i, boolean z) {
        theme.applyStyle(i, true);
    }

    public C2378(android.content.Context context, int i) {
        super(context);
        this.f10949 = i;
    }

    public C2378(android.content.Context context, android.content.res.Resources.Theme theme) {
        super(context);
        this.f10947 = theme;
    }
}
