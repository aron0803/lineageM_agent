package p016;

/* JADX INFO: renamed from: ଡ଼.㨒, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0941 extends androidx.recyclerview.widget.RecyclerView.AbstractC0393<androidx.recyclerview.widget.RecyclerView.AbstractC0419> implements p016.InterfaceC0946 {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public com.lineagem.botv3.model.C0728 f4449;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public java.lang.ref.WeakReference<p087.InterfaceC1749> f4450;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f4451;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.util.ArrayList<com.lineagem.botv3.model.C0728> f4452 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: ଡ଼.㨒$ᡋ, reason: contains not printable characters */
    public static class C0942 extends androidx.recyclerview.widget.RecyclerView.AbstractC0419 {

        /* JADX INFO: renamed from: խ, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4453;

        /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
        public android.widget.Button f4454;

        /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
        public android.widget.TextView f4455;

        /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
        public android.widget.TextView f4456;

        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4457;

        public C0942(android.widget.LinearLayout linearLayout) {
            super(linearLayout);
            this.f4457 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_enabled);
            this.f4455 = (android.widget.TextView) linearLayout.findViewById(com.lineagem.botv3.R.id.tv_map_type);
            this.f4456 = (android.widget.TextView) linearLayout.findViewById(com.lineagem.botv3.R.id.tv_map);
            this.f4454 = (android.widget.Button) linearLayout.findViewById(com.lineagem.botv3.R.id.btn_setting);
            this.f4453 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_resume_schedule);
        }
    }

    /* JADX INFO: renamed from: ଡ଼.㨒$ⰼ, reason: contains not printable characters */
    public static class C0943 extends androidx.recyclerview.widget.RecyclerView.AbstractC0419 {

        /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
        public android.widget.Button f4458;

        /* JADX INFO: renamed from: խ, reason: contains not printable characters */
        public android.widget.TextView f4459;

        /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4460;

        /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
        public android.widget.TextView f4461;

        /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4462;

        /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
        public android.widget.TextView f4463;

        /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
        public android.widget.TextView f4464;

        /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4465;

        /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4466;

        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4467;

        /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4468;

        /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4469;

        /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
        public androidx.appcompat.widget.AppCompatCheckBox f4470;

        /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
        public android.widget.Button f4471;

        public C0943(android.widget.LinearLayout linearLayout) {
            super(linearLayout);
            this.f4467 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_enabled);
            this.f4463 = (android.widget.TextView) linearLayout.findViewById(com.lineagem.botv3.R.id.tv_map_type);
            this.f4464 = (android.widget.TextView) linearLayout.findViewById(com.lineagem.botv3.R.id.tv_map);
            this.f4461 = (android.widget.TextView) linearLayout.findViewById(com.lineagem.botv3.R.id.tv_hunting_time);
            this.f4459 = (android.widget.TextView) linearLayout.findViewById(com.lineagem.botv3.R.id.tv_schedule_duration);
            this.f4458 = (android.widget.Button) linearLayout.findViewById(com.lineagem.botv3.R.id.btn_setting);
            this.f4471 = (android.widget.Button) linearLayout.findViewById(com.lineagem.botv3.R.id.btn_context_menu);
            this.f4469 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_week_sunday);
            this.f4460 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_week_monday);
            this.f4465 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_week_tuesday);
            this.f4470 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_week_wednesday);
            this.f4468 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_week_thursday);
            this.f4466 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_week_friday);
            this.f4462 = (androidx.appcompat.widget.AppCompatCheckBox) linearLayout.findViewById(com.lineagem.botv3.R.id.chk_week_saturday);
        }
    }

    /* JADX INFO: renamed from: ଡ଼.㨒$Ⲩ, reason: contains not printable characters */
    public class DialogInterfaceOnClickListenerC0944 implements android.content.DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ com.lineagem.botv3.model.C0728 f4472;

        public DialogInterfaceOnClickListenerC0944(com.lineagem.botv3.model.C0728 c0728) {
            this.f4472 = c0728;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(android.content.DialogInterface dialogInterface, int i) {
            int iIndexOf = p016.C0941.this.f4452.indexOf(this.f4472);
            if (i == 0) {
                p016.C0941.this.f4452.remove(this.f4472);
                p016.C0941.this.f4452.add(0, this.f4472);
                p016.C0941.this.m1844(iIndexOf + 1, 1);
            } else {
                if (i == 1) {
                    p016.C0941.this.f4452.remove(this.f4472);
                    p016.C0941.this.f4452.add(this.f4472);
                    p016.C0941 c0941 = p016.C0941.this;
                    c0941.m1844(iIndexOf + 1, c0941.f4452.size());
                    return;
                }
                if (i != 2) {
                    return;
                }
                p016.C0941.this.f4452.add(iIndexOf, (com.lineagem.botv3.model.C0728) p086.C1742.m7105(p086.C1742.m7106(this.f4472), com.lineagem.botv3.model.C0728.class));
                p016.C0941.this.m1859(iIndexOf + 1);
            }
        }
    }

    public C0941(android.content.Context context, p087.InterfaceC1749 interfaceC1749) {
        this.f4451 = new java.lang.ref.WeakReference<>(context);
        this.f4450 = new java.lang.ref.WeakReference<>(interfaceC1749);
        com.lineagem.botv3.model.C0728 c0728 = new com.lineagem.botv3.model.C0728();
        this.f4449 = c0728;
        c0728.m3694(-1);
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public static /* synthetic */ void m4750(android.content.Context context, android.content.DialogInterface dialogInterface) {
        android.widget.ListView listViewM202 = ((androidx.appcompat.app.DialogInterfaceC0063) dialogInterface).m202();
        listViewM202.setAdapter((android.widget.ListAdapter) new p016.C0971(context, listViewM202.getAdapter()));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: Խ */
    public int mo1837(int i) {
        return i == 0 ? 0 : 1;
    }

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public void m4756(com.lineagem.botv3.model.C0728 c0728) {
        this.f4449 = c0728;
        c0728.m3694(-1);
        m1856(0);
    }

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public final /* synthetic */ void m4757(com.lineagem.botv3.model.C0728 c0728, android.view.View view) {
        p087.InterfaceC1749 interfaceC1749 = this.f4450.get();
        if (interfaceC1749 != null) {
            interfaceC1749.mo4241(c0728, false);
        }
    }

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public final /* synthetic */ void m4758(p016.C0941.C0942 c0942, android.view.View view) {
        this.f4449.m3687(c0942.f4453.isChecked());
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public void m4759(com.lineagem.botv3.model.C0728 c0728, boolean z) {
        this.f4452.add(c0728);
        if (z) {
            m1859(this.f4452.size());
        }
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public void m4760() {
        this.f4449 = new com.lineagem.botv3.model.C0728();
        this.f4452.clear();
        m1854();
    }

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public void m4761(int i, int i2) {
        java.util.Collections.swap(this.f4452, i - 1, i2 - 1);
        m1844(i, i2);
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public final /* synthetic */ void m4762(p016.C0941.C0942 c0942, android.view.View view) {
        this.f4449.m3690(c0942.f4457.isChecked());
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: ⱍ */
    public int mo1848() {
        return this.f4452.size() + 1;
    }

    @Override // p016.InterfaceC0946
    /* JADX INFO: renamed from: Ⲩ */
    public java.util.List<com.lineagem.botv3.model.C0728> mo4709() {
        return this.f4452;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: わ */
    public androidx.recyclerview.widget.RecyclerView.AbstractC0419 mo1850(android.view.ViewGroup viewGroup, int i) {
        return i == 0 ? new p016.C0941.C0942((android.widget.LinearLayout) android.view.LayoutInflater.from(viewGroup.getContext()).inflate(com.lineagem.botv3.R.layout.item_schedule_header, viewGroup, false)) : new p016.C0941.C0943((android.widget.LinearLayout) android.view.LayoutInflater.from(viewGroup.getContext()).inflate(com.lineagem.botv3.R.layout.item_schedule, viewGroup, false));
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public com.lineagem.botv3.model.C0728 m4763() {
        return this.f4449;
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public void m4764(int i) {
        this.f4452.remove(i - 1);
        m1842(i);
    }

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public final /* synthetic */ void m4765(com.lineagem.botv3.model.C0728 c0728, final android.content.Context context, android.view.View view) {
        androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063M212 = new androidx.appcompat.app.DialogInterfaceC0063.C0064(view.getContext()).m203(com.lineagem.botv3.R.array.schedule_popup_menu, new p016.C0941.DialogInterfaceOnClickListenerC0944(c0728)).m212();
        dialogInterfaceC0063M212.setOnShowListener(new android.content.DialogInterface.OnShowListener() { // from class: ଡ଼.ᚑ
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(android.content.DialogInterface dialogInterface) {
                p016.C0941.m4750(context, dialogInterface);
            }
        });
        dialogInterfaceC0063M212.getWindow().setType(p067.C1496.f8041);
        dialogInterfaceC0063M212.show();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.AbstractC0393
    /* JADX INFO: renamed from: 䅗 */
    public void mo1857(androidx.recyclerview.widget.RecyclerView.AbstractC0419 abstractC0419, int i) {
        final android.content.Context context;
        if (abstractC0419 instanceof p016.C0941.C0942) {
            final p016.C0941.C0942 c0942 = (p016.C0941.C0942) abstractC0419;
            c0942.f4457.setChecked(this.f4449.m3631());
            c0942.f4455.setText(p067.C1497.m6528("C1xigCuuKvQT3S39\n", "7tL9ZbcezHqIO4Ri15/tc/mctZ0Usz6Y3ZW3kmtc8ak=\n"));
            c0942.f4456.setText(p067.C1497.m6528("ddHnnQNO0PDaXokH+v1kwGdN72iBVMm6e6cyasnnKeYOoMTz\n", "nEdseJbRNU5WuzmAHkXpJvvOCvc2vGg2niKEjnJxz2g=\n"));
            c0942.f4453.setChecked(this.f4449.m3635());
            c0942.f4457.setOnClickListener(new android.view.View.OnClickListener() { // from class: ଡ଼.䇄
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view) {
                    this.f4533.m4762(c0942, view);
                }
            });
            c0942.f4453.setOnClickListener(new android.view.View.OnClickListener() { // from class: ଡ଼.㾾
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view) {
                    this.f4495.m4758(c0942, view);
                }
            });
            c0942.f4454.setOnClickListener(new android.view.View.OnClickListener() { // from class: ଡ଼.ཝ
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view) {
                    this.f4369.m4766(view);
                }
            });
            return;
        }
        if (!(abstractC0419 instanceof p016.C0941.C0943) || (context = this.f4451.get()) == null) {
            return;
        }
        java.lang.String[] stringArray = context.getResources().getStringArray(com.lineagem.botv3.R.array.schedule_map_type_list);
        final p016.C0941.C0943 c0943 = (p016.C0941.C0943) abstractC0419;
        final com.lineagem.botv3.model.C0728 c0728 = this.f4452.get(i - 1);
        c0943.f4467.setChecked(c0728.m3631());
        if (stringArray.length > c0728.m3677()) {
            c0943.f4463.setText(stringArray[c0728.m3677()]);
        }
        java.lang.String strM3689 = c0728.m3689();
        if (c0728.m3684().f3255) {
            p099.C2065.C2066 c2066M7446 = p099.C2065.m7446(p067.C1497.m6528("0C5+/Nr3\n", "OJnRGWRmRclEvifInU/bb4xXDguakhsg8ePgZpBNvAs=\n") + (c0728.m3684().f3254 + 1) + p067.C1497.m6528("h4LQxg==\n", "qeaxslbp+UUm9CZKvjDEvp+okLE8RlHvBh/Ga0aEb8g=\n"));
            if (c2066M7446 != null) {
                strM3689 = c0728.m3689() + p067.C1497.m6528("oGFXHw7SCuSNuA==\n", "T93f97l971ocmDYmGTPnLUDcosQAnD4WKWsIWk14WlE=\n") + (c0728.m3684().f3254 + 1) + p067.C1497.m6528("2pQi\n", "NSi4W5TM0WoaoE/VHmjM8fi+4wQEkJNDs8VnxJ/mTx0=\n") + c2066M7446.m7447() + p067.C1497.m6528("Q3i/\n", "rMQ2vczs9a/ba//Dt0jx2lH6GAkW4ahtmVEyH4iaqRQ=\n");
            }
        }
        c0943.f4464.setText(strM3689);
        if (c0728.m3678()) {
            c0943.f4461.setText(p067.C1497.m6528("jqRb0J51\n", "ayHzNgnQLZml3tkHRgXaXAw7WapvS15Uz/fxM7d0k3k=\n"));
        } else {
            c0943.f4461.setText(c0728.m3646() + p067.C1497.m6528("QLfV\n", "YJr1MEc63a2GEyqEOaTlCzGCLgZZRnTPTFVcDLp5aIU=\n") + c0728.m3648());
        }
        if (c0728.m3642()) {
            c0943.f4459.setText(java.lang.String.valueOf(c0728.m3695()) + p067.C1497.m6528("mGOamfHa5Q==\n", "uIYSHxhKfWizyPgx11PmcX2LN3Ab8UXkvC2eLWqaTAw=\n"));
        } else {
            c0943.f4459.setText(p067.C1497.m6528("AKcMv5dI\n", "5imXWSz3pppnE707NPpLfRc5hO9ecB0eU+VLwHnEok8=\n"));
        }
        c0943.f4469.setChecked(c0728.m3673(0));
        c0943.f4460.setChecked(c0728.m3673(1));
        c0943.f4465.setChecked(c0728.m3673(2));
        c0943.f4470.setChecked(c0728.m3673(3));
        c0943.f4468.setChecked(c0728.m3673(4));
        c0943.f4466.setChecked(c0728.m3673(5));
        c0943.f4462.setChecked(c0728.m3673(6));
        c0943.f4467.setOnClickListener(new android.view.View.OnClickListener() { // from class: ଡ଼.㔋
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                c0728.m3690(c0943.f4467.isChecked());
            }
        });
        final androidx.appcompat.widget.AppCompatCheckBox[] appCompatCheckBoxArr = {c0943.f4469, c0943.f4460, c0943.f4465, c0943.f4470, c0943.f4468, c0943.f4466, c0943.f4462};
        for (final int i2 = 0; i2 < 7; i2++) {
            appCompatCheckBoxArr[i2].setOnClickListener(new android.view.View.OnClickListener() { // from class: ଡ଼.䀻
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view) {
                    com.lineagem.botv3.model.C0728 c0729 = c0728;
                    int i3 = i2;
                    c0729.m3639(p062.C1455.f7257[i3], appCompatCheckBoxArr[i3].isChecked());
                }
            });
        }
        c0943.f4458.setOnClickListener(new android.view.View.OnClickListener() { // from class: ଡ଼.㳪
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f4480.m4757(c0728, view);
            }
        });
        c0943.f4471.setOnClickListener(new android.view.View.OnClickListener() { // from class: ଡ଼.㙼
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f4441.m4765(c0728, context, view);
            }
        });
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public final /* synthetic */ void m4766(android.view.View view) {
        p087.InterfaceC1749 interfaceC1749 = this.f4450.get();
        if (interfaceC1749 != null) {
            interfaceC1749.mo4241(this.f4449, true);
        }
    }
}
