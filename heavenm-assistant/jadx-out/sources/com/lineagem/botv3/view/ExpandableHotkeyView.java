package com.lineagem.botv3.view;

/* JADX INFO: loaded from: classes.dex */
public class ExpandableHotkeyView extends android.widget.LinearLayout {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p016.C0958 f3620;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.database.DataSetObserver f3621;

    /* JADX INFO: renamed from: com.lineagem.botv3.view.ExpandableHotkeyView$Ⲩ, reason: contains not printable characters */
    public class C0807 extends android.database.DataSetObserver {
        public C0807() {
        }

        @Override // android.database.DataSetObserver
        public void onChanged() {
            super.onChanged();
            com.lineagem.botv3.view.ExpandableHotkeyView.this.removeAllViews();
            for (int i = 0; i < com.lineagem.botv3.view.ExpandableHotkeyView.this.f3620.getCount(); i++) {
                com.lineagem.botv3.view.ExpandableHotkeyView.this.addView(com.lineagem.botv3.view.ExpandableHotkeyView.this.f3620.getView(i, com.lineagem.botv3.view.ExpandableHotkeyView.this.getChildAt(i), com.lineagem.botv3.view.ExpandableHotkeyView.this));
            }
        }

        @Override // android.database.DataSetObserver
        public void onInvalidated() {
            super.onInvalidated();
        }
    }

    public ExpandableHotkeyView(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        m4283(context, attributeSet);
    }

    public android.widget.Adapter getAdapter() {
        return this.f3620;
    }

    public void setAdapter(p016.C0958 c0958) {
        this.f3620 = c0958;
        c0958.registerDataSetObserver(this.f3621);
        this.f3621.onChanged();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final void m4283(android.content.Context context, android.util.AttributeSet attributeSet) {
        setOrientation(1);
        this.f3621 = new com.lineagem.botv3.view.ExpandableHotkeyView.C0807();
    }
}
