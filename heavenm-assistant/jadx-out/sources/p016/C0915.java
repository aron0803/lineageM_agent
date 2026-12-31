package p016;

/* JADX INFO: renamed from: ଡ଼.ᠰ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0915 extends androidx.recyclerview.widget.RecyclerView.AbstractC0393<p016.C0915.C0916> implements p016.InterfaceC0946 {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f4387;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.util.List<com.lineagem.botv3.model.C0737> f4388 = new java.util.ArrayList();

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f4389;

    /* JADX INFO: renamed from: ଡ଼.ᠰ$Ⲩ, reason: contains not printable characters */
    public static class C0916 extends androidx.recyclerview.widget.RecyclerView.AbstractC0419 {

        /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4390;

        /* JADX INFO: renamed from: խ, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4391;

        /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4392;

        /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
        public android.widget.TextView f4393;

        /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
        public android.widget.TextView f4394;

        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public android.widget.LinearLayout f4395;

        public C0916(android.widget.LinearLayout linearLayout) {
            super(linearLayout);
            this.f4395 = linearLayout;
            this.f4393 = (android.widget.TextView) linearLayout.findViewById(com.lineagem.botv3.R.id.tv_buff_card);
            this.f4394 = (android.widget.TextView) linearLayout.findViewById(com.lineagem.botv3.R.id.tv_area);
            this.f4392 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_team);
            this.f4391 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_buff_hp);
            this.f4390 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_buff_recover_hp);
        }
    }

    public C0915(android.content.Context context, int i) {
        this.f4389 = new java.lang.ref.WeakReference<>(context);
        this.f4387 = i;
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public void m4716() {
        this.f4388.clear();
        m1854();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: ⱍ */
    public int mo1848() {
        return this.f4388.size();
    }

    @Override // p016.InterfaceC0946
    /* JADX INFO: renamed from: Ⲩ */
    public java.util.List<com.lineagem.botv3.model.C0737> mo4709() {
        return this.f4388;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void mo1857(p016.C0915.C0916 c0916, int i) {
        java.lang.String strM6433;
        android.content.Context context = this.f4389.get();
        if (context != null) {
            com.lineagem.botv3.model.C0737 c0737 = this.f4388.get(i);
            java.lang.StringBuilder sb = new java.lang.StringBuilder();
            java.util.Iterator<java.lang.Integer> it = c0737.m3741().iterator();
            while (it.hasNext()) {
                p062.C1453.C1454 c1454M6424 = p062.C1453.m6424(it.next().intValue());
                if (c1454M6424 != null) {
                    if (sb.length() > 0) {
                        strM6433 = p067.C1497.m6528("6qvB\n", "CStAEHnJlENnq5okp7l6AfqO9qEMIU0C+tk1kpGVzbA=\n") + c1454M6424.m6433();
                    } else {
                        strM6433 = c1454M6424.m6433();
                    }
                    sb.append(strM6433);
                }
            }
            c0916.f4393.setText(sb.toString());
            java.lang.String[] stringArray = context.getResources().getStringArray(com.lineagem.botv3.R.array.popup_class_expedition_area_list);
            int i2 = 0;
            while (true) {
                int[] iArr = p062.C1436.f6558;
                if (i2 >= iArr.length) {
                    break;
                }
                if (iArr[i2] == c0737.m3744()) {
                    c0916.f4394.setText(stringArray[i2]);
                    break;
                }
                i2++;
            }
            c0916.f4392.setChecked(c0737.m3742() > 0);
            c0916.f4391.setChecked(c0737.m3746());
            c0916.f4390.setChecked(c0737.m3747());
        }
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public void m4718(int i) {
        this.f4388.remove(i);
        m1842(i);
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public void m4719(com.lineagem.botv3.model.C0737 c0737, boolean z) {
        this.f4388.add(c0737);
        if (z) {
            m1859(this.f4388.size() - 1);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p016.C0915.C0916 mo1850(android.view.ViewGroup viewGroup, int i) {
        return new p016.C0915.C0916((android.widget.LinearLayout) android.view.LayoutInflater.from(viewGroup.getContext()).inflate(com.lineagem.botv3.R.layout.item_class_expedition, viewGroup, false));
    }
}
