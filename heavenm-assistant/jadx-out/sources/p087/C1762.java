package p087;

/* JADX INFO: renamed from: 〡.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1762 implements p138.AsyncTaskC2637.InterfaceC2638 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f9027;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.widget.EditText> f9028;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p087.C1762.EnumC1763 f9029;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean f9030;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean f9031;

    /* JADX INFO: renamed from: 〡.㭈$Ⲩ, reason: contains not printable characters */
    public enum EnumC1763 {
        f9032,
        f9033,
        f9034
    }

    public C1762(android.content.Context context, p087.C1762.EnumC1763 enumC1763, android.widget.EditText editText, boolean z) {
        this.f9027 = new java.lang.ref.WeakReference<>(context);
        this.f9028 = new java.lang.ref.WeakReference<>(editText);
        this.f9029 = enumC1763;
        this.f9030 = z;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static /* synthetic */ void m7134(android.content.Context context, android.content.DialogInterface dialogInterface) {
        android.widget.ListView listViewM202 = ((androidx.appcompat.app.DialogInterfaceC0063) dialogInterface).m202();
        listViewM202.setAdapter((android.widget.ListAdapter) new p016.C0971(context, listViewM202.getAdapter()));
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final /* synthetic */ void m7135(android.widget.EditText editText, java.lang.String[] strArr, android.content.DialogInterface dialogInterface, int i) {
        if (this.f9030) {
            editText.setText(strArr[i]);
            return;
        }
        java.lang.String string = editText.getText().toString();
        if (p099.C2069.m7451(string.split(p067.C1497.m6528("7w==\n", "w0iXV4DUh3W5MKxqhD7rGcrp0220wublc0q2TM17lLs=\n")), strArr[i])) {
            return;
        }
        if (!string.isEmpty() && !string.endsWith(p067.C1497.m6528("BA==\n", "KCpSghjzyd9UvCpnNesJjwn31Yz3oxze9E/R6k/Ghx4=\n"))) {
            editText.append(p067.C1497.m6528("wg==\n", "7jq3zQnudyKDckGBsA3nPvOvNz5xfIzGRYFXYu8iBLc=\n"));
        }
        editText.append(strArr[i]);
    }

    @Override // p138.AsyncTaskC2637.InterfaceC2638
    /* JADX INFO: renamed from: Ⲩ */
    public void mo7130(final p095.C2010<p017.C0981> c2010) {
        if (c2010 == null || this.f9027.get() == null || this.f9028.get() == null) {
            return;
        }
        if (this.f9031) {
            new p138.AsyncTaskC2625(new p138.AsyncTaskC2625.InterfaceC2626() { // from class: 〡.Խ
                @Override // p138.AsyncTaskC2625.InterfaceC2626
                /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
                public final void mo7123(p095.C2017 c2017) {
                    this.f9004.m7137(c2010, c2017);
                }
            }).executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
        } else {
            m7137(c2010, null);
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public final void m7137(p095.C2010<p017.C0981> c2010, p095.C2017 c2017) {
        final android.widget.EditText editText;
        p062.C1437.C1438 c1438M6365;
        final android.content.Context context = this.f9027.get();
        if (context == null || (editText = this.f9028.get()) == null) {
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
            if (c0745.m3794()) {
                p087.C1762.EnumC1763 enumC1763 = this.f9029;
                if (enumC1763 == p087.C1762.EnumC1763.f9032) {
                    if (!"".equals(c0745.m3797())) {
                        java.lang.String strM3797 = c0745.m3797();
                        if (this.f9031 && c2017 != null && c2017.m7273() != c0745.m3791() && (c1438M6365 = p062.C1437.m6365(c0745.m3791())) != null) {
                            strM3797 = strM3797 + p067.C1497.m6528("AQ==\n", "WqSYZkW8xkbhtUwhLi7oZbLLItRbtZmd0GTHFKFB8gg=\n") + c1438M6365.m6367() + p067.C1497.m6528("Lg==\n", "c4AKx413u5u4Ozkw4PFW+d4GnXO5YfMoQOl0Azev4KI=\n");
                        }
                        if (!arrayList.contains(strM3797)) {
                            arrayList.add(strM3797);
                        }
                    }
                } else if (enumC1763 == p087.C1762.EnumC1763.f9033 && !"".equals(c0745.m3789()) && !arrayList.contains(c0745.m3789())) {
                    arrayList.add(c0745.m3789());
                }
            } else if (c0745.m3799() && !c0745.m3793() && this.f9029 == p087.C1762.EnumC1763.f9034 && !"".equals(c0745.m3797()) && !arrayList.contains(c0745.m3797())) {
                arrayList.add(c0745.m3797());
            }
        }
        final java.lang.String[] strArr = new java.lang.String[arrayList.size()];
        arrayList.toArray(strArr);
        androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063M212 = new androidx.appcompat.app.DialogInterfaceC0063.C0064(context).m207(strArr, new android.content.DialogInterface.OnClickListener() { // from class: 〡.ᜩ
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i2) {
                this.f9009.m7135(editText, strArr, dialogInterface, i2);
            }
        }).m212();
        dialogInterfaceC0063M212.setOnShowListener(new android.content.DialogInterface.OnShowListener() { // from class: 〡.䅮
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(android.content.DialogInterface dialogInterface) {
                p087.C1762.m7134(context, dialogInterface);
            }
        });
        dialogInterfaceC0063M212.getWindow().setType(p067.C1496.f8041);
        dialogInterfaceC0063M212.show();
    }

    public C1762(android.content.Context context, p087.C1762.EnumC1763 enumC1763, android.widget.EditText editText, boolean z, boolean z2) {
        this.f9027 = new java.lang.ref.WeakReference<>(context);
        this.f9028 = new java.lang.ref.WeakReference<>(editText);
        this.f9029 = enumC1763;
        this.f9030 = z;
        this.f9031 = z2;
    }
}
