package p114;

/* JADX INFO: renamed from: 㭈.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2372 extends android.view.ActionMode {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p114.AbstractC2369 f10899;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.content.Context f10900;

    /* JADX INFO: renamed from: 㭈.ⱍ$Ⲩ, reason: contains not printable characters */
    public static class C2373 implements p114.AbstractC2369.InterfaceC2370 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final android.content.Context f10901;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.view.ActionMode.Callback f10903;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final java.util.ArrayList<p114.C2372> f10902 = new java.util.ArrayList<>();

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final p137.C2615<android.view.Menu, android.view.Menu> f10904 = new p137.C2615<>();

        public C2373(android.content.Context context, android.view.ActionMode.Callback callback) {
            this.f10901 = context;
            this.f10903 = callback;
        }

        @Override // p114.AbstractC2369.InterfaceC2370
        /* JADX INFO: renamed from: ᡋ */
        public void mo8417(p114.AbstractC2369 abstractC2369) {
            this.f10903.onDestroyActionMode(m8571(abstractC2369));
        }

        @Override // p114.AbstractC2369.InterfaceC2370
        /* JADX INFO: renamed from: ⰼ */
        public boolean mo8418(p114.AbstractC2369 abstractC2369, android.view.Menu menu) {
            return this.f10903.onCreateActionMode(m8571(abstractC2369), m8570(menu));
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final android.view.Menu m8570(android.view.Menu menu) {
            android.view.Menu menu2 = this.f10904.get(menu);
            if (menu2 != null) {
                return menu2;
            }
            p131.MenuC2587 menuC2587 = new p131.MenuC2587(this.f10901, (p000.InterfaceMenuC0815) menu);
            this.f10904.put(menu, menuC2587);
            return menuC2587;
        }

        @Override // p114.AbstractC2369.InterfaceC2370
        /* JADX INFO: renamed from: Ⲩ */
        public boolean mo8419(p114.AbstractC2369 abstractC2369, android.view.Menu menu) {
            return this.f10903.onPrepareActionMode(m8571(abstractC2369), m8570(menu));
        }

        @Override // p114.AbstractC2369.InterfaceC2370
        /* JADX INFO: renamed from: 㷘 */
        public boolean mo8420(p114.AbstractC2369 abstractC2369, android.view.MenuItem menuItem) {
            return this.f10903.onActionItemClicked(m8571(abstractC2369), new p131.MenuItemC2577(this.f10901, (p000.InterfaceMenuItemC0813) menuItem));
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public android.view.ActionMode m8571(p114.AbstractC2369 abstractC2369) {
            int size = this.f10902.size();
            for (int i = 0; i < size; i++) {
                p114.C2372 c2372 = this.f10902.get(i);
                if (c2372 != null && c2372.f10899 == abstractC2369) {
                    return c2372;
                }
            }
            p114.C2372 c2373 = new p114.C2372(this.f10901, abstractC2369);
            this.f10902.add(c2373);
            return c2373;
        }
    }

    public C2372(android.content.Context context, p114.AbstractC2369 abstractC2369) {
        this.f10900 = context;
        this.f10899 = abstractC2369;
    }

    @Override // android.view.ActionMode
    public void finish() {
        this.f10899.mo8457();
    }

    @Override // android.view.ActionMode
    public android.view.View getCustomView() {
        return this.f10899.mo8463();
    }

    @Override // android.view.ActionMode
    public android.view.Menu getMenu() {
        return new p131.MenuC2587(this.f10900, (p000.InterfaceMenuC0815) this.f10899.mo8467());
    }

    @Override // android.view.ActionMode
    public android.view.MenuInflater getMenuInflater() {
        return this.f10899.mo8458();
    }

    @Override // android.view.ActionMode
    public java.lang.CharSequence getSubtitle() {
        return this.f10899.mo8461();
    }

    @Override // android.view.ActionMode
    public java.lang.Object getTag() {
        return this.f10899.m8567();
    }

    @Override // android.view.ActionMode
    public java.lang.CharSequence getTitle() {
        return this.f10899.mo8455();
    }

    @Override // android.view.ActionMode
    public boolean getTitleOptionalHint() {
        return this.f10899.m8569();
    }

    @Override // android.view.ActionMode
    public void invalidate() {
        this.f10899.mo8462();
    }

    @Override // android.view.ActionMode
    public boolean isTitleOptional() {
        return this.f10899.mo8464();
    }

    @Override // android.view.ActionMode
    public void setCustomView(android.view.View view) {
        this.f10899.mo8466(view);
    }

    @Override // android.view.ActionMode
    public void setSubtitle(java.lang.CharSequence charSequence) {
        this.f10899.mo8454(charSequence);
    }

    @Override // android.view.ActionMode
    public void setTag(java.lang.Object obj) {
        this.f10899.m8568(obj);
    }

    @Override // android.view.ActionMode
    public void setTitle(java.lang.CharSequence charSequence) {
        this.f10899.mo8453(charSequence);
    }

    @Override // android.view.ActionMode
    public void setTitleOptionalHint(boolean z) {
        this.f10899.mo8459(z);
    }

    @Override // android.view.ActionMode
    public void setSubtitle(int i) {
        this.f10899.mo8456(i);
    }

    @Override // android.view.ActionMode
    public void setTitle(int i) {
        this.f10899.mo8465(i);
    }
}
