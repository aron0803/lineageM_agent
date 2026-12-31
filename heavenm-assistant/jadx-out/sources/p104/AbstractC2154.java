package p104;

/* JADX INFO: renamed from: 㝬.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC2154 extends android.widget.ListView implements p104.InterfaceC2155 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.String f10280;

    public AbstractC2154(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f10280 = "";
        m7873(context, attributeSet);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    private void m7873(android.content.Context context, android.util.AttributeSet attributeSet) {
        if (attributeSet != null) {
            android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, com.gamebot.sdk.C0537.f2255);
            this.f10280 = typedArrayObtainStyledAttributes.getString(com.gamebot.sdk.C0537.f2268);
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    @Override // p104.InterfaceC2155
    public java.lang.String getUniqueKey() {
        return this.f10280;
    }

    @Override // p104.InterfaceC2155
    /* JADX INFO: renamed from: ⰼ */
    public void mo2588() {
        p136.C2602.m9335(this.f10280, p086.C1742.m7106(((p107.AbstractC2215) getAdapter()).mo4694()));
    }

    @Override // android.widget.AdapterView
    public void setAdapter(android.widget.ListAdapter listAdapter) {
        super.setAdapter(listAdapter);
    }
}
