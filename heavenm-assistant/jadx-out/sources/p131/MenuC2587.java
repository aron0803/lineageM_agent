package p131;

/* JADX INFO: renamed from: 㿊.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class MenuC2587 extends p131.AbstractC2576 implements android.view.Menu {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p000.InterfaceMenuC0815 f11270;

    public MenuC2587(android.content.Context context, p000.InterfaceMenuC0815 interfaceMenuC0815) {
        super(context);
        if (interfaceMenuC0815 == null) {
            throw new java.lang.IllegalArgumentException("Wrapped Object can not be null.");
        }
        this.f11270 = interfaceMenuC0815;
    }

    @Override // android.view.Menu
    public android.view.MenuItem add(java.lang.CharSequence charSequence) {
        return m9287(this.f11270.add(charSequence));
    }

    @Override // android.view.Menu
    public int addIntentOptions(int i, int i2, int i3, android.content.ComponentName componentName, android.content.Intent[] intentArr, android.content.Intent intent, int i4, android.view.MenuItem[] menuItemArr) {
        android.view.MenuItem[] menuItemArr2 = menuItemArr != null ? new android.view.MenuItem[menuItemArr.length] : null;
        int iAddIntentOptions = this.f11270.addIntentOptions(i, i2, i3, componentName, intentArr, intent, i4, menuItemArr2);
        if (menuItemArr2 != null) {
            int length = menuItemArr2.length;
            for (int i5 = 0; i5 < length; i5++) {
                menuItemArr[i5] = m9287(menuItemArr2[i5]);
            }
        }
        return iAddIntentOptions;
    }

    @Override // android.view.Menu
    public android.view.SubMenu addSubMenu(java.lang.CharSequence charSequence) {
        return m9290(this.f11270.addSubMenu(charSequence));
    }

    @Override // android.view.Menu
    public void clear() {
        m9291();
        this.f11270.clear();
    }

    @Override // android.view.Menu
    public void close() {
        this.f11270.close();
    }

    @Override // android.view.Menu
    public android.view.MenuItem findItem(int i) {
        return m9287(this.f11270.findItem(i));
    }

    @Override // android.view.Menu
    public android.view.MenuItem getItem(int i) {
        return m9287(this.f11270.getItem(i));
    }

    @Override // android.view.Menu
    public boolean hasVisibleItems() {
        return this.f11270.hasVisibleItems();
    }

    @Override // android.view.Menu
    public boolean isShortcutKey(int i, android.view.KeyEvent keyEvent) {
        return this.f11270.isShortcutKey(i, keyEvent);
    }

    @Override // android.view.Menu
    public boolean performIdentifierAction(int i, int i2) {
        return this.f11270.performIdentifierAction(i, i2);
    }

    @Override // android.view.Menu
    public boolean performShortcut(int i, android.view.KeyEvent keyEvent, int i2) {
        return this.f11270.performShortcut(i, keyEvent, i2);
    }

    @Override // android.view.Menu
    public void removeGroup(int i) {
        m9288(i);
        this.f11270.removeGroup(i);
    }

    @Override // android.view.Menu
    public void removeItem(int i) {
        m9289(i);
        this.f11270.removeItem(i);
    }

    @Override // android.view.Menu
    public void setGroupCheckable(int i, boolean z, boolean z2) {
        this.f11270.setGroupCheckable(i, z, z2);
    }

    @Override // android.view.Menu
    public void setGroupEnabled(int i, boolean z) {
        this.f11270.setGroupEnabled(i, z);
    }

    @Override // android.view.Menu
    public void setGroupVisible(int i, boolean z) {
        this.f11270.setGroupVisible(i, z);
    }

    @Override // android.view.Menu
    public void setQwertyMode(boolean z) {
        this.f11270.setQwertyMode(z);
    }

    @Override // android.view.Menu
    public int size() {
        return this.f11270.size();
    }

    @Override // android.view.Menu
    public android.view.MenuItem add(int i) {
        return m9287(this.f11270.add(i));
    }

    @Override // android.view.Menu
    public android.view.SubMenu addSubMenu(int i) {
        return m9290(this.f11270.addSubMenu(i));
    }

    @Override // android.view.Menu
    public android.view.MenuItem add(int i, int i2, int i3, java.lang.CharSequence charSequence) {
        return m9287(this.f11270.add(i, i2, i3, charSequence));
    }

    @Override // android.view.Menu
    public android.view.SubMenu addSubMenu(int i, int i2, int i3, java.lang.CharSequence charSequence) {
        return m9290(this.f11270.addSubMenu(i, i2, i3, charSequence));
    }

    @Override // android.view.Menu
    public android.view.MenuItem add(int i, int i2, int i3, int i4) {
        return m9287(this.f11270.add(i, i2, i3, i4));
    }

    @Override // android.view.Menu
    public android.view.SubMenu addSubMenu(int i, int i2, int i3, int i4) {
        return m9290(this.f11270.addSubMenu(i, i2, i3, i4));
    }
}
