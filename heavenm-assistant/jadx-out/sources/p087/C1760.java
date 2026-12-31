package p087;

/* JADX INFO: renamed from: 〡.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1760 implements p138.AsyncTaskC2637.InterfaceC2638 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.widget.EditText> f9024;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean f9025;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f9026;

    public C1760(android.content.Context context, android.widget.EditText editText, boolean z) {
        this.f9026 = new java.lang.ref.WeakReference<>(context);
        this.f9024 = new java.lang.ref.WeakReference<>(editText);
        this.f9025 = z;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static /* synthetic */ void m7128(android.content.Context context, android.content.DialogInterface dialogInterface) {
        android.widget.ListView listViewM202 = ((androidx.appcompat.app.DialogInterfaceC0063) dialogInterface).m202();
        listViewM202.setAdapter((android.widget.ListAdapter) new p016.C0971(context, listViewM202.getAdapter()));
    }

    @Override // p138.AsyncTaskC2637.InterfaceC2638
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void mo7130(p095.C2010<p017.C0981> c2010) {
        final android.content.Context context;
        final android.widget.EditText editText;
        if (c2010 == null || (context = this.f9026.get()) == null || (editText = this.f9024.get()) == null) {
            return;
        }
        java.util.ArrayList arrayList = new java.util.ArrayList();
        p017.C0981 c0981M7252 = c2010.m7252();
        int size = c0981M7252.size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0744 c0744 = c0981M7252.get(i);
            i++;
            com.lineagem.botv3.model.C0744 c0745 = c0744;
            if (c0745.m3799() && !c0745.m3793() && !"".equals(c0745.m3797()) && !arrayList.contains(c0745.m3797())) {
                arrayList.add(c0745.m3797());
            }
        }
        final java.lang.String[] strArr = new java.lang.String[arrayList.size()];
        arrayList.toArray(strArr);
        androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063M212 = new androidx.appcompat.app.DialogInterfaceC0063.C0064(context).m207(strArr, new android.content.DialogInterface.OnClickListener() { // from class: 〡.䊌
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i2) {
                this.f9045.m7131(editText, strArr, dialogInterface, i2);
            }
        }).m212();
        dialogInterfaceC0063M212.setOnShowListener(new android.content.DialogInterface.OnShowListener() { // from class: 〡.ⱍ
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(android.content.DialogInterface dialogInterface) {
                p087.C1760.m7128(context, dialogInterface);
            }
        });
        dialogInterfaceC0063M212.getWindow().setType(p067.C1496.f8041);
        dialogInterfaceC0063M212.show();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final /* synthetic */ void m7131(android.widget.EditText editText, java.lang.String[] strArr, android.content.DialogInterface dialogInterface, int i) {
        if (this.f9025) {
            editText.setText(strArr[i]);
            return;
        }
        java.lang.String string = editText.getText().toString();
        if (p099.C2069.m7451(string.split(p067.C1497.m6528("Lw==\n", "A8vl2nIhRTShD/U6yG8C3p7Zaa5jFXyJk7f+jMpuShM=\n")), strArr[i])) {
            return;
        }
        if (!string.isEmpty() && !string.endsWith(p067.C1497.m6528("tQ==\n", "mclt0sKcIvNBIlWuHngj/FNfqp2RTVQo4P67rwcoW4E=\n"))) {
            editText.append(p067.C1497.m6528("ow==\n", "j3f6zvQJwRRFzuG4M5EhmviM8uRUIBzvZPmnd2mlhS8=\n"));
        }
        editText.append(strArr[i]);
    }
}
