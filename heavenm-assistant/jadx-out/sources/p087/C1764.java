package p087;

/* JADX INFO: renamed from: 〡.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1764 implements p138.AsyncTaskC2631.InterfaceC2632 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.widget.EditText> f9036;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean f9037;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f9038;

    public C1764(android.content.Context context, android.widget.EditText editText, boolean z) {
        this.f9038 = new java.lang.ref.WeakReference<>(context);
        this.f9036 = new java.lang.ref.WeakReference<>(editText);
        this.f9037 = z;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static /* synthetic */ void m7140(android.content.Context context, android.content.DialogInterface dialogInterface) {
        android.widget.ListView listViewM202 = ((androidx.appcompat.app.DialogInterfaceC0063) dialogInterface).m202();
        listViewM202.setAdapter((android.widget.ListAdapter) new p016.C0971(context, listViewM202.getAdapter()));
    }

    @Override // p138.AsyncTaskC2631.InterfaceC2632
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void mo7141(p095.C2010<p017.C0976> c2010) {
        final android.widget.EditText editText;
        final android.content.Context context = this.f9038.get();
        if (context == null || (editText = this.f9036.get()) == null) {
            return;
        }
        java.util.ArrayList arrayList = new java.util.ArrayList();
        p017.C0976 c0976M7252 = c2010.m7252();
        int size = c0976M7252.size();
        int i = 0;
        while (i < size) {
            com.lineagem.botv3.model.C0732 c0732 = c0976M7252.get(i);
            i++;
            com.lineagem.botv3.model.C0732 c0733 = c0732;
            if (!arrayList.contains(c0733.m3714())) {
                arrayList.add(c0733.m3714());
            }
        }
        final java.lang.String[] strArr = new java.lang.String[arrayList.size()];
        arrayList.toArray(strArr);
        androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063M212 = new androidx.appcompat.app.DialogInterfaceC0063.C0064(context).m207(strArr, new android.content.DialogInterface.OnClickListener() { // from class: 〡.ᡋ
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i2) {
                this.f9014.m7142(editText, strArr, dialogInterface, i2);
            }
        }).m216(true).m212();
        dialogInterfaceC0063M212.setOnShowListener(new android.content.DialogInterface.OnShowListener() { // from class: 〡.ⰼ
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(android.content.DialogInterface dialogInterface) {
                p087.C1764.m7140(context, dialogInterface);
            }
        });
        dialogInterfaceC0063M212.getWindow().setType(p067.C1496.f8041);
        dialogInterfaceC0063M212.show();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final /* synthetic */ void m7142(android.widget.EditText editText, java.lang.String[] strArr, android.content.DialogInterface dialogInterface, int i) {
        if (this.f9037) {
            editText.setText(strArr[i]);
            return;
        }
        java.lang.String string = editText.getText().toString();
        if (p099.C2069.m7451(string.split(p067.C1497.m6528("AA==\n", "LOwWiCPAEJ0DwbCB0UM5d8s/QJSBwDW9xsqYg9C5Whc=\n")), strArr[i])) {
            return;
        }
        if (!string.isEmpty() && !string.endsWith(p067.C1497.m6528("Lw==\n", "A7gDccGvwTG7ltc/2H0Hx2Y/67NKYBRji0cN6euN9bo=\n"))) {
            editText.append(p067.C1497.m6528("vA==\n", "kINCCeuO8KS+KZfbiG+MksbvbjgFW8SPbmkPVDx0gj8=\n"));
        }
        editText.append(strArr[i]);
    }
}
