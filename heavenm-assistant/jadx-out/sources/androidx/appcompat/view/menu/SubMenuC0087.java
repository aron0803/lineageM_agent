package androidx.appcompat.view.menu;

/* JADX INFO: renamed from: androidx.appcompat.view.menu.㿊, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class SubMenuC0087 extends androidx.appcompat.view.menu.C0090 implements android.view.SubMenu {

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0081 f403;

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0090 f404;

    public SubMenuC0087(android.content.Context context, androidx.appcompat.view.menu.C0090 c0090, androidx.appcompat.view.menu.C0081 c0081) {
        super(context);
        this.f404 = c0090;
        this.f403 = c0081;
    }

    @Override // android.view.SubMenu
    public android.view.MenuItem getItem() {
        return this.f403;
    }

    @Override // androidx.appcompat.view.menu.C0090, android.view.Menu
    public void setGroupDividerEnabled(boolean z) {
        this.f404.setGroupDividerEnabled(z);
    }

    @Override // android.view.SubMenu
    public android.view.SubMenu setHeaderIcon(android.graphics.drawable.Drawable drawable) {
        return (android.view.SubMenu) super.m363(drawable);
    }

    @Override // android.view.SubMenu
    public android.view.SubMenu setHeaderTitle(java.lang.CharSequence charSequence) {
        return (android.view.SubMenu) super.m361(charSequence);
    }

    @Override // android.view.SubMenu
    public android.view.SubMenu setHeaderView(android.view.View view) {
        return (android.view.SubMenu) super.m358(view);
    }

    @Override // android.view.SubMenu
    public android.view.SubMenu setIcon(android.graphics.drawable.Drawable drawable) {
        this.f403.setIcon(drawable);
        return this;
    }

    @Override // androidx.appcompat.view.menu.C0090, android.view.Menu
    public void setQwertyMode(boolean z) {
        this.f404.setQwertyMode(z);
    }

    @Override // androidx.appcompat.view.menu.C0090
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean mo334(androidx.appcompat.view.menu.C0090 c0090, android.view.MenuItem menuItem) {
        return super.mo334(c0090, menuItem) || this.f404.mo334(c0090, menuItem);
    }

    /* JADX INFO: renamed from: ࠇ, reason: contains not printable characters */
    public android.view.Menu m335() {
        return this.f404;
    }

    @Override // androidx.appcompat.view.menu.C0090
    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public boolean mo336() {
        return this.f404.mo336();
    }

    @Override // androidx.appcompat.view.menu.C0090
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean mo337(androidx.appcompat.view.menu.C0081 c0081) {
        return this.f404.mo337(c0081);
    }

    @Override // androidx.appcompat.view.menu.C0090
    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0090 mo338() {
        return this.f404.mo338();
    }

    @Override // androidx.appcompat.view.menu.C0090
    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public boolean mo339() {
        return this.f404.mo339();
    }

    @Override // androidx.appcompat.view.menu.C0090
    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public java.lang.String mo340() {
        androidx.appcompat.view.menu.C0081 c0081 = this.f403;
        int itemId = c0081 != null ? c0081.getItemId() : 0;
        if (itemId == 0) {
            return null;
        }
        return super.mo340() + ":" + itemId;
    }

    @Override // androidx.appcompat.view.menu.C0090
    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public boolean mo341(androidx.appcompat.view.menu.C0081 c0081) {
        return this.f404.mo341(c0081);
    }

    @Override // androidx.appcompat.view.menu.C0090
    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public boolean mo342() {
        return this.f404.mo342();
    }

    @Override // androidx.appcompat.view.menu.C0090
    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public void mo343(androidx.appcompat.view.menu.C0090.InterfaceC0092 interfaceC0092) {
        this.f404.mo343(interfaceC0092);
    }

    @Override // android.view.SubMenu
    public android.view.SubMenu setHeaderIcon(int i) {
        return (android.view.SubMenu) super.m348(i);
    }

    @Override // android.view.SubMenu
    public android.view.SubMenu setHeaderTitle(int i) {
        return (android.view.SubMenu) super.m368(i);
    }

    @Override // android.view.SubMenu
    public android.view.SubMenu setIcon(int i) {
        this.f403.setIcon(i);
        return this;
    }
}
