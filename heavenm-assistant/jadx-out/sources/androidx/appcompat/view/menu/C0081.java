package androidx.appcompat.view.menu;

/* JADX INFO: renamed from: androidx.appcompat.view.menu.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C0081 implements p000.InterfaceMenuItemC0813 {

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public int f342;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public char f343;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public java.lang.Runnable f345;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public java.lang.CharSequence f346;

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public android.view.MenuItem.OnActionExpandListener f347;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.SubMenuC0087 f349;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0090 f351;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final int f352;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final int f354;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public java.lang.CharSequence f355;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final int f357;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public java.lang.CharSequence f358;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public android.content.Intent f361;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final int f364;

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public p116.AbstractC2410 f365;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f366;

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public android.view.ContextMenu.ContextMenuInfo f367;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public android.view.MenuItem.OnMenuItemClickListener f368;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public char f369;

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public android.view.View f371;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.lang.CharSequence f372;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int f350 = 4096;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int f363 = 4096;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public int f370 = 0;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public android.content.res.ColorStateList f360 = null;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public android.graphics.PorterDuff.Mode f362 = null;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public boolean f353 = false;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public boolean f356 = false;

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public boolean f348 = false;

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public int f344 = 16;

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public boolean f359 = false;

    /* JADX INFO: renamed from: androidx.appcompat.view.menu.㫗$Ⲩ, reason: contains not printable characters */
    public class C0082 implements p116.AbstractC2410.InterfaceC2411 {
        public C0082() {
        }

        @Override // p116.AbstractC2410.InterfaceC2411
        public void onActionProviderVisibilityChanged(boolean z) {
            androidx.appcompat.view.menu.C0081 c0081 = androidx.appcompat.view.menu.C0081.this;
            c0081.f351.m365(c0081);
        }
    }

    public C0081(androidx.appcompat.view.menu.C0090 c0090, int i, int i2, int i3, int i4, java.lang.CharSequence charSequence, int i5) {
        this.f351 = c0090;
        this.f357 = i2;
        this.f352 = i;
        this.f354 = i3;
        this.f364 = i4;
        this.f372 = charSequence;
        this.f342 = i5;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static void m301(java.lang.StringBuilder sb, int i, int i2, java.lang.String str) {
        if ((i & i2) == i2) {
            sb.append(str);
        }
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public boolean collapseActionView() {
        if ((this.f342 & 8) == 0) {
            return false;
        }
        if (this.f371 == null) {
            return true;
        }
        android.view.MenuItem.OnActionExpandListener onActionExpandListener = this.f347;
        if (onActionExpandListener == null || onActionExpandListener.onMenuItemActionCollapse(this)) {
            return this.f351.mo337(this);
        }
        return false;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public boolean expandActionView() {
        if (!m325()) {
            return false;
        }
        android.view.MenuItem.OnActionExpandListener onActionExpandListener = this.f347;
        if (onActionExpandListener == null || onActionExpandListener.onMenuItemActionExpand(this)) {
            return this.f351.mo341(this);
        }
        return false;
    }

    @Override // android.view.MenuItem
    public android.view.ActionProvider getActionProvider() {
        throw new java.lang.UnsupportedOperationException("This is not supported, use MenuItemCompat.getActionProvider()");
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public android.view.View getActionView() {
        android.view.View view = this.f371;
        if (view != null) {
            return view;
        }
        p116.AbstractC2410 abstractC2410 = this.f365;
        if (abstractC2410 == null) {
            return null;
        }
        android.view.View viewMo8640 = abstractC2410.mo8640(this);
        this.f371 = viewMo8640;
        return viewMo8640;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public int getAlphabeticModifiers() {
        return this.f363;
    }

    @Override // android.view.MenuItem
    public char getAlphabeticShortcut() {
        return this.f369;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public java.lang.CharSequence getContentDescription() {
        return this.f346;
    }

    @Override // android.view.MenuItem
    public int getGroupId() {
        return this.f352;
    }

    @Override // android.view.MenuItem
    public android.graphics.drawable.Drawable getIcon() {
        android.graphics.drawable.Drawable drawable = this.f366;
        if (drawable != null) {
            return m328(drawable);
        }
        if (this.f370 == 0) {
            return null;
        }
        android.graphics.drawable.Drawable drawableM4338 = p002.C0824.m4338(this.f351.m380(), this.f370);
        this.f370 = 0;
        this.f366 = drawableM4338;
        return m328(drawableM4338);
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public android.content.res.ColorStateList getIconTintList() {
        return this.f360;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public android.graphics.PorterDuff.Mode getIconTintMode() {
        return this.f362;
    }

    @Override // android.view.MenuItem
    public android.content.Intent getIntent() {
        return this.f361;
    }

    @Override // android.view.MenuItem
    @android.view.ViewDebug.CapturedViewProperty
    public int getItemId() {
        return this.f357;
    }

    @Override // android.view.MenuItem
    public android.view.ContextMenu.ContextMenuInfo getMenuInfo() {
        return this.f367;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public int getNumericModifiers() {
        return this.f350;
    }

    @Override // android.view.MenuItem
    public char getNumericShortcut() {
        return this.f343;
    }

    @Override // android.view.MenuItem
    public int getOrder() {
        return this.f354;
    }

    @Override // android.view.MenuItem
    public android.view.SubMenu getSubMenu() {
        return this.f349;
    }

    @Override // android.view.MenuItem
    @android.view.ViewDebug.CapturedViewProperty
    public java.lang.CharSequence getTitle() {
        return this.f372;
    }

    @Override // android.view.MenuItem
    public java.lang.CharSequence getTitleCondensed() {
        java.lang.CharSequence charSequence = this.f355;
        return charSequence != null ? charSequence : this.f372;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public java.lang.CharSequence getTooltipText() {
        return this.f358;
    }

    @Override // android.view.MenuItem
    public boolean hasSubMenu() {
        return this.f349 != null;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public boolean isActionViewExpanded() {
        return this.f359;
    }

    @Override // android.view.MenuItem
    public boolean isCheckable() {
        return (this.f344 & 1) == 1;
    }

    @Override // android.view.MenuItem
    public boolean isChecked() {
        return (this.f344 & 2) == 2;
    }

    @Override // android.view.MenuItem
    public boolean isEnabled() {
        return (this.f344 & 16) != 0;
    }

    @Override // android.view.MenuItem
    public boolean isVisible() {
        p116.AbstractC2410 abstractC2410 = this.f365;
        if (abstractC2410 == null || !abstractC2410.mo8639()) {
            return (this.f344 & 8) == 0;
        }
        return (this.f344 & 8) == 0 && this.f365.mo8635();
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setActionProvider(android.view.ActionProvider actionProvider) {
        throw new java.lang.UnsupportedOperationException("This is not supported, use MenuItemCompat.setActionProvider()");
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setAlphabeticShortcut(char c) {
        if (this.f369 == c) {
            return this;
        }
        this.f369 = java.lang.Character.toLowerCase(c);
        this.f351.m355(false);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setCheckable(boolean z) {
        int i = this.f344;
        int i2 = (z ? 1 : 0) | (i & (-2));
        this.f344 = i2;
        if (i != i2) {
            this.f351.m355(false);
        }
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setChecked(boolean z) {
        if ((this.f344 & 4) != 0) {
            this.f351.m382(this);
            return this;
        }
        m317(z);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setEnabled(boolean z) {
        if (z) {
            this.f344 |= 16;
        } else {
            this.f344 &= -17;
        }
        this.f351.m355(false);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setIcon(android.graphics.drawable.Drawable drawable) {
        this.f370 = 0;
        this.f366 = drawable;
        this.f348 = true;
        this.f351.m355(false);
        return this;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public android.view.MenuItem setIconTintList(android.content.res.ColorStateList colorStateList) {
        this.f360 = colorStateList;
        this.f353 = true;
        this.f348 = true;
        this.f351.m355(false);
        return this;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public android.view.MenuItem setIconTintMode(android.graphics.PorterDuff.Mode mode) {
        this.f362 = mode;
        this.f356 = true;
        this.f348 = true;
        this.f351.m355(false);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setIntent(android.content.Intent intent) {
        this.f361 = intent;
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setNumericShortcut(char c) {
        if (this.f343 == c) {
            return this;
        }
        this.f343 = c;
        this.f351.m355(false);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setOnActionExpandListener(android.view.MenuItem.OnActionExpandListener onActionExpandListener) {
        this.f347 = onActionExpandListener;
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setOnMenuItemClickListener(android.view.MenuItem.OnMenuItemClickListener onMenuItemClickListener) {
        this.f368 = onMenuItemClickListener;
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setShortcut(char c, char c2) {
        this.f343 = c;
        this.f369 = java.lang.Character.toLowerCase(c2);
        this.f351.m355(false);
        return this;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public void setShowAsAction(int i) {
        int i2 = i & 3;
        if (i2 != 0 && i2 != 1 && i2 != 2) {
            throw new java.lang.IllegalArgumentException("SHOW_AS_ACTION_ALWAYS, SHOW_AS_ACTION_IF_ROOM, and SHOW_AS_ACTION_NEVER are mutually exclusive.");
        }
        this.f342 = i;
        this.f351.m378(this);
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setTitle(java.lang.CharSequence charSequence) {
        this.f372 = charSequence;
        this.f351.m355(false);
        androidx.appcompat.view.menu.SubMenuC0087 subMenuC0087 = this.f349;
        if (subMenuC0087 != null) {
            subMenuC0087.setHeaderTitle(charSequence);
        }
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setTitleCondensed(java.lang.CharSequence charSequence) {
        this.f355 = charSequence;
        this.f351.m355(false);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setVisible(boolean z) {
        if (m304(z)) {
            this.f351.m365(this);
        }
        return this;
    }

    public java.lang.String toString() {
        java.lang.CharSequence charSequence = this.f372;
        if (charSequence != null) {
            return charSequence.toString();
        }
        return null;
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public boolean m302() {
        return this.f351.m389();
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public java.lang.String m303() {
        char cM319 = m319();
        if (cM319 == 0) {
            return "";
        }
        android.content.res.Resources resources = this.f351.m380().getResources();
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        if (android.view.ViewConfiguration.get(this.f351.m380()).hasPermanentMenuKey()) {
            sb.append(resources.getString(p078.C1683.f8450));
        }
        int i = this.f351.mo339() ? this.f363 : this.f350;
        m301(sb, i, 65536, resources.getString(p078.C1683.f8449));
        m301(sb, i, 4096, resources.getString(p078.C1683.f8446));
        m301(sb, i, 2, resources.getString(p078.C1683.f8445));
        m301(sb, i, 1, resources.getString(p078.C1683.f8443));
        m301(sb, i, 4, resources.getString(p078.C1683.f8453));
        m301(sb, i, 8, resources.getString(p078.C1683.f8447));
        if (cM319 == '\b') {
            sb.append(resources.getString(p078.C1683.f8451));
        } else if (cM319 == '\n') {
            sb.append(resources.getString(p078.C1683.f8454));
        } else if (cM319 != ' ') {
            sb.append(cM319);
        } else {
            sb.append(resources.getString(p078.C1683.f8444));
        }
        return sb.toString();
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public boolean m304(boolean z) {
        int i = this.f344;
        int i2 = (z ? 0 : 8) | (i & (-9));
        this.f344 = i2;
        return i != i2;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p000.InterfaceMenuItemC0813 setActionView(int i) {
        android.content.Context contextM380 = this.f351.m380();
        setActionView(android.view.LayoutInflater.from(contextM380).inflate(i, (android.view.ViewGroup) new android.widget.LinearLayout(contextM380), false));
        return this;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public void m306(boolean z) {
        this.f359 = z;
        this.f351.m355(false);
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public void m307(androidx.appcompat.view.menu.SubMenuC0087 subMenuC0087) {
        this.f349 = subMenuC0087;
        subMenuC0087.setHeaderTitle(getTitle());
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean m308() {
        return (this.f342 & 2) == 2;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public java.lang.CharSequence m309(androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089 interfaceC0089) {
        return (interfaceC0089 == null || !interfaceC0089.mo224()) ? getTitle() : getTitleCondensed();
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean m310() {
        return (this.f342 & 1) == 1;
    }

    @Override // p000.InterfaceMenuItemC0813
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p116.AbstractC2410 mo311() {
        return this.f365;
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public void m312(android.view.ContextMenu.ContextMenuInfo contextMenuInfo) {
        this.f367 = contextMenuInfo;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m313() {
        this.f351.m378(this);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int m314() {
        return this.f364;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p000.InterfaceMenuItemC0813 setShowAsActionFlags(int i) {
        setShowAsAction(i);
        return this;
    }

    @Override // p000.InterfaceMenuItemC0813
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p000.InterfaceMenuItemC0813 mo316(p116.AbstractC2410 abstractC2410) {
        p116.AbstractC2410 abstractC2411 = this.f365;
        if (abstractC2411 != null) {
            abstractC2411.m8633();
        }
        this.f371 = null;
        this.f365 = abstractC2410;
        this.f351.m355(true);
        p116.AbstractC2410 abstractC2412 = this.f365;
        if (abstractC2412 != null) {
            abstractC2412.mo8641(new androidx.appcompat.view.menu.C0081.C0082());
        }
        return this;
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void m317(boolean z) {
        int i = this.f344;
        int i2 = (z ? 2 : 0) | (i & (-3));
        this.f344 = i2;
        if (i != i2) {
            this.f351.m355(false);
        }
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public void m318(boolean z) {
        this.f344 = (z ? 4 : 0) | (this.f344 & (-5));
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public char m319() {
        return this.f351.mo339() ? this.f369 : this.f343;
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public void m320(boolean z) {
        if (z) {
            this.f344 |= 32;
        } else {
            this.f344 &= -33;
        }
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public boolean m321() {
        android.view.MenuItem.OnMenuItemClickListener onMenuItemClickListener = this.f368;
        if (onMenuItemClickListener != null && onMenuItemClickListener.onMenuItemClick(this)) {
            return true;
        }
        androidx.appcompat.view.menu.C0090 c0090 = this.f351;
        if (c0090.mo334(c0090, this)) {
            return true;
        }
        java.lang.Runnable runnable = this.f345;
        if (runnable != null) {
            runnable.run();
            return true;
        }
        if (this.f361 != null) {
            try {
                this.f351.m380().startActivity(this.f361);
                return true;
            } catch (android.content.ActivityNotFoundException unused) {
            }
        }
        p116.AbstractC2410 abstractC2410 = this.f365;
        return abstractC2410 != null && abstractC2410.mo8642();
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public boolean m322() {
        return (this.f342 & 4) == 4;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean m323() {
        return (this.f344 & 32) == 32;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p000.InterfaceMenuItemC0813 setActionView(android.view.View view) {
        int i;
        this.f371 = view;
        this.f365 = null;
        if (view != null && view.getId() == -1 && (i = this.f357) > 0) {
            view.setId(i);
        }
        this.f351.m378(this);
        return this;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean m325() {
        p116.AbstractC2410 abstractC2410;
        if ((this.f342 & 8) != 0) {
            if (this.f371 == null && (abstractC2410 = this.f365) != null) {
                this.f371 = abstractC2410.mo8640(this);
            }
            if (this.f371 != null) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public boolean m326() {
        return (this.f344 & 4) != 0;
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public boolean m327() {
        return this.f351.mo336() && m319() != 0;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final android.graphics.drawable.Drawable m328(android.graphics.drawable.Drawable drawable) {
        if (drawable != null && this.f348 && (this.f353 || this.f356)) {
            drawable = p003.C0826.m4351(drawable).mutate();
            if (this.f353) {
                p003.C0826.m4343(drawable, this.f360);
            }
            if (this.f356) {
                p003.C0826.m4352(drawable, this.f362);
            }
            this.f348 = false;
        }
        return drawable;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public p000.InterfaceMenuItemC0813 setContentDescription(java.lang.CharSequence charSequence) {
        this.f346 = charSequence;
        this.f351.m355(false);
        return this;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public p000.InterfaceMenuItemC0813 setTooltipText(java.lang.CharSequence charSequence) {
        this.f358 = charSequence;
        this.f351.m355(false);
        return this;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public android.view.MenuItem setAlphabeticShortcut(char c, int i) {
        if (this.f369 == c && this.f363 == i) {
            return this;
        }
        this.f369 = java.lang.Character.toLowerCase(c);
        this.f363 = android.view.KeyEvent.normalizeMetaState(i);
        this.f351.m355(false);
        return this;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public android.view.MenuItem setNumericShortcut(char c, int i) {
        if (this.f343 == c && this.f350 == i) {
            return this;
        }
        this.f343 = c;
        this.f350 = android.view.KeyEvent.normalizeMetaState(i);
        this.f351.m355(false);
        return this;
    }

    @Override // p000.InterfaceMenuItemC0813, android.view.MenuItem
    public android.view.MenuItem setShortcut(char c, char c2, int i, int i2) {
        this.f343 = c;
        this.f350 = android.view.KeyEvent.normalizeMetaState(i);
        this.f369 = java.lang.Character.toLowerCase(c2);
        this.f363 = android.view.KeyEvent.normalizeMetaState(i2);
        this.f351.m355(false);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setIcon(int i) {
        this.f366 = null;
        this.f370 = i;
        this.f348 = true;
        this.f351.m355(false);
        return this;
    }

    @Override // android.view.MenuItem
    public android.view.MenuItem setTitle(int i) {
        return setTitle(this.f351.m380().getString(i));
    }
}
