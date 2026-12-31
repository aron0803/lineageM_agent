package com.lineagem.botv3.view;

/* JADX INFO: loaded from: classes.dex */
public class ExpandableBuffSkillView extends android.widget.LinearLayout {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p016.C0963 f3613;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.database.DataSetObserver f3614;

    /* JADX INFO: renamed from: com.lineagem.botv3.view.ExpandableBuffSkillView$Ⲩ, reason: contains not printable characters */
    public class C0805 extends android.database.DataSetObserver {
        public C0805() {
        }

        @Override // android.database.DataSetObserver
        public void onChanged() {
            super.onChanged();
            com.lineagem.botv3.view.ExpandableBuffSkillView.this.removeAllViews();
            for (int i = 0; i < com.lineagem.botv3.view.ExpandableBuffSkillView.this.f3613.getCount(); i++) {
                com.lineagem.botv3.view.ExpandableBuffSkillView.this.addView(com.lineagem.botv3.view.ExpandableBuffSkillView.this.f3613.getView(i, com.lineagem.botv3.view.ExpandableBuffSkillView.this.getChildAt(i), com.lineagem.botv3.view.ExpandableBuffSkillView.this));
            }
        }

        @Override // android.database.DataSetObserver
        public void onInvalidated() {
            super.onInvalidated();
        }
    }

    public ExpandableBuffSkillView(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        m4279(context, attributeSet);
    }

    public android.widget.Adapter getAdapter() {
        return this.f3613;
    }

    public void setAdapter(p016.C0963 c0963) {
        this.f3613 = c0963;
        c0963.registerDataSetObserver(this.f3614);
        this.f3614.onChanged();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final void m4279(android.content.Context context, android.util.AttributeSet attributeSet) {
        setOrientation(1);
        this.f3614 = new com.lineagem.botv3.view.ExpandableBuffSkillView.C0805();
    }
}
