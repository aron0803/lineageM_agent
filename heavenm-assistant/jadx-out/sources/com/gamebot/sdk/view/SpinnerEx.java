package com.gamebot.sdk.view;

/* JADX INFO: loaded from: classes.dex */
public class SpinnerEx extends androidx.appcompat.widget.AppCompatSpinner implements p104.InterfaceC2155 {

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean f2195;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean f2196;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public java.lang.String f2197;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public int f2198;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public boolean f2199;

    public SpinnerEx(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet, android.R.attr.spinnerStyle);
        this.f2197 = "";
        this.f2198 = 0;
        this.f2199 = false;
        this.f2196 = false;
        this.f2195 = false;
        m2593(context, attributeSet);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    private void m2593(android.content.Context context, android.util.AttributeSet attributeSet) {
        if (attributeSet != null) {
            android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, com.gamebot.sdk.C0537.f2248);
            this.f2197 = typedArrayObtainStyledAttributes.getString(com.gamebot.sdk.C0537.f2246);
            this.f2198 = typedArrayObtainStyledAttributes.getInt(com.gamebot.sdk.C0537.f2264, 0);
            this.f2195 = typedArrayObtainStyledAttributes.getBoolean(com.gamebot.sdk.C0537.f2261, false);
            typedArrayObtainStyledAttributes.recycle();
            if (getAdapter() != null) {
                if (p136.C2602.m9336(this.f2197, this.f2198) < getAdapter().getCount()) {
                    setSelection(p136.C2602.m9336(this.f2197, this.f2198));
                }
                this.f2199 = true;
            }
        }
        this.f2196 = true;
    }

    public int getDefaultIndex() {
        return this.f2198;
    }

    @Override // p104.InterfaceC2155
    public java.lang.String getUniqueKey() {
        return this.f2197;
    }

    @Override // androidx.appcompat.widget.AppCompatSpinner, android.widget.Spinner, android.view.View
    public boolean performClick() {
        if (!this.f2195) {
            return super.performClick();
        }
        java.util.ArrayList arrayList = new java.util.ArrayList();
        for (int i = 0; i < getAdapter().getCount(); i++) {
            arrayList.add((java.lang.String) getAdapter().getItem(i));
        }
        java.lang.CharSequence[] charSequenceArr = new java.lang.CharSequence[arrayList.size()];
        arrayList.toArray(charSequenceArr);
        androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063M212 = new androidx.appcompat.app.DialogInterfaceC0063.C0064(getContext(), com.gamebot.sdk.C0536.f2202).m207(charSequenceArr, new android.content.DialogInterface.OnClickListener() { // from class: 㝬.䊌
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i2) {
                this.f10294.m2594(dialogInterface, i2);
            }
        }).m212();
        if (android.os.Build.VERSION.SDK_INT >= 26) {
            dialogInterfaceC0063M212.getWindow().setType(2038);
        } else {
            dialogInterfaceC0063M212.getWindow().setType(2003);
        }
        android.view.Window window = dialogInterfaceC0063M212.getWindow();
        android.view.WindowManager.LayoutParams attributes = window.getAttributes();
        attributes.gravity = 80;
        attributes.flags &= -3;
        window.setAttributes(attributes);
        dialogInterfaceC0063M212.show();
        return true;
    }

    @Override // p104.InterfaceC2155
    /* JADX INFO: renamed from: ⰼ */
    public void mo2588() {
        p136.C2602.m9338(this.f2197, getSelectedItemPosition());
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final /* synthetic */ void m2594(android.content.DialogInterface dialogInterface, int i) {
        if (i >= 0) {
            setSelection(i);
        }
    }

    @Override // androidx.appcompat.widget.AppCompatSpinner, android.widget.AdapterView
    public void setAdapter(android.widget.SpinnerAdapter spinnerAdapter) {
        super.setAdapter(spinnerAdapter);
        if (this.f2199 || !this.f2196) {
            return;
        }
        setSelection(p136.C2602.m9336(this.f2197, this.f2198));
        this.f2199 = true;
    }
}
