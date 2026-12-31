package com.gamebot.sdk.view;

/* JADX INFO: loaded from: classes.dex */
public class CheckBoxEx extends androidx.appcompat.widget.AppCompatCheckBox implements p104.InterfaceC2155 {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public java.lang.String f2190;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean f2191;

    public CheckBoxEx(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet, android.R.attr.checkboxStyle);
        this.f2190 = "";
        this.f2191 = false;
        m2587(context, attributeSet);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    private void m2587(android.content.Context context, android.util.AttributeSet attributeSet) {
        if (attributeSet != null) {
            android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, com.gamebot.sdk.C0537.f2279);
            this.f2190 = typedArrayObtainStyledAttributes.getString(com.gamebot.sdk.C0537.f2299);
            this.f2191 = typedArrayObtainStyledAttributes.getBoolean(com.gamebot.sdk.C0537.f2312, false);
            typedArrayObtainStyledAttributes.recycle();
            setChecked(p136.C2602.m9330(this.f2190, this.f2191));
        }
    }

    public boolean getDefaultValue() {
        return this.f2191;
    }

    @Override // p104.InterfaceC2155
    public java.lang.String getUniqueKey() {
        return this.f2190;
    }

    @Override // android.widget.CompoundButton
    public void setOnCheckedChangeListener(final android.widget.CompoundButton.OnCheckedChangeListener onCheckedChangeListener) {
        super.setOnCheckedChangeListener(onCheckedChangeListener);
        new android.os.Handler(android.os.Looper.getMainLooper()).post(new java.lang.Runnable() { // from class: 㝬.㷘
            @Override // java.lang.Runnable
            public final void run() {
                this.f10292.m2589(onCheckedChangeListener);
            }
        });
    }

    @Override // p104.InterfaceC2155
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void mo2588() {
        p136.C2602.m9329(this.f2190, isChecked());
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final /* synthetic */ void m2589(android.widget.CompoundButton.OnCheckedChangeListener onCheckedChangeListener) {
        onCheckedChangeListener.onCheckedChanged(this, isChecked());
    }
}
