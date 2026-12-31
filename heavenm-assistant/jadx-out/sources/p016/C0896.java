package p016;

/* JADX INFO: renamed from: ଡ଼.ٵ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0896 extends android.widget.BaseAdapter {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f4351;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.util.List<java.lang.String> f4352 = new java.util.ArrayList();

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f4353 = com.lineagem.botv3.R.layout.support_simple_spinner_dropdown_item;

    public C0896(android.content.Context context, int i) {
        this.f4351 = new java.lang.ref.WeakReference<>(context);
        m4696(i);
    }

    @Override // android.widget.Adapter
    public int getCount() {
        return this.f4352.size();
    }

    @Override // android.widget.BaseAdapter, android.widget.SpinnerAdapter
    public android.view.View getDropDownView(int i, android.view.View view, android.view.ViewGroup viewGroup) {
        android.content.Context context = this.f4351.get();
        if (context == null) {
            return null;
        }
        if (view == null) {
            view = android.view.LayoutInflater.from(context).inflate(com.lineagem.botv3.R.layout.support_simple_spinner_dropdown_item, viewGroup, false);
        }
        android.widget.TextView textView = (android.widget.TextView) view.findViewById(android.R.id.text1);
        if (i < this.f4352.size()) {
            textView.setText(this.f4352.get(i));
        }
        return view;
    }

    @Override // android.widget.Adapter
    public java.lang.Object getItem(int i) {
        return this.f4352.get(i);
    }

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return i;
    }

    @Override // android.widget.Adapter
    public android.view.View getView(int i, android.view.View view, android.view.ViewGroup viewGroup) {
        android.content.Context context = this.f4351.get();
        if (context == null) {
            return null;
        }
        if (view == null) {
            view = android.view.LayoutInflater.from(context).inflate(android.R.layout.simple_spinner_item, viewGroup, false);
        }
        android.widget.TextView textView = (android.widget.TextView) view.findViewById(android.R.id.text1);
        if (i < this.f4352.size()) {
            textView.setText(this.f4352.get(i));
        }
        return view;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m4696(int i) {
        android.content.Context context = this.f4351.get();
        if (context == null) {
            return;
        }
        java.lang.String[] stringArray = context.getResources().getStringArray(i);
        this.f4352.clear();
        this.f4352.addAll(java.util.Arrays.asList(stringArray));
        notifyDataSetChanged();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m4697(int i, java.lang.String str) {
        this.f4352.set(i, str);
        notifyDataSetChanged();
    }
}
