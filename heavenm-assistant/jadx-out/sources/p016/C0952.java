package p016;

/* JADX INFO: renamed from: ଡ଼.㻷, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0952 extends androidx.recyclerview.widget.RecyclerView.AbstractC0393<p016.C0952.C0953> implements p016.InterfaceC0946 {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.util.List<com.lineagem.botv3.model.C0752> f4487 = new java.util.ArrayList();

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f4488;

    /* JADX INFO: renamed from: ଡ଼.㻷$Ⲩ, reason: contains not printable characters */
    public static class C0953 extends androidx.recyclerview.widget.RecyclerView.AbstractC0419 {

        /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4489;

        /* JADX INFO: renamed from: խ, reason: contains not printable characters */
        public android.widget.TextView f4490;

        /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
        public android.widget.TextView f4491;

        /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
        public android.widget.TextView f4492;

        /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
        public android.widget.TextView f4493;

        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4494;

        public C0953(android.view.View view) {
            super(view);
            this.f4494 = (androidx.appcompat.widget.AppCompatCheckBox) view.findViewById(com.lineagem.botv3.R.id.chk_monster_name);
            this.f4492 = (android.widget.TextView) view.findViewById(com.lineagem.botv3.R.id.tv_condition);
            this.f4493 = (android.widget.TextView) view.findViewById(com.lineagem.botv3.R.id.tv_value);
            this.f4491 = (android.widget.TextView) view.findViewById(com.lineagem.botv3.R.id.tv_period);
            this.f4490 = (android.widget.TextView) view.findViewById(com.lineagem.botv3.R.id.tv_skill_name);
            this.f4489 = (androidx.appcompat.widget.AppCompatCheckBox) view.findViewById(com.lineagem.botv3.R.id.chk_disable_trigger);
        }
    }

    public C0952(android.content.Context context) {
        this.f4488 = new java.lang.ref.WeakReference<>(context);
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public void m4777(int i) {
        this.f4487.remove(i);
        m1842(i);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: ⱍ */
    public int mo1848() {
        return this.f4487.size();
    }

    @Override // p016.InterfaceC0946
    /* JADX INFO: renamed from: Ⲩ */
    public java.util.List<com.lineagem.botv3.model.C0752> mo4709() {
        return this.f4487;
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public void m4778(com.lineagem.botv3.model.C0752 c0752, boolean z) {
        this.f4487.add(c0752);
        if (z) {
            m1859(this.f4487.size() - 1);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p016.C0952.C0953 mo1850(android.view.ViewGroup viewGroup, int i) {
        return new p016.C0952.C0953((android.widget.LinearLayout) android.view.LayoutInflater.from(viewGroup.getContext()).inflate(com.lineagem.botv3.R.layout.item_target_skill, viewGroup, false));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void mo1857(final p016.C0952.C0953 c0953, int i) {
        android.content.Context context = this.f4488.get();
        if (context != null) {
            final com.lineagem.botv3.model.C0752 c0752 = this.f4487.get(i);
            c0953.f4494.setChecked(c0752.m3838());
            c0953.f4494.setText(c0752.m3843());
            c0953.f4492.setText(context.getResources().getStringArray(com.lineagem.botv3.R.array.normal_target_skill_condition_list)[c0752.m3846()]);
            c0953.f4493.setText(java.lang.String.valueOf(c0752.m3845()));
            c0953.f4491.setText(java.lang.String.valueOf(c0752.m3844()));
            c0953.f4490.setText(c0752.m3849());
            c0953.f4489.setChecked(c0752.m3847());
            c0953.f4494.setOnClickListener(new android.view.View.OnClickListener() { // from class: ଡ଼.䂼
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view) {
                    c0752.m3848(c0953.f4494.isChecked());
                }
            });
            c0953.f4489.setOnClickListener(new android.view.View.OnClickListener() { // from class: ଡ଼.ᨅ
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view) {
                    c0752.m3851(c0953.f4489.isChecked());
                }
            });
        }
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public void m4781() {
        this.f4487.clear();
        m1854();
    }
}
