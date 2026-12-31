package p114;

/* JADX INFO: renamed from: 㭈.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2375 extends android.view.MenuInflater {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final java.lang.Class<?>[] f10906;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final java.lang.Class<?>[] f10907;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.Object[] f10908;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.content.Context f10909;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.Object[] f10910;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.lang.Object f10911;

    /* JADX INFO: renamed from: 㭈.㫗$ᡋ, reason: contains not printable characters */
    public class C2376 {

        /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
        public java.lang.String f10912;

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public boolean f10913;

        /* JADX INFO: renamed from: խ, reason: contains not printable characters */
        public java.lang.String f10914;

        /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
        public char f10915;

        /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
        public int f10916;

        /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
        public java.lang.CharSequence f10917;

        /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
        public java.lang.String f10918;

        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public int f10919;

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public int f10920;

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public char f10921;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f10922;

        /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
        public int f10923;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f10924;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public boolean f10925;

        /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
        public int f10926;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public android.view.Menu f10927;

        /* JADX INFO: renamed from: わ, reason: contains not printable characters */
        public boolean f10928;

        /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
        public boolean f10930;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public boolean f10931;

        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public boolean f10932;

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public java.lang.CharSequence f10933;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f10935;

        /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
        public java.lang.CharSequence f10936;

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public java.lang.CharSequence f10937;

        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public int f10939;

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public int f10940;

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public int f10941;

        /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
        public p116.AbstractC2410 f10942;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int f10943;

        /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
        public android.content.res.ColorStateList f10929 = null;

        /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
        public android.graphics.PorterDuff.Mode f10938 = null;

        public C2376(android.view.Menu menu) {
            this.f10927 = menu;
            m8583();
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public void m8583() {
            this.f10922 = 0;
            this.f10924 = 0;
            this.f10935 = 0;
            this.f10943 = 0;
            this.f10925 = true;
            this.f10931 = true;
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public final void m8584(android.view.MenuItem menuItem) {
            boolean z = false;
            menuItem.setChecked(this.f10928).setVisible(this.f10930).setEnabled(this.f10932).setCheckable(this.f10916 >= 1).setTitleCondensed(this.f10937).setIcon(this.f10941);
            int i = this.f10923;
            if (i >= 0) {
                menuItem.setShowAsAction(i);
            }
            if (this.f10912 != null) {
                if (p114.C2375.this.f10909.isRestricted()) {
                    throw new java.lang.IllegalStateException("The android:onClick attribute cannot be used within a restricted context");
                }
                menuItem.setOnMenuItemClickListener(new p114.C2375.MenuItemOnMenuItemClickListenerC2377(p114.C2375.this.m8580(), this.f10912));
            }
            if (this.f10916 >= 2) {
                if (menuItem instanceof androidx.appcompat.view.menu.C0081) {
                    ((androidx.appcompat.view.menu.C0081) menuItem).m318(true);
                } else if (menuItem instanceof p131.MenuItemC2577) {
                    ((p131.MenuItemC2577) menuItem).m9292(true);
                }
            }
            java.lang.String str = this.f10918;
            if (str != null) {
                menuItem.setActionView((android.view.View) m8591(str, p114.C2375.f10907, p114.C2375.this.f10910));
                z = true;
            }
            int i2 = this.f10926;
            if (i2 > 0 && !z) {
                menuItem.setActionView(i2);
            }
            p116.AbstractC2410 abstractC2410 = this.f10942;
            if (abstractC2410 != null) {
                p116.C2484.m8963(menuItem, abstractC2410);
            }
            p116.C2484.m8961(menuItem, this.f10936);
            p116.C2484.m8964(menuItem, this.f10917);
            p116.C2484.m8960(menuItem, this.f10921, this.f10919);
            p116.C2484.m8962(menuItem, this.f10915, this.f10939);
            android.graphics.PorterDuff.Mode mode = this.f10938;
            if (mode != null) {
                p116.C2484.m8966(menuItem, mode);
            }
            android.content.res.ColorStateList colorStateList = this.f10929;
            if (colorStateList != null) {
                p116.C2484.m8965(menuItem, colorStateList);
            }
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public android.view.SubMenu m8585() {
            this.f10913 = true;
            android.view.SubMenu subMenuAddSubMenu = this.f10927.addSubMenu(this.f10922, this.f10920, this.f10940, this.f10933);
            m8584(subMenuAddSubMenu.getItem());
            return subMenuAddSubMenu;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final char m8586(java.lang.String str) {
            if (str == null) {
                return (char) 0;
            }
            return str.charAt(0);
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public void m8587(android.util.AttributeSet attributeSet) {
            android.content.res.TypedArray typedArrayObtainStyledAttributes = p114.C2375.this.f10909.obtainStyledAttributes(attributeSet, p078.C1691.f8645);
            this.f10922 = typedArrayObtainStyledAttributes.getResourceId(p078.C1691.f8724, 0);
            this.f10924 = typedArrayObtainStyledAttributes.getInt(p078.C1691.f8738, 0);
            this.f10935 = typedArrayObtainStyledAttributes.getInt(p078.C1691.f8726, 0);
            this.f10943 = typedArrayObtainStyledAttributes.getInt(p078.C1691.f8631, 0);
            this.f10925 = typedArrayObtainStyledAttributes.getBoolean(p078.C1691.f8810, true);
            this.f10931 = typedArrayObtainStyledAttributes.getBoolean(p078.C1691.f8651, true);
            typedArrayObtainStyledAttributes.recycle();
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m8588() {
            this.f10913 = true;
            m8584(this.f10927.add(this.f10922, this.f10920, this.f10940, this.f10933));
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public void m8589(android.util.AttributeSet attributeSet) {
            p141.C2689 c2689M9563 = p141.C2689.m9563(p114.C2375.this.f10909, attributeSet, p078.C1691.f8597);
            this.f10920 = c2689M9563.m9569(p078.C1691.f8743, 0);
            this.f10940 = (c2689M9563.m9577(p078.C1691.f8627, this.f10924) & (-65536)) | (c2689M9563.m9577(p078.C1691.f8781, this.f10935) & 65535);
            this.f10933 = c2689M9563.m9565(p078.C1691.f8587);
            this.f10937 = c2689M9563.m9565(p078.C1691.f8655);
            this.f10941 = c2689M9563.m9569(p078.C1691.f8635, 0);
            this.f10921 = m8586(c2689M9563.m9567(p078.C1691.f8640));
            this.f10919 = c2689M9563.m9577(p078.C1691.f8803, 4096);
            this.f10915 = m8586(c2689M9563.m9567(p078.C1691.f8778));
            this.f10939 = c2689M9563.m9577(p078.C1691.f8647, 4096);
            int i = p078.C1691.f8642;
            if (c2689M9563.m9575(i)) {
                this.f10916 = c2689M9563.m9574(i, false) ? 1 : 0;
            } else {
                this.f10916 = this.f10943;
            }
            this.f10928 = c2689M9563.m9574(p078.C1691.f8603, false);
            this.f10930 = c2689M9563.m9574(p078.C1691.f8713, this.f10925);
            this.f10932 = c2689M9563.m9574(p078.C1691.f8806, this.f10931);
            this.f10923 = c2689M9563.m9577(p078.C1691.f8760, -1);
            this.f10912 = c2689M9563.m9567(p078.C1691.f8632);
            this.f10926 = c2689M9563.m9569(p078.C1691.f8637, 0);
            this.f10918 = c2689M9563.m9567(p078.C1691.f8779);
            java.lang.String strM9567 = c2689M9563.m9567(p078.C1691.f8711);
            this.f10914 = strM9567;
            if (strM9567 != null && this.f10926 == 0 && this.f10918 == null) {
                this.f10942 = (p116.AbstractC2410) m8591(strM9567, p114.C2375.f10906, p114.C2375.this.f10908);
            } else {
                this.f10942 = null;
            }
            this.f10936 = c2689M9563.m9565(p078.C1691.f8818);
            this.f10917 = c2689M9563.m9565(p078.C1691.f8650);
            int i2 = p078.C1691.f8636;
            if (c2689M9563.m9575(i2)) {
                this.f10938 = p141.C2663.m9493(c2689M9563.m9577(i2, -1), this.f10938);
            } else {
                this.f10938 = null;
            }
            int i3 = p078.C1691.f8752;
            if (c2689M9563.m9575(i3)) {
                this.f10929 = c2689M9563.m9571(i3);
            } else {
                this.f10929 = null;
            }
            c2689M9563.m9573();
            this.f10913 = false;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public boolean m8590() {
            return this.f10913;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final <T> T m8591(java.lang.String str, java.lang.Class<?>[] clsArr, java.lang.Object[] objArr) {
            try {
                java.lang.reflect.Constructor<?> constructor = java.lang.Class.forName(str, false, p114.C2375.this.f10909.getClassLoader()).getConstructor(clsArr);
                constructor.setAccessible(true);
                return (T) constructor.newInstance(objArr);
            } catch (java.lang.Exception unused) {
                return null;
            }
        }
    }

    /* JADX INFO: renamed from: 㭈.㫗$Ⲩ, reason: contains not printable characters */
    public static class MenuItemOnMenuItemClickListenerC2377 implements android.view.MenuItem.OnMenuItemClickListener {

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static final java.lang.Class<?>[] f10944 = {android.view.MenuItem.class};

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public java.lang.reflect.Method f10945;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public java.lang.Object f10946;

        public MenuItemOnMenuItemClickListenerC2377(java.lang.Object obj, java.lang.String str) {
            this.f10946 = obj;
            java.lang.Class<?> cls = obj.getClass();
            try {
                this.f10945 = cls.getMethod(str, f10944);
            } catch (java.lang.Exception e) {
                android.view.InflateException inflateException = new android.view.InflateException("Couldn't resolve menu item onClick handler " + str + " in class " + cls.getName());
                inflateException.initCause(e);
                throw inflateException;
            }
        }

        @Override // android.view.MenuItem.OnMenuItemClickListener
        public boolean onMenuItemClick(android.view.MenuItem menuItem) {
            try {
                if (this.f10945.getReturnType() == java.lang.Boolean.TYPE) {
                    return ((java.lang.Boolean) this.f10945.invoke(this.f10946, menuItem)).booleanValue();
                }
                this.f10945.invoke(this.f10946, menuItem);
                return true;
            } catch (java.lang.Exception e) {
                throw new java.lang.RuntimeException(e);
            }
        }
    }

    static {
        java.lang.Class<?>[] clsArr = {android.content.Context.class};
        f10907 = clsArr;
        f10906 = clsArr;
    }

    public C2375(android.content.Context context) {
        super(context);
        this.f10909 = context;
        java.lang.Object[] objArr = {context};
        this.f10910 = objArr;
        this.f10908 = objArr;
    }

    @Override // android.view.MenuInflater
    public void inflate(int i, android.view.Menu menu) {
        if (!(menu instanceof p000.InterfaceMenuC0815)) {
            super.inflate(i, menu);
            return;
        }
        android.content.res.XmlResourceParser layout = null;
        try {
            try {
                try {
                    layout = this.f10909.getResources().getLayout(i);
                    m8581(layout, android.util.Xml.asAttributeSet(layout), menu);
                    if (layout != null) {
                        layout.close();
                    }
                } catch (java.io.IOException e) {
                    throw new android.view.InflateException("Error inflating menu XML", e);
                }
            } catch (org.xmlpull.v1.XmlPullParserException e2) {
                throw new android.view.InflateException("Error inflating menu XML", e2);
            }
        } catch (java.lang.Throwable th) {
            if (layout != null) {
                layout.close();
            }
            throw th;
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.Object m8580() {
        if (this.f10911 == null) {
            this.f10911 = m8582(this.f10909);
        }
        return this.f10911;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final void m8581(org.xmlpull.v1.XmlPullParser xmlPullParser, android.util.AttributeSet attributeSet, android.view.Menu menu) throws org.xmlpull.v1.XmlPullParserException, java.io.IOException {
        p114.C2375.C2376 c2376 = new p114.C2375.C2376(menu);
        int eventType = xmlPullParser.getEventType();
        do {
            if (eventType == 2) {
                java.lang.String name = xmlPullParser.getName();
                if (name.equals("menu")) {
                    eventType = xmlPullParser.next();
                    break;
                }
                throw new java.lang.RuntimeException("Expecting menu, got " + name);
            }
            eventType = xmlPullParser.next();
        } while (eventType != 1);
        boolean z = false;
        boolean z2 = false;
        java.lang.String str = null;
        while (!z) {
            if (eventType == 1) {
                throw new java.lang.RuntimeException("Unexpected end of document");
            }
            if (eventType != 2) {
                if (eventType == 3) {
                    java.lang.String name2 = xmlPullParser.getName();
                    if (z2 && name2.equals(str)) {
                        z2 = false;
                        str = null;
                    } else if (name2.equals("group")) {
                        c2376.m8583();
                    } else if (name2.equals("item")) {
                        if (!c2376.m8590()) {
                            p116.AbstractC2410 abstractC2410 = c2376.f10942;
                            if (abstractC2410 == null || !abstractC2410.mo8638()) {
                                c2376.m8588();
                            } else {
                                c2376.m8585();
                            }
                        }
                    } else if (name2.equals("menu")) {
                        z = true;
                    }
                }
            } else if (!z2) {
                java.lang.String name3 = xmlPullParser.getName();
                if (name3.equals("group")) {
                    c2376.m8587(attributeSet);
                } else if (name3.equals("item")) {
                    c2376.m8589(attributeSet);
                } else if (name3.equals("menu")) {
                    m8581(xmlPullParser, attributeSet, c2376.m8585());
                } else {
                    str = name3;
                    z2 = true;
                }
            }
            eventType = xmlPullParser.next();
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.Object m8582(java.lang.Object obj) {
        return (!(obj instanceof android.app.Activity) && (obj instanceof android.content.ContextWrapper)) ? m8582(((android.content.ContextWrapper) obj).getBaseContext()) : obj;
    }
}
