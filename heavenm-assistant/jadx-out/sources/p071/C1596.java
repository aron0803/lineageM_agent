package p071;

/* JADX INFO: renamed from: ₪.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1596 implements android.text.InputFilter {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public androidx.emoji2.text.C0204.AbstractC0214 f8266;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.widget.TextView f8267;

    /* JADX INFO: renamed from: ₪.㷘$Ⲩ, reason: contains not printable characters */
    public static class C1597 extends androidx.emoji2.text.C0204.AbstractC0214 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.lang.ref.Reference<p071.C1596> f8268;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.lang.ref.Reference<android.widget.TextView> f8269;

        public C1597(android.widget.TextView textView, p071.C1596 c1596) {
            this.f8269 = new java.lang.ref.WeakReference(textView);
            this.f8268 = new java.lang.ref.WeakReference(c1596);
        }

        @Override // androidx.emoji2.text.C0204.AbstractC0214
        /* JADX INFO: renamed from: ᡋ */
        public void mo937() {
            super.mo937();
            android.widget.TextView textView = this.f8269.get();
            if (m6774(textView, this.f8268.get()) && textView.isAttachedToWindow()) {
                java.lang.CharSequence charSequenceM917 = androidx.emoji2.text.C0204.m910().m917(textView.getText());
                int selectionStart = android.text.Selection.getSelectionStart(charSequenceM917);
                int selectionEnd = android.text.Selection.getSelectionEnd(charSequenceM917);
                textView.setText(charSequenceM917);
                if (charSequenceM917 instanceof android.text.Spannable) {
                    p071.C1596.m6772((android.text.Spannable) charSequenceM917, selectionStart, selectionEnd);
                }
            }
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final boolean m6774(android.widget.TextView textView, android.text.InputFilter inputFilter) {
            android.text.InputFilter[] filters;
            if (inputFilter == null || textView == null || (filters = textView.getFilters()) == null) {
                return false;
            }
            for (android.text.InputFilter inputFilter2 : filters) {
                if (inputFilter2 == inputFilter) {
                    return true;
                }
            }
            return false;
        }
    }

    public C1596(android.widget.TextView textView) {
        this.f8267 = textView;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m6772(android.text.Spannable spannable, int i, int i2) {
        if (i >= 0 && i2 >= 0) {
            android.text.Selection.setSelection(spannable, i, i2);
        } else if (i >= 0) {
            android.text.Selection.setSelection(spannable, i);
        } else if (i2 >= 0) {
            android.text.Selection.setSelection(spannable, i2);
        }
    }

    @Override // android.text.InputFilter
    public java.lang.CharSequence filter(java.lang.CharSequence charSequence, int i, int i2, android.text.Spanned spanned, int i3, int i4) {
        if (this.f8267.isInEditMode()) {
            return charSequence;
        }
        int iM925 = androidx.emoji2.text.C0204.m910().m925();
        if (iM925 != 0) {
            if (iM925 == 1) {
                if ((i4 == 0 && i3 == 0 && spanned.length() == 0 && charSequence == this.f8267.getText()) || charSequence == null) {
                    return charSequence;
                }
                if (i != 0 || i2 != charSequence.length()) {
                    charSequence = charSequence.subSequence(i, i2);
                }
                return androidx.emoji2.text.C0204.m910().m915(charSequence, 0, charSequence.length());
            }
            if (iM925 != 3) {
                return charSequence;
            }
        }
        androidx.emoji2.text.C0204.m910().m921(m6773());
        return charSequence;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final androidx.emoji2.text.C0204.AbstractC0214 m6773() {
        if (this.f8266 == null) {
            this.f8266 = new p071.C1596.C1597(this.f8267, this);
        }
        return this.f8266;
    }
}
