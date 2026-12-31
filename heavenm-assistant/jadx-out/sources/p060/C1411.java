package p060;

/* JADX INFO: renamed from: ᯤ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1411 extends android.widget.Filter {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p060.C1411.InterfaceC1412 f6464;

    /* JADX INFO: renamed from: ᯤ.ᡋ$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC1412 {
        java.lang.CharSequence convertToString(android.database.Cursor cursor);

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        android.database.Cursor mo6276();

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        android.database.Cursor mo6277(java.lang.CharSequence charSequence);

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        void mo6278(android.database.Cursor cursor);
    }

    public C1411(p060.C1411.InterfaceC1412 interfaceC1412) {
        this.f6464 = interfaceC1412;
    }

    @Override // android.widget.Filter
    public java.lang.CharSequence convertResultToString(java.lang.Object obj) {
        return this.f6464.convertToString((android.database.Cursor) obj);
    }

    @Override // android.widget.Filter
    public android.widget.Filter.FilterResults performFiltering(java.lang.CharSequence charSequence) {
        android.database.Cursor cursorMo6277 = this.f6464.mo6277(charSequence);
        android.widget.Filter.FilterResults filterResults = new android.widget.Filter.FilterResults();
        if (cursorMo6277 != null) {
            filterResults.count = cursorMo6277.getCount();
            filterResults.values = cursorMo6277;
            return filterResults;
        }
        filterResults.count = 0;
        filterResults.values = null;
        return filterResults;
    }

    @Override // android.widget.Filter
    public void publishResults(java.lang.CharSequence charSequence, android.widget.Filter.FilterResults filterResults) {
        android.database.Cursor cursorMo6276 = this.f6464.mo6276();
        java.lang.Object obj = filterResults.values;
        if (obj == null || obj == cursorMo6276) {
            return;
        }
        this.f6464.mo6278((android.database.Cursor) obj);
    }
}
