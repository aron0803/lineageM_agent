package p016;

/* JADX INFO: renamed from: ଡ଼.わ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0929 extends androidx.recyclerview.widget.RecyclerView.AbstractC0393<p016.C0929.C0930> implements p016.InterfaceC0946 {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.util.List<com.lineagem.botv3.model.C0726> f4422 = new java.util.ArrayList();

    /* JADX INFO: renamed from: ଡ଼.わ$Ⲩ, reason: contains not printable characters */
    public static class C0930 extends androidx.recyclerview.widget.RecyclerView.AbstractC0419 {

        /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
        public android.widget.TextView f4423;

        /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
        public android.widget.TextView f4424;

        /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4425;

        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public android.widget.LinearLayout f4426;

        public C0930(android.widget.LinearLayout linearLayout) {
            super(linearLayout);
            this.f4426 = linearLayout;
            this.f4424 = (android.widget.TextView) linearLayout.findViewById(com.lineagem.botv3.R.id.tv_item_name);
            this.f4425 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_delete);
            this.f4423 = (android.widget.TextView) linearLayout.findViewById(com.lineagem.botv3.R.id.tv_reserve_amount);
        }
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public void m4730(com.lineagem.botv3.model.C0726 c0726, boolean z) {
        this.f4422.add(c0726);
        if (z) {
            m1859(this.f4422.size() - 1);
        }
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public void m4731(int i) {
        this.f4422.remove(i);
        m1842(i);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: ⱍ */
    public int mo1848() {
        return this.f4422.size();
    }

    @Override // p016.InterfaceC0946
    /* JADX INFO: renamed from: Ⲩ */
    public java.util.List<com.lineagem.botv3.model.C0726> mo4709() {
        return this.f4422;
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public void m4732() {
        this.f4422.clear();
        m1854();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p016.C0929.C0930 mo1850(android.view.ViewGroup viewGroup, int i) {
        return new p016.C0929.C0930((android.widget.LinearLayout) android.view.LayoutInflater.from(viewGroup.getContext()).inflate(com.lineagem.botv3.R.layout.item_item_filter, viewGroup, false));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void mo1857(p016.C0929.C0930 c0930, int i) {
        final com.lineagem.botv3.model.C0726 c0726 = this.f4422.get(i);
        c0930.f4425.setOnCheckedChangeListener(null);
        c0930.f4424.setText(c0726.m3609());
        c0930.f4425.setChecked(c0726.m3608());
        c0930.f4423.setText(java.lang.String.valueOf(c0726.m3607()));
        c0930.f4425.setOnCheckedChangeListener(new android.widget.CompoundButton.OnCheckedChangeListener() { // from class: ଡ଼.ฝ
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(android.widget.CompoundButton compoundButton, boolean z) {
                c0726.m3610(z);
            }
        });
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public com.lineagem.botv3.model.C0726 m4735(int i) {
        return this.f4422.get(i);
    }
}
