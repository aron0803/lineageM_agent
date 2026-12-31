package androidx.appcompat.view.menu;

/* JADX INFO: renamed from: androidx.appcompat.view.menu.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0077 implements androidx.appcompat.view.menu.InterfaceC0069, android.widget.AdapterView.OnItemClickListener {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int f317;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 f318;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.content.Context f319;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.view.LayoutInflater f320;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f321;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f322;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0090 f323;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0077.C0078 f324;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public androidx.appcompat.view.menu.ExpandedMenuView f325;

    /* JADX INFO: renamed from: androidx.appcompat.view.menu.ⰼ$Ⲩ, reason: contains not printable characters */
    public class C0078 extends android.widget.BaseAdapter {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f326 = -1;

        public C0078() {
            m289();
        }

        @Override // android.widget.Adapter
        public int getCount() {
            int size = androidx.appcompat.view.menu.C0077.this.f323.m346().size() - androidx.appcompat.view.menu.C0077.this.f321;
            return this.f326 < 0 ? size : size - 1;
        }

        @Override // android.widget.Adapter
        public long getItemId(int i) {
            return i;
        }

        @Override // android.widget.Adapter
        public android.view.View getView(int i, android.view.View view, android.view.ViewGroup viewGroup) {
            if (view == null) {
                androidx.appcompat.view.menu.C0077 c0077 = androidx.appcompat.view.menu.C0077.this;
                view = c0077.f320.inflate(c0077.f317, viewGroup, false);
            }
            ((androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089) view).mo228(getItem(i), 0);
            return view;
        }

        @Override // android.widget.BaseAdapter
        public void notifyDataSetChanged() {
            m289();
            super.notifyDataSetChanged();
        }

        @Override // android.widget.Adapter
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public androidx.appcompat.view.menu.C0081 getItem(int i) {
            java.util.ArrayList<androidx.appcompat.view.menu.C0081> arrayListM346 = androidx.appcompat.view.menu.C0077.this.f323.m346();
            int i2 = i + androidx.appcompat.view.menu.C0077.this.f321;
            int i3 = this.f326;
            if (i3 >= 0 && i2 >= i3) {
                i2++;
            }
            return arrayListM346.get(i2);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m289() {
            androidx.appcompat.view.menu.C0081 c0081M367 = androidx.appcompat.view.menu.C0077.this.f323.m367();
            if (c0081M367 != null) {
                java.util.ArrayList<androidx.appcompat.view.menu.C0081> arrayListM346 = androidx.appcompat.view.menu.C0077.this.f323.m346();
                int size = arrayListM346.size();
                for (int i = 0; i < size; i++) {
                    if (arrayListM346.get(i) == c0081M367) {
                        this.f326 = i;
                        return;
                    }
                }
            }
            this.f326 = -1;
        }
    }

    public C0077(android.content.Context context, int i) {
        this(i, 0);
        this.f319 = context;
        this.f320 = android.view.LayoutInflater.from(context);
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public void onItemClick(android.widget.AdapterView<?> adapterView, android.view.View view, int i, long j) {
        this.f323.m376(this.f324.getItem(i), this, 0);
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: ᜩ */
    public boolean mo254(androidx.appcompat.view.menu.C0090 c0090, androidx.appcompat.view.menu.C0081 c0081) {
        return false;
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: ᡋ */
    public void mo255(android.content.Context context, androidx.appcompat.view.menu.C0090 c0090) {
        if (this.f322 != 0) {
            android.view.ContextThemeWrapper contextThemeWrapper = new android.view.ContextThemeWrapper(context, this.f322);
            this.f319 = contextThemeWrapper;
            this.f320 = android.view.LayoutInflater.from(contextThemeWrapper);
        } else if (this.f319 != null) {
            this.f319 = context;
            if (this.f320 == null) {
                this.f320 = android.view.LayoutInflater.from(context);
            }
        }
        this.f323 = c0090;
        androidx.appcompat.view.menu.C0077.C0078 c0078 = this.f324;
        if (c0078 != null) {
            c0078.notifyDataSetChanged();
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.widget.ListAdapter m286() {
        if (this.f324 == null) {
            this.f324 = new androidx.appcompat.view.menu.C0077.C0078();
        }
        return this.f324;
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: ⱍ */
    public void mo256(boolean z) {
        androidx.appcompat.view.menu.C0077.C0078 c0078 = this.f324;
        if (c0078 != null) {
            c0078.notifyDataSetChanged();
        }
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: Ⲩ */
    public void mo257(androidx.appcompat.view.menu.C0090 c0090, boolean z) {
        androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 interfaceC0070 = this.f318;
        if (interfaceC0070 != null) {
            interfaceC0070.mo263(c0090, z);
        }
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: 㫗 */
    public boolean mo258() {
        return false;
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: 㭈 */
    public void mo259(androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 interfaceC0070) {
        this.f318 = interfaceC0070;
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: 㷘 */
    public boolean mo260(androidx.appcompat.view.menu.SubMenuC0087 subMenuC0087) {
        if (!subMenuC0087.hasVisibleItems()) {
            return false;
        }
        new androidx.appcompat.view.menu.DialogInterfaceOnKeyListenerC0079(subMenuC0087).m291(null);
        androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 interfaceC0070 = this.f318;
        if (interfaceC0070 == null) {
            return true;
        }
        interfaceC0070.mo262(subMenuC0087);
        return true;
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: 䅮 */
    public boolean mo261(androidx.appcompat.view.menu.C0090 c0090, androidx.appcompat.view.menu.C0081 c0081) {
        return false;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public androidx.appcompat.view.menu.InterfaceC0088 m287(android.view.ViewGroup viewGroup) {
        if (this.f325 == null) {
            this.f325 = (androidx.appcompat.view.menu.ExpandedMenuView) this.f320.inflate(p078.C1689.f8562, viewGroup, false);
            if (this.f324 == null) {
                this.f324 = new androidx.appcompat.view.menu.C0077.C0078();
            }
            this.f325.setAdapter((android.widget.ListAdapter) this.f324);
            this.f325.setOnItemClickListener(this);
        }
        return this.f325;
    }

    public C0077(int i, int i2) {
        this.f317 = i;
        this.f322 = i2;
    }
}
