package androidx.appcompat.view.menu;

/* JADX INFO: renamed from: androidx.appcompat.view.menu.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0090 implements p000.InterfaceMenuC0815 {

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public static final int[] f405 = {1, 4, 5, 3, 2, 0};

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public boolean f406;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public android.view.View f409;

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0081 f411;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f412;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public java.lang.CharSequence f414;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.content.res.Resources f415;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean f417;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.content.Context f420;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean f426;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public android.view.ContextMenu.ContextMenuInfo f430;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0090.InterfaceC0092 f431;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public int f427 = 0;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public boolean f428 = false;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public boolean f410 = false;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public boolean f421 = false;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public boolean f422 = false;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public boolean f424 = false;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public java.util.ArrayList<androidx.appcompat.view.menu.C0081> f416 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public java.util.concurrent.CopyOnWriteArrayList<java.lang.ref.WeakReference<androidx.appcompat.view.menu.InterfaceC0069>> f419 = new java.util.concurrent.CopyOnWriteArrayList<>();

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public boolean f408 = false;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public java.util.ArrayList<androidx.appcompat.view.menu.C0081> f418 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public java.util.ArrayList<androidx.appcompat.view.menu.C0081> f423 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean f407 = true;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public java.util.ArrayList<androidx.appcompat.view.menu.C0081> f413 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public java.util.ArrayList<androidx.appcompat.view.menu.C0081> f429 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public boolean f425 = true;

    /* JADX INFO: renamed from: androidx.appcompat.view.menu.䊌$ᡋ, reason: contains not printable characters */
    public interface InterfaceC0091 {
        /* JADX INFO: renamed from: Ⲩ */
        boolean mo233(androidx.appcompat.view.menu.C0081 c0081);
    }

    /* JADX INFO: renamed from: androidx.appcompat.view.menu.䊌$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC0092 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        void mo391(androidx.appcompat.view.menu.C0090 c0090);

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        boolean mo392(androidx.appcompat.view.menu.C0090 c0090, android.view.MenuItem menuItem);
    }

    public C0090(android.content.Context context) {
        this.f420 = context;
        this.f415 = context.getResources();
        m377(true);
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static int m344(java.util.ArrayList<androidx.appcompat.view.menu.C0081> arrayList, int i) {
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            if (arrayList.get(size).m314() <= i) {
                return size + 1;
            }
        }
        return 0;
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public static int m345(int i) {
        int i2 = ((-65536) & i) >> 16;
        if (i2 >= 0) {
            int[] iArr = f405;
            if (i2 < iArr.length) {
                return (i & 65535) | (iArr[i2] << 16);
            }
        }
        throw new java.lang.IllegalArgumentException("order does not contain a valid category.");
    }

    @Override // android.view.Menu
    public android.view.MenuItem add(java.lang.CharSequence charSequence) {
        return m372(0, 0, 0, charSequence);
    }

    @Override // android.view.Menu
    public int addIntentOptions(int i, int i2, int i3, android.content.ComponentName componentName, android.content.Intent[] intentArr, android.content.Intent intent, int i4, android.view.MenuItem[] menuItemArr) {
        int i5;
        android.content.pm.PackageManager packageManager = this.f420.getPackageManager();
        java.util.List<android.content.pm.ResolveInfo> listQueryIntentActivityOptions = packageManager.queryIntentActivityOptions(componentName, intentArr, intent, 0);
        int size = listQueryIntentActivityOptions != null ? listQueryIntentActivityOptions.size() : 0;
        if ((i4 & 1) == 0) {
            removeGroup(i);
        }
        for (int i6 = 0; i6 < size; i6++) {
            android.content.pm.ResolveInfo resolveInfo = listQueryIntentActivityOptions.get(i6);
            int i7 = resolveInfo.specificIndex;
            android.content.Intent intent2 = new android.content.Intent(i7 < 0 ? intent : intentArr[i7]);
            android.content.pm.ActivityInfo activityInfo = resolveInfo.activityInfo;
            intent2.setComponent(new android.content.ComponentName(activityInfo.applicationInfo.packageName, activityInfo.name));
            android.view.MenuItem intent3 = add(i, i2, i3, resolveInfo.loadLabel(packageManager)).setIcon(resolveInfo.loadIcon(packageManager)).setIntent(intent2);
            if (menuItemArr != null && (i5 = resolveInfo.specificIndex) >= 0) {
                menuItemArr[i5] = intent3;
            }
        }
        return size;
    }

    @Override // android.view.Menu
    public android.view.SubMenu addSubMenu(java.lang.CharSequence charSequence) {
        return addSubMenu(0, 0, 0, charSequence);
    }

    @Override // android.view.Menu
    public void clear() {
        androidx.appcompat.view.menu.C0081 c0081 = this.f411;
        if (c0081 != null) {
            mo337(c0081);
        }
        this.f418.clear();
        m355(true);
    }

    public void clearHeader() {
        this.f412 = null;
        this.f414 = null;
        this.f409 = null;
        m355(false);
    }

    @Override // android.view.Menu
    public void close() {
        m390(true);
    }

    @Override // android.view.Menu
    public android.view.MenuItem findItem(int i) {
        android.view.MenuItem menuItemFindItem;
        int size = size();
        for (int i2 = 0; i2 < size; i2++) {
            androidx.appcompat.view.menu.C0081 c0081 = this.f418.get(i2);
            if (c0081.getItemId() == i) {
                return c0081;
            }
            if (c0081.hasSubMenu() && (menuItemFindItem = c0081.getSubMenu().findItem(i)) != null) {
                return menuItemFindItem;
            }
        }
        return null;
    }

    @Override // android.view.Menu
    public android.view.MenuItem getItem(int i) {
        return this.f418.get(i);
    }

    @Override // android.view.Menu
    public boolean hasVisibleItems() {
        if (this.f406) {
            return true;
        }
        int size = size();
        for (int i = 0; i < size; i++) {
            if (this.f418.get(i).isVisible()) {
                return true;
            }
        }
        return false;
    }

    @Override // android.view.Menu
    public boolean isShortcutKey(int i, android.view.KeyEvent keyEvent) {
        return m349(i, keyEvent) != null;
    }

    @Override // android.view.Menu
    public boolean performIdentifierAction(int i, int i2) {
        return m357(findItem(i), i2);
    }

    @Override // android.view.Menu
    public boolean performShortcut(int i, android.view.KeyEvent keyEvent, int i2) {
        androidx.appcompat.view.menu.C0081 c0081M349 = m349(i, keyEvent);
        boolean zM357 = c0081M349 != null ? m357(c0081M349, i2) : false;
        if ((i2 & 2) != 0) {
            m390(true);
        }
        return zM357;
    }

    @Override // android.view.Menu
    public void removeGroup(int i) {
        int iM383 = m383(i);
        if (iM383 >= 0) {
            int size = this.f418.size() - iM383;
            int i2 = 0;
            while (true) {
                int i3 = i2 + 1;
                if (i2 >= size || this.f418.get(iM383).getGroupId() != i) {
                    break;
                }
                m369(iM383, false);
                i2 = i3;
            }
            m355(true);
        }
    }

    @Override // android.view.Menu
    public void removeItem(int i) {
        m369(m359(i), true);
    }

    @Override // android.view.Menu
    public void setGroupCheckable(int i, boolean z, boolean z2) {
        int size = this.f418.size();
        for (int i2 = 0; i2 < size; i2++) {
            androidx.appcompat.view.menu.C0081 c0081 = this.f418.get(i2);
            if (c0081.getGroupId() == i) {
                c0081.m318(z2);
                c0081.setCheckable(z);
            }
        }
    }

    @Override // android.view.Menu
    public void setGroupDividerEnabled(boolean z) {
        this.f408 = z;
    }

    @Override // android.view.Menu
    public void setGroupEnabled(int i, boolean z) {
        int size = this.f418.size();
        for (int i2 = 0; i2 < size; i2++) {
            androidx.appcompat.view.menu.C0081 c0081 = this.f418.get(i2);
            if (c0081.getGroupId() == i) {
                c0081.setEnabled(z);
            }
        }
    }

    @Override // android.view.Menu
    public void setGroupVisible(int i, boolean z) {
        int size = this.f418.size();
        boolean z2 = false;
        for (int i2 = 0; i2 < size; i2++) {
            androidx.appcompat.view.menu.C0081 c0081 = this.f418.get(i2);
            if (c0081.getGroupId() == i && c0081.m304(z)) {
                z2 = true;
            }
        }
        if (z2) {
            m355(true);
        }
    }

    @Override // android.view.Menu
    public void setQwertyMode(boolean z) {
        this.f417 = z;
        m355(false);
    }

    @Override // android.view.Menu
    public int size() {
        return this.f418.size();
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public java.util.ArrayList<androidx.appcompat.view.menu.C0081> m346() {
        m352();
        return this.f429;
    }

    /* JADX INFO: renamed from: Խ */
    public boolean mo334(androidx.appcompat.view.menu.C0090 c0090, android.view.MenuItem menuItem) {
        androidx.appcompat.view.menu.C0090.InterfaceC0092 interfaceC0092 = this.f431;
        return interfaceC0092 != null && interfaceC0092.mo392(c0090, menuItem);
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public android.view.View m347() {
        return this.f409;
    }

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0090 m348(int i) {
        m375(0, null, i, null, null);
        return this;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0081 m349(int i, android.view.KeyEvent keyEvent) {
        java.util.ArrayList<androidx.appcompat.view.menu.C0081> arrayList = this.f416;
        arrayList.clear();
        m385(arrayList, i, keyEvent);
        if (arrayList.isEmpty()) {
            return null;
        }
        int metaState = keyEvent.getMetaState();
        android.view.KeyCharacterMap.KeyData keyData = new android.view.KeyCharacterMap.KeyData();
        keyEvent.getKeyData(keyData);
        int size = arrayList.size();
        if (size == 1) {
            return arrayList.get(0);
        }
        boolean zMo339 = mo339();
        for (int i2 = 0; i2 < size; i2++) {
            androidx.appcompat.view.menu.C0081 c0081 = arrayList.get(i2);
            char alphabeticShortcut = zMo339 ? c0081.getAlphabeticShortcut() : c0081.getNumericShortcut();
            char[] cArr = keyData.meta;
            if ((alphabeticShortcut == cArr[0] && (metaState & 2) == 0) || ((alphabeticShortcut == cArr[2] && (metaState & 2) != 0) || (zMo339 && alphabeticShortcut == '\b' && i == 67))) {
                return c0081;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public void m350(android.os.Bundle bundle) {
        int size = size();
        android.util.SparseArray<? extends android.os.Parcelable> sparseArray = null;
        for (int i = 0; i < size; i++) {
            android.view.MenuItem item = getItem(i);
            android.view.View actionView = item.getActionView();
            if (actionView != null && actionView.getId() != -1) {
                if (sparseArray == null) {
                    sparseArray = new android.util.SparseArray<>();
                }
                actionView.saveHierarchyState(sparseArray);
                if (item.isActionViewExpanded()) {
                    bundle.putInt("android:menu:expandedactionview", item.getItemId());
                }
            }
            if (item.hasSubMenu()) {
                ((androidx.appcompat.view.menu.SubMenuC0087) item.getSubMenu()).m350(bundle);
            }
        }
        if (sparseArray != null) {
            bundle.putSparseParcelableArray(mo340(), sparseArray);
        }
    }

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public void m351(androidx.appcompat.view.menu.InterfaceC0069 interfaceC0069) {
        for (java.lang.ref.WeakReference<androidx.appcompat.view.menu.InterfaceC0069> weakReference : this.f419) {
            androidx.appcompat.view.menu.InterfaceC0069 interfaceC00610 = weakReference.get();
            if (interfaceC00610 == null || interfaceC00610 == interfaceC0069) {
                this.f419.remove(weakReference);
            }
        }
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public void m352() {
        java.util.ArrayList<androidx.appcompat.view.menu.C0081> arrayListM384 = m384();
        if (this.f425) {
            boolean zMo258 = false;
            for (java.lang.ref.WeakReference<androidx.appcompat.view.menu.InterfaceC0069> weakReference : this.f419) {
                androidx.appcompat.view.menu.InterfaceC0069 interfaceC0069 = weakReference.get();
                if (interfaceC0069 == null) {
                    this.f419.remove(weakReference);
                } else {
                    zMo258 |= interfaceC0069.mo258();
                }
            }
            if (zMo258) {
                this.f413.clear();
                this.f429.clear();
                int size = arrayListM384.size();
                for (int i = 0; i < size; i++) {
                    androidx.appcompat.view.menu.C0081 c0081 = arrayListM384.get(i);
                    if (c0081.m323()) {
                        this.f413.add(c0081);
                    } else {
                        this.f429.add(c0081);
                    }
                }
            } else {
                this.f413.clear();
                this.f429.clear();
                this.f429.addAll(m384());
            }
            this.f425 = false;
        }
    }

    /* JADX INFO: renamed from: མ, reason: contains not printable characters */
    public void m353() {
        if (this.f428) {
            return;
        }
        this.f428 = true;
        this.f410 = false;
        this.f421 = false;
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public android.content.res.Resources m354() {
        return this.f415;
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public void m355(boolean z) {
        if (this.f428) {
            this.f410 = true;
            if (z) {
                this.f421 = true;
                return;
            }
            return;
        }
        if (z) {
            this.f407 = true;
            this.f425 = true;
        }
        m360(z);
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public java.lang.CharSequence m356() {
        return this.f414;
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public boolean m357(android.view.MenuItem menuItem, int i) {
        return m376(menuItem, null, i);
    }

    /* JADX INFO: renamed from: ᓶ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0090 m358(android.view.View view) {
        m375(0, null, 0, null, view);
        return this;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public int m359(int i) {
        int size = size();
        for (int i2 = 0; i2 < size; i2++) {
            if (this.f418.get(i2).getItemId() == i) {
                return i2;
            }
        }
        return -1;
    }

    /* JADX INFO: renamed from: ᚑ */
    public boolean mo336() {
        return this.f426;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final void m360(boolean z) {
        if (this.f419.isEmpty()) {
            return;
        }
        m353();
        for (java.lang.ref.WeakReference<androidx.appcompat.view.menu.InterfaceC0069> weakReference : this.f419) {
            androidx.appcompat.view.menu.InterfaceC0069 interfaceC0069 = weakReference.get();
            if (interfaceC0069 == null) {
                this.f419.remove(weakReference);
            } else {
                interfaceC0069.mo256(z);
            }
        }
        m373();
    }

    /* JADX INFO: renamed from: ឡ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0090 m361(java.lang.CharSequence charSequence) {
        m375(0, charSequence, 0, null, null);
        return this;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m362(androidx.appcompat.view.menu.InterfaceC0069 interfaceC0069) {
        m370(interfaceC0069, this.f420);
    }

    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0090 m363(android.graphics.drawable.Drawable drawable) {
        m375(0, null, 0, drawable, null);
        return this;
    }

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0090 m364(int i) {
        this.f427 = i;
        return this;
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public void m365(androidx.appcompat.view.menu.C0081 c0081) {
        this.f407 = true;
        m355(true);
    }

    /* JADX INFO: renamed from: Ḙ, reason: contains not printable characters */
    public void m366(boolean z) {
        this.f406 = z;
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0081 m367() {
        return this.f411;
    }

    /* JADX INFO: renamed from: Ὗ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0090 m368(int i) {
        m375(i, null, 0, null, null);
        return this;
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public final void m369(int i, boolean z) {
        if (i < 0 || i >= this.f418.size()) {
            return;
        }
        this.f418.remove(i);
        if (z) {
            m355(true);
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m370(androidx.appcompat.view.menu.InterfaceC0069 interfaceC0069, android.content.Context context) {
        this.f419.add(new java.lang.ref.WeakReference<>(interfaceC0069));
        interfaceC0069.mo255(context, this);
        this.f425 = true;
    }

    /* JADX INFO: renamed from: ⱍ */
    public boolean mo337(androidx.appcompat.view.menu.C0081 c0081) {
        boolean zMo254 = false;
        if (!this.f419.isEmpty() && this.f411 == c0081) {
            m353();
            for (java.lang.ref.WeakReference<androidx.appcompat.view.menu.InterfaceC0069> weakReference : this.f419) {
                androidx.appcompat.view.menu.InterfaceC0069 interfaceC0069 = weakReference.get();
                if (interfaceC0069 != null) {
                    zMo254 = interfaceC0069.mo254(this, c0081);
                    if (zMo254) {
                        break;
                    }
                } else {
                    this.f419.remove(weakReference);
                }
            }
            m373();
            if (zMo254) {
                this.f411 = null;
            }
        }
        return zMo254;
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public android.graphics.drawable.Drawable m371() {
        return this.f412;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.view.MenuItem m372(int i, int i2, int i3, java.lang.CharSequence charSequence) {
        int iM345 = m345(i3);
        androidx.appcompat.view.menu.C0081 c0081M379 = m379(i, i2, i3, iM345, charSequence, this.f427);
        android.view.ContextMenu.ContextMenuInfo contextMenuInfo = this.f430;
        if (contextMenuInfo != null) {
            c0081M379.m312(contextMenuInfo);
        }
        java.util.ArrayList<androidx.appcompat.view.menu.C0081> arrayList = this.f418;
        arrayList.add(m344(arrayList, iM345), c0081M379);
        m355(true);
        return c0081M379;
    }

    /* JADX INFO: renamed from: ⲻ, reason: contains not printable characters */
    public void m373() {
        this.f428 = false;
        if (this.f410) {
            this.f410 = false;
            m355(this.f421);
        }
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public java.util.ArrayList<androidx.appcompat.view.menu.C0081> m374() {
        m352();
        return this.f413;
    }

    /* JADX INFO: renamed from: 㔋 */
    public androidx.appcompat.view.menu.C0090 mo338() {
        return this;
    }

    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public final void m375(int i, java.lang.CharSequence charSequence, int i2, android.graphics.drawable.Drawable drawable, android.view.View view) {
        android.content.res.Resources resourcesM354 = m354();
        if (view != null) {
            this.f409 = view;
            this.f414 = null;
            this.f412 = null;
        } else {
            if (i > 0) {
                this.f414 = resourcesM354.getText(i);
            } else if (charSequence != null) {
                this.f414 = charSequence;
            }
            if (i2 > 0) {
                this.f412 = p066.C1488.m6511(m380(), i2);
            } else if (drawable != null) {
                this.f412 = drawable;
            }
            this.f409 = null;
        }
        m355(false);
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public boolean m376(android.view.MenuItem menuItem, androidx.appcompat.view.menu.InterfaceC0069 interfaceC0069, int i) {
        androidx.appcompat.view.menu.C0081 c0081 = (androidx.appcompat.view.menu.C0081) menuItem;
        if (c0081 == null || !c0081.isEnabled()) {
            return false;
        }
        boolean zM321 = c0081.m321();
        p116.AbstractC2410 abstractC2410Mo311 = c0081.mo311();
        boolean z = abstractC2410Mo311 != null && abstractC2410Mo311.mo8638();
        if (c0081.m325()) {
            boolean zExpandActionView = c0081.expandActionView() | zM321;
            if (zExpandActionView) {
                m390(true);
            }
            return zExpandActionView;
        }
        if (!c0081.hasSubMenu() && !z) {
            if ((i & 1) == 0) {
                m390(true);
            }
            return zM321;
        }
        if ((i & 4) == 0) {
            m390(false);
        }
        if (!c0081.hasSubMenu()) {
            c0081.m307(new androidx.appcompat.view.menu.SubMenuC0087(m380(), this, c0081));
        }
        androidx.appcompat.view.menu.SubMenuC0087 subMenuC0087 = (androidx.appcompat.view.menu.SubMenuC0087) c0081.getSubMenu();
        if (z) {
            abstractC2410Mo311.mo8637(subMenuC0087);
        }
        boolean zM386 = m386(subMenuC0087, interfaceC0069) | zM321;
        if (!zM386) {
            m390(true);
        }
        return zM386;
    }

    /* JADX INFO: renamed from: 㙼 */
    public boolean mo339() {
        return this.f417;
    }

    /* JADX WARN: Code duplicated, block: B:8:0x001c  */
    /* JADX INFO: renamed from: 㜿, reason: contains not printable characters */
    public final void m377(boolean z) {
        boolean z2;
        if (z) {
            z2 = this.f415.getConfiguration().keyboard != 1 && p116.C2408.m8631(android.view.ViewConfiguration.get(this.f420), this.f420);
        }
        this.f426 = z2;
    }

    /* JADX INFO: renamed from: 㧷 */
    public java.lang.String mo340() {
        return "android:menu:actionviewstates";
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public void m378(androidx.appcompat.view.menu.C0081 c0081) {
        this.f425 = true;
        m355(true);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final androidx.appcompat.view.menu.C0081 m379(int i, int i2, int i3, int i4, java.lang.CharSequence charSequence, int i5) {
        return new androidx.appcompat.view.menu.C0081(this, i, i2, i3, i4, charSequence, i5);
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public android.content.Context m380() {
        return this.f420;
    }

    /* JADX INFO: renamed from: 㭈 */
    public boolean mo341(androidx.appcompat.view.menu.C0081 c0081) {
        boolean zMo261 = false;
        if (this.f419.isEmpty()) {
            return false;
        }
        m353();
        for (java.lang.ref.WeakReference<androidx.appcompat.view.menu.InterfaceC0069> weakReference : this.f419) {
            androidx.appcompat.view.menu.InterfaceC0069 interfaceC0069 = weakReference.get();
            if (interfaceC0069 != null) {
                zMo261 = interfaceC0069.mo261(this, c0081);
                if (zMo261) {
                    break;
                }
            } else {
                this.f419.remove(weakReference);
            }
        }
        m373();
        if (zMo261) {
            this.f411 = c0081;
        }
        return zMo261;
    }

    /* JADX INFO: renamed from: 㳪 */
    public boolean mo342() {
        return this.f408;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m381() {
        androidx.appcompat.view.menu.C0090.InterfaceC0092 interfaceC0092 = this.f431;
        if (interfaceC0092 != null) {
            interfaceC0092.mo391(this);
        }
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public void m382(android.view.MenuItem menuItem) {
        int groupId = menuItem.getGroupId();
        int size = this.f418.size();
        m353();
        for (int i = 0; i < size; i++) {
            androidx.appcompat.view.menu.C0081 c0081 = this.f418.get(i);
            if (c0081.getGroupId() == groupId && c0081.m326() && c0081.isCheckable()) {
                c0081.m317(c0081 == menuItem);
            }
        }
        m373();
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public int m383(int i) {
        return m387(i, 0);
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public java.util.ArrayList<androidx.appcompat.view.menu.C0081> m384() {
        if (!this.f407) {
            return this.f423;
        }
        this.f423.clear();
        int size = this.f418.size();
        for (int i = 0; i < size; i++) {
            androidx.appcompat.view.menu.C0081 c0081 = this.f418.get(i);
            if (c0081.isVisible()) {
                this.f423.add(c0081);
            }
        }
        this.f407 = false;
        this.f425 = true;
        return this.f423;
    }

    /* JADX INFO: renamed from: 䂼 */
    public void mo343(androidx.appcompat.view.menu.C0090.InterfaceC0092 interfaceC0092) {
        this.f431 = interfaceC0092;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public void m385(java.util.List<androidx.appcompat.view.menu.C0081> list, int i, android.view.KeyEvent keyEvent) {
        boolean zMo339 = mo339();
        int modifiers = keyEvent.getModifiers();
        android.view.KeyCharacterMap.KeyData keyData = new android.view.KeyCharacterMap.KeyData();
        if (keyEvent.getKeyData(keyData) || i == 67) {
            int size = this.f418.size();
            for (int i2 = 0; i2 < size; i2++) {
                androidx.appcompat.view.menu.C0081 c0081 = this.f418.get(i2);
                if (c0081.hasSubMenu()) {
                    ((androidx.appcompat.view.menu.C0090) c0081.getSubMenu()).m385(list, i, keyEvent);
                }
                char alphabeticShortcut = zMo339 ? c0081.getAlphabeticShortcut() : c0081.getNumericShortcut();
                if ((modifiers & 69647) == ((zMo339 ? c0081.getAlphabeticModifiers() : c0081.getNumericModifiers()) & 69647) && alphabeticShortcut != 0) {
                    char[] cArr = keyData.meta;
                    if ((alphabeticShortcut == cArr[0] || alphabeticShortcut == cArr[2] || (zMo339 && alphabeticShortcut == '\b' && i == 67)) && c0081.isEnabled()) {
                        list.add(c0081);
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final boolean m386(androidx.appcompat.view.menu.SubMenuC0087 subMenuC0087, androidx.appcompat.view.menu.InterfaceC0069 interfaceC0069) {
        if (this.f419.isEmpty()) {
            return false;
        }
        boolean zMo260 = interfaceC0069 != null ? interfaceC0069.mo260(subMenuC0087) : false;
        for (java.lang.ref.WeakReference<androidx.appcompat.view.menu.InterfaceC0069> weakReference : this.f419) {
            androidx.appcompat.view.menu.InterfaceC0069 interfaceC00610 = weakReference.get();
            if (interfaceC00610 == null) {
                this.f419.remove(weakReference);
            } else if (!zMo260) {
                zMo260 = interfaceC00610.mo260(subMenuC0087);
            }
        }
        return zMo260;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public int m387(int i, int i2) {
        int size = size();
        if (i2 < 0) {
            i2 = 0;
        }
        while (i2 < size) {
            if (this.f418.get(i2).getGroupId() == i) {
                return i2;
            }
            i2++;
        }
        return -1;
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public void m388(android.os.Bundle bundle) {
        android.view.MenuItem menuItemFindItem;
        if (bundle == null) {
            return;
        }
        android.util.SparseArray<android.os.Parcelable> sparseParcelableArray = bundle.getSparseParcelableArray(mo340());
        int size = size();
        for (int i = 0; i < size; i++) {
            android.view.MenuItem item = getItem(i);
            android.view.View actionView = item.getActionView();
            if (actionView != null && actionView.getId() != -1) {
                actionView.restoreHierarchyState(sparseParcelableArray);
            }
            if (item.hasSubMenu()) {
                ((androidx.appcompat.view.menu.SubMenuC0087) item.getSubMenu()).m388(bundle);
            }
        }
        int i2 = bundle.getInt("android:menu:expandedactionview");
        if (i2 <= 0 || (menuItemFindItem = findItem(i2)) == null) {
            return;
        }
        menuItemFindItem.expandActionView();
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public boolean m389() {
        return this.f422;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final void m390(boolean z) {
        if (this.f424) {
            return;
        }
        this.f424 = true;
        for (java.lang.ref.WeakReference<androidx.appcompat.view.menu.InterfaceC0069> weakReference : this.f419) {
            androidx.appcompat.view.menu.InterfaceC0069 interfaceC0069 = weakReference.get();
            if (interfaceC0069 == null) {
                this.f419.remove(weakReference);
            } else {
                interfaceC0069.mo257(this, z);
            }
        }
        this.f424 = false;
    }

    @Override // android.view.Menu
    public android.view.MenuItem add(int i) {
        return m372(0, 0, 0, this.f415.getString(i));
    }

    @Override // android.view.Menu
    public android.view.SubMenu addSubMenu(int i) {
        return addSubMenu(0, 0, 0, this.f415.getString(i));
    }

    @Override // android.view.Menu
    public android.view.MenuItem add(int i, int i2, int i3, java.lang.CharSequence charSequence) {
        return m372(i, i2, i3, charSequence);
    }

    @Override // android.view.Menu
    public android.view.SubMenu addSubMenu(int i, int i2, int i3, java.lang.CharSequence charSequence) {
        androidx.appcompat.view.menu.C0081 c0081 = (androidx.appcompat.view.menu.C0081) m372(i, i2, i3, charSequence);
        androidx.appcompat.view.menu.SubMenuC0087 subMenuC0087 = new androidx.appcompat.view.menu.SubMenuC0087(this.f420, this, c0081);
        c0081.m307(subMenuC0087);
        return subMenuC0087;
    }

    @Override // android.view.Menu
    public android.view.MenuItem add(int i, int i2, int i3, int i4) {
        return m372(i, i2, i3, this.f415.getString(i4));
    }

    @Override // android.view.Menu
    public android.view.SubMenu addSubMenu(int i, int i2, int i3, int i4) {
        return addSubMenu(i, i2, i3, this.f415.getString(i4));
    }
}
