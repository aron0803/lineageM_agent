package p016;

/* JADX INFO: renamed from: ଡ଼.㘣, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0933 extends p016.AbstractC0926<com.lineagem.botv3.model.C0743> {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f4432;

    /* JADX INFO: renamed from: ଡ଼.㘣$ᡋ, reason: contains not printable characters */
    public class C0934 extends p087.AbstractC1761 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ com.lineagem.botv3.model.C0743 f4433;

        public C0934(com.lineagem.botv3.model.C0743 c0743) {
            this.f4433 = c0743;
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
            this.f4433.m3773(p086.C1746.m7122(charSequence.toString()));
        }
    }

    /* JADX INFO: renamed from: ଡ଼.㘣$ⰼ, reason: contains not printable characters */
    public class C0935 extends p087.AbstractC1761 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ com.lineagem.botv3.model.C0743 f4435;

        public C0935(com.lineagem.botv3.model.C0743 c0743) {
            this.f4435 = c0743;
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
            this.f4435.m3774(charSequence.toString());
        }
    }

    /* JADX INFO: renamed from: ଡ଼.㘣$Ⲩ, reason: contains not printable characters */
    public class C0936 extends p087.AbstractC1761 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ com.lineagem.botv3.model.C0743 f4437;

        public C0936(com.lineagem.botv3.model.C0743 c0743) {
            this.f4437 = c0743;
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
            this.f4437.m3779(p086.C1746.m7122(charSequence.toString()));
        }
    }

    /* JADX INFO: renamed from: ଡ଼.㘣$㷘, reason: contains not printable characters */
    public class C0937 extends p087.C1766 {

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ com.lineagem.botv3.model.C0743 f4439;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C0937(android.content.Context context, android.widget.EditText editText, com.lineagem.botv3.model.C0743 c0743) {
            super(context, editText);
            this.f4439 = c0743;
        }

        @Override // p087.C1766
        /* JADX INFO: renamed from: 䊌 */
        public void mo4706(java.lang.String str) {
            this.f4439.m3774(str);
        }
    }

    public C0933(android.content.Context context) {
        this.f4432 = new java.lang.ref.WeakReference<>(context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public /* synthetic */ void m4737(int i, android.view.View view) {
        this.f4419.remove(i);
        notifyDataSetChanged();
    }

    @Override // android.widget.Adapter
    public android.view.View getView(final int i, android.view.View view, android.view.ViewGroup viewGroup) {
        final android.content.Context context = this.f4432.get();
        if (context == null) {
            return null;
        }
        final com.lineagem.botv3.model.C0743 c0743 = (com.lineagem.botv3.model.C0743) this.f4419.get(i);
        android.view.View viewInflate = android.view.LayoutInflater.from(context).inflate(com.lineagem.botv3.R.layout.item_skill_view, (android.view.ViewGroup) null);
        androidx.appcompat.widget.AppCompatCheckBox appCompatCheckBox = (androidx.appcompat.widget.AppCompatCheckBox) viewInflate.findViewById(com.lineagem.botv3.R.id.chk_enabled);
        android.widget.EditText editText = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_mp_value);
        android.widget.EditText editText2 = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_second_value);
        androidx.appcompat.widget.AppCompatButton appCompatButton = (androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_remove);
        androidx.appcompat.widget.AppCompatButton appCompatButton2 = (androidx.appcompat.widget.AppCompatButton) viewInflate.findViewById(com.lineagem.botv3.R.id.btn_skill_read);
        final android.widget.EditText editText3 = (android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.edt_skill_name);
        appCompatCheckBox.setChecked(c0743.m3782());
        appCompatCheckBox.setOnCheckedChangeListener(new android.widget.CompoundButton.OnCheckedChangeListener() { // from class: ଡ଼.ᯤ
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(android.widget.CompoundButton compoundButton, boolean z) {
                c0743.m3777(z);
            }
        });
        editText.setText(java.lang.String.valueOf(c0743.m3778()));
        editText.addTextChangedListener(new p016.C0933.C0936(c0743));
        editText2.setText(java.lang.String.valueOf(c0743.m3775()));
        editText2.addTextChangedListener(new p016.C0933.C0934(c0743));
        editText3.setText(c0743.m3776());
        editText3.addTextChangedListener(new p016.C0933.C0935(c0743));
        appCompatButton.setOnClickListener(new android.view.View.OnClickListener() { // from class: ଡ଼.ሧ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view2) {
                this.f4370.m4737(i, view2);
            }
        });
        appCompatButton2.setOnClickListener(new android.view.View.OnClickListener() { // from class: ଡ଼.ᓕ
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view2) {
                this.f4373.m4740(context, editText3, c0743, view2);
            }
        });
        return viewInflate;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final /* synthetic */ void m4740(android.content.Context context, android.widget.EditText editText, com.lineagem.botv3.model.C0743 c0743, android.view.View view) {
        new p138.AsyncTaskC2646(new p016.C0933.C0937(context, editText, c0743)).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
    }
}
