package p138;

/* JADX INFO: renamed from: 䅪.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class AsyncTaskC2628 extends android.os.AsyncTask<java.lang.String, java.lang.Void, com.lineagem.botv3.verification.BackupResult> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.app.AlertDialog f11357 = null;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.lang.ref.WeakReference<android.content.Context> f11358;

    public AsyncTaskC2628(android.content.Context context) {
        this.f11358 = new java.lang.ref.WeakReference<>(context);
    }

    @Override // android.os.AsyncTask
    public void onPreExecute() {
        android.content.Context context = this.f11358.get();
        if (context != null) {
            android.app.AlertDialog alertDialogCreate = new android.app.AlertDialog.Builder(context).setTitle(p067.C1497.m6528("fAsq82KapS9GEXaX\n", "lZCYFMk1QK3f9c0qR0JPvw1G9Xf74ifXVVUglIAn3HI=\n")).setMessage(p067.C1497.m6528("gNXQIPxYr1GGtxTIwiXU\n", "ZnhzxWDwStMfU6917Av6kmJuLZX3gMMfbMKlR1/sT/8=\n")).setCancelable(false).create();
            this.f11357 = alertDialogCreate;
            alertDialogCreate.getWindow().setType(com.gamebot.sdk.Constant.OVERLAY_TYPE);
            this.f11357.show();
        }
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void onPostExecute(com.lineagem.botv3.verification.BackupResult backupResult) {
        super.onPostExecute(backupResult);
        android.app.AlertDialog alertDialog = this.f11357;
        if (alertDialog != null) {
            alertDialog.dismiss();
            this.f11357 = null;
        }
        android.content.Context context = this.f11358.get();
        if (context != null) {
            if (backupResult == null) {
                this.f11357 = new android.app.AlertDialog.Builder(context).setTitle(p067.C1497.m6528("+IXfP0jFL+I3HdAQ\n", "ER5t2ONqymCu+WutxZXJFXvsC0M1Aa6e2kwhKetEwzI=\n")).setMessage(p067.C1497.m6528("TP9sZ8RhhavfeeCiFLtBv91NOH4T9bjSAA1RDWUVy/wklVwlnFzg\n", "qX31g3/cYjJjnnQ9/TfuV3fp18KfHRNZ56Xc6OWMIns=\n")).setPositiveButton(android.R.string.ok, (android.content.DialogInterface.OnClickListener) null).create();
            } else if (p067.C1497.m6528("eo+vtA3RUA==\n", "CfrM12iiIwc57myGVH6Z6aenbMqjj5dHh99w/jrv0rg=\n").equals(backupResult.getStatus())) {
                android.view.View viewInflate = android.view.View.inflate(context, com.lineagem.botv3.R.layout.dialog_backup_success, null);
                ((android.widget.EditText) viewInflate.findViewById(com.lineagem.botv3.R.id.backupKeyEdt)).setText(backupResult.getToken());
                android.content.ClipboardManager clipboardManager = (android.content.ClipboardManager) context.getSystemService(p067.C1497.m6528("hs2Bly/yk71T\n", "5aHo502d8s83eXJJSVGsZKNAPYMv+TRZpV1ZxWmJGoc=\n"));
                if (clipboardManager != null) {
                    clipboardManager.setPrimaryClip(android.content.ClipData.newPlainText(null, backupResult.getToken()));
                }
                this.f11357 = new android.app.AlertDialog.Builder(context).setTitle(p067.C1497.m6528("deoSPU3hqYsFZWXv\n", "nHGg2uZOTAmcgd5SBtOA6B3/rw6HkTi+lhGw08RZF24=\n")).setView(viewInflate).setPositiveButton(android.R.string.ok, (android.content.DialogInterface.OnClickListener) null).setCancelable(false).create();
            } else {
                this.f11357 = new android.app.AlertDialog.Builder(context).setTitle(p067.C1497.m6528("hLbZFQh1FdVc3h2y\n", "bS1r8qPa8FfFOqYPE8maAV3Lmj7aUVu9VjLPjOChw4Y=\n")).setMessage(backupResult.getMessage()).setPositiveButton(android.R.string.ok, (android.content.DialogInterface.OnClickListener) null).create();
            }
            this.f11357.getWindow().setType(com.gamebot.sdk.Constant.OVERLAY_TYPE);
            this.f11357.show();
        }
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public com.lineagem.botv3.verification.BackupResult doInBackground(java.lang.String... strArr) {
        return com.lineagem.botv3.verification.Verify.m4275(strArr[0], strArr[1]);
    }
}
