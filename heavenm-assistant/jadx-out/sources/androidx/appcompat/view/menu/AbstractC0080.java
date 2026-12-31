package androidx.appcompat.view.menu;

/* JADX INFO: renamed from: androidx.appcompat.view.menu.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0080 implements androidx.appcompat.view.menu.InterfaceC0069 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int f332;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int f333;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.content.Context f334;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.content.Context f335;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public android.view.LayoutInflater f336;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 f337;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int f338;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0090 f339;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public androidx.appcompat.view.menu.InterfaceC0088 f340;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.view.LayoutInflater f341;

    public AbstractC0080(android.content.Context context, int i, int i2) {
        this.f334 = context;
        this.f341 = android.view.LayoutInflater.from(context);
        this.f332 = i;
        this.f333 = i2;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089 m292(android.view.ViewGroup viewGroup) {
        return (androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089) this.f341.inflate(this.f333, viewGroup, false);
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public void m293(int i) {
        this.f338 = i;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.InterfaceC0088 mo294(android.view.ViewGroup viewGroup) {
        if (this.f340 == null) {
            androidx.appcompat.view.menu.InterfaceC0088 interfaceC0088 = (androidx.appcompat.view.menu.InterfaceC0088) this.f341.inflate(this.f332, viewGroup, false);
            this.f340 = interfaceC0088;
            interfaceC0088.mo232(this.f339);
            mo256(true);
        }
        return this.f340;
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: ᜩ */
    public boolean mo254(androidx.appcompat.view.menu.C0090 c0090, androidx.appcompat.view.menu.C0081 c0081) {
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public android.view.View mo295(androidx.appcompat.view.menu.C0081 c0081, android.view.View view, android.view.ViewGroup viewGroup) {
        androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089 interfaceC0089M292 = view instanceof androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089 ? (androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089) view : m292(viewGroup);
        mo300(c0081, interfaceC0089M292);
        return (android.view.View) interfaceC0089M292;
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: ᡋ */
    public void mo255(android.content.Context context, androidx.appcompat.view.menu.C0090 c0090) {
        this.f335 = context;
        this.f336 = android.view.LayoutInflater.from(context);
        this.f339 = c0090;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m296(android.view.View view, int i) {
        android.view.ViewGroup viewGroup = (android.view.ViewGroup) view.getParent();
        if (viewGroup != null) {
            viewGroup.removeView(view);
        }
        ((android.view.ViewGroup) this.f340).addView(view, i);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: ⱍ */
    public void mo256(boolean z) {
        android.view.ViewGroup viewGroup = (android.view.ViewGroup) this.f340;
        if (viewGroup == null) {
            return;
        }
        androidx.appcompat.view.menu.C0090 c0090 = this.f339;
        int i = 0;
        if (c0090 != null) {
            c0090.m352();
            java.util.ArrayList<androidx.appcompat.view.menu.C0081> arrayListM384 = this.f339.m384();
            int size = arrayListM384.size();
            int i2 = 0;
            for (int i3 = 0; i3 < size; i3++) {
                androidx.appcompat.view.menu.C0081 c0081 = arrayListM384.get(i3);
                if (mo298(i2, c0081)) {
                    android.view.View childAt = viewGroup.getChildAt(i2);
                    androidx.appcompat.view.menu.C0081 itemData = childAt instanceof androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089 ? ((androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089) childAt).getItemData() : null;
                    android.view.View viewMo295 = mo295(c0081, childAt, viewGroup);
                    if (c0081 != itemData) {
                        viewMo295.setPressed(false);
                        viewMo295.jumpDrawablesToCurrentState();
                    }
                    if (viewMo295 != childAt) {
                        m296(viewMo295, i2);
                    }
                    i2++;
                }
            }
            i = i2;
        }
        while (i < viewGroup.getChildCount()) {
            if (!mo297(viewGroup, i)) {
                i++;
            }
        }
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: Ⲩ */
    public void mo257(androidx.appcompat.view.menu.C0090 c0090, boolean z) {
        androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 interfaceC0070 = this.f337;
        if (interfaceC0070 != null) {
            interfaceC0070.mo263(c0090, z);
        }
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: 㭈 */
    public void mo259(androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 interfaceC0070) {
        this.f337 = interfaceC0070;
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: 㷘 */
    public boolean mo260(androidx.appcompat.view.menu.SubMenuC0087 subMenuC0087) {
        androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 interfaceC0070 = this.f337;
        androidx.appcompat.view.menu.C0090 c0090 = subMenuC0087;
        if (interfaceC0070 == null) {
            return false;
        }
        if (subMenuC0087 == null) {
            c0090 = this.f339;
        }
        return interfaceC0070.mo262(c0090);
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean mo297(android.view.ViewGroup viewGroup, int i) {
        viewGroup.removeViewAt(i);
        return true;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public abstract boolean mo298(int i, androidx.appcompat.view.menu.C0081 c0081);

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: 䅮 */
    public boolean mo261(androidx.appcompat.view.menu.C0090 c0090, androidx.appcompat.view.menu.C0081 c0081) {
        return false;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 m299() {
        return this.f337;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public abstract void mo300(androidx.appcompat.view.menu.C0081 c0081, androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089 interfaceC0089);
}
