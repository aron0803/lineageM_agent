package p071;

/* JADX INFO: renamed from: ₪.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1594 implements android.text.TextWatcher {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.widget.EditText f8259;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final boolean f8260;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public androidx.emoji2.text.C0204.AbstractC0214 f8263;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f8264 = Integer.MAX_VALUE;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f8261 = 0;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean f8262 = true;

    /* JADX INFO: renamed from: ₪.㫗$Ⲩ, reason: contains not printable characters */
    public static class C1595 extends androidx.emoji2.text.C0204.AbstractC0214 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.lang.ref.Reference<android.widget.EditText> f8265;

        public C1595(android.widget.EditText editText) {
            this.f8265 = new java.lang.ref.WeakReference(editText);
        }

        @Override // androidx.emoji2.text.C0204.AbstractC0214
        /* JADX INFO: renamed from: ᡋ */
        public void mo937() {
            super.mo937();
            p071.C1594.m6768(this.f8265.get(), 1);
        }
    }

    public C1594(android.widget.EditText editText, boolean z) {
        this.f8259 = editText;
        this.f8260 = z;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m6768(android.widget.EditText editText, int i) {
        if (i == 1 && editText != null && editText.isAttachedToWindow()) {
            android.text.Editable editableText = editText.getEditableText();
            int selectionStart = android.text.Selection.getSelectionStart(editableText);
            int selectionEnd = android.text.Selection.getSelectionEnd(editableText);
            androidx.emoji2.text.C0204.m910().m917(editableText);
            p071.C1596.m6772(editableText, selectionStart, selectionEnd);
        }
    }

    @Override // android.text.TextWatcher
    public void onTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
        if (this.f8259.isInEditMode() || m6771() || i2 > i3 || !(charSequence instanceof android.text.Spannable)) {
            return;
        }
        int iM925 = androidx.emoji2.text.C0204.m910().m925();
        if (iM925 != 0) {
            if (iM925 == 1) {
                androidx.emoji2.text.C0204.m910().m916((android.text.Spannable) charSequence, i, i + i3, this.f8264, this.f8261);
                return;
            } else if (iM925 != 3) {
                return;
            }
        }
        androidx.emoji2.text.C0204.m910().m921(m6770());
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m6769(boolean z) {
        if (this.f8262 != z) {
            if (this.f8263 != null) {
                androidx.emoji2.text.C0204.m910().m922(this.f8263);
            }
            this.f8262 = z;
            if (z) {
                m6768(this.f8259, androidx.emoji2.text.C0204.m910().m925());
            }
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final androidx.emoji2.text.C0204.AbstractC0214 m6770() {
        if (this.f8263 == null) {
            this.f8263 = new p071.C1594.C1595(this.f8259);
        }
        return this.f8263;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final boolean m6771() {
        if (this.f8262) {
            return (this.f8260 || androidx.emoji2.text.C0204.m909()) ? false : true;
        }
        return true;
    }

    @Override // android.text.TextWatcher
    public void afterTextChanged(android.text.Editable editable) {
    }

    @Override // android.text.TextWatcher
    public void beforeTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
    }
}
