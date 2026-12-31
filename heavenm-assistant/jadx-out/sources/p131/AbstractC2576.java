package p131;

/* JADX INFO: renamed from: 㿊.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC2576 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p137.C2615<p000.InterfaceMenuItemC0813, android.view.MenuItem> f11234;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p137.C2615<p000.InterfaceSubMenuC0814, android.view.SubMenu> f11235;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.content.Context f11236;

    public AbstractC2576(android.content.Context context) {
        this.f11236 = context;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.view.MenuItem m9287(android.view.MenuItem menuItem) {
        if (!(menuItem instanceof p000.InterfaceMenuItemC0813)) {
            return menuItem;
        }
        p000.InterfaceMenuItemC0813 interfaceMenuItemC0813 = (p000.InterfaceMenuItemC0813) menuItem;
        if (this.f11234 == null) {
            this.f11234 = new p137.C2615<>();
        }
        android.view.MenuItem menuItem2 = this.f11234.get(menuItem);
        if (menuItem2 != null) {
            return menuItem2;
        }
        p131.MenuItemC2577 menuItemC2577 = new p131.MenuItemC2577(this.f11236, interfaceMenuItemC0813);
        this.f11234.put(interfaceMenuItemC0813, menuItemC2577);
        return menuItemC2577;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final void m9288(int i) {
        if (this.f11234 == null) {
            return;
        }
        int i2 = 0;
        while (i2 < this.f11234.size()) {
            if (this.f11234.m9390(i2).getGroupId() == i) {
                this.f11234.m9395(i2);
                i2--;
            }
            i2++;
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final void m9289(int i) {
        if (this.f11234 == null) {
            return;
        }
        for (int i2 = 0; i2 < this.f11234.size(); i2++) {
            if (this.f11234.m9390(i2).getItemId() == i) {
                this.f11234.m9395(i2);
                return;
            }
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final android.view.SubMenu m9290(android.view.SubMenu subMenu) {
        if (!(subMenu instanceof p000.InterfaceSubMenuC0814)) {
            return subMenu;
        }
        p000.InterfaceSubMenuC0814 interfaceSubMenuC0814 = (p000.InterfaceSubMenuC0814) subMenu;
        if (this.f11235 == null) {
            this.f11235 = new p137.C2615<>();
        }
        android.view.SubMenu subMenu2 = this.f11235.get(interfaceSubMenuC0814);
        if (subMenu2 != null) {
            return subMenu2;
        }
        p131.SubMenuC2585 subMenuC2585 = new p131.SubMenuC2585(this.f11236, interfaceSubMenuC0814);
        this.f11235.put(interfaceSubMenuC0814, subMenuC2585);
        return subMenuC2585;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final void m9291() {
        p137.C2615<p000.InterfaceMenuItemC0813, android.view.MenuItem> c2615 = this.f11234;
        if (c2615 != null) {
            c2615.clear();
        }
        p137.C2615<p000.InterfaceSubMenuC0814, android.view.SubMenu> c2616 = this.f11235;
        if (c2616 != null) {
            c2616.clear();
        }
    }
}
