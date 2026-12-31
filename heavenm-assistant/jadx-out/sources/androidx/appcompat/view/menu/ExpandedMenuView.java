package androidx.appcompat.view.menu;

/* JADX INFO: loaded from: classes.dex */
public final class ExpandedMenuView extends android.widget.ListView implements androidx.appcompat.view.menu.C0090.InterfaceC0091, androidx.appcompat.view.menu.InterfaceC0088, android.widget.AdapterView.OnItemClickListener {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final int[] f247 = {android.R.attr.background, android.R.attr.divider};

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0090 f248;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f249;

    public ExpandedMenuView(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, android.R.attr.listViewStyle);
    }

    public int getWindowAnimations() {
        return this.f249;
    }

    @Override // android.widget.ListView, android.widget.AbsListView, android.widget.AdapterView, android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        setChildrenDrawingCacheEnabled(false);
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public void onItemClick(android.widget.AdapterView adapterView, android.view.View view, int i, long j) {
        mo233((androidx.appcompat.view.menu.C0081) getAdapter().getItem(i));
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0088
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void mo232(androidx.appcompat.view.menu.C0090 c0090) {
        this.f248 = c0090;
    }

    @Override // androidx.appcompat.view.menu.C0090.InterfaceC0091
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public boolean mo233(androidx.appcompat.view.menu.C0081 c0081) {
        return this.f248.m357(c0081, 0);
    }

    public ExpandedMenuView(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(context, attributeSet);
        setOnItemClickListener(this);
        p141.C2689 c2689M9561 = p141.C2689.m9561(context, attributeSet, f247, i, 0);
        if (c2689M9561.m9575(0)) {
            setBackgroundDrawable(c2689M9561.m9576(0));
        }
        if (c2689M9561.m9575(1)) {
            setDivider(c2689M9561.m9576(1));
        }
        c2689M9561.m9573();
    }
}
