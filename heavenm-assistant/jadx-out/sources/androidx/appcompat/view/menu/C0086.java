package androidx.appcompat.view.menu;

/* JADX INFO: renamed from: androidx.appcompat.view.menu.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0086 extends android.widget.BaseAdapter {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0090 f397;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f398 = -1;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final android.view.LayoutInflater f399;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final int f400;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean f401;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final boolean f402;

    public C0086(androidx.appcompat.view.menu.C0090 c0090, android.view.LayoutInflater layoutInflater, boolean z, int i) {
        this.f402 = z;
        this.f399 = layoutInflater;
        this.f397 = c0090;
        this.f400 = i;
        m332();
    }

    @Override // android.widget.Adapter
    public int getCount() {
        java.util.ArrayList<androidx.appcompat.view.menu.C0081> arrayListM346 = this.f402 ? this.f397.m346() : this.f397.m384();
        return this.f398 < 0 ? arrayListM346.size() : arrayListM346.size() - 1;
    }

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return i;
    }

    @Override // android.widget.Adapter
    public android.view.View getView(int i, android.view.View view, android.view.ViewGroup viewGroup) {
        if (view == null) {
            view = this.f399.inflate(this.f400, viewGroup, false);
        }
        int groupId = getItem(i).getGroupId();
        int i2 = i - 1;
        androidx.appcompat.view.menu.ListMenuItemView listMenuItemView = (androidx.appcompat.view.menu.ListMenuItemView) view;
        listMenuItemView.setGroupDividerEnabled(this.f397.mo342() && groupId != (i2 >= 0 ? getItem(i2).getGroupId() : groupId));
        androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089 interfaceC0089 = (androidx.appcompat.view.menu.InterfaceC0088.InterfaceC0089) view;
        if (this.f401) {
            listMenuItemView.setForceShowIcon(true);
        }
        interfaceC0089.mo228(getItem(i), 0);
        return view;
    }

    @Override // android.widget.BaseAdapter
    public void notifyDataSetChanged() {
        m332();
        super.notifyDataSetChanged();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0090 m330() {
        return this.f397;
    }

    @Override // android.widget.Adapter
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public androidx.appcompat.view.menu.C0081 getItem(int i) {
        java.util.ArrayList<androidx.appcompat.view.menu.C0081> arrayListM346 = this.f402 ? this.f397.m346() : this.f397.m384();
        int i2 = this.f398;
        if (i2 >= 0 && i >= i2) {
            i++;
        }
        return arrayListM346.get(i);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m332() {
        androidx.appcompat.view.menu.C0081 c0081M367 = this.f397.m367();
        if (c0081M367 != null) {
            java.util.ArrayList<androidx.appcompat.view.menu.C0081> arrayListM346 = this.f397.m346();
            int size = arrayListM346.size();
            for (int i = 0; i < size; i++) {
                if (arrayListM346.get(i) == c0081M367) {
                    this.f398 = i;
                    return;
                }
            }
        }
        this.f398 = -1;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m333(boolean z) {
        this.f401 = z;
    }
}
