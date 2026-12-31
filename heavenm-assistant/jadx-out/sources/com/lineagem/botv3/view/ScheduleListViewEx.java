package com.lineagem.botv3.view;

/* JADX INFO: loaded from: classes.dex */
public class ScheduleListViewEx extends androidx.recyclerview.widget.RecyclerView implements p104.InterfaceC2155 {

    /* JADX INFO: renamed from: 㛩, reason: contains not printable characters */
    public java.lang.String f3642;

    public ScheduleListViewEx(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f3642 = "";
        m4295(context, attributeSet);
    }

    /* JADX INFO: renamed from: Ϥ, reason: contains not printable characters */
    private void m4295(android.content.Context context, android.util.AttributeSet attributeSet) {
        if (attributeSet != null) {
            android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p067.C1495.f8019);
            this.f3642 = typedArrayObtainStyledAttributes.getString(0);
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    @Override // p104.InterfaceC2155
    public java.lang.String getUniqueKey() {
        return this.f3642;
    }

    public void setAdapter(p016.C0941 c0941) {
        com.lineagem.botv3.model.C0728[] c0728Arr;
        super.setAdapter((androidx.recyclerview.widget.RecyclerView.AbstractC0393) c0941);
        java.lang.String strM9334 = p136.C2602.m9334(getUniqueKey() + p067.C1497.m6528("7gj21oSQ\n", "C4ZpMxgg0jAMyKMK8EWBc11WbDo6y+EQOr6WL++XRLs=\n"), "");
        if (!"".equals(strM9334)) {
            c0941.m4756((com.lineagem.botv3.model.C0728) p086.C1742.m7105(strM9334, com.lineagem.botv3.model.C0728.class));
        }
        java.lang.String strM9335 = p136.C2602.m9334(getUniqueKey(), "");
        if ("".equals(strM9335) || (c0728Arr = (com.lineagem.botv3.model.C0728[]) p086.C1742.m7105(strM9335, com.lineagem.botv3.model.C0728[].class)) == null) {
            return;
        }
        for (com.lineagem.botv3.model.C0728 c0728 : c0728Arr) {
            c0941.m4759(c0728, false);
        }
        c0941.m1854();
    }

    @Override // p104.InterfaceC2155
    /* JADX INFO: renamed from: ⰼ */
    public void mo2588() {
        p016.C0941 c0941 = (p016.C0941) getAdapter();
        p136.C2602.m9335(this.f3642 + p067.C1497.m6528("znqznd4v\n", "K/QseEKfz6ArrTBgME1Kul4W9Gfh+oftZKuc8X1NFEc=\n"), p086.C1742.m7106(c0941.m4763()));
        p136.C2602.m9335(this.f3642, p086.C1742.m7106(c0941.mo4709()));
    }
}
