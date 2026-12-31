package com.lineagem.botv3.view;

/* JADX INFO: loaded from: classes.dex */
public class ExpandableSkillRangeViewEx extends android.widget.LinearLayout implements p104.InterfaceC2155 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.String f3630;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p016.C0898 f3631;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.database.DataSetObserver f3632;

    /* JADX INFO: renamed from: com.lineagem.botv3.view.ExpandableSkillRangeViewEx$Ⲩ, reason: contains not printable characters */
    public class C0810 extends android.database.DataSetObserver {
        public C0810() {
        }

        @Override // android.database.DataSetObserver
        public void onChanged() {
            super.onChanged();
            com.lineagem.botv3.view.ExpandableSkillRangeViewEx.this.removeAllViews();
            for (int i = 0; i < com.lineagem.botv3.view.ExpandableSkillRangeViewEx.this.f3631.getCount(); i++) {
                com.lineagem.botv3.view.ExpandableSkillRangeViewEx.this.addView(com.lineagem.botv3.view.ExpandableSkillRangeViewEx.this.f3631.getView(i, com.lineagem.botv3.view.ExpandableSkillRangeViewEx.this.getChildAt(i), com.lineagem.botv3.view.ExpandableSkillRangeViewEx.this));
            }
        }

        @Override // android.database.DataSetObserver
        public void onInvalidated() {
            super.onInvalidated();
        }
    }

    public ExpandableSkillRangeViewEx(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        m4288(context, attributeSet);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    private void m4288(android.content.Context context, android.util.AttributeSet attributeSet) {
        setOrientation(1);
        this.f3632 = new com.lineagem.botv3.view.ExpandableSkillRangeViewEx.C0810();
        if (attributeSet != null) {
            android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p067.C1495.f7920);
            this.f3630 = typedArrayObtainStyledAttributes.getString(0);
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    public android.widget.Adapter getAdapter() {
        return this.f3631;
    }

    @Override // p104.InterfaceC2155
    public java.lang.String getUniqueKey() {
        return this.f3630;
    }

    public void setAdapter(p016.C0898 c0898) {
        this.f3631 = c0898;
        com.lineagem.botv3.model.C0738[] c0738Arr = (com.lineagem.botv3.model.C0738[]) p086.C1742.m7105(p136.C2602.m9334(this.f3630, ""), com.lineagem.botv3.model.C0738[].class);
        if (c0738Arr != null) {
            for (com.lineagem.botv3.model.C0738 c0738 : c0738Arr) {
                this.f3631.m4704(c0738);
            }
        }
        this.f3631.registerDataSetObserver(this.f3632);
        this.f3632.onChanged();
    }

    @Override // p104.InterfaceC2155
    /* JADX INFO: renamed from: ⰼ */
    public void mo2588() {
        p136.C2602.m9335(this.f3630, p086.C1742.m7106(((p016.C0898) getAdapter()).m4702()));
    }
}
