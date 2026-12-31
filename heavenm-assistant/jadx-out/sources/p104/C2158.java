package p104;

/* JADX INFO: renamed from: 㝬.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2158 extends p141.C2698 implements p104.InterfaceC2155 {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public java.lang.String f10290;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public java.lang.String f10291;

    @Override // android.widget.AutoCompleteTextView
    public boolean enoughToFilter() {
        return true;
    }

    public java.lang.String getDefaultText() {
        return this.f10291;
    }

    @Override // p104.InterfaceC2155
    public java.lang.String getUniqueKey() {
        return this.f10290;
    }

    @Override // p104.InterfaceC2155
    /* JADX INFO: renamed from: ⰼ */
    public void mo2588() {
        p136.C2602.m9335(this.f10290, getText().toString());
    }
}
