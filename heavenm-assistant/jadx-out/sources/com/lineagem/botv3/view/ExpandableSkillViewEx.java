package com.lineagem.botv3.view;

/* JADX INFO: loaded from: classes.dex */
public class ExpandableSkillViewEx extends android.widget.LinearLayout implements p104.InterfaceC2155 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.String f3637;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p016.C0933 f3638;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.database.DataSetObserver f3639;

    /* JADX INFO: renamed from: com.lineagem.botv3.view.ExpandableSkillViewEx$Ⲩ, reason: contains not printable characters */
    public class C0812 extends android.database.DataSetObserver {
        public C0812() {
        }

        @Override // android.database.DataSetObserver
        public void onChanged() {
            super.onChanged();
            com.lineagem.botv3.view.ExpandableSkillViewEx.this.removeAllViews();
            for (int i = 0; i < com.lineagem.botv3.view.ExpandableSkillViewEx.this.f3638.getCount(); i++) {
                com.lineagem.botv3.view.ExpandableSkillViewEx.this.addView(com.lineagem.botv3.view.ExpandableSkillViewEx.this.f3638.getView(i, com.lineagem.botv3.view.ExpandableSkillViewEx.this.getChildAt(i), com.lineagem.botv3.view.ExpandableSkillViewEx.this));
            }
        }

        @Override // android.database.DataSetObserver
        public void onInvalidated() {
            super.onInvalidated();
        }
    }

    public ExpandableSkillViewEx(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        m4292(context, attributeSet);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    private void m4292(android.content.Context context, android.util.AttributeSet attributeSet) {
        setOrientation(1);
        this.f3639 = new com.lineagem.botv3.view.ExpandableSkillViewEx.C0812();
        if (attributeSet != null) {
            android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p067.C1495.f7995);
            this.f3637 = typedArrayObtainStyledAttributes.getString(0);
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    public android.widget.Adapter getAdapter() {
        return this.f3638;
    }

    @Override // p104.InterfaceC2155
    public java.lang.String getUniqueKey() {
        return this.f3637;
    }

    public void setAdapter(p016.C0933 c0933) {
        this.f3638 = c0933;
        com.lineagem.botv3.model.C0743[] c0743Arr = (com.lineagem.botv3.model.C0743[]) p086.C1742.m7105(p136.C2602.m9334(this.f3637, ""), com.lineagem.botv3.model.C0743[].class);
        if (c0743Arr != null) {
            for (com.lineagem.botv3.model.C0743 c0743 : c0743Arr) {
                this.f3638.m4728(c0743);
            }
        }
        this.f3638.registerDataSetObserver(this.f3639);
        this.f3639.onChanged();
    }

    @Override // p104.InterfaceC2155
    /* JADX INFO: renamed from: ⰼ */
    public void mo2588() {
        p136.C2602.m9335(this.f3637, p086.C1742.m7106(((p016.C0933) getAdapter()).m4727()));
    }
}
