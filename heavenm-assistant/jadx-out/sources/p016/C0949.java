package p016;

/* JADX INFO: renamed from: ଡ଼.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0949 extends p016.AbstractC0926<com.lineagem.botv3.model.C0739> {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f4482;

    /* JADX INFO: renamed from: ଡ଼.㷘$Ⲩ, reason: contains not printable characters */
    public class C0951 extends p087.AbstractC1761 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ com.lineagem.botv3.model.C0739 f4485;

        public C0951(com.lineagem.botv3.model.C0739 c0739) {
            this.f4485 = c0739;
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
            this.f4485.m3758(charSequence.toString());
        }
    }

    public C0949(android.content.Context context) {
        this.f4482 = new java.lang.ref.WeakReference<>(context);
    }

    @Override // android.widget.Adapter
    public android.view.View getView(final int i, android.view.View view, android.view.ViewGroup viewGroup) {
        final android.content.Context context = this.f4482.get();
        if (context == null) {
            return null;
        }
        final com.lineagem.botv3.model.C0739 c0739 = (com.lineagem.botv3.model.C0739) this.f4419.get(i);
        android.view.View viewInflate = android.view.LayoutInflater.from(context).inflate(com.lineagem.botv3.R.layout.item_advance_blacklist, (android.view.ViewGroup) null);
        androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox = (androidx.appcompat.widget.AppCompatCheckBox) viewInflate.findViewById(com.lineagem.botv3.R.id.chk_enabled);
        final android.widget.EditText editText = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_player_name);
        androidx.appcompat.widget.AppCompatSpinner appCompatSpinner = (androidx.appcompat.widget.AppCompatSpinner) viewInflate.findViewById(com.lineagem.botv3.R.id.spn_escape_action);
        androidx.appcompat.widget.AppCompatButton appCompatButton = (androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_player_blacklist_read);
        androidx.appcompat.widget.AppCompatButton appCompatButton2 = (androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_remove);
        appCompatCheckBox.setChecked(c0739.m3757());
        appCompatCheckBox.setOnCheckedChangeListener(new android.widget.CompoundButton.OnCheckedChangeListener() { // from class: ଡ଼.Ⲩ
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(android.widget.CompoundButton compoundButton, boolean z) {
                c0739.m3760(z);
            }
        });
        editText.setText(c0739.m3756());
        editText.addTextChangedListener(new p016.C0949.C0951(c0739));
        appCompatSpinner.setSelection(c0739.m3759());
        appCompatSpinner.setOnItemSelectedListener(new p016.C0949.C0950(c0739));
        appCompatButton.setOnClickListener(new android.view.View.OnClickListener() { // from class: ଡ଼.ᡋ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view2) {
                new p138.AsyncTaskC2637(new p087.C1762(context, p087.C1762.EnumC1763.f9032, editText, true)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
            }
        });
        appCompatButton2.setOnClickListener(new android.view.View.OnClickListener() { // from class: ଡ଼.ⰼ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view2) {
                this.f4417.m4774(i, view2);
            }
        });
        return viewInflate;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final /* synthetic */ void m4774(int i, android.view.View view) {
        this.f4419.remove(i);
        notifyDataSetChanged();
    }

    /* JADX INFO: renamed from: ଡ଼.㷘$ᡋ, reason: contains not printable characters */
    public class C0950 implements android.widget.AdapterView.OnItemSelectedListener {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ com.lineagem.botv3.model.C0739 f4483;

        public C0950(com.lineagem.botv3.model.C0739 c0739) {
            this.f4483 = c0739;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(android.widget.AdapterView<?> adapterView, android.view.View view, int i, long j) {
            this.f4483.m3761(i);
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(android.widget.AdapterView<?> adapterView) {
        }
    }
}
