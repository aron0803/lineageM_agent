package com.lineagem.botv3.view;

/* JADX INFO: loaded from: classes.dex */
public class ExpandableHotkeyViewEx extends android.widget.LinearLayout implements p104.InterfaceC2155 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.String f3623;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p016.C0958 f3624;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.database.DataSetObserver f3625;

    /* JADX INFO: renamed from: com.lineagem.botv3.view.ExpandableHotkeyViewEx$Ⲩ, reason: contains not printable characters */
    public class C0808 extends android.database.DataSetObserver {
        public C0808() {
        }

        @Override // android.database.DataSetObserver
        public void onChanged() {
            super.onChanged();
            com.lineagem.botv3.view.ExpandableHotkeyViewEx.this.removeAllViews();
            for (int i = 0; i < com.lineagem.botv3.view.ExpandableHotkeyViewEx.this.f3624.getCount(); i++) {
                com.lineagem.botv3.view.ExpandableHotkeyViewEx.this.addView(com.lineagem.botv3.view.ExpandableHotkeyViewEx.this.f3624.getView(i, com.lineagem.botv3.view.ExpandableHotkeyViewEx.this.getChildAt(i), com.lineagem.botv3.view.ExpandableHotkeyViewEx.this));
            }
        }

        @Override // android.database.DataSetObserver
        public void onInvalidated() {
            super.onInvalidated();
        }
    }

    public ExpandableHotkeyViewEx(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        m4284(context, attributeSet);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    private void m4284(android.content.Context context, android.util.AttributeSet attributeSet) {
        setOrientation(1);
        this.f3625 = new com.lineagem.botv3.view.ExpandableHotkeyViewEx.C0808();
        if (attributeSet != null) {
            android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p067.C1495.f8020);
            this.f3623 = typedArrayObtainStyledAttributes.getString(0);
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    public android.widget.Adapter getAdapter() {
        return this.f3624;
    }

    @Override // p104.InterfaceC2155
    public java.lang.String getUniqueKey() {
        return this.f3623;
    }

    public void setAdapter(p016.C0958 c0958) {
        this.f3624 = c0958;
        com.lineagem.botv3.model.C0742[] c0742Arr = (com.lineagem.botv3.model.C0742[]) p086.C1742.m7105(p136.C2602.m9334(this.f3623, ""), com.lineagem.botv3.model.C0742[].class);
        if (c0742Arr != null) {
            for (com.lineagem.botv3.model.C0742 c0742 : c0742Arr) {
                this.f3624.m4728(c0742);
            }
        }
        this.f3624.registerDataSetObserver(this.f3625);
        this.f3625.onChanged();
    }

    @Override // p104.InterfaceC2155
    /* JADX INFO: renamed from: ⰼ */
    public void mo2588() {
        p136.C2602.m9335(this.f3623, p086.C1742.m7106(((p016.C0958) getAdapter()).m4727()));
    }
}
