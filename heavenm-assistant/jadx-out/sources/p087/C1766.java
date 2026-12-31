package p087;

/* JADX INFO: renamed from: 〡.䅗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1766 implements p138.AsyncTaskC2646.InterfaceC2647 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.widget.EditText> f9041;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f9042;

    public C1766(android.content.Context context, android.widget.EditText editText) {
        this.f9042 = new java.lang.ref.WeakReference<>(context);
        this.f9041 = new java.lang.ref.WeakReference<>(editText);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static /* synthetic */ void m7144(android.content.Context context, android.content.DialogInterface dialogInterface) {
        android.widget.ListView listViewM202 = ((androidx.appcompat.app.DialogInterfaceC0063) dialogInterface).m202();
        listViewM202.setAdapter((android.widget.ListAdapter) new p016.C0971(context, listViewM202.getAdapter()));
    }

    @Override // p138.AsyncTaskC2646.InterfaceC2647
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void mo7145(p095.C2010<p017.C0980> c2010) {
        final android.widget.EditText editText;
        final android.content.Context context = this.f9042.get();
        if (context == null || (editText = this.f9041.get()) == null) {
            return;
        }
        java.util.ArrayList arrayList = new java.util.ArrayList();
        p017.C0980 c0980M7252 = c2010.m7252();
        int size = c0980M7252.size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0735 c0735 = c0980M7252.get(i);
            i++;
            com.lineagem.botv3.model.C0735 c0736 = c0735;
            if (!arrayList.contains(c0736.m3729())) {
                arrayList.add(c0736.m3729());
            }
        }
        final java.lang.String[] strArr = new java.lang.String[arrayList.size()];
        arrayList.toArray(strArr);
        androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063M212 = new androidx.appcompat.app.DialogInterfaceC0063.C0064(context).m207(strArr, new android.content.DialogInterface.OnClickListener() { // from class: 〡.ᔫ
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i2) {
                this.f9006.m7146(editText, strArr, dialogInterface, i2);
            }
        }).m216(true).m212();
        dialogInterfaceC0063M212.setOnShowListener(new android.content.DialogInterface.OnShowListener() { // from class: 〡.ܓ
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(android.content.DialogInterface dialogInterface) {
                p087.C1766.m7144(context, dialogInterface);
            }
        });
        dialogInterfaceC0063M212.getWindow().setType(p067.C1496.f8041);
        dialogInterfaceC0063M212.show();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final /* synthetic */ void m7146(android.widget.EditText editText, java.lang.String[] strArr, android.content.DialogInterface dialogInterface, int i) {
        editText.setText(strArr[i]);
        mo4706(strArr[i]);
    }

    /* JADX INFO: renamed from: 䊌 */
    public void mo4706(java.lang.String str) {
    }
}
