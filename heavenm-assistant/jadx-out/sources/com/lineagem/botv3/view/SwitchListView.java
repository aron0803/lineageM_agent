package com.lineagem.botv3.view;

/* JADX INFO: loaded from: classes.dex */
public class SwitchListView extends androidx.recyclerview.widget.RecyclerView implements p104.InterfaceC2155 {

    /* JADX INFO: renamed from: 㛩, reason: contains not printable characters */
    public java.lang.String f3643;

    public SwitchListView(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f3643 = "";
        m4296(context, attributeSet);
    }

    /* JADX INFO: renamed from: Ϥ, reason: contains not printable characters */
    private void m4296(android.content.Context context, android.util.AttributeSet attributeSet) {
        if (attributeSet != null) {
            android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p067.C1495.f8019);
            this.f3643 = typedArrayObtainStyledAttributes.getString(0);
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    @Override // p104.InterfaceC2155
    public java.lang.String getUniqueKey() {
        return this.f3643;
    }

    public void setAdapter(p016.C0922 c0922) {
        com.lineagem.botv3.model.C0725[] c0725Arr;
        super.setAdapter((androidx.recyclerview.widget.RecyclerView.AbstractC0393) c0922);
        java.lang.String strM9334 = p136.C2602.m9334(getUniqueKey(), "");
        if ("".equals(strM9334) || (c0725Arr = (com.lineagem.botv3.model.C0725[]) p086.C1742.m7105(strM9334, com.lineagem.botv3.model.C0725[].class)) == null) {
            return;
        }
        for (com.lineagem.botv3.model.C0725 c0725 : c0725Arr) {
            c0922.m4723(c0725, false);
        }
        c0922.m1854();
    }

    @Override // p104.InterfaceC2155
    /* JADX INFO: renamed from: ⰼ */
    public void mo2588() {
        p136.C2602.m9335(this.f3643, p086.C1742.m7106(((p016.C0922) getAdapter()).mo4709()));
    }
}
