package p087;

/* JADX INFO: renamed from: 〡.ᠰ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1752 implements p138.AsyncTaskC2618.InterfaceC2619 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.widget.EditText> f9012;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f9013;

    public C1752(android.content.Context context, android.widget.EditText editText) {
        this.f9013 = new java.lang.ref.WeakReference<>(context);
        this.f9012 = new java.lang.ref.WeakReference<>(editText);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static /* synthetic */ void m7124(android.widget.EditText editText, java.lang.String[] strArr, android.content.DialogInterface dialogInterface, int i) {
        java.lang.String string = editText.getText().toString();
        if (p099.C2069.m7451(string.split(p067.C1497.m6528("bg==\n", "Qn6+cXQpFfKfrAVqhx0sy1OLe54cAwFh3MG+kxkgnzo=\n")), strArr[i])) {
            return;
        }
        if (!string.isEmpty() && !string.endsWith(p067.C1497.m6528("6Q==\n", "xc8X9q+e52u9P8AqCUJVJh7WChdDsPr9ed6ParYvWVo=\n"))) {
            editText.append(p067.C1497.m6528("xw==\n", "65myzL3oOjjNFo209oXohixUc8vXUvzkR/4s24Wlrlk=\n"));
        }
        editText.append(strArr[i]);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static /* synthetic */ void m7125(android.content.Context context, android.content.DialogInterface dialogInterface) {
        android.widget.ListView listViewM202 = ((androidx.appcompat.app.DialogInterfaceC0063) dialogInterface).m202();
        listViewM202.setAdapter((android.widget.ListAdapter) new p016.C0971(context, listViewM202.getAdapter()));
    }

    @Override // p138.AsyncTaskC2618.InterfaceC2619
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void mo7126(p095.C2010<java.util.List<com.lineagem.botv3.model.C0748>> c2010) {
        final android.content.Context context;
        final android.widget.EditText editText;
        if (c2010 == null || (context = this.f9013.get()) == null || (editText = this.f9012.get()) == null) {
            return;
        }
        java.util.ArrayList arrayList = new java.util.ArrayList();
        for (com.lineagem.botv3.model.C0748 c0748 : c2010.m7252()) {
            if (!c0748.m3823() && !arrayList.contains(c0748.m3817())) {
                arrayList.add(c0748.m3817());
            }
        }
        if (arrayList.size() == 0) {
            return;
        }
        final java.lang.String[] strArr = new java.lang.String[arrayList.size()];
        arrayList.toArray(strArr);
        androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063M212 = new androidx.appcompat.app.DialogInterfaceC0063.C0064(context).m207(strArr, new android.content.DialogInterface.OnClickListener() { // from class: 〡.㿊
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i) {
                p087.C1752.m7124(editText, strArr, dialogInterface, i);
            }
        }).m216(true).m212();
        dialogInterfaceC0063M212.setOnShowListener(new android.content.DialogInterface.OnShowListener() { // from class: 〡.䆛
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(android.content.DialogInterface dialogInterface) {
                p087.C1752.m7125(context, dialogInterface);
            }
        });
        dialogInterfaceC0063M212.getWindow().setType(p067.C1496.f8041);
        dialogInterfaceC0063M212.show();
    }
}
