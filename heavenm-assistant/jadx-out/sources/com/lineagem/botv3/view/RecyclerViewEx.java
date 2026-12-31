package com.lineagem.botv3.view;

/* JADX INFO: loaded from: classes.dex */
public class RecyclerViewEx extends androidx.recyclerview.widget.RecyclerView implements p104.InterfaceC2155 {

    /* JADX INFO: renamed from: 㛩, reason: contains not printable characters */
    public java.lang.String f3641;

    public RecyclerViewEx(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f3641 = "";
        m4294(context, attributeSet);
    }

    @Override // p104.InterfaceC2155
    public java.lang.String getUniqueKey() {
        return this.f3641;
    }

    /* JADX INFO: renamed from: Ϥ, reason: contains not printable characters */
    public final void m4294(android.content.Context context, android.util.AttributeSet attributeSet) {
        if (attributeSet != null) {
            android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p067.C1495.f8019);
            this.f3641 = typedArrayObtainStyledAttributes.getString(0);
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    @Override // p104.InterfaceC2155
    /* JADX INFO: renamed from: ⰼ */
    public void mo2588() {
        p136.C2602.m9335(this.f3641, p086.C1742.m7106(((p016.InterfaceC0946) getAdapter()).mo4709()));
    }
}
