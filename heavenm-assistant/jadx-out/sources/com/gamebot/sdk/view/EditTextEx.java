package com.gamebot.sdk.view;

/* JADX INFO: loaded from: classes.dex */
public class EditTextEx extends p141.C2682 implements p104.InterfaceC2155 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public java.lang.String f2192;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public java.lang.String f2193;

    public EditTextEx(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet, android.R.attr.editTextStyle);
        this.f2193 = "";
        this.f2192 = "";
        m2590(context, attributeSet);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    private void m2590(android.content.Context context, android.util.AttributeSet attributeSet) {
        if (attributeSet != null) {
            android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, com.gamebot.sdk.C0537.f2244);
            this.f2193 = typedArrayObtainStyledAttributes.getString(com.gamebot.sdk.C0537.f2207);
            this.f2192 = typedArrayObtainStyledAttributes.getString(com.gamebot.sdk.C0537.f2305);
            typedArrayObtainStyledAttributes.recycle();
            setText(p136.C2602.m9334(this.f2193, this.f2192));
        }
    }

    public java.lang.String getDefaultText() {
        return this.f2192;
    }

    @Override // p104.InterfaceC2155
    public java.lang.String getUniqueKey() {
        return this.f2193;
    }

    @Override // p104.InterfaceC2155
    /* JADX INFO: renamed from: ⰼ */
    public void mo2588() {
        p136.C2602.m9335(this.f2193, getText().toString());
    }
}
