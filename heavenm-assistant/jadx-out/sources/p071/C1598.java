package p071;

/* JADX INFO: renamed from: ₪.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1598 implements android.text.method.KeyListener {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p071.C1598.C1599 f8270;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.text.method.KeyListener f8271;

    /* JADX INFO: renamed from: ₪.䊌$Ⲩ, reason: contains not printable characters */
    public static class C1599 {
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean m6775(android.text.Editable editable, int i, android.view.KeyEvent keyEvent) {
            return androidx.emoji2.text.C0204.m911(editable, i, keyEvent);
        }
    }

    public C1598(android.text.method.KeyListener keyListener) {
        this(keyListener, new p071.C1598.C1599());
    }

    @Override // android.text.method.KeyListener
    public void clearMetaKeyState(android.view.View view, android.text.Editable editable, int i) {
        this.f8271.clearMetaKeyState(view, editable, i);
    }

    @Override // android.text.method.KeyListener
    public int getInputType() {
        return this.f8271.getInputType();
    }

    @Override // android.text.method.KeyListener
    public boolean onKeyDown(android.view.View view, android.text.Editable editable, int i, android.view.KeyEvent keyEvent) {
        return this.f8270.m6775(editable, i, keyEvent) || this.f8271.onKeyDown(view, editable, i, keyEvent);
    }

    @Override // android.text.method.KeyListener
    public boolean onKeyOther(android.view.View view, android.text.Editable editable, android.view.KeyEvent keyEvent) {
        return this.f8271.onKeyOther(view, editable, keyEvent);
    }

    @Override // android.text.method.KeyListener
    public boolean onKeyUp(android.view.View view, android.text.Editable editable, int i, android.view.KeyEvent keyEvent) {
        return this.f8271.onKeyUp(view, editable, i, keyEvent);
    }

    public C1598(android.text.method.KeyListener keyListener, p071.C1598.C1599 c1599) {
        this.f8271 = keyListener;
        this.f8270 = c1599;
    }
}
