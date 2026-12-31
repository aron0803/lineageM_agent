package p131;

/* JADX INFO: renamed from: 㿊.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class MenuItemC2577 extends p131.AbstractC2576 implements android.view.MenuItem {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p000.InterfaceMenuItemC0813 f11237;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.lang.reflect.Method f11238;

    /* JADX INFO: renamed from: 㿊.ⰼ$ᡋ, reason: contains not printable characters */
    public class ActionProviderVisibilityListenerC2578 extends p131.MenuItemC2577.C2580 implements android.view.ActionProvider.VisibilityListener {

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public p116.AbstractC2410.InterfaceC2411 f11239;

        public ActionProviderVisibilityListenerC2578(android.content.Context context, android.view.ActionProvider actionProvider) {
            super(context, actionProvider);
        }

        @Override // android.view.ActionProvider.VisibilityListener
        public void onActionProviderVisibilityChanged(boolean z) {
            p116.AbstractC2410.InterfaceC2411 interfaceC2411 = this.f11239;
            if (interfaceC2411 != null) {
                interfaceC2411.onActionProviderVisibilityChanged(z);
            }
        }

        @Override // p116.AbstractC2410
        /* JADX INFO: renamed from: ᡋ */
        public boolean mo8635() {
            return this.f11242.isVisible();
        }

        @Override // p116.AbstractC2410
        /* JADX INFO: renamed from: 㫗 */
        public boolean mo8639() {
            return this.f11242.overridesItemVisibility();
        }

        @Override // p116.AbstractC2410
        /* JADX INFO: renamed from: 㷘 */
        public android.view.View mo8640(android.view.MenuItem menuItem) {
            return this.f11242.onCreateActionView(menuItem);
        }

        @Override // p116.AbstractC2410
        /* JADX INFO: renamed from: 䅮 */
        public void mo8641(p116.AbstractC2410.InterfaceC2411 interfaceC2411) {
            this.f11239 = interfaceC2411;
            this.f11242.setVisibilityListener(interfaceC2411 != null ? this : null);
        }
    }

    /* JADX INFO: renamed from: 㿊.ⰼ$ⰼ, reason: contains not printable characters */
    public static class C2579 extends android.widget.FrameLayout implements p114.InterfaceC2371 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final android.view.CollapsibleActionView f11241;

        /* JADX WARN: Multi-variable type inference failed */
        public C2579(android.view.View view) {
            super(view.getContext());
            this.f11241 = (android.view.CollapsibleActionView) view;
            addView(view);
        }

        @Override // p114.InterfaceC2371
        public void onActionViewCollapsed() {
            this.f11241.onActionViewCollapsed();
        }

        @Override // p114.InterfaceC2371
        public void onActionViewExpanded() {
            this.f11241.onActionViewExpanded();
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public android.view.View m9293() {
            return (android.view.View) this.f11241;
        }
    }

    /* JADX INFO: renamed from: 㿊.ⰼ$Ⲩ, reason: contains not printable characters */
    public class C2580 extends p116.AbstractC2410 {

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final android.view.ActionProvider f11242;

        public C2580(android.content.Context context, android.view.ActionProvider actionProvider) {
            super(context);
            this.f11242 = actionProvider;
        }

        @Override // p116.AbstractC2410
        /* JADX INFO: renamed from: ⰼ */
        public android.view.View mo8636() {
            return this.f11242.onCreateActionView();
        }

        @Override // p116.AbstractC2410
        /* JADX INFO: renamed from: ⱍ */
        public void mo8637(android.view.SubMenu subMenu) {
            this.f11242.onPrepareSubMenu(p131.MenuItemC2577.this.m9290(subMenu));
        }

        @Override // p116.AbstractC2410
        /* JADX INFO: renamed from: Ⲩ */
        public boolean mo8638() {
            return this.f11242.hasSubMenu();
        }

        @Override // p116.AbstractC2410
        /* JADX INFO: renamed from: 䊌 */
        public boolean mo8642() {
            return this.f11242.onPerformDefaultAction();
        }
    }

    /* JADX INFO: renamed from: 㿊.ⰼ$㷘, reason: contains not printable characters */
    public class MenuItemOnActionExpandListenerC2581 implements android.view.MenuItem.OnActionExpandListener {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.view.MenuItem.OnActionExpandListener f11245;

        public MenuItemOnActionExpandListenerC2581(android.view.MenuItem.OnActionExpandListener onActionExpandListener) {
            this.f11245 = onActionExpandListener;
        }

        @Override // android.view.MenuItem.OnActionExpandListener
        public boolean onMenuItemActionCollapse(android.view.MenuItem menuItem) {
            return this.f11245.onMenuItemActionCollapse(p131.MenuItemC2577.this.m9287(menuItem));
        }

        @Override // android.view.MenuItem.OnActionExpandListener
        public boolean onMenuItemActionExpand(android.view.MenuItem menuItem) {
            return this.f11245.onMenuItemActionExpand(p131.MenuItemC2577.this.m9287(menuItem));
        }
    }

    /* JADX INFO: renamed from: 㿊.ⰼ$䊌, reason: contains not printable characters */
    public class MenuItemOnMenuItemClickListenerC2582 implements android.view.MenuItem.OnMenuItemClickListener {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.view.MenuItem.OnMenuItemClickListener f11247;

        public MenuItemOnMenuItemClickListenerC2582(android.view.MenuItem.OnMenuItemClickListener onMenuItemClickListener) {
            this.f11247 = onMenuItemClickListener;
        }

        @Override // android.view.MenuItem.OnMenuItemClickListener
        public boolean onMenuItemClick(android.view.MenuItem menuItem) {
            return this.f11247.onMenuItemClick(p131.MenuItemC2577.this.m9287(menuItem));
        }
    }

    public MenuItemC2577(android.content.Context context, p000.InterfaceMenuItemC0813 interfaceMenuItemC0813) {
        super(context);
        if (interfaceMenuItemC0813 == null) {
            throw new java.lang.IllegalArgumentException("Wrapped Object can not be null.");
        }
        this.f11237 = interfaceMenuItemC0813;
    }

    @Override // android.view.MenuItem
    public boolean collapseActionView() {
        return this.f11237.collapseActionView();
    }

    @Override // android.view.MenuItem
    public boolean expandActionView() {
        return this.f11237.expandActionView();
    }

    @Override // android.view.MenuItem
    public android.view.ActionProvider getActionProvider() {
        p116.AbstractC2410 abstractC2410Mo311 = this.f11237.mo311();
        if (abstractC2410Mo311 instanceof p131.MenuItemC2577.C2580) {
            return ((p131.MenuItemC2577.C2580) abstractC2410Mo311).f11242;
        }
        return null;
    }

    @Override // android.view.MenuItem
    public android.view.View getActionView() {
        android.view.View actionView = this.f11237.getActionView();
        return actionView instanceof p131.MenuItemC2577.C2579 ? ((p131.MenuItemC2577.C2579) actionView).m9293() : actionView;
    }

    @Override // android.view.MenuItem
    public int getAlphabeticModifiers() {
        return this.f11237.getAlphabeticModifiers();
    }

    @Override // android.view.MenuItem
    public char getAlphabeticShortcut() {
        return this.f11237.getAlphabeticShortcut();
    }

    @Override // android.view.MenuItem
    public java.lang.CharSequence getContentDescription() {
        return this.f11237.getContentDescription();
    }

    @Override // android.view.MenuItem
    public int getGroupId() {
        return this.f11237.getGroupId();
    }

    @Override // android.view.MenuItem
    public android.graphics.drawable.Drawable getIcon() {
        return this.f11237.getIcon();
    }

    @Override // android.view.MenuItem
    public android.content.res.ColorStateList getIconTintList() {
        return this.f11237.getIconTintList();
    }

    @Override // android.view.MenuItem
    public android.graphics.PorterDuff.Mode getIconTintMode() {
        return this.f11237.getIconTintMode();
    }

    @Override // android.view.MenuItem
    public android.content.Intent getIntent() {
        return this.f11237.getIntent();
    }

    @Override // android.view.MenuItem
    public int getItemId() {
        return this.f11237.getItemId();
    }

    @Override // android.view.MenuItem
    public android.view.ContextMenu.ContextMenuInfo getMenuInfo() {
        return this.f11237.getMenuInfo();
    }

    @Override // android.view.MenuItem
    public int getNumericModifiers() {
        return this.f11237.getNumericModifiers();
    }

    @Override // android.view.MenuItem
    public char getNumericShortcut() {
        return this.f11237.getNumericShortcut();
    }

    @Override // android.view.MenuItem
    public int getOrder() {
        return this.f11237.getOrder();
    }

    @Override // android.view.MenuItem
    public android.view.SubMenu getSubMenu() {
        return m9290(this.f11237.getSubMenu());
    }

    @Override // android.view.MenuItem
    public java.lang.CharSequence getTitle() {
        return this.f11237.getTitle();
    }

    @Override // android.view.MenuItem
    public java.lang.CharSequence getTitleCondensed() {
        return this.f11237.getTitleCondensed();
    }

    @Override // android.view.MenuItem
    public java.lang.CharSequence getTooltipText() {
        return this.f11237.getTooltipText();
    }

    @Override // android.view.MenuItem
    public boolean hasSubMenu() {
        return this.f11237.hasSubMenu();
    }

    @Override // android.view.MenuItem
    public boolean isActionViewExpanded() {
        return this.f11237.isActionViewExpanded();
    }

    @Override // android.view.MenuItem
    public boolean isCheckable() {
        return this.f11237.isCheckable();
    }

    @Override // android.view.MenuItem
    public boolean isChecked() {
        return this.f11237.isChecked();
    }

    @Override // android.view.MenuItem
    public boolean isEnabled() {
        return this.f11237.isEnabled();
    }

    @Override // android.view.MenuItem
    public boolean isVisible() {
        return this.f11237.isVisible();
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setActionProvider(android.view.ActionProvider actionProvider) {
        p131.MenuItemC2577.ActionProviderVisibilityListenerC2578 actionProviderVisibilityListenerC2578 = new p131.MenuItemC2577.ActionProviderVisibilityListenerC2578(this.f11236, actionProvider);
        p000.InterfaceMenuItemC0813 interfaceMenuItemC0813 = this.f11237;
        if (actionProvider == null) {
            actionProviderVisibilityListenerC2578 = null;
        }
        interfaceMenuItemC0813.mo316(actionProviderVisibilityListenerC2578);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setActionView(android.view.View view) {
        if (view instanceof android.view.CollapsibleActionView) {
            view = new p131.MenuItemC2577.C2579(view);
        }
        this.f11237.setActionView(view);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setAlphabeticShortcut(char c) {
        this.f11237.setAlphabeticShortcut(c);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setCheckable(boolean z) {
        this.f11237.setCheckable(z);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setChecked(boolean z) {
        this.f11237.setChecked(z);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setContentDescription(java.lang.CharSequence charSequence) {
        this.f11237.setContentDescription(charSequence);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setEnabled(boolean z) {
        this.f11237.setEnabled(z);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setIcon(android.graphics.drawable.Drawable drawable) {
        this.f11237.setIcon(drawable);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setIconTintList(android.content.res.ColorStateList colorStateList) {
        this.f11237.setIconTintList(colorStateList);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setIconTintMode(android.graphics.PorterDuff.Mode mode) {
        this.f11237.setIconTintMode(mode);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setIntent(android.content.Intent intent) {
        this.f11237.setIntent(intent);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setNumericShortcut(char c) {
        this.f11237.setNumericShortcut(c);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setOnActionExpandListener(android.view.MenuItem.OnActionExpandListener onActionExpandListener) {
        this.f11237.setOnActionExpandListener(onActionExpandListener != null ? new p131.MenuItemC2577.MenuItemOnActionExpandListenerC2581(onActionExpandListener) : null);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setOnMenuItemClickListener(android.view.MenuItem.OnMenuItemClickListener onMenuItemClickListener) {
        this.f11237.setOnMenuItemClickListener(onMenuItemClickListener != null ? new p131.MenuItemC2577.MenuItemOnMenuItemClickListenerC2582(onMenuItemClickListener) : null);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setShortcut(char c, char c2) {
        this.f11237.setShortcut(c, c2);
        return this;
    }

    @Override // android.view.MenuItem
    public void setShowAsAction(int i) {
        this.f11237.setShowAsAction(i);
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setShowAsActionFlags(int i) {
        this.f11237.setShowAsActionFlags(i);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setTitle(java.lang.CharSequence charSequence) {
        this.f11237.setTitle(charSequence);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setTitleCondensed(java.lang.CharSequence charSequence) {
        this.f11237.setTitleCondensed(charSequence);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setTooltipText(java.lang.CharSequence charSequence) {
        this.f11237.setTooltipText(charSequence);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setVisible(boolean z) {
        return this.f11237.setVisible(z);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m9292(boolean z) {
        try {
            if (this.f11238 == null) {
                this.f11238 = this.f11237.getClass().getDeclaredMethod("setExclusiveCheckable", java.lang.Boolean.TYPE);
            }
            this.f11238.invoke(this.f11237, java.lang.Boolean.valueOf(z));
        } catch (java.lang.Exception unused) {
        }
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setAlphabeticShortcut(char c, int i) {
        this.f11237.setAlphabeticShortcut(c, i);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setIcon(int i) {
        this.f11237.setIcon(i);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setNumericShortcut(char c, int i) {
        this.f11237.setNumericShortcut(c, i);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setShortcut(char c, char c2, int i, int i2) {
        this.f11237.setShortcut(c, c2, i, i2);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setTitle(int i) {
        this.f11237.setTitle(i);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setActionView(int i) {
        this.f11237.setActionView(i);
        android.view.View actionView = this.f11237.getActionView();
        if (actionView instanceof android.view.CollapsibleActionView) {
            this.f11237.setActionView(new p131.MenuItemC2577.C2579(actionView));
        }
        return this;
    }
}
