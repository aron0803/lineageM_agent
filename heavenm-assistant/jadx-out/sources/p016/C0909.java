package p016;

/* JADX INFO: renamed from: ଡ଼.ᓶ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0909 extends androidx.recyclerview.widget.RecyclerView.AbstractC0393<p016.C0909.C0910> implements p016.InterfaceC0946 {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.util.List<com.lineagem.botv3.model.C0747> f4377 = new java.util.ArrayList();

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f4378;

    /* JADX INFO: renamed from: ଡ଼.ᓶ$Ⲩ, reason: contains not printable characters */
    public static class C0910 extends androidx.recyclerview.widget.RecyclerView.AbstractC0419 {

        /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
        public android.widget.TextView f4379;

        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4380;

        public C0910(android.view.View view) {
            super(view);
            this.f4380 = (androidx.appcompat.widget.AppCompatCheckBox) view.findViewById(com.lineagem.botv3.R.id.chk_monster_name);
            this.f4379 = (android.widget.TextView) view.findViewById(com.lineagem.botv3.R.id.tv_weapon_name);
        }
    }

    public C0909(android.content.Context context) {
        this.f4378 = new java.lang.ref.WeakReference<>(context);
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public void m4708(com.lineagem.botv3.model.C0747 c0747, boolean z) {
        this.f4377.add(c0747);
        if (z) {
            m1859(this.f4377.size() - 1);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: ⱍ */
    public int mo1848() {
        return this.f4377.size();
    }

    @Override // p016.InterfaceC0946
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.util.List<com.lineagem.botv3.model.C0747> mo4709() {
        return this.f4377;
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public void m4710() {
        this.f4377.clear();
        m1854();
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public void m4711(int i) {
        this.f4377.remove(i);
        m1842(i);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p016.C0909.C0910 mo1850(android.view.ViewGroup viewGroup, int i) {
        return new p016.C0909.C0910((android.widget.LinearLayout) android.view.LayoutInflater.from(viewGroup.getContext()).inflate(com.lineagem.botv3.R.layout.item_target_weapon, viewGroup, false));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void mo1857(final p016.C0909.C0910 c0910, int i) {
        if (this.f4378.get() != null) {
            final com.lineagem.botv3.model.C0747 c0747 = this.f4377.get(i);
            c0910.f4380.setChecked(c0747.m3809());
            c0910.f4380.setText(c0747.m3811());
            c0910.f4379.setText(c0747.m3808());
            c0910.f4380.setOnClickListener(new android.view.View.OnClickListener() { // from class: ଡ଼.ឡ
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view) {
                    c0747.m3812(c0910.f4380.isChecked());
                }
            });
        }
    }
}
