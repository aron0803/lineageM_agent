package androidx.appcompat.app;

/* JADX INFO: renamed from: androidx.appcompat.app.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class DialogInterfaceC0063 extends p112.DialogC2287 implements android.content.DialogInterface {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final androidx.appcompat.app.AlertController f232;

    /* JADX INFO: renamed from: androidx.appcompat.app.Ⲩ$Ⲩ, reason: contains not printable characters */
    public static class C0064 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final int f233;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final androidx.appcompat.app.AlertController.C0052 f234;

        public C0064(android.content.Context context) {
            this(context, androidx.appcompat.app.DialogInterfaceC0063.m201(context, 0));
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public androidx.appcompat.app.DialogInterfaceC0063.C0064 m203(int i, android.content.DialogInterface.OnClickListener onClickListener) {
            androidx.appcompat.app.AlertController.C0052 c0052 = this.f234;
            c0052.f189 = c0052.f194.getResources().getTextArray(i);
            this.f234.f181 = onClickListener;
            return this;
        }

        /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
        public androidx.appcompat.app.DialogInterfaceC0063.C0064 m204(android.widget.ListAdapter listAdapter, int i, android.content.DialogInterface.OnClickListener onClickListener) {
            androidx.appcompat.app.AlertController.C0052 c0052 = this.f234;
            c0052.f193 = listAdapter;
            c0052.f181 = onClickListener;
            c0052.f200 = i;
            c0052.f184 = true;
            return this;
        }

        /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
        public androidx.appcompat.app.DialogInterfaceC0063.C0064 m205(java.lang.CharSequence charSequence) {
            this.f234.f192 = charSequence;
            return this;
        }

        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public androidx.appcompat.app.DialogInterfaceC0063.C0064 m206(int i, android.content.DialogInterface.OnClickListener onClickListener) {
            androidx.appcompat.app.AlertController.C0052 c0052 = this.f234;
            c0052.f185 = c0052.f194.getText(i);
            this.f234.f203 = onClickListener;
            return this;
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public androidx.appcompat.app.DialogInterfaceC0063.C0064 m207(java.lang.CharSequence[] charSequenceArr, android.content.DialogInterface.OnClickListener onClickListener) {
            androidx.appcompat.app.AlertController.C0052 c0052 = this.f234;
            c0052.f189 = charSequenceArr;
            c0052.f181 = onClickListener;
            return this;
        }

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public androidx.appcompat.app.DialogInterfaceC0063.C0064 m208(android.content.DialogInterface.OnKeyListener onKeyListener) {
            this.f234.f202 = onKeyListener;
            return this;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public android.content.Context m209() {
            return this.f234.f194;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public androidx.appcompat.app.DialogInterfaceC0063.C0064 m210(android.widget.ListAdapter listAdapter, android.content.DialogInterface.OnClickListener onClickListener) {
            androidx.appcompat.app.AlertController.C0052 c0052 = this.f234;
            c0052.f193 = listAdapter;
            c0052.f181 = onClickListener;
            return this;
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public androidx.appcompat.app.DialogInterfaceC0063.C0064 m211(int i) {
            this.f234.f191 = i;
            return this;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public androidx.appcompat.app.DialogInterfaceC0063 m212() {
            androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063 = new androidx.appcompat.app.DialogInterfaceC0063(this.f234.f194, this.f233);
            this.f234.m183(dialogInterfaceC0063.f232);
            dialogInterfaceC0063.setCancelable(this.f234.f178);
            if (this.f234.f178) {
                dialogInterfaceC0063.setCanceledOnTouchOutside(true);
            }
            dialogInterfaceC0063.setOnCancelListener(this.f234.f195);
            dialogInterfaceC0063.setOnDismissListener(this.f234.f199);
            android.content.DialogInterface.OnKeyListener onKeyListener = this.f234.f202;
            if (onKeyListener != null) {
                dialogInterfaceC0063.setOnKeyListener(onKeyListener);
            }
            return dialogInterfaceC0063;
        }

        /* JADX INFO: renamed from: わ, reason: contains not printable characters */
        public androidx.appcompat.app.DialogInterfaceC0063.C0064 m213(android.view.View view) {
            androidx.appcompat.app.AlertController.C0052 c0052 = this.f234;
            c0052.f173 = view;
            c0052.f175 = 0;
            c0052.f208 = false;
            return this;
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public androidx.appcompat.app.DialogInterfaceC0063.C0064 m214(android.graphics.drawable.Drawable drawable) {
            this.f234.f205 = drawable;
            return this;
        }

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public androidx.appcompat.app.DialogInterfaceC0063.C0064 m215(java.lang.CharSequence charSequence) {
            this.f234.f174 = charSequence;
            return this;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public androidx.appcompat.app.DialogInterfaceC0063.C0064 m216(boolean z) {
            this.f234.f178 = z;
            return this;
        }

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public androidx.appcompat.app.DialogInterfaceC0063.C0064 m217(java.lang.CharSequence[] charSequenceArr, boolean[] zArr, android.content.DialogInterface.OnMultiChoiceClickListener onMultiChoiceClickListener) {
            androidx.appcompat.app.AlertController.C0052 c0052 = this.f234;
            c0052.f189 = charSequenceArr;
            c0052.f188 = onMultiChoiceClickListener;
            c0052.f204 = zArr;
            c0052.f198 = true;
            return this;
        }

        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public androidx.appcompat.app.DialogInterfaceC0063.C0064 m218(int i) {
            androidx.appcompat.app.AlertController.C0052 c0052 = this.f234;
            c0052.f192 = c0052.f194.getText(i);
            return this;
        }

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public androidx.appcompat.app.DialogInterfaceC0063.C0064 m219(int i) {
            androidx.appcompat.app.AlertController.C0052 c0052 = this.f234;
            c0052.f174 = c0052.f194.getText(i);
            return this;
        }

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public androidx.appcompat.app.DialogInterfaceC0063.C0064 m220(int i, android.content.DialogInterface.OnClickListener onClickListener) {
            androidx.appcompat.app.AlertController.C0052 c0052 = this.f234;
            c0052.f207 = c0052.f194.getText(i);
            this.f234.f186 = onClickListener;
            return this;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public androidx.appcompat.app.DialogInterfaceC0063.C0064 m221(android.view.View view) {
            this.f234.f201 = view;
            return this;
        }

        public C0064(android.content.Context context, int i) {
            this.f234 = new androidx.appcompat.app.AlertController.C0052(new android.view.ContextThemeWrapper(context, androidx.appcompat.app.DialogInterfaceC0063.m201(context, i)));
            this.f233 = i;
        }
    }

    public DialogInterfaceC0063(android.content.Context context, int i) {
        super(context, m201(context, i));
        this.f232 = new androidx.appcompat.app.AlertController(getContext(), this, getWindow());
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static int m201(android.content.Context context, int i) {
        if (((i >>> 24) & 255) >= 1) {
            return i;
        }
        android.util.TypedValue typedValue = new android.util.TypedValue();
        context.getTheme().resolveAttribute(p078.C1688.f8519, typedValue, true);
        return typedValue.resourceId;
    }

    @Override // p112.DialogC2287, android.app.Dialog
    public void onCreate(android.os.Bundle bundle) {
        super.onCreate(bundle);
        this.f232.m180();
    }

    @Override // android.app.Dialog, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, android.view.KeyEvent keyEvent) {
        if (this.f232.m168(i, keyEvent)) {
            return true;
        }
        return super.onKeyDown(i, keyEvent);
    }

    @Override // android.app.Dialog, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i, android.view.KeyEvent keyEvent) {
        if (this.f232.m172(i, keyEvent)) {
            return true;
        }
        return super.onKeyUp(i, keyEvent);
    }

    @Override // p112.DialogC2287, android.app.Dialog
    public void setTitle(java.lang.CharSequence charSequence) {
        super.setTitle(charSequence);
        this.f232.m159(charSequence);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.widget.ListView m202() {
        return this.f232.m175();
    }
}
