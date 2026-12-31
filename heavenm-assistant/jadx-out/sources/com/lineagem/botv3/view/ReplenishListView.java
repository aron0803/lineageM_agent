package com.lineagem.botv3.view;

/* JADX INFO: loaded from: classes.dex */
public class ReplenishListView extends p104.AbstractC2154 {
    public ReplenishListView(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public void setAdapter(p016.C0892 c0892) {
        com.lineagem.botv3.model.C0727[] c0727Arr;
        super.setAdapter((android.widget.ListAdapter) c0892);
        java.lang.String strM9334 = p136.C2602.m9334(getUniqueKey(), "");
        if ("".equals(strM9334) || (c0727Arr = (com.lineagem.botv3.model.C0727[]) p086.C1742.m7105(strM9334, com.lineagem.botv3.model.C0727[].class)) == null) {
            return;
        }
        for (com.lineagem.botv3.model.C0727 c0727 : c0727Arr) {
            c0892.m4693(c0727);
        }
        c0892.notifyDataSetChanged();
    }
}
