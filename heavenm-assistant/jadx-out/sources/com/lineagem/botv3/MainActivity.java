package com.lineagem.botv3;

/* JADX INFO: loaded from: classes.dex */
public class MainActivity extends androidx.appcompat.app.ActivityC0060 implements android.view.View.OnClickListener, p138.AsyncTaskC2633.InterfaceC2634, p138.AsyncTaskC2635.InterfaceC2636 {

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public p138.AsyncTaskC2633 f3148 = null;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public p138.AsyncTaskC2635 f3149 = null;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public java.io.File f3150 = null;

    static {
        java.lang.System.loadLibrary(p067.C1497.m6528("AQx+Yq2a\n", "aWkSEsjoad9+bqATkpp/RDuDlqACRxHFjwsLZUB0HsU=\n"));
    }

    private static native boolean launch(android.content.Context context);

    @Override // android.view.View.OnClickListener
    public void onClick(android.view.View view) {
        if (view.getId() != com.lineagem.botv3.R.id.btn_start) {
            return;
        }
        m3592();
    }

    @Override // androidx.fragment.app.ActivityC0333, androidx.activity.ComponentActivity, p113.ActivityC2365, android.app.Activity
    public void onCreate(android.os.Bundle bundle) {
        super.onCreate(bundle);
        if (!launch(getApplicationContext())) {
            finishAffinity();
            return;
        }
        requestWindowFeature(1);
        getWindow().setFlags(1024, 1024);
        setContentView(com.lineagem.botv3.R.layout.activity_main);
        ((android.widget.Button) findViewById(com.lineagem.botv3.R.id.btn_start)).setOnClickListener(this);
        ((android.widget.TextView) findViewById(com.lineagem.botv3.R.id.tv_version)).setText(p067.C1497.m6528("2BSwCnl4QeJA/5VI1U4=\n", "6iSCPEhKcdtyzqV95H1NNTTaDv+9HCEJJLhecgaFHZI=\n"));
        com.gamebot.sdk.CrashHandler.getInstance().reportException();
    }

