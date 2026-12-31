package p016;

/* JADX INFO: renamed from: ଡ଼.䅗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0958 extends p016.AbstractC0926<com.lineagem.botv3.model.C0742> {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f4504;

    /* JADX INFO: renamed from: ଡ଼.䅗$Ⲩ, reason: contains not printable characters */
    public class C0960 extends p087.AbstractC1761 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ com.lineagem.botv3.model.C0742 f4507;

        public C0960(com.lineagem.botv3.model.C0742 c0742) {
            this.f4507 = c0742;
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
            this.f4507.m3770(p086.C1746.m7122(charSequence.toString()));
        }
    }

    public C0958(android.content.Context context) {
        this.f4504 = new java.lang.ref.WeakReference<>(context);
    }

    @Override // android.widget.Adapter
    public android.view.View getView(final int i, android.view.View view, android.view.ViewGroup viewGroup) {
        android.content.Context context = this.f4504.get();
        if (context == null) {
            return null;
        }
        final com.lineagem.botv3.model.C0742 c0742 = (com.lineagem.botv3.model.C0742) this.f4419.get(i);
        android.view.View viewInflate = android.view.LayoutInflater.from(context).inflate(com.lineagem.botv3.R.layout.item_hotkey_view, (android.view.ViewGroup) null);
        androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox = (androidx.appcompat.widget.AppCompatCheckBox) viewInflate.findViewById(com.lineagem.botv3.R.id.chk_enabled);
        android.widget.EditText editText = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_second_value);
        androidx.appcompat.widget.AppCompatSpinner appCompatSpinner = (androidx.appcompat.widget.AppCompatSpinner) viewInflate.findViewById(com.lineagem.botv3.R.id.spn_hotkey_index);
        androidx.appcompat.widget.AppCompatButton appCompatButton = (androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_remove);
        appCompatCheckBox.setChecked(c0742.m3771());
        appCompatCheckBox.setOnCheckedChangeListener(new android.widget.CompoundButton.OnCheckedChangeListener() { // from class: ଡ଼.ᔫ
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(android.widget.CompoundButton compoundButton, boolean z) {
                c0742.m3772(z);
            }
        });
        editText.setText(java.lang.String.valueOf(c0742.m3766()));
        editText.addTextChangedListener(new p016.C0958.C0960(c0742));
        appCompatSpinner.setSelection(c0742.m3769());
        appCompatSpinner.setOnItemSelectedListener(new p016.C0958.C0959(c0742));
        appCompatButton.setOnClickListener(new android.view.View.OnClickListener() { // from class: ଡ଼.ܓ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view2) {
                this.f4354.m4790(i, view2);
            }
        });
        return viewInflate;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final /* synthetic */ void m4790(int i, android.view.View view) {
        this.f4419.remove(i);
        notifyDataSetChanged();
    }

    /* JADX INFO: renamed from: ଡ଼.䅗$ᡋ, reason: contains not printable characters */
    public class C0959 implements android.widget.AdapterView.OnItemSelectedListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ com.lineagem.botv3.model.C0742 f4505;

        public C0959(com.lineagem.botv3.model.C0742 c0742) {
            this.f4505 = c0742;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(android.widget.AdapterView<?> adapterView, android.view.View view, int i, long j) {
            this.f4505.m3768(i);
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(android.widget.AdapterView<?> adapterView) {
        }
    }
}
