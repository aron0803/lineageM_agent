package com.lineagem.botv3.view;

/* JADX INFO: loaded from: classes.dex */
public class ExpandableSkillView extends android.widget.LinearLayout {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p016.C0933 f3634;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.database.DataSetObserver f3635;

    /* JADX INFO: renamed from: com.lineagem.botv3.view.ExpandableSkillView$Ⲩ, reason: contains not printable characters */
    public class C0811 extends android.database.DataSetObserver {
        public C0811() {
        }

        @Override // android.database.DataSetObserver
        public void onChanged() {
            super.onChanged();
            com.lineagem.botv3.view.ExpandableSkillView.this.removeAllViews();
            for (int i = 0; i < com.lineagem.botv3.view.ExpandableSkillView.this.f3634.getCount(); i++) {
                com.lineagem.botv3.view.ExpandableSkillView.this.addView(com.lineagem.botv3.view.ExpandableSkillView.this.f3634.getView(i, com.lineagem.botv3.view.ExpandableSkillView.this.getChildAt(i), com.lineagem.botv3.view.ExpandableSkillView.this));
            }
        }

        @Override // android.database.DataSetObserver
        public void onInvalidated() {
            super.onInvalidated();
        }
    }

    public ExpandableSkillView(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        m4291(context, attributeSet);
    }

    public android.widget.Adapter getAdapter() {
        return this.f3634;
    }

    public void setAdapter(p016.C0933 c0933) {
        this.f3634 = c0933;
        c0933.registerDataSetObserver(this.f3635);
        this.f3635.onChanged();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final void m4291(android.content.Context context, android.util.AttributeSet attributeSet) {
        setOrientation(1);
        this.f3635 = new com.lineagem.botv3.view.ExpandableSkillView.C0811();
    }
}