    @Override // androidx.fragment.app.ActivityC0333, android.app.Activity
    public void onResume() {
        super.onResume();
        if (this.f3148 == null) {
            p138.AsyncTaskC2633 asyncTaskC2633 = new p138.AsyncTaskC2633(this, false);
            this.f3148 = asyncTaskC2633;
            asyncTaskC2633.executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, new java.lang.Void[0]);
        }
    }

    @Override // p138.AsyncTaskC2633.InterfaceC2634
    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public void mo3589(final com.lineagem.botv3.verification.VersionModel versionModel) {
        final android.widget.RelativeLayout relativeLayout = (android.widget.RelativeLayout) findViewById(com.lineagem.botv3.R.id.rtl_loading);
        if (versionModel == null || versionModel.getData() == null) {
            relativeLayout.setVisibility(8);
            return;
        }
        if (p067.C1497.m6528("8llXjFdK\n", "wG9mvmdzlmE2YxhFLAtgGPmeKnkPxzwTX8/8WX+rbeo=\n").equals(versionModel.getData().getVersion())) {
            relativeLayout.setVisibility(8);
            return;
        }
        ((android.widget.TextView) findViewById(com.lineagem.botv3.R.id.tv_loading)).setVisibility(8);
        ((android.widget.LinearLayout) findViewById(com.lineagem.botv3.R.id.ll_update)).setVisibility(0);
        ((android.widget.TextView) findViewById(com.lineagem.botv3.R.id.tv_update_profile)).setText(versionModel.getData().getMessage());
        androidx.appcompat.widget.AppCompatButton appCompatButton = (androidx.appcompat.widget.AppCompatButton) findViewById(com.lineagem.botv3.R.id.btn_update);
        android.widget.Button button = (android.widget.Button) findViewById(com.lineagem.botv3.R.id.btn_update_later);
        if (versionModel.getData().getNoSkip() == 1) {
            button.setVisibility(8);
        } else {
            button.setVisibility(0);
        }
        appCompatButton.setOnClickListener(new android.view.View.OnClickListener() { // from class: Ổ.㷘
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                this.f8043.m3594(versionModel, view);
            }
        });
        button.setOnClickListener(new android.view.View.OnClickListener() { // from class: Ổ.䊌
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                relativeLayout.setVisibility(8);
            }
        });
        this.f3148 = null;
    }

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public final /* synthetic */ void m3590(android.content.DialogInterface dialogInterface, int i) {
        if (com.lineagem.botv3.service.FloatingViewService.m3969() == null) {
            startService(new android.content.Intent(this, (java.lang.Class<?>) com.lineagem.botv3.service.FloatingViewService.class));
        }
        finish();
    }

    @Override // p138.AsyncTaskC2635.InterfaceC2636
    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public void mo3591(int i) {
        ((android.widget.ProgressBar) findViewById(com.lineagem.botv3.R.id.pb_update_progress)).setProgress(i);
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public void m3592() {
        if (android.os.Build.SUPPORTED_64_BIT_ABIS.length == 0) {
            new androidx.appcompat.app.DialogInterfaceC0063.C0064(this).m218(com.lineagem.botv3.R.string.dialog_title_alert).m219(com.lineagem.botv3.R.string.dialog_64bit_only).m206(android.R.string.ok, null).m211(android.R.drawable.ic_dialog_alert).m212().show();
            return;
        }
        if (p086.C1741.m7101(this) < 1610612736) {
            new androidx.appcompat.app.DialogInterfaceC0063.C0064(this).m218(com.lineagem.botv3.R.string.dialog_title_alert).m219(com.lineagem.botv3.R.string.dialog_memory_low).m206(android.R.string.ok, null).m220(com.lineagem.botv3.R.string.dialog_memory_low_cancel, new android.content.DialogInterface.OnClickListener() { // from class: Ổ.ⰼ
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(android.content.DialogInterface dialogInterface, int i) {
                    this.f7914.m3590(dialogInterface, i);
                }
            }).m211(android.R.drawable.ic_dialog_alert).m212().show();
            return;
        }
        p005.AbstractC0836.m4365();
        if (!java.util.Objects.equals(p005.AbstractC0836.m4364(), java.lang.Boolean.TRUE)) {
            android.widget.Toast.makeText(getApplicationContext(), p067.C1497.m6528("2NkMEDX16tX6x73YAybEGMmuKeKWx3x9xssoVPXTCSmglzl5VfuBtMCI\n", "MHKH9bB9DFxpLitT555i/kcmz04c5y4Sqb8IsllZ4LA=\n"), 0).show();
            return;
        }
        if (!android.provider.Settings.canDrawOverlays(this)) {
            android.widget.Toast.makeText(this, com.lineagem.botv3.R.string.script_overlay, 0).show();
            startActivityForResult(new android.content.Intent(p067.C1497.m6528("Qyaz+pnomsQE1icW7vZo7sTCYZkW1VNewtDMoGtqarx0DYXEt9ihujLhHivUy0bSpA==\n", "IkjXiPaB/up3s1Nih5gPneqjAu1/uj1wj5GC4SwvNfM=\n"), android.net.Uri.parse(p067.C1497.m6528("RnUGxztuZkA=\n", "NhRlrFoJA3omf6k+bFTa9HnSJStdzwsFgfcjNfMNzQA=\n") + getPackageName())), 1001);
            return;
        }
        if (android.os.Build.VERSION.SDK_INT >= 30) {
            if (!android.os.Environment.isExternalStorageManager()) {
                startActivity(new android.content.Intent(p067.C1497.m6528("z/1GhU/Sq1xty7MaaviEi0nrKeJBJpcl291MR2XPAtb9zGO0Y/6cIUH+gjxO37CrLukm\n", "rpMi9yC7z3IersduA5bj+GemaKwAYdJ6mpEAGCOGTpM=\n")));
                return;
            }
        } else if (checkSelfPermission(p067.C1497.m6528("ZBRnfhN+Z82fZQpx0E1XW7ujcJzqf0ZyWHsOxQtCcLNJJVBYM0VCpKo=\n", "BXoDDHwXA+PvAHgcuT4kMtTNXsu4NhI3Bz5WkU4QPvI=\n")) != 0) {
            android.widget.Toast.makeText(this, p067.C1497.m6528("mxTJmpFYzVAkWWS306WXuQJlMS0d\n", "c79CfBjLJMavvOAFNggPX67v2LSNz48ooUZAb9NjDhk=\n"), 0).show();
            p113.C2346.m8523(this, new java.lang.String[]{p067.C1497.m6528("aj4eGqjWIggrlCheyuoI4KknR3xnneSa1ycayH0CXbFHDyk8iO0HYR4=\n", "C1B6aMe/RiZb8Vozo5l7icZJaSs11LDfiGJCnDhQE/A=\n")}, 1002);
            return;
        }
        if (checkSelfPermission(p067.C1497.m6528("7lmx6CjMyk247/oIUdyAKPvUBZzaXClAuA2faQMiVVnOY5A=\n", "jzfVmkelrmPIiohlOK/zQZS6K86fHW0f6EXQJ0Z9Bg0=\n")) != 0) {
            android.widget.Toast.makeText(this, p067.C1497.m6528("MlLrkq6L8nNuksP20qK+st3GBvSI7g/b07ju\n", "2vlgdCcYG+XldW1XNTI4W11c7l05CKNROiF+cNQ+Jsc=\n"), 0).show();
            p113.C2346.m8523(this, new java.lang.String[]{p067.C1497.m6528("O0YSvZMxU95xQ0IW7vCut8BZSbINVGAJvH18o7eh2Q0bfDM=\n", "Wih2z/xYN/ABJjB7h4Pd3q83Z+BIFSRW7DUz7fL+ilk=\n")}, 1003);
            return;
        }
        java.io.File file = new java.io.File(android.os.Environment.getExternalStorageDirectory(), p067.C1497.m6528("rLtH3wBM8DiQOjeFrA==\n", "SR/uOqDOvd0ak9EMJz99EGHEWXshQTDbPIdjEaqQrzg=\n"));
        if (!file.exists()) {
            file.mkdir();
        }
        if (com.lineagem.botv3.service.FloatingViewService.m3969() == null) {
            startService(new android.content.Intent(this, (java.lang.Class<?>) com.lineagem.botv3.service.FloatingViewService.class));
        } else {
            p067.C1497.m6528("aKQYrPeS3hI=\n", "JM12yZb1u1/5FZPu8ers7Pj8hGR1KSZlWDmvzQpw19M=\n");
            p067.C1497.m6528("U+vEUdikcdQ2aFOvH2J3sTeEKFnKjlu2uw==\n", "AI62J7HHFPRfG3POcxAS0FP9CDyy5yjCyMgZwnIgLhA=\n");
        }
        finish();
    }

    @Override // p138.AsyncTaskC2635.InterfaceC2636
    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public void mo3593() {
        stopService(new android.content.Intent(this, (java.lang.Class<?>) com.lineagem.botv3.service.FloatingViewService.class));
        android.net.Uri uriM768 = androidx.core.content.FileProvider.m768(this, getApplicationContext().getPackageName() + p067.C1497.m6528("39PFEN21nn3A\n", "8aO3f6vc+hiy9vuuW4YO1tXt8dekqGl/5l5DGhI1fGU=\n"), this.f3150);
        android.content.Intent intent = new android.content.Intent(p067.C1497.m6528("VM4R9H+BROZKq9Rz8CZsYZGzmnQoKAn+aac=\n", "NaB1hhDoIMgjxaAWnlJCAPLH8xtGBl+3LPAjWeNnK/c=\n"));
        intent.setFlags(268435456);
        intent.addFlags(1);
        intent.setDataAndType(uriM768, p067.C1497.m6528("osXdusTTZVYR5e+Af3i4WTHiNLwAnNgIMfnTXg2k6COix86+xMZh\n", "w7Wt1q2wBCJ4ioGvCRbcd1CMUM5v9bwmQZiwNWzDjQ4=\n"));
        startActivity(intent);
    }

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public final /* synthetic */ void m3594(com.lineagem.botv3.verification.VersionModel versionModel, android.view.View view) {
        ((android.widget.LinearLayout) findViewById(com.lineagem.botv3.R.id.ll_button)).setVisibility(8);
        ((android.widget.LinearLayout) findViewById(com.lineagem.botv3.R.id.ll_progress)).setVisibility(0);
        this.f3150 = new java.io.File(getExternalCacheDir(), java.lang.System.currentTimeMillis() + p067.C1497.m6528("z4KtXA==\n", "4ePdN8LKOfEC+FSDrMRsuJ5bdb9TJ8kmslsxwRtp/mM=\n"));
        p138.AsyncTaskC2635 asyncTaskC2635 = new p138.AsyncTaskC2635(this, this.f3150);
        this.f3149 = asyncTaskC2635;
        asyncTaskC2635.executeOnExecutor(android.os.AsyncTask.THREAD_POOL_EXECUTOR, versionModel.getData().getLink());
    }
}
