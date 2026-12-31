package com.lineagem.botv3.view;

/* JADX INFO: loaded from: classes.dex */
public class ExpandableSkillRangeView extends android.widget.LinearLayout {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p016.C0898 f3627;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.database.DataSetObserver f3628;

    /* JADX INFO: renamed from: com.lineagem.botv3.view.ExpandableSkillRangeView$Ⲩ, reason: contains not printable characters */
    public class C0809 extends android.database.DataSetObserver {
        public C0809() {
        }

        @Override // android.database.DataSetObserver
        public void onChanged() {
            super.onChanged();
            com.lineagem.botv3.view.ExpandableSkillRangeView.this.removeAllViews();
            for (int i = 0; i < com.lineagem.botv3.view.ExpandableSkillRangeView.this.f3627.getCount(); i++) {
                com.lineagem.botv3.view.ExpandableSkillRangeView.this.addView(com.lineagem.botv3.view.ExpandableSkillRangeView.this.f3627.getView(i, com.lineagem.botv3.view.ExpandableSkillRangeView.this.getChildAt(i), com.lineagem.botv3.view.ExpandableSkillRangeView.this));
            }
        }

        @Override // android.database.DataSetObserver
        public void onInvalidated() {
            super.onInvalidated();
        }
    }

    public ExpandableSkillRangeView(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        m4287(context, attributeSet);
    }

    public android.widget.Adapter getAdapter() {
        return this.f3627;
    }

    public void setAdapter(p016.C0898 c0898) {
        this.f3627 = c0898;
        c0898.registerDataSetObserver(this.f3628);
        this.f3628.onChanged();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final void m4287(android.content.Context context, android.util.AttributeSet attributeSet) {
        setOrientation(1);
        this.f3628 = new com.lineagem.botv3.view.ExpandableSkillRangeView.C0809();
    }
}
