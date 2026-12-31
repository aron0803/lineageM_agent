package com.lineagem.botv3.view;

/* JADX INFO: loaded from: classes.dex */
public class ExpandableBuffSkillViewEx extends android.widget.LinearLayout implements p104.InterfaceC2155 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.String f3616;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p016.C0963 f3617;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.database.DataSetObserver f3618;

    /* JADX INFO: renamed from: com.lineagem.botv3.view.ExpandableBuffSkillViewEx$Ⲩ, reason: contains not printable characters */
    public class C0806 extends android.database.DataSetObserver {
        public C0806() {
        }

        @Override // android.database.DataSetObserver
        public void onChanged() {
            super.onChanged();
            com.lineagem.botv3.view.ExpandableBuffSkillViewEx.this.removeAllViews();
            for (int i = 0; i < com.lineagem.botv3.view.ExpandableBuffSkillViewEx.this.f3617.getCount(); i++) {
                com.lineagem.botv3.view.ExpandableBuffSkillViewEx.this.addView(com.lineagem.botv3.view.ExpandableBuffSkillViewEx.this.f3617.getView(i, com.lineagem.botv3.view.ExpandableBuffSkillViewEx.this.getChildAt(i), com.lineagem.botv3.view.ExpandableBuffSkillViewEx.this));
            }
        }

        @Override // android.database.DataSetObserver
        public void onInvalidated() {
            super.onInvalidated();
        }
    }

    public ExpandableBuffSkillViewEx(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        m4280(context, attributeSet);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    private void m4280(android.content.Context context, android.util.AttributeSet attributeSet) {
        setOrientation(1);
        this.f3618 = new com.lineagem.botv3.view.ExpandableBuffSkillViewEx.C0806();
        if (attributeSet != null) {
            android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p067.C1495.f7958);
            this.f3616 = typedArrayObtainStyledAttributes.getString(0);
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    public android.widget.Adapter getAdapter() {
        return this.f3617;
    }

    @Override // p104.InterfaceC2155
    public java.lang.String getUniqueKey() {
        return this.f3616;
    }

    public void setAdapter(p016.C0963 c0963) {
        this.f3617 = c0963;
        com.lineagem.botv3.model.C0753[] c0753Arr = (com.lineagem.botv3.model.C0753[]) p086.C1742.m7105(p136.C2602.m9334(this.f3616, ""), com.lineagem.botv3.model.C0753[].class);
        if (c0753Arr != null) {
            for (com.lineagem.botv3.model.C0753 c0753 : c0753Arr) {
                this.f3617.m4800(c0753);
            }
        }
        this.f3617.registerDataSetObserver(this.f3618);
        this.f3618.onChanged();
    }

    @Override // p104.InterfaceC2155
    /* JADX INFO: renamed from: ⰼ */
    public void mo2588() {
        p136.C2602.m9335(this.f3616, p086.C1742.m7106(((p016.C0963) getAdapter()).m4803()));
    }
}
