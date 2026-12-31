package p071;

/* JADX INFO: renamed from: ₪.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1591 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f8254 = Integer.MAX_VALUE;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f8255 = 0;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p071.C1591.C1592 f8256;

    /* JADX INFO: renamed from: ₪.Ⲩ$ᡋ, reason: contains not printable characters */
    public static class C1592 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public android.view.inputmethod.InputConnection mo6765(android.view.inputmethod.InputConnection inputConnection, android.view.inputmethod.EditorInfo editorInfo) {
            throw null;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void mo6766(boolean z) {
            throw null;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public android.text.method.KeyListener mo6767(android.text.method.KeyListener keyListener) {
            throw null;
        }
    }

    /* JADX INFO: renamed from: ₪.Ⲩ$Ⲩ, reason: contains not printable characters */
    public static class C1593 extends p071.C1591.C1592 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p071.C1594 f8257;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.widget.EditText f8258;

        public C1593(android.widget.EditText editText, boolean z) {
            this.f8258 = editText;
            p071.C1594 c1594 = new p071.C1594(editText, z);
            this.f8257 = c1594;
            editText.addTextChangedListener(c1594);
            editText.setEditableFactory(p071.C1584.getInstance());
        }

        @Override // p071.C1591.C1592
        /* JADX INFO: renamed from: ᡋ */
        public android.view.inputmethod.InputConnection mo6765(android.view.inputmethod.InputConnection inputConnection, android.view.inputmethod.EditorInfo editorInfo) {
            return inputConnection instanceof p071.C1585 ? inputConnection : new p071.C1585(this.f8258, inputConnection, editorInfo);
        }

        @Override // p071.C1591.C1592
        /* JADX INFO: renamed from: ⰼ */
        public void mo6766(boolean z) {
            this.f8257.m6769(z);
        }

        @Override // p071.C1591.C1592
        /* JADX INFO: renamed from: Ⲩ */
        public android.text.method.KeyListener mo6767(android.text.method.KeyListener keyListener) {
            if (keyListener instanceof p071.C1598) {
                return keyListener;
            }
            if (keyListener == null) {
                return null;
            }
            return new p071.C1598(keyListener);
        }
    }

    public C1591(android.widget.EditText editText, boolean z) {
        p132.C2588.m9308(editText, "editText cannot be null");
        this.f8256 = new p071.C1591.C1593(editText, z);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.view.inputmethod.InputConnection m6762(android.view.inputmethod.InputConnection inputConnection, android.view.inputmethod.EditorInfo editorInfo) {
        if (inputConnection == null) {
            return null;
        }
        return this.f8256.mo6765(inputConnection, editorInfo);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m6763(boolean z) {
        this.f8256.mo6766(z);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.text.method.KeyListener m6764(android.text.method.KeyListener keyListener) {
        return this.f8256.mo6767(keyListener);
    }
}
