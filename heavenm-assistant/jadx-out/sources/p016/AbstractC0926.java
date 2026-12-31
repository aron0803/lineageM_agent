package p016;

/* JADX INFO: renamed from: ଡ଼.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0926<T> extends android.widget.BaseAdapter {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.util.List<T> f4419 = new java.util.ArrayList();

    @Override // android.widget.Adapter
    public int getCount() {
        return this.f4419.size();
    }

    @Override // android.widget.Adapter
    public java.lang.Object getItem(int i) {
        return this.f4419.get(i);
    }

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return i;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m4726() {
        this.f4419.clear();
        notifyDataSetChanged();
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.util.List<T> m4727() {
        return this.f4419;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m4728(T t) {
        this.f4419.add(t);
        notifyDataSetChanged();
    }
}
