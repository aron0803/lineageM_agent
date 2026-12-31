package p131;

/* JADX INFO: renamed from: 㿊.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class SubMenuC2585 extends p131.MenuC2587 implements android.view.SubMenu {

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p000.InterfaceSubMenuC0814 f11268;

    public SubMenuC2585(android.content.Context context, p000.InterfaceSubMenuC0814 interfaceSubMenuC0814) {
        super(context, interfaceSubMenuC0814);
        this.f11268 = interfaceSubMenuC0814;
    }

    @Override // android.view.SubMenu
    public void clearHeader() {
        this.f11268.clearHeader();
    }

    @Override // android.view.SubMenu
    public android.view.MenuItem getItem() {
        return m9287(this.f11268.getItem());
    }

    @Override // android.view.SubMenu
    public android.view.SubMenu setHeaderIcon(int i) {
        this.f11268.setHeaderIcon(i);
        return this;
    }

    @Override // android.view.SubMenu
    public android.view.SubMenu setHeaderTitle(int i) {
        this.f11268.setHeaderTitle(i);
        return this;
    }

    @Override // android.view.SubMenu
    public android.view.SubMenu setHeaderView(android.view.View view) {
        this.f11268.setHeaderView(view);
        return this;
    }

    @Override // android.view.SubMenu
    public android.view.SubMenu setIcon(int i) {
        this.f11268.setIcon(i);
        return this;
    }

    @Override // android.view.SubMenu
    public android.view.SubMenu setHeaderIcon(android.graphics.drawable.Drawable drawable) {
        this.f11268.setHeaderIcon(drawable);
        return this;
    }

    @Override // android.view.SubMenu
    public android.view.SubMenu setHeaderTitle(java.lang.CharSequence charSequence) {
        this.f11268.setHeaderTitle(charSequence);
        return this;
    }

    @Override // android.view.SubMenu
    public android.view.SubMenu setIcon(android.graphics.drawable.Drawable drawable) {
        this.f11268.setIcon(drawable);
        return this;
    }
}
