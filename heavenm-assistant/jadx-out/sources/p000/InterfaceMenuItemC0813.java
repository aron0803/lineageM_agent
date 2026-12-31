package p000;

/* JADX INFO: renamed from: ϖ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public interface InterfaceMenuItemC0813 extends android.view.MenuItem {
    @Override // android.view.MenuItem
    boolean collapseActionView();

    @Override // android.view.MenuItem
    boolean expandActionView();

    @Override // android.view.MenuItem
    android.view.View getActionView();

    @Override // android.view.MenuItem
    int getAlphabeticModifiers();

    @Override // android.view.MenuItem
    java.lang.CharSequence getContentDescription();

    @Override // android.view.MenuItem
    android.content.res.ColorStateList getIconTintList();

    @Override // android.view.MenuItem
    android.graphics.PorterDuff.Mode getIconTintMode();

    @Override // android.view.MenuItem
    int getNumericModifiers();

    @Override // android.view.MenuItem
    java.lang.CharSequence getTooltipText();

    @Override // android.view.MenuItem
    boolean isActionViewExpanded();

    @Override // android.view.MenuItem
    android.view.MenuItem setActionView(int i);

    @Override // android.view.MenuItem
    android.view.MenuItem setActionView(android.view.View view);

    @Override // android.view.MenuItem
    android.view.MenuItem setAlphabeticShortcut(char c, int i);

    @Override // android.view.MenuItem
    p000.InterfaceMenuItemC0813 setContentDescription(java.lang.CharSequence charSequence);

    @Override // android.view.MenuItem
    android.view.MenuItem setIconTintList(android.content.res.ColorStateList colorStateList);

    @Override // android.view.MenuItem
    android.view.MenuItem setIconTintMode(android.graphics.PorterDuff.Mode mode);

    @Override // android.view.MenuItem
    android.view.MenuItem setNumericShortcut(char c, int i);

    @Override // android.view.MenuItem
    android.view.MenuItem setShortcut(char c, char c2, int i, int i2);

    @Override // android.view.MenuItem
    void setShowAsAction(int i);

    @Override // android.view.MenuItem
    android.view.MenuItem setShowAsActionFlags(int i);

    @Override // android.view.MenuItem
    p000.InterfaceMenuItemC0813 setTooltipText(java.lang.CharSequence charSequence);

    /* JADX INFO: renamed from: ᡋ */
    p116.AbstractC2410 mo311();

    /* JADX INFO: renamed from: Ⲩ */
    p000.InterfaceMenuItemC0813 mo316(p116.AbstractC2410 abstractC2410);
}
