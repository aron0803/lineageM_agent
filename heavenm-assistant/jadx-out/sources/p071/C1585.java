package p071;

/* JADX INFO: renamed from: ₪.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1585 extends android.view.inputmethod.InputConnectionWrapper {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p071.C1585.C1586 f8247;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.widget.TextView f8248;

    /* JADX INFO: renamed from: ₪.ⰼ$Ⲩ, reason: contains not printable characters */
    public static class C1586 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void m6744(android.view.inputmethod.EditorInfo editorInfo) {
            if (androidx.emoji2.text.C0204.m909()) {
                androidx.emoji2.text.C0204.m910().m923(editorInfo);
            }
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean m6745(android.view.inputmethod.InputConnection inputConnection, android.text.Editable editable, int i, int i2, boolean z) {
            return androidx.emoji2.text.C0204.m914(inputConnection, editable, i, i2, z);
        }
    }

    public C1585(android.widget.TextView textView, android.view.inputmethod.InputConnection inputConnection, android.view.inputmethod.EditorInfo editorInfo) {
        this(textView, inputConnection, editorInfo, new p071.C1585.C1586());
    }

    @Override // android.view.inputmethod.InputConnectionWrapper, android.view.inputmethod.InputConnection
    public boolean deleteSurroundingText(int i, int i2) {
        return this.f8247.m6745(this, m6743(), i, i2, false) || super.deleteSurroundingText(i, i2);
    }

    @Override // android.view.inputmethod.InputConnectionWrapper, android.view.inputmethod.InputConnection
    public boolean deleteSurroundingTextInCodePoints(int i, int i2) {
        return this.f8247.m6745(this, m6743(), i, i2, true) || super.deleteSurroundingTextInCodePoints(i, i2);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.text.Editable m6743() {
        return this.f8248.getEditableText();
    }

    public C1585(android.widget.TextView textView, android.view.inputmethod.InputConnection inputConnection, android.view.inputmethod.EditorInfo editorInfo, p071.C1585.C1586 c1586) {
        super(inputConnection, false);
        this.f8248 = textView;
        this.f8247 = c1586;
        c1586.m6744(editorInfo);
    }
}
