package p016;

/* JADX INFO: renamed from: ଡ଼.䅮, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0961 extends androidx.recyclerview.widget.RecyclerView.AbstractC0393<p016.C0961.C0962> implements p016.InterfaceC0946 {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f4509;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.util.List<com.lineagem.botv3.model.C0736> f4510 = new java.util.ArrayList();

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f4511;

    /* JADX INFO: renamed from: ଡ଼.䅮$Ⲩ, reason: contains not printable characters */
    public static class C0962 extends androidx.recyclerview.widget.RecyclerView.AbstractC0419 {

        /* JADX INFO: renamed from: խ, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4512;

        /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4513;

        /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
        public android.widget.TextView f4514;

        /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
        public android.widget.TextView f4515;

        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public android.widget.LinearLayout f4516;

        public C0962(android.widget.LinearLayout linearLayout) {
            super(linearLayout);
            this.f4516 = linearLayout;
            this.f4514 = (android.widget.TextView) linearLayout.findViewById(com.lineagem.botv3.R.id.tv_buff_card);
            this.f4515 = (android.widget.TextView) linearLayout.findViewById(com.lineagem.botv3.R.id.tv_area);
            this.f4513 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_buff_hp);
            this.f4512 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_buff_recover_hp);
        }
    }

    public C0961(android.content.Context context, int i) {
        this.f4511 = new java.lang.ref.WeakReference<>(context);
        this.f4509 = i;
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public void m4793(int i) {
        this.f4510.remove(i);
        m1842(i);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: ⱍ */
    public int mo1848() {
        return this.f4510.size();
    }

    @Override // p016.InterfaceC0946
    /* JADX INFO: renamed from: Ⲩ */
    public java.util.List<com.lineagem.botv3.model.C0736> mo4709() {
        return this.f4510;
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public void m4794(com.lineagem.botv3.model.C0736 c0736, boolean z) {
        this.f4510.add(c0736);
        if (z) {
            m1859(this.f4510.size() - 1);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p016.C0961.C0962 mo1850(android.view.ViewGroup viewGroup, int i) {
        return new p016.C0961.C0962((android.widget.LinearLayout) android.view.LayoutInflater.from(viewGroup.getContext()).inflate(com.lineagem.botv3.R.layout.item_buff_card_expedition, viewGroup, false));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void mo1857(final p016.C0961.C0962 c0962, int i) {
        android.content.Context context = this.f4511.get();
        if (context != null) {
            final com.lineagem.botv3.model.C0736 c0736 = this.f4510.get(i);
            c0962.f4514.setText(c0736.m3732());
            int i2 = this.f4509;
            if (i2 == 2) {
                c0962.f4515.setText(context.getResources().getStringArray(com.lineagem.botv3.R.array.popup_magic_doll_expedition_area_list)[c0736.m3735()]);
            } else if (i2 == 98) {
                c0962.f4515.setText(context.getResources().getStringArray(com.lineagem.botv3.R.array.popup_holy_stuff_expedition_area_list)[c0736.m3735()]);
            }
            c0962.f4513.setChecked(c0736.m3733());
            c0962.f4512.setChecked(c0736.m3737());
            c0962.f4513.setOnClickListener(new android.view.View.OnClickListener() { // from class: ଡ଼.Խ
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view) {
                    c0736.m3734(c0962.f4513.isChecked());
                }
            });
            c0962.f4512.setOnClickListener(new android.view.View.OnClickListener() { // from class: ଡ଼.ᜩ
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view) {
                    c0736.m3736(c0962.f4512.isChecked());
                }
            });
        }
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public void m4797() {
        this.f4510.clear();
        m1854();
    }
}
