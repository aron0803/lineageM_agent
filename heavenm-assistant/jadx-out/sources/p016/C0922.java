package p016;

/* JADX INFO: renamed from: ଡ଼.Ὗ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0922 extends androidx.recyclerview.widget.RecyclerView.AbstractC0393<androidx.recyclerview.widget.RecyclerView.AbstractC0419> implements p016.InterfaceC0946 {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f4403;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.util.List<com.lineagem.botv3.model.C0725> f4404 = new java.util.ArrayList();

    /* JADX INFO: renamed from: ଡ଼.Ὗ$Ⲩ, reason: contains not printable characters */
    public static class C0923 extends androidx.recyclerview.widget.RecyclerView.AbstractC0419 {

        /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4405;

        /* JADX INFO: renamed from: խ, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4406;

        /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4407;

        /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
        public android.widget.TextView f4408;

        /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
        public android.widget.TextView f4409;

        /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
        public android.widget.TextView f4410;

        /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4411;

        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4412;

        /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4413;

        /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4414;

        /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4415;

        public C0923(android.widget.LinearLayout linearLayout) {
            super(linearLayout);
            this.f4412 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_enabled);
            this.f4409 = (android.widget.TextView) linearLayout.findViewById(com.lineagem.botv3.R.id.tv_condition);
            this.f4410 = (android.widget.TextView) linearLayout.findViewById(com.lineagem.botv3.R.id.tv_time);
            this.f4408 = (android.widget.TextView) linearLayout.findViewById(com.lineagem.botv3.R.id.tv_backup_index);
            this.f4406 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_week_sunday);
            this.f4405 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_week_monday);
            this.f4415 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_week_tuesday);
            this.f4413 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_week_wednesday);
            this.f4407 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_week_thursday);
            this.f4411 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_week_friday);
            this.f4414 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_week_saturday);
        }
    }

    public C0922(android.content.Context context) {
        this.f4403 = new java.lang.ref.WeakReference<>(context);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: ⱍ */
    public int mo1848() {
        return this.f4404.size();
    }

    @Override // p016.InterfaceC0946
    /* JADX INFO: renamed from: Ⲩ */
    public java.util.List<com.lineagem.botv3.model.C0725> mo4709() {
        return this.f4404;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: わ */
    public androidx.recyclerview.widget.RecyclerView.AbstractC0419 mo1850(android.view.ViewGroup viewGroup, int i) {
        return new p016.C0922.C0923((android.widget.LinearLayout) android.view.LayoutInflater.from(viewGroup.getContext()).inflate(com.lineagem.botv3.R.layout.item_switch, viewGroup, false));
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public void m4723(com.lineagem.botv3.model.C0725 c0725, boolean z) {
        this.f4404.add(c0725);
        if (z) {
            m1859(this.f4404.size());
        }
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public void m4724(int i) {
        this.f4404.remove(i);
        m1842(i);
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public void m4725() {
        this.f4404.clear();
        m1854();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: 䅗 */
    public void mo1857(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, int i) {
        android.content.Context context = this.f4403.get();
        if (context != null) {
            final p016.C0922.C0923 c0923 = (p016.C0922.C0923) abstractC0419;
            final com.lineagem.botv3.model.C0725 c0725 = this.f4404.get(i);
            c0923.f4412.setChecked(c0725.m3601());
            c0923.f4409.setText(context.getResources().getStringArray(com.lineagem.botv3.R.array.switch_condition_type)[c0725.m3597()]);
            c0923.f4410.setText(c0725.m3606());
            c0923.f4406.setChecked(c0725.m3599(0));
            c0923.f4405.setChecked(c0725.m3599(1));
            c0923.f4415.setChecked(c0725.m3599(2));
            c0923.f4413.setChecked(c0725.m3599(3));
            c0923.f4407.setChecked(c0725.m3599(4));
            c0923.f4411.setChecked(c0725.m3599(5));
            c0923.f4414.setChecked(c0725.m3599(6));
            c0923.f4412.setOnClickListener(new android.view.View.OnClickListener() { // from class: ଡ଼.ᤖ
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view) {
                    c0725.m3602(c0923.f4412.isChecked());
                }
            });
            final androidx.appcompat.widget.AppCompatCheckBox[] appCompatCheckBoxArr = {c0923.f4406, c0923.f4405, c0923.f4415, c0923.f4413, c0923.f4407, c0923.f4411, c0923.f4414};
            p099.C2065.C2066 c2066M7446 = p099.C2065.m7446(p067.C1497.m6528("EfSkg0tz\n", "+VwJZuXphBu0H1Rl3bciUrpgBtiFm6N3g/woC7L3tWA=\n") + (c0725.m3600() + 1) + p067.C1497.m6528("nkalmg==\n", "sCLE7if6gt1BXyKYdhQfbxvyXn5pf3LhaOWq/LRkehw=\n"));
            if (c2066M7446 != null) {
                c0923.f4408.setText(p067.C1497.m6528("/Z7oIvH0ng==\n", "FTZFx19uvj84t2qKCnMIiFv6uTNVXxLjqJFQ0NBeClc=\n") + (c0725.m3600() + 1) + p067.C1497.m6528("hlJi\n", "pmhCNwMXm3jl65Ek9HAmftz3tIZznrVwXx2cLluiwBY=\n") + c2066M7446.m7447());
            } else {
                c0923.f4408.setText(p067.C1497.m6528("nN/Mywg3wQ==\n", "dHdhLqat4T2wmSURXA+X5a6J3m1tVxwWFqMSsE0uJEg=\n") + (c0725.m3600() + 1));
            }
            for (final int i2 = 0; i2 < 7; i2++) {
                appCompatCheckBoxArr[i2].setOnClickListener(new android.view.View.OnClickListener() { // from class: ଡ଼.㖝
                    @Override // android.view.View.OnClickListener
                    public final void onClick(android.view.View view) {
                        com.lineagem.botv3.model.C0725 c0726 = c0725;
                        int i3 = i2;
                        c0726.m3595(p062.C1455.f7257[i3], appCompatCheckBoxArr[i3].isChecked());
                    }
                });
            }
        }
    }
}
