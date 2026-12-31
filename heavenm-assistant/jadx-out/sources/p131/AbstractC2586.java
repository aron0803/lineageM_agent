package p131;

/* JADX INFO: renamed from: 㿊.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC2586 implements p131.InterfaceC2583, androidx.appcompat.view.menu.InterfaceC0069, android.widget.AdapterView.OnItemClickListener {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.graphics.Rect f11269;

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public static androidx.appcompat.view.menu.C0086 m9298(android.widget.ListAdapter listAdapter) {
        return listAdapter instanceof android.widget.HeaderViewListAdapter ? (androidx.appcompat.view.menu.C0086) ((android.widget.HeaderViewListAdapter) listAdapter).getWrappedAdapter() : (androidx.appcompat.view.menu.C0086) listAdapter;
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public static boolean m9299(androidx.appcompat.view.menu.C0090 c0090) {
        int size = c0090.size();
        for (int i = 0; i < size; i++) {
            android.view.MenuItem item = c0090.getItem(i);
            if (item.isVisible() && item.getIcon() != null) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public static int m9300(android.widget.ListAdapter listAdapter, android.view.ViewGroup viewGroup, android.content.Context context, int i) {
        int iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(0, 0);
        int iMakeMeasureSpec2 = android.view.View.MeasureSpec.makeMeasureSpec(0, 0);
        int count = listAdapter.getCount();
        int i2 = 0;
        int i3 = 0;
        android.view.View view = null;
        for (int i4 = 0; i4 < count; i4++) {
            int itemViewType = listAdapter.getItemViewType(i4);
            if (itemViewType != i3) {
                view = null;
                i3 = itemViewType;
            }
            if (viewGroup == null) {
                viewGroup = new android.widget.FrameLayout(context);
            }
            view = listAdapter.getView(i4, view, viewGroup);
            view.measure(iMakeMeasureSpec, iMakeMeasureSpec2);
            int measuredWidth = view.getMeasuredWidth();
            if (measuredWidth >= i) {
                return i;
            }
            if (measuredWidth > i2) {
                i2 = measuredWidth;
            }
        }
        return i2;
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public void onItemClick(android.widget.AdapterView<?> adapterView, android.view.View view, int i, long j) {
        android.widget.ListAdapter listAdapter = (android.widget.ListAdapter) adapterView.getAdapter();
        m9298(listAdapter).f397.m376((android.view.MenuItem) listAdapter.getItem(i), this, mo280() ? 0 : 4);
    }

    /* JADX INFO: renamed from: ܓ */
    public abstract void mo266(android.view.View view);

    /* JADX INFO: renamed from: ฝ */
    public abstract void mo267(boolean z);

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: ᜩ */
    public boolean mo254(androidx.appcompat.view.menu.C0090 c0090, androidx.appcompat.view.menu.C0081 c0081) {
        return false;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public android.graphics.Rect m9301() {
        return this.f11269;
    }

    /* JADX INFO: renamed from: Ṝ */
    public abstract void mo269(boolean z);

    /* JADX INFO: renamed from: ⲏ */
    public abstract void mo271(int i);

    /* JADX INFO: renamed from: わ */
    public abstract void mo272(int i);

    /* JADX INFO: renamed from: 㧷 */
    public abstract void mo274(int i);

    /* JADX INFO: renamed from: 㬸 */
    public abstract void mo275(android.widget.PopupWindow.OnDismissListener onDismissListener);

    /* JADX INFO: renamed from: 㿊 */
    public abstract void mo278(androidx.appcompat.view.menu.C0090 c0090);

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public void m9302(android.graphics.Rect rect) {
        this.f11269 = rect;
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: 䅮 */
    public boolean mo261(androidx.appcompat.view.menu.C0090 c0090, androidx.appcompat.view.menu.C0081 c0081) {
        return false;
    }

    /* JADX INFO: renamed from: 䆛 */
    public boolean mo280() {
        return true;
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069
    /* JADX INFO: renamed from: ᡋ */
    public void mo255(android.content.Context context, androidx.appcompat.view.menu.C0090 c0090) {
    }
}
