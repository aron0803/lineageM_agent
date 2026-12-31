package com.lineagem.botv3.view;

/* JADX INFO: loaded from: classes.dex */
public class AdvanceBlacklistViewEx extends android.widget.LinearLayout implements p104.InterfaceC2155 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.String f3609;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p016.C0949 f3610;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.database.DataSetObserver f3611;

    /* JADX INFO: renamed from: com.lineagem.botv3.view.AdvanceBlacklistViewEx$Ⲩ, reason: contains not printable characters */
    public class C0804 extends android.database.DataSetObserver {
        public C0804() {
        }

        @Override // android.database.DataSetObserver
        public void onChanged() {
            super.onChanged();
            com.lineagem.botv3.view.AdvanceBlacklistViewEx.this.removeAllViews();
            for (int i = 0; i < com.lineagem.botv3.view.AdvanceBlacklistViewEx.this.f3610.getCount(); i++) {
                com.lineagem.botv3.view.AdvanceBlacklistViewEx.this.addView(com.lineagem.botv3.view.AdvanceBlacklistViewEx.this.f3610.getView(i, com.lineagem.botv3.view.AdvanceBlacklistViewEx.this.getChildAt(i), com.lineagem.botv3.view.AdvanceBlacklistViewEx.this));
            }
        }

        @Override // android.database.DataSetObserver
        public void onInvalidated() {
            super.onInvalidated();
        }
    }

    public AdvanceBlacklistViewEx(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        m4276(context, attributeSet);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    private void m4276(android.content.Context context, android.util.AttributeSet attributeSet) {
        setOrientation(1);
        this.f3611 = new com.lineagem.botv3.view.AdvanceBlacklistViewEx.C0804();
        if (attributeSet != null) {
            android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p067.C1495.f8010);
            this.f3609 = typedArrayObtainStyledAttributes.getString(0);
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    public android.widget.Adapter getAdapter() {
        return this.f3610;
    }

    @Override // p104.InterfaceC2155
    public java.lang.String getUniqueKey() {
        return this.f3609;
    }

    public void setAdapter(p016.C0949 c0949) {
        this.f3610 = c0949;
        com.lineagem.botv3.model.C0739[] c0739Arr = (com.lineagem.botv3.model.C0739[]) p086.C1742.m7105(p136.C2602.m9334(this.f3609, ""), com.lineagem.botv3.model.C0739[].class);
        if (c0739Arr != null) {
            for (com.lineagem.botv3.model.C0739 c0739 : c0739Arr) {
                this.f3610.m4728(c0739);
            }
        }
        this.f3610.registerDataSetObserver(this.f3611);
        this.f3611.onChanged();
    }

    @Override // p104.InterfaceC2155
    /* JADX INFO: renamed from: ⰼ */
    public void mo2588() {
        p136.C2602.m9335(this.f3609, p086.C1742.m7106(((p016.C0949) getAdapter()).m4727()));
    }
}
