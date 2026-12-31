package p016;

/* JADX INFO: renamed from: ଡ଼.㧷, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0939 extends androidx.recyclerview.widget.RecyclerView.AbstractC0393<p016.C0939.C0940> implements p016.InterfaceC0946 {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.util.List<com.lineagem.botv3.model.C0750> f4444 = new java.util.ArrayList();

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.content.Context f4445;

    /* JADX INFO: renamed from: ଡ଼.㧷$Ⲩ, reason: contains not printable characters */
    public static class C0940 extends androidx.recyclerview.widget.RecyclerView.AbstractC0419 {

        /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
        public android.widget.TextView f4446;

        /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
        public android.widget.TextView f4447;

        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public android.widget.LinearLayout f4448;

        public C0940(android.widget.LinearLayout linearLayout) {
            super(linearLayout);
            this.f4448 = linearLayout;
            this.f4446 = (android.widget.TextView) linearLayout.findViewById(com.lineagem.botv3.R.id.tv_monster_name);
            this.f4447 = (android.widget.TextView) this.f4448.findViewById(com.lineagem.botv3.R.id.tv_filter_mode);
        }
    }

    public C0939(android.content.Context context) {
        this.f4445 = context;
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public void m4741() {
        this.f4444.clear();
        m1854();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: ⱍ */
    public int mo1848() {
        return this.f4444.size();
    }

    @Override // p016.InterfaceC0946
    /* JADX INFO: renamed from: Ⲩ */
    public java.util.List<com.lineagem.botv3.model.C0750> mo4709() {
        return this.f4444;
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public com.lineagem.botv3.model.C0750 m4742(int i) {
        if (i < 0 || i >= this.f4444.size()) {
            return null;
        }
        return this.f4444.get(i);
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public void m4743(int i) {
        this.f4444.remove(i);
        m1842(i);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p016.C0939.C0940 mo1850(android.view.ViewGroup viewGroup, int i) {
        return new p016.C0939.C0940((android.widget.LinearLayout) android.view.LayoutInflater.from(viewGroup.getContext()).inflate(com.lineagem.botv3.R.layout.item_monster_filter, viewGroup, false));
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public void m4745(com.lineagem.botv3.model.C0750 c0750, boolean z) {
        this.f4444.add(c0750);
        if (z) {
            m1859(this.f4444.size() - 1);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void mo1857(p016.C0939.C0940 c0940, int i) {
        java.lang.String[] stringArray = this.f4445.getResources().getStringArray(com.lineagem.botv3.R.array.popup_monster_filter_mode_list);
        com.lineagem.botv3.model.C0750 c0750 = this.f4444.get(i);
        c0940.f4446.setText(c0750.m3831());
        c0940.f4447.setText(stringArray[c0750.m3833()]);
    }
}
