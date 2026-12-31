package p016;

/* JADX INFO: renamed from: ଡ଼.䆛, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0963 extends android.widget.BaseAdapter {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.util.List<com.lineagem.botv3.model.C0753> f4517 = new java.util.ArrayList();

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f4518;

    /* JADX INFO: renamed from: ଡ଼.䆛$ᡋ, reason: contains not printable characters */
    public class C0964 extends p087.AbstractC1761 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ com.lineagem.botv3.model.C0753 f4519;

        public C0964(com.lineagem.botv3.model.C0753 c0753) {
            this.f4519 = c0753;
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
            this.f4519.m3855(p086.C1746.m7122(charSequence.toString()));
        }
    }

    /* JADX INFO: renamed from: ଡ଼.䆛$㷘, reason: contains not printable characters */
    public class C0967 extends p087.AbstractC1761 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ com.lineagem.botv3.model.C0753 f4525;

        public C0967(com.lineagem.botv3.model.C0753 c0753) {
            this.f4525 = c0753;
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
            this.f4525.m3861(p086.C1746.m7122(charSequence.toString()));
        }
    }

    public C0963(android.content.Context context) {
        this.f4518 = new java.lang.ref.WeakReference<>(context);
    }

    @Override // android.widget.Adapter
    public int getCount() {
        return this.f4517.size();
    }

    @Override // android.widget.Adapter
    public java.lang.Object getItem(int i) {
        return this.f4517.get(i);
    }

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return i;
    }

    @Override // android.widget.Adapter
    public android.view.View getView(final int i, android.view.View view, android.view.ViewGroup viewGroup) {
        android.content.Context context = this.f4518.get();
        if (context == null) {
            return null;
        }
        final com.lineagem.botv3.model.C0753 c0753 = this.f4517.get(i);
        android.view.View viewInflate = android.view.LayoutInflater.from(context).inflate(com.lineagem.botv3.R.layout.item_buff_skill_view, (android.view.ViewGroup) null);
        androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox = (androidx.appcompat.widget.AppCompatCheckBox) viewInflate.findViewById(com.lineagem.botv3.R.id.chk_enabled);
        androidx.appcompat.widget.AppCompatSpinner appCompatSpinner = (androidx.appcompat.widget.AppCompatSpinner) viewInflate.findViewById(com.lineagem.botv3.R.id.spn_hp_condition);
        android.widget.EditText editText = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_hp_value);
        androidx.appcompat.widget.AppCompatSpinner appCompatSpinner2 = (androidx.appcompat.widget.AppCompatSpinner) viewInflate.findViewById(com.lineagem.botv3.R.id.spn_mp_condition);
        android.widget.EditText editText2 = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_mp_value);
        androidx.appcompat.widget.AppCompatSpinner appCompatSpinner3 = (androidx.appcompat.widget.AppCompatSpinner) viewInflate.findViewById(com.lineagem.botv3.R.id.spn_skill);
        androidx.appcompat.widget.AppCompatButton appCompatButton = (androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_remove);
        appCompatCheckBox.setChecked(c0753.m3858());
        appCompatCheckBox.setOnCheckedChangeListener(new android.widget.CompoundButton.OnCheckedChangeListener() { // from class: ଡ଼.㭈
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(android.widget.CompoundButton compoundButton, boolean z) {
                c0753.m3860(z);
            }
        });
        appCompatSpinner.setSelection(c0753.m3859());
        appCompatSpinner.setOnItemSelectedListener(new p016.C0963.C0966(c0753));
        editText.setText(java.lang.String.valueOf(c0753.m3856()));
        editText.addTextChangedListener(new p016.C0963.C0964(c0753));
        appCompatSpinner2.setSelection(c0753.m3857());
        appCompatSpinner2.setOnItemSelectedListener(new p016.C0963.C0965(c0753));
        editText2.setText(java.lang.String.valueOf(c0753.m3862()));
        editText2.addTextChangedListener(new p016.C0963.C0967(c0753));
        appCompatSpinner3.setSelection(c0753.m3865());
        appCompatSpinner3.setOnItemSelectedListener(new p016.C0963.C0968(c0753));
        appCompatButton.setOnClickListener(new android.view.View.OnClickListener() { // from class: ଡ଼.㿊
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view2) {
                this.f4497.m4801(i, view2);
            }
        });
        return viewInflate;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m4800(com.lineagem.botv3.model.C0753 c0753) {
        this.f4517.add(c0753);
        notifyDataSetChanged();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final /* synthetic */ void m4801(int i, android.view.View view) {
        this.f4517.remove(i);
        notifyDataSetChanged();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m4802() {
        this.f4517.clear();
        notifyDataSetChanged();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.util.List<com.lineagem.botv3.model.C0753> m4803() {
        return this.f4517;
    }

    /* JADX INFO: renamed from: ଡ଼.䆛$ⰼ, reason: contains not printable characters */
    public class C0965 implements android.widget.AdapterView.OnItemSelectedListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ com.lineagem.botv3.model.C0753 f4521;

        public C0965(com.lineagem.botv3.model.C0753 c0753) {
            this.f4521 = c0753;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(android.widget.AdapterView<?> adapterView, android.view.View view, int i, long j) {
            this.f4521.m3864(i);
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(android.widget.AdapterView<?> adapterView) {
        }
    }

    /* JADX INFO: renamed from: ଡ଼.䆛$Ⲩ, reason: contains not printable characters */
    public class C0966 implements android.widget.AdapterView.OnItemSelectedListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ com.lineagem.botv3.model.C0753 f4523;

        public C0966(com.lineagem.botv3.model.C0753 c0753) {
            this.f4523 = c0753;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(android.widget.AdapterView<?> adapterView, android.view.View view, int i, long j) {
            this.f4523.m3854(i);
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(android.widget.AdapterView<?> adapterView) {
        }
    }

    /* JADX INFO: renamed from: ଡ଼.䆛$䊌, reason: contains not printable characters */
    public class C0968 implements android.widget.AdapterView.OnItemSelectedListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ com.lineagem.botv3.model.C0753 f4527;

        public C0968(com.lineagem.botv3.model.C0753 c0753) {
            this.f4527 = c0753;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(android.widget.AdapterView<?> adapterView, android.view.View view, int i, long j) {
            this.f4527.m3863(i);
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(android.widget.AdapterView<?> adapterView) {
        }
    }
}
