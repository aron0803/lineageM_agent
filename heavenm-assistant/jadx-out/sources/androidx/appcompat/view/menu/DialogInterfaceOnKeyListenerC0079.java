package androidx.appcompat.view.menu;

/* JADX INFO: renamed from: androidx.appcompat.view.menu.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class DialogInterfaceOnKeyListenerC0079 implements android.content.DialogInterface.OnKeyListener, android.content.DialogInterface.OnClickListener, android.content.DialogInterface.OnDismissListener, androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0090 f328;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public androidx.appcompat.app.DialogInterfaceC0063 f329;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public androidx.appcompat.view.menu.C0077 f330;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 f331;

    public DialogInterfaceOnKeyListenerC0079(androidx.appcompat.view.menu.C0090 c0090) {
        this.f328 = c0090;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(android.content.DialogInterface dialogInterface, int i) {
        this.f328.m357((androidx.appcompat.view.menu.C0081) this.f330.m286().getItem(i), 0);
    }

    @Override // android.content.DialogInterface.OnDismissListener
    public void onDismiss(android.content.DialogInterface dialogInterface) {
        this.f330.mo257(this.f328, true);
    }

    @Override // android.content.DialogInterface.OnKeyListener
    public boolean onKey(android.content.DialogInterface dialogInterface, int i, android.view.KeyEvent keyEvent) {
        android.view.Window window;
        android.view.View decorView;
        android.view.KeyEvent.DispatcherState keyDispatcherState;
        android.view.View decorView2;
        android.view.KeyEvent.DispatcherState keyDispatcherState2;
        if (i == 82 || i == 4) {
            if (keyEvent.getAction() == 0 && keyEvent.getRepeatCount() == 0) {
                android.view.Window window2 = this.f329.getWindow();
                if (window2 != null && (decorView2 = window2.getDecorView()) != null && (keyDispatcherState2 = decorView2.getKeyDispatcherState()) != null) {
                    keyDispatcherState2.startTracking(keyEvent, this);
                    return true;
                }
            } else if (keyEvent.getAction() == 1 && !keyEvent.isCanceled() && (window = this.f329.getWindow()) != null && (decorView = window.getDecorView()) != null && (keyDispatcherState = decorView.getKeyDispatcherState()) != null && keyDispatcherState.isTracking(keyEvent)) {
                this.f328.m390(true);
                dialogInterface.dismiss();
                return true;
            }
        }
        return this.f328.performShortcut(i, keyEvent, 0);
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070
    /* JADX INFO: renamed from: ᡋ */
    public boolean mo262(androidx.appcompat.view.menu.C0090 c0090) {
        androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 interfaceC0070 = this.f331;
        if (interfaceC0070 != null) {
            return interfaceC0070.mo262(c0090);
        }
        return false;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m290() {
        androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063 = this.f329;
        if (dialogInterfaceC0063 != null) {
            dialogInterfaceC0063.dismiss();
        }
    }

    @Override // androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070
    /* JADX INFO: renamed from: Ⲩ */
    public void mo263(androidx.appcompat.view.menu.C0090 c0090, boolean z) {
        if (z || c0090 == this.f328) {
            m290();
        }
        androidx.appcompat.view.menu.InterfaceC0069.InterfaceC0070 interfaceC0070 = this.f331;
        if (interfaceC0070 != null) {
            interfaceC0070.mo263(c0090, z);
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m291(android.os.IBinder iBinder) {
        androidx.appcompat.view.menu.C0090 c0090 = this.f328;
        androidx.appcompat.app.DialogInterfaceC0063.C0064 c0064 = new androidx.appcompat.app.DialogInterfaceC0063.C0064(c0090.m380());
        androidx.appcompat.view.menu.C0077 c0077 = new androidx.appcompat.view.menu.C0077(c0064.m209(), p078.C1689.f8567);
        this.f330 = c0077;
        c0077.mo259(this);
        this.f328.m362(this.f330);
        c0064.m210(this.f330.m286(), this);
        android.view.View viewM347 = c0090.m347();
        if (viewM347 != null) {
            c0064.m221(viewM347);
        } else {
            c0064.m214(c0090.m371()).m205(c0090.m356());
        }
        c0064.m208(this);
        androidx.appcompat.app.DialogInterfaceC0063 dialogInterfaceC0063M212 = c0064.m212();
        this.f329 = dialogInterfaceC0063M212;
        dialogInterfaceC0063M212.setOnDismissListener(this);
        android.view.WindowManager.LayoutParams attributes = this.f329.getWindow().getAttributes();
        attributes.type = 1003;
        if (iBinder != null) {
            attributes.token = iBinder;
        }
        attributes.flags |= 131072;
        this.f329.show();
    }
}
