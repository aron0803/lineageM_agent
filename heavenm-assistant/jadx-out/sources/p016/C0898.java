package p016;

/* JADX INFO: renamed from: ଡ଼.ܟ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0898 extends android.widget.BaseAdapter {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.util.List<com.lineagem.botv3.model.C0738> f4356 = new java.util.ArrayList();

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f4357;

    /* JADX INFO: renamed from: ଡ଼.ܟ$ᡋ, reason: contains not printable characters */
    public class C0899 extends p087.AbstractC1761 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ com.lineagem.botv3.model.C0738 f4358;

        public C0899(com.lineagem.botv3.model.C0738 c0738) {
            this.f4358 = c0738;
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
            this.f4358.m3753(p086.C1746.m7122(charSequence.toString()));
        }
    }

    /* JADX INFO: renamed from: ଡ଼.ܟ$ⰼ, reason: contains not printable characters */
    public class C0900 extends p087.AbstractC1761 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ com.lineagem.botv3.model.C0738 f4360;

        public C0900(com.lineagem.botv3.model.C0738 c0738) {
            this.f4360 = c0738;
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
            this.f4360.m3748(charSequence.toString());
        }
    }

    /* JADX INFO: renamed from: ଡ଼.ܟ$Ⲩ, reason: contains not printable characters */
    public class C0901 extends p087.AbstractC1761 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ com.lineagem.botv3.model.C0738 f4362;

        public C0901(com.lineagem.botv3.model.C0738 c0738) {
            this.f4362 = c0738;
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
            this.f4362.m3755(p086.C1746.m7122(charSequence.toString()));
        }
    }

    /* JADX INFO: renamed from: ଡ଼.ܟ$㷘, reason: contains not printable characters */
    public class C0902 extends p087.C1766 {

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ com.lineagem.botv3.model.C0738 f4364;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C0902(android.content.Context context, android.widget.EditText editText, com.lineagem.botv3.model.C0738 c0738) {
            super(context, editText);
            this.f4364 = c0738;
        }

        @Override // p087.C1766
        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public void mo4706(java.lang.String str) {
            this.f4364.m3748(str);
        }
    }

    public C0898(android.content.Context context) {
        this.f4357 = new java.lang.ref.WeakReference<>(context);
    }

    @Override // android.widget.Adapter
    public int getCount() {
        return this.f4356.size();
    }

    @Override // android.widget.Adapter
    public java.lang.Object getItem(int i) {
        return this.f4356.get(i);
    }

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return i;
    }

    @Override // android.widget.Adapter
    public android.view.View getView(final int i, android.view.View view, android.view.ViewGroup viewGroup) {
        final android.content.Context context = this.f4357.get();
        if (context == null) {
            return null;
        }
        final com.lineagem.botv3.model.C0738 c0738 = this.f4356.get(i);
        android.view.View viewInflate = android.view.LayoutInflater.from(context).inflate(com.lineagem.botv3.R.layout.item_skill_range_view, (android.view.ViewGroup) null);
        androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox = (androidx.appcompat.widget.AppCompatCheckBox) viewInflate.findViewById(com.lineagem.botv3.R.id.chk_enabled);
        android.widget.EditText editText = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_amount_value);
        android.widget.EditText editText2 = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_mp_value);
        androidx.appcompat.widget.AppCompatButton appCompatButton = (androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_remove);
        androidx.appcompat.widget.AppCompatButton appCompatButton2 = (androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_skill_read);
        final android.widget.EditText editText3 = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_skill_name);
        appCompatCheckBox.setChecked(c0738.m3754());
        appCompatCheckBox.setOnCheckedChangeListener(new android.widget.CompoundButton.OnCheckedChangeListener() { // from class: ଡ଼.₪
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(android.widget.CompoundButton compoundButton, boolean z) {
                c0738.m3751(z);
            }
        });
        editText.setText(java.lang.String.valueOf(c0738.m3752()));
        editText.addTextChangedListener(new p016.C0898.C0901(c0738));
        editText2.setText(java.lang.String.valueOf(c0738.m3749()));
        editText2.addTextChangedListener(new p016.C0898.C0899(c0738));
        editText3.setText(c0738.m3750());
        editText3.addTextChangedListener(new p016.C0898.C0900(c0738));
        appCompatButton.setOnClickListener(new android.view.View.OnClickListener() { // from class: ଡ଼.ࡗ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view2) {
                this.f4366.m4703(i, view2);
            }
        });
        appCompatButton2.setOnClickListener(new android.view.View.OnClickListener() { // from class: ଡ଼.䆺
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view2) {
                this.f4529.m4701(context, editText3, c0738, view2);
            }
        });
        return viewInflate;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final /* synthetic */ void m4701(android.content.Context context, android.widget.EditText editText, com.lineagem.botv3.model.C0738 c0738, android.view.View view) {
        new p138.AsyncTaskC2646(new p016.C0898.C0902(context, editText, c0738)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public java.util.List<com.lineagem.botv3.model.C0738> m4702() {
        return this.f4356;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final /* synthetic */ void m4703(int i, android.view.View view) {
        this.f4356.remove(i);
        notifyDataSetChanged();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m4704(com.lineagem.botv3.model.C0738 c0738) {
        this.f4356.add(c0738);
        notifyDataSetChanged();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m4705() {
        this.f4356.clear();
        notifyDataSetChanged();
    }
}
