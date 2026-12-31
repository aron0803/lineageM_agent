package com.lineagem.botv3.view;

/* JADX INFO: loaded from: classes.dex */
public class TitleView extends android.widget.FrameLayout {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.String f3644;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.view.View f3645;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.widget.TextView f3646;

    public TitleView(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        m4297(context, attributeSet);
    }

    public void setTitle(java.lang.String str) {
        this.f3646.setText(str);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m4297(android.content.Context context, android.util.AttributeSet attributeSet) {
        android.view.View viewInflate = android.view.LayoutInflater.from(context).inflate(com.lineagem.botv3.R.layout.view_title, (android.view.ViewGroup) null);
        this.f3645 = viewInflate;
        this.f3646 = (android.widget.TextView) viewInflate.findViewById(android.R.id.text1);
        addView(this.f3645);
        if (attributeSet != null) {
            android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p067.C1495.f7948);
            java.lang.String string = typedArrayObtainStyledAttributes.getString(0);
            this.f3644 = string;
            setTitle(string);
            typedArrayObtainStyledAttributes.recycle();
        }
    }
}
