package p016;

/* JADX INFO: renamed from: ଡ଼.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0971 implements android.widget.ListAdapter {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.content.Context f4535;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.widget.ListAdapter f4536;

    public C0971(android.content.Context context, android.widget.ListAdapter listAdapter) {
        this.f4535 = context;
        this.f4536 = listAdapter;
    }

    @Override // android.widget.ListAdapter
    public boolean areAllItemsEnabled() {
        return this.f4536.areAllItemsEnabled();
    }

    @Override // android.widget.Adapter
    public int getCount() {
        return this.f4536.getCount();
    }

    @Override // android.widget.Adapter
    public java.lang.Object getItem(int i) {
        return this.f4536.getItem(i);
    }

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return this.f4536.getItemId(i);
    }

    @Override // android.widget.Adapter
    public int getItemViewType(int i) {
        return this.f4536.getItemViewType(i);
    }

    @Override // android.widget.Adapter
    public android.view.View getView(int i, android.view.View view, android.view.ViewGroup viewGroup) {
        android.view.View view2 = this.f4536.getView(i, view, viewGroup);
        android.widget.TextView textView = (android.widget.TextView) view2;
        textView.setLayoutParams(new android.widget.AbsListView.LayoutParams(-1, (int) android.util.TypedValue.applyDimension(1, 32.0f, this.f4535.getResources().getDisplayMetrics())));
        textView.setTextSize(0, 22.0f);
        return view2;
    }

    @Override // android.widget.Adapter
    public int getViewTypeCount() {
        return this.f4536.getViewTypeCount();
    }

    @Override // android.widget.Adapter
    public boolean hasStableIds() {
        return this.f4536.hasStableIds();
    }

    @Override // android.widget.Adapter
    public boolean isEmpty() {
        return this.f4536.isEmpty();
    }

    @Override // android.widget.ListAdapter
    public boolean isEnabled(int i) {
        return this.f4536.isEnabled(i);
    }

    @Override // android.widget.Adapter
    public void registerDataSetObserver(android.database.DataSetObserver dataSetObserver) {
        this.f4536.registerDataSetObserver(dataSetObserver);
    }

    @Override // android.widget.Adapter
    public void unregisterDataSetObserver(android.database.DataSetObserver dataSetObserver) {
        this.f4536.unregisterDataSetObserver(dataSetObserver);
    }
}
