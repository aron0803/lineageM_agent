package p131;

/* JADX INFO: renamed from: 㿊.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2584 implements p000.InterfaceMenuItemC0813 {

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public java.lang.CharSequence f11251;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public char f11252;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public java.lang.CharSequence f11253;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final int f11254;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final int f11255;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public android.content.Intent f11256;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final int f11257;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public char f11260;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f11261;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.lang.CharSequence f11262;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public android.content.Context f11263;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public android.view.MenuItem.OnMenuItemClickListener f11266;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.lang.CharSequence f11267;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int f11248 = 4096;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public int f11265 = 4096;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public android.content.res.ColorStateList f11249 = null;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public android.graphics.PorterDuff.Mode f11264 = null;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public boolean f11250 = false;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public boolean f11258 = false;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public int f11259 = 16;

    public C2584(android.content.Context context, int i, int i2, int i3, int i4, java.lang.CharSequence charSequence) {
        this.f11263 = context;
        this.f11257 = i2;
        this.f11254 = i;
        this.f11255 = i4;
        this.f11262 = charSequence;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public boolean collapseActionView() {
        return false;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public boolean expandActionView() {
        return false;
    }

    @Override // android.view.MenuItem
    public android.view.ActionProvider getActionProvider() {
        throw new java.lang.UnsupportedOperationException();
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public android.view.View getActionView() {
        return null;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public int getAlphabeticModifiers() {
        return this.f11265;
    }

    @Override // android.view.MenuItem
    public char getAlphabeticShortcut() {
        return this.f11252;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public java.lang.CharSequence getContentDescription() {
        return this.f11253;
    }

    @Override // android.view.MenuItem
    public int getGroupId() {
        return this.f11254;
    }

    @Override // android.view.MenuItem
    public android.graphics.drawable.Drawable getIcon() {
        return this.f11261;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public android.content.res.ColorStateList getIconTintList() {
        return this.f11249;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public android.graphics.PorterDuff.Mode getIconTintMode() {
        return this.f11264;
    }

    @Override // android.view.MenuItem
    public android.content.Intent getIntent() {
        return this.f11256;
    }

    @Override // android.view.MenuItem
    public int getItemId() {
        return this.f11257;
    }

    @Override // android.view.MenuItem
    public android.view.ContextMenu.ContextMenuInfo getMenuInfo() {
        return null;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public int getNumericModifiers() {
        return this.f11248;
    }

    @Override // android.view.MenuItem
    public char getNumericShortcut() {
        return this.f11260;
    }

    @Override // android.view.MenuItem
    public int getOrder() {
        return this.f11255;
    }

    @Override // android.view.MenuItem
    public android.view.SubMenu getSubMenu() {
        return null;
    }

    @Override // android.view.MenuItem
    public java.lang.CharSequence getTitle() {
        return this.f11262;
    }

    @Override // android.view.MenuItem
    public java.lang.CharSequence getTitleCondensed() {
        java.lang.CharSequence charSequence = this.f11267;
        return charSequence != null ? charSequence : this.f11262;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public java.lang.CharSequence getTooltipText() {
        return this.f11251;
    }

    @Override // android.view.MenuItem
    public boolean hasSubMenu() {
        return false;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public boolean isActionViewExpanded() {
        return false;
    }

    @Override // android.view.MenuItem
    public boolean isCheckable() {
        return (this.f11259 & 1) != 0;
    }

    @Override // android.view.MenuItem
    public boolean isChecked() {
        return (this.f11259 & 2) != 0;
    }

    @Override // android.view.MenuItem
    public boolean isEnabled() {
        return (this.f11259 & 16) != 0;
    }

    @Override // android.view.MenuItem
    public boolean isVisible() {
        return (this.f11259 & 8) == 0;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setActionProvider(android.view.ActionProvider actionProvider) {
        throw new java.lang.UnsupportedOperationException();
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setAlphabeticShortcut(char c) {
        this.f11252 = java.lang.Character.toLowerCase(c);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setCheckable(boolean z) {
        this.f11259 = (z ? 1 : 0) | (this.f11259 & (-2));
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setChecked(boolean z) {
        this.f11259 = (z ? 2 : 0) | (this.f11259 & (-3));
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setEnabled(boolean z) {
        this.f11259 = (z ? 16 : 0) | (this.f11259 & (-17));
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setIcon(android.graphics.drawable.Drawable drawable) {
        this.f11261 = drawable;
        m9294();
        return this;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public android.view.MenuItem setIconTintList(android.content.res.ColorStateList colorStateList) {
        this.f11249 = colorStateList;
        this.f11250 = true;
        m9294();
        return this;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public android.view.MenuItem setIconTintMode(android.graphics.PorterDuff.Mode mode) {
        this.f11264 = mode;
        this.f11258 = true;
        m9294();
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setIntent(android.content.Intent intent) {
        this.f11256 = intent;
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setNumericShortcut(char c) {
        this.f11260 = c;
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setOnActionExpandListener(android.view.MenuItem.OnActionExpandListener onActionExpandListener) {
        throw new java.lang.UnsupportedOperationException();
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setOnMenuItemClickListener(android.view.MenuItem.OnMenuItemClickListener onMenuItemClickListener) {
        this.f11266 = onMenuItemClickListener;
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setShortcut(char c, char c2) {
        this.f11260 = c;
        this.f11252 = java.lang.Character.toLowerCase(c2);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setTitle(java.lang.CharSequence charSequence) {
        this.f11262 = charSequence;
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setTitleCondensed(java.lang.CharSequence charSequence) {
        this.f11267 = charSequence;
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setVisible(boolean z) {
        this.f11259 = (this.f11259 & 8) | (z ? 0 : 8);
        return this;
    }

    @Override // p000.InterfaceMenuItemC0813
    /* JADX INFO: renamed from: ᡋ */
    public p116.AbstractC2410 mo311() {
        return null;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final void m9294() {
        android.graphics.drawable.Drawable drawable = this.f11261;
        if (drawable != null) {
            if (this.f11250 || this.f11258) {
                android.graphics.drawable.Drawable drawableM4351 = p003.C0826.m4351(drawable);
                this.f11261 = drawableM4351;
                android.graphics.drawable.Drawable drawableMutate = drawableM4351.mutate();
                this.f11261 = drawableMutate;
                if (this.f11250) {
                    p003.C0826.m4343(drawableMutate, this.f11249);
                }
                if (this.f11258) {
                    p003.C0826.m4352(this.f11261, this.f11264);
                }
            }
        }
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p000.InterfaceMenuItemC0813 setShowAsActionFlags(int i) {
        setShowAsAction(i);
        return this;
    }

    @Override // p000.InterfaceMenuItemC0813
    /* JADX INFO: renamed from: Ⲩ */
    public p000.InterfaceMenuItemC0813 mo316(p116.AbstractC2410 abstractC2410) {
        throw new java.lang.UnsupportedOperationException();
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p000.InterfaceMenuItemC0813 setActionView(int i) {
        throw new java.lang.UnsupportedOperationException();
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p000.InterfaceMenuItemC0813 setActionView(android.view.View view) {
        throw new java.lang.UnsupportedOperationException();
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public android.view.MenuItem setAlphabeticShortcut(char c, int i) {
        this.f11252 = java.lang.Character.toLowerCase(c);
        this.f11265 = android.view.KeyEvent.normalizeMetaState(i);
        return this;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public p000.InterfaceMenuItemC0813 setContentDescription(java.lang.CharSequence charSequence) {
        this.f11253 = charSequence;
        return this;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public android.view.MenuItem setNumericShortcut(char c, int i) {
        this.f11260 = c;
        this.f11248 = android.view.KeyEvent.normalizeMetaState(i);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setTitle(int i) {
        this.f11262 = this.f11263.getResources().getString(i);
        return this;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public p000.InterfaceMenuItemC0813 setTooltipText(java.lang.CharSequence charSequence) {
        this.f11251 = charSequence;
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setIcon(int i) {
        this.f11261 = p066.C1488.m6511(this.f11263, i);
        m9294();
        return this;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public android.view.MenuItem setShortcut(char c, char c2, int i, int i2) {
        this.f11260 = c;
        this.f11248 = android.view.KeyEvent.normalizeMetaState(i);
        this.f11252 = java.lang.Character.toLowerCase(c2);
        this.f11265 = android.view.KeyEvent.normalizeMetaState(i2);
        return this;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public void setShowAsAction(int i) {
    }
}
