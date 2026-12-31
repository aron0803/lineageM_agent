package p138;

/* JADX INFO: renamed from: 䅪.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class AsyncTaskC2629 extends android.os.AsyncTask<java.lang.String, java.lang.Void, com.lineagem.botv3.verification.BackupResult> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f11359;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.lang.String f11360;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.app.AlertDialog f11361 = null;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p138.AsyncTaskC2629.InterfaceC2630 f11362;

    /* JADX INFO: renamed from: 䅪.ⰼ$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC2630 {
        /* JADX INFO: renamed from: Ⲩ */
        void mo7175(java.lang.String[] strArr);
    }

    public AsyncTaskC2629(android.content.Context context, p138.AsyncTaskC2629.InterfaceC2630 interfaceC2630) {
        this.f11359 = new java.lang.ref.WeakReference<>(context);
        this.f11362 = interfaceC2630;
    }

    @Override // android.os.AsyncTask
    public void onPreExecute() {
        super.onPreExecute();
        android.content.Context context = this.f11359.get();
        if (context != null) {
            android.app.AlertDialog alertDialogCreate = new android.app.AlertDialog.Builder(context).setTitle(p067.C1497.m6528("J0rMLoHw1htWqZRU\n", "ztF+ySpfM5nPTS/pNAcaddQypzx1/QvDCSZHSoX1R3U=\n")).setMessage(p067.C1497.m6528("rEFgh6PgdjOBDDZCrp4Q8XqX\n", "SuzDYj9Ikb4z6bnUSxyJFcEqnKlYFWsKzXMajbSYM+c=\n")).setCancelable(false).create();
            this.f11361 = alertDialogCreate;
            alertDialogCreate.getWindow().setType(com.gamebot.sdk.Constant.OVERLAY_TYPE);
            this.f11361.show();
        }
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void onPostExecute(com.lineagem.botv3.verification.BackupResult backupResult) {
        super.onPostExecute(backupResult);
        android.app.AlertDialog alertDialog = this.f11361;
        if (alertDialog != null) {
            alertDialog.dismiss();
            this.f11361 = null;
        }
        android.content.Context context = this.f11359.get();
        if (context == null || backupResult == null) {
            return;
        }
        if (!p067.C1497.m6528("7BmWZtUaSg==\n", "n2z1BbBpOaiIR0sscT5OOcDQe8kbz6YS3g7wpIzHrGg=\n").equals(backupResult.getStatus())) {
            android.app.AlertDialog alertDialogCreate = new android.app.AlertDialog.Builder(context).setTitle(p067.C1497.m6528("V58s1jmvqmAzAhXt\n", "vgSeMZIAT+Kq5q5QGRA9LwHvqoTLYZZxwPIkdU330rY=\n")).setMessage(p067.C1497.m6528("mjo9GIRKTU2OvEiMf/PO06GlhIskt/kbHHmYnuhhG4TwWyJy3lgnKJX/JJoY\n", "fb6c/jffqsA8WccamnFXNxoYYh6cUWqB88UUdkPq/Cw=\n")).setPositiveButton(android.R.string.ok, (android.content.DialogInterface.OnClickListener) null).create();
            this.f11361 = alertDialogCreate;
            alertDialogCreate.getWindow().setType(com.gamebot.sdk.Constant.OVERLAY_TYPE);
            this.f11361.show();
            return;
        }
        try {
            java.lang.String[] strArrSplit = p086.C1744.m7109(backupResult.getData()).split(p067.C1497.m6528("x7g=\n", "m9bRNQpKcBXQ0IwPkteuEg2N30B9mK+LtgC41wHDpyE=\n"), -1);
            if (strArrSplit.length >= 11) {
                this.f11362.mo7175(strArrSplit);
                return;
            }
            android.app.AlertDialog alertDialogCreate2 = new android.app.AlertDialog.Builder(context).setTitle(p067.C1497.m6528("lFlysHyzItVNGcCO\n", "fcLAV9ccx1fU/Xszdrc8GiSQjS9hX7awYveCdymUVGk=\n")).setMessage(p067.C1497.m6528("RduW+C3sLqWREYlneMks3oJx2pnRjFHyK5AHJVMSBWg/v46+c+9h06l1\n", "oFkPHJZRyDAp9xr9n1ycOzrJNSVda9VTzSOSw9uC4OI=\n")).setPositiveButton(android.R.string.ok, (android.content.DialogInterface.OnClickListener) null).create();
            this.f11361 = alertDialogCreate2;
            alertDialogCreate2.getWindow().setType(com.gamebot.sdk.Constant.OVERLAY_TYPE);
            this.f11361.show();
        } catch (java.io.IOException e) {
            e.printStackTrace();
        }
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public com.lineagem.botv3.verification.BackupResult doInBackground(java.lang.String... strArr) {
        java.lang.String str = strArr[0];
        this.f11360 = str;
        return com.lineagem.botv3.verification.Verify.m4274(str);
    }
}
