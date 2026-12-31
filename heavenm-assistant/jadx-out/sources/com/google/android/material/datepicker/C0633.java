package com.google.android.material.datepicker;

/* JADX INFO: renamed from: com.google.android.material.datepicker.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C0633 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final android.graphics.Paint f2814;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final com.google.android.material.datepicker.C0632 f2815;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final com.google.android.material.datepicker.C0632 f2816;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final com.google.android.material.datepicker.C0632 f2817;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final com.google.android.material.datepicker.C0632 f2818;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final com.google.android.material.datepicker.C0632 f2819;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final com.google.android.material.datepicker.C0632 f2820;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final com.google.android.material.datepicker.C0632 f2821;

    public C0633(android.content.Context context) {
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(p058.C1344.m6171(context, p012.C0869.f3818, com.google.android.material.datepicker.C0608.class.getCanonicalName()), p012.C0874.f4026);
        this.f2818 = com.google.android.material.datepicker.C0632.m3207(context, typedArrayObtainStyledAttributes.getResourceId(p012.C0874.f4165, 0));
        this.f2819 = com.google.android.material.datepicker.C0632.m3207(context, typedArrayObtainStyledAttributes.getResourceId(p012.C0874.f4116, 0));
        this.f2815 = com.google.android.material.datepicker.C0632.m3207(context, typedArrayObtainStyledAttributes.getResourceId(p012.C0874.f4146, 0));
        this.f2816 = com.google.android.material.datepicker.C0632.m3207(context, typedArrayObtainStyledAttributes.getResourceId(p012.C0874.f4080, 0));
        android.content.res.ColorStateList colorStateListM6177 = p058.C1345.m6177(context, typedArrayObtainStyledAttributes, p012.C0874.f3931);
        this.f2820 = com.google.android.material.datepicker.C0632.m3207(context, typedArrayObtainStyledAttributes.getResourceId(p012.C0874.f4092, 0));
        this.f2821 = com.google.android.material.datepicker.C0632.m3207(context, typedArrayObtainStyledAttributes.getResourceId(p012.C0874.f3943, 0));
        this.f2817 = com.google.android.material.datepicker.C0632.m3207(context, typedArrayObtainStyledAttributes.getResourceId(p012.C0874.f3947, 0));
        android.graphics.Paint paint = new android.graphics.Paint();
        this.f2814 = paint;
        paint.setColor(colorStateListM6177.getDefaultColor());
        typedArrayObtainStyledAttributes.recycle();
    }
}
