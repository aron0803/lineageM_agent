package androidx.fragment.app;

/* JADX INFO: renamed from: androidx.fragment.app.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class DialogInterfaceOnCancelListenerC0317 extends androidx.fragment.app.Fragment implements android.content.DialogInterface.OnCancelListener, android.content.DialogInterface.OnDismissListener {

    /* JADX INFO: renamed from: ᱼ, reason: contains not printable characters */
    public boolean f1367;

    /* JADX INFO: renamed from: Ⲵ, reason: contains not printable characters */
    public boolean f1368;

    /* JADX INFO: renamed from: ⲻ, reason: contains not printable characters */
    public android.os.Handler f1369;

    /* JADX INFO: renamed from: ⷞ, reason: contains not printable characters */
    public boolean f1370;

    /* JADX INFO: renamed from: 㝬, reason: contains not printable characters */
    public boolean f1371;

    /* JADX INFO: renamed from: 䄒, reason: contains not printable characters */
    public android.app.Dialog f1375;

    /* JADX INFO: renamed from: མ, reason: contains not printable characters */
    public java.lang.Runnable f1365 = new androidx.fragment.app.DialogInterfaceOnCancelListenerC0317.RunnableC0320();

    /* JADX INFO: renamed from: ࠇ, reason: contains not printable characters */
    public android.content.DialogInterface.OnCancelListener f1364 = new androidx.fragment.app.DialogInterfaceOnCancelListenerC0317.DialogInterfaceOnCancelListenerC0318();

    /* JADX INFO: renamed from: 㾪, reason: contains not printable characters */
    public android.content.DialogInterface.OnDismissListener f1374 = new androidx.fragment.app.DialogInterfaceOnCancelListenerC0317.DialogInterfaceOnDismissListenerC0319();

    /* JADX INFO: renamed from: 䆚, reason: contains not printable characters */
    public int f1376 = 0;

    /* JADX INFO: renamed from: ᑯ, reason: contains not printable characters */
    public int f1366 = 0;

    /* JADX INFO: renamed from: 㡅, reason: contains not printable characters */
    public boolean f1372 = true;

    /* JADX INFO: renamed from: ڙ, reason: contains not printable characters */
    public boolean f1363 = true;

    /* JADX INFO: renamed from: 㵑, reason: contains not printable characters */
    public int f1373 = -1;

    /* JADX INFO: renamed from: 䈻, reason: contains not printable characters */
    public androidx.lifecycle.InterfaceC0344<androidx.lifecycle.InterfaceC0380> f1377 = new androidx.fragment.app.DialogInterfaceOnCancelListenerC0317.C0321();

    /* JADX INFO: renamed from: ؋, reason: contains not printable characters */
    public boolean f1362 = false;

    /* JADX INFO: renamed from: androidx.fragment.app.㷘$ᡋ, reason: contains not printable characters */
    public class DialogInterfaceOnCancelListenerC0318 implements android.content.DialogInterface.OnCancelListener {
        public DialogInterfaceOnCancelListenerC0318() {
        }

        @Override // android.content.DialogInterface.OnCancelListener
        @android.annotation.SuppressLint({"SyntheticAccessor"})
        public void onCancel(android.content.DialogInterface dialogInterface) {
            if (androidx.fragment.app.DialogInterfaceOnCancelListenerC0317.this.f1375 != null) {
                androidx.fragment.app.DialogInterfaceOnCancelListenerC0317 dialogInterfaceOnCancelListenerC0317 = androidx.fragment.app.DialogInterfaceOnCancelListenerC0317.this;
                dialogInterfaceOnCancelListenerC0317.onCancel(dialogInterfaceOnCancelListenerC0317.f1375);
            }
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.㷘$ⰼ, reason: contains not printable characters */
    public class DialogInterfaceOnDismissListenerC0319 implements android.content.DialogInterface.OnDismissListener {
        public DialogInterfaceOnDismissListenerC0319() {
        }

        @Override // android.content.DialogInterface.OnDismissListener
        @android.annotation.SuppressLint({"SyntheticAccessor"})
        public void onDismiss(android.content.DialogInterface dialogInterface) {
            if (androidx.fragment.app.DialogInterfaceOnCancelListenerC0317.this.f1375 != null) {
                androidx.fragment.app.DialogInterfaceOnCancelListenerC0317 dialogInterfaceOnCancelListenerC0317 = androidx.fragment.app.DialogInterfaceOnCancelListenerC0317.this;
                dialogInterfaceOnCancelListenerC0317.onDismiss(dialogInterfaceOnCancelListenerC0317.f1375);
            }
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.㷘$Ⲩ, reason: contains not printable characters */
    public class RunnableC0320 implements java.lang.Runnable {
        public RunnableC0320() {
        }

        @Override // java.lang.Runnable
        @android.annotation.SuppressLint({"SyntheticAccessor"})
        public void run() {
            androidx.fragment.app.DialogInterfaceOnCancelListenerC0317.this.f1374.onDismiss(androidx.fragment.app.DialogInterfaceOnCancelListenerC0317.this.f1375);
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.㷘$㷘, reason: contains not printable characters */
    public class C0321 implements androidx.lifecycle.InterfaceC0344<androidx.lifecycle.InterfaceC0380> {
        public C0321() {
        }

        @Override // androidx.lifecycle.InterfaceC0344
        @android.annotation.SuppressLint({"SyntheticAccessor"})
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void mo1464(androidx.lifecycle.InterfaceC0380 interfaceC0380) {
            if (interfaceC0380 == null || !androidx.fragment.app.DialogInterfaceOnCancelListenerC0317.this.f1363) {
                return;
            }
            android.view.View viewM1028 = androidx.fragment.app.DialogInterfaceOnCancelListenerC0317.this.m1028();
            if (viewM1028.getParent() != null) {
                throw new java.lang.IllegalStateException("DialogFragment can not be attached to a container view");
            }
            if (androidx.fragment.app.DialogInterfaceOnCancelListenerC0317.this.f1375 != null) {
                if (androidx.fragment.app.AbstractC0254.m1189(3)) {
                    toString();
                    java.util.Objects.toString(androidx.fragment.app.DialogInterfaceOnCancelListenerC0317.this.f1375);
                }
                androidx.fragment.app.DialogInterfaceOnCancelListenerC0317.this.f1375.setContentView(viewM1028);
            }
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.㷘$䊌, reason: contains not printable characters */
    public class C0322 extends androidx.fragment.app.AbstractC0314 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ androidx.fragment.app.AbstractC0314 f1382;

        public C0322(androidx.fragment.app.AbstractC0314 abstractC0314) {
            this.f1382 = abstractC0314;
        }

        @Override // androidx.fragment.app.AbstractC0314
        /* JADX INFO: renamed from: Խ */
        public boolean mo1092() {
            return this.f1382.mo1092() || androidx.fragment.app.DialogInterfaceOnCancelListenerC0317.this.m1458();
        }

        @Override // androidx.fragment.app.AbstractC0314
        /* JADX INFO: renamed from: ⱍ */
        public android.view.View mo1093(int i) {
            return this.f1382.mo1092() ? this.f1382.mo1093(i) : androidx.fragment.app.DialogInterfaceOnCancelListenerC0317.this.m1454(i);
        }
    }

    @Override // android.content.DialogInterface.OnCancelListener
    public void onCancel(android.content.DialogInterface dialogInterface) {
    }

    @Override // android.content.DialogInterface.OnDismissListener
    public void onDismiss(android.content.DialogInterface dialogInterface) {
        if (this.f1368) {
            return;
        }
        if (androidx.fragment.app.AbstractC0254.m1189(3)) {
            toString();
        }
        m1455(true, true);
    }

    @Override // androidx.fragment.app.Fragment
    /* JADX INFO: renamed from: ؋ */
    public void mo966() {
        super.mo966();
        android.app.Dialog dialog = this.f1375;
        if (dialog != null) {
            this.f1368 = true;
            dialog.setOnDismissListener(null);
            this.f1375.dismiss();
            if (!this.f1370) {
                onDismiss(this.f1375);
            }
            this.f1375 = null;
            this.f1362 = false;
        }
    }

    @Override // androidx.fragment.app.Fragment
    /* JADX INFO: renamed from: ވ */
    public android.view.LayoutInflater mo974(android.os.Bundle bundle) {
        android.view.LayoutInflater layoutInflaterMo974 = super.mo974(bundle);
        if (this.f1363 && !this.f1367) {
            m1460(bundle);
            if (androidx.fragment.app.AbstractC0254.m1189(2)) {
                toString();
            }
            android.app.Dialog dialog = this.f1375;
            if (dialog != null) {
                return layoutInflaterMo974.cloneInContext(dialog.getContext());
            }
        } else if (androidx.fragment.app.AbstractC0254.m1189(2)) {
            java.lang.StringBuilder sb = new java.lang.StringBuilder();
            sb.append("getting layout inflater for DialogFragment ");
            sb.append(this);
        }
        return layoutInflaterMo974;
    }

    /* JADX INFO: renamed from: ኵ, reason: contains not printable characters */
    public android.app.Dialog mo1453(android.os.Bundle bundle) {
        if (androidx.fragment.app.AbstractC0254.m1189(3)) {
            toString();
        }
        return new android.app.Dialog(m1044(), m1456());
    }

    /* JADX INFO: renamed from: ᑥ, reason: contains not printable characters */
    public android.view.View m1454(int i) {
        android.app.Dialog dialog = this.f1375;
        if (dialog != null) {
            return dialog.findViewById(i);
        }
        return null;
    }

    @Override // androidx.fragment.app.Fragment
    /* JADX INFO: renamed from: ᑯ */
    public void mo992(android.content.Context context) {
        super.mo992(context);
        m1007().m1520(this.f1377);
        if (this.f1371) {
            return;
        }
        this.f1370 = false;
    }

    /* JADX INFO: renamed from: ᑲ, reason: contains not printable characters */
    public final void m1455(boolean z, boolean z2) {
        if (this.f1370) {
            return;
        }
        this.f1370 = true;
        this.f1371 = false;
        android.app.Dialog dialog = this.f1375;
        if (dialog != null) {
            dialog.setOnDismissListener(null);
            this.f1375.dismiss();
            if (!z2) {
                if (android.os.Looper.myLooper() == this.f1369.getLooper()) {
                    onDismiss(this.f1375);
                } else {
                    this.f1369.post(this.f1365);
                }
            }
        }
        this.f1368 = true;
        if (this.f1373 >= 0) {
            m1042().m1272(this.f1373, 1);
            this.f1373 = -1;
            return;
        }
        androidx.fragment.app.AbstractC0274 abstractC0274M1285 = m1042().m1285();
        abstractC0274M1285.mo1324(this);
        if (z) {
            abstractC0274M1285.mo1322();
        } else {
            abstractC0274M1285.mo1329();
        }
    }

    /* JADX INFO: renamed from: ᓨ, reason: contains not printable characters */
    public int m1456() {
        return this.f1366;
    }

    /* JADX INFO: renamed from: ᛸ, reason: contains not printable characters */
    public void m1457() {
        m1455(false, false);
    }

    @Override // androidx.fragment.app.Fragment
    /* JADX INFO: renamed from: Ჯ */
    public void mo1015() {
        super.mo1015();
        android.app.Dialog dialog = this.f1375;
        if (dialog != null) {
            dialog.hide();
        }
    }

    @Override // androidx.fragment.app.Fragment
    /* JADX INFO: renamed from: ỽ */
    public void mo1020() {
        super.mo1020();
        if (!this.f1371 && !this.f1370) {
            this.f1370 = true;
        }
        m1007().mo1513(this.f1377);
    }

    /* JADX INFO: renamed from: ⴢ, reason: contains not printable characters */
    public boolean m1458() {
        return this.f1362;
    }

    @Override // androidx.fragment.app.Fragment
    /* JADX INFO: renamed from: 㱚 */
    public void mo1062(android.view.LayoutInflater layoutInflater, android.view.ViewGroup viewGroup, android.os.Bundle bundle) {
        android.os.Bundle bundle2;
        super.mo1062(layoutInflater, viewGroup, bundle);
        if (this.f1002 != null || this.f1375 == null || bundle == null || (bundle2 = bundle.getBundle("android:savedDialogState")) == null) {
            return;
        }
        this.f1375.onRestoreInstanceState(bundle2);
    }

    @Override // androidx.fragment.app.Fragment
    /* JADX INFO: renamed from: 㳿 */
    public void mo1064(android.os.Bundle bundle) {
        android.os.Bundle bundle2;
        super.mo1064(bundle);
        if (this.f1375 == null || bundle == null || (bundle2 = bundle.getBundle("android:savedDialogState")) == null) {
            return;
        }
        this.f1375.onRestoreInstanceState(bundle2);
    }

    @Override // androidx.fragment.app.Fragment
    /* JADX INFO: renamed from: 㵑 */
    public void mo1066(android.os.Bundle bundle) {
        super.mo1066(bundle);
        this.f1369 = new android.os.Handler();
        this.f1363 = this.f969 == 0;
        if (bundle != null) {
            this.f1376 = bundle.getInt("android:style", 0);
            this.f1366 = bundle.getInt("android:theme", 0);
            this.f1372 = bundle.getBoolean("android:cancelable", true);
            this.f1363 = bundle.getBoolean("android:showsDialog", this.f1363);
            this.f1373 = bundle.getInt("android:backStackId", -1);
        }
    }

    /* JADX INFO: renamed from: 㵯, reason: contains not printable characters */
    public android.app.Dialog m1459() {
        return this.f1375;
    }

    /* JADX INFO: renamed from: 㶊, reason: contains not printable characters */
    public final void m1460(android.os.Bundle bundle) {
        if (this.f1363 && !this.f1362) {
            try {
                this.f1367 = true;
                android.app.Dialog dialogMo1453 = mo1453(bundle);
                this.f1375 = dialogMo1453;
                if (this.f1363) {
                    m1462(dialogMo1453, this.f1376);
                    android.content.Context contextM1079 = m1079();
                    if (contextM1079 instanceof android.app.Activity) {
                        this.f1375.setOwnerActivity((android.app.Activity) contextM1079);
                    }
                    this.f1375.setCancelable(this.f1372);
                    this.f1375.setOnCancelListener(this.f1364);
                    this.f1375.setOnDismissListener(this.f1374);
                    this.f1362 = true;
                } else {
                    this.f1375 = null;
                }
            } finally {
                this.f1367 = false;
            }
        }
    }

    @Override // androidx.fragment.app.Fragment
    /* JADX INFO: renamed from: 㽙 */
    public void mo1069() {
        super.mo1069();
        android.app.Dialog dialog = this.f1375;
        if (dialog != null) {
            this.f1368 = false;
            dialog.show();
            android.view.View decorView = this.f1375.getWindow().getDecorView();
            androidx.lifecycle.C0342.m1530(decorView, this);
            androidx.lifecycle.C0382.m1605(decorView, this);
            androidx.savedstate.C0513.m2481(decorView, this);
        }
    }

    @Override // androidx.fragment.app.Fragment
    /* JADX INFO: renamed from: 㾙 */
    public void mo1070(android.os.Bundle bundle) {
        super.mo1070(bundle);
        android.app.Dialog dialog = this.f1375;
        if (dialog != null) {
            android.os.Bundle bundleOnSaveInstanceState = dialog.onSaveInstanceState();
            bundleOnSaveInstanceState.putBoolean("android:dialogShowing", false);
            bundle.putBundle("android:savedDialogState", bundleOnSaveInstanceState);
        }
        int i = this.f1376;
        if (i != 0) {
            bundle.putInt("android:style", i);
        }
        int i2 = this.f1366;
        if (i2 != 0) {
            bundle.putInt("android:theme", i2);
        }
        boolean z = this.f1372;
        if (!z) {
            bundle.putBoolean("android:cancelable", z);
        }
        boolean z2 = this.f1363;
        if (!z2) {
            bundle.putBoolean("android:showsDialog", z2);
        }
        int i3 = this.f1373;
        if (i3 != -1) {
            bundle.putInt("android:backStackId", i3);
        }
    }

    /* JADX INFO: renamed from: 䂄, reason: contains not printable characters */
    public final android.app.Dialog m1461() {
        android.app.Dialog dialogM1459 = m1459();
        if (dialogM1459 != null) {
            return dialogM1459;
        }
        throw new java.lang.IllegalStateException("DialogFragment " + this + " does not have a Dialog.");
    }

    /* JADX INFO: renamed from: 䊋, reason: contains not printable characters */
    public void m1462(android.app.Dialog dialog, int i) {
        if (i != 1 && i != 2) {
            if (i != 3) {
                return;
            }
            android.view.Window window = dialog.getWindow();
            if (window != null) {
                window.addFlags(24);
            }
        }
        dialog.requestWindowFeature(1);
    }

    @Override // androidx.fragment.app.Fragment
    /* JADX INFO: renamed from: 䊌 */
    public androidx.fragment.app.AbstractC0314 mo1086() {
        return new androidx.fragment.app.DialogInterfaceOnCancelListenerC0317.C0322(super.mo1086());
    }
}
