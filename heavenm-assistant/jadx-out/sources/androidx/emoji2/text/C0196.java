package androidx.emoji2.text;

/* JADX INFO: renamed from: androidx.emoji2.text.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C0196 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final androidx.emoji2.text.C0215 f902;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public androidx.emoji2.text.C0204.InterfaceC0213 f903;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final androidx.emoji2.text.C0204.C0206 f904;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final boolean f905;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final int[] f906;

    /* JADX INFO: renamed from: androidx.emoji2.text.㫗$ᡋ, reason: contains not printable characters */
    public static class C0197 implements androidx.emoji2.text.C0204.InterfaceC0213 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static final java.lang.ThreadLocal<java.lang.StringBuilder> f907 = new java.lang.ThreadLocal<>();

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.text.TextPaint f908;

        public C0197() {
            android.text.TextPaint textPaint = new android.text.TextPaint();
            this.f908 = textPaint;
            textPaint.setTextSize(10.0f);
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static java.lang.StringBuilder m889() {
            java.lang.ThreadLocal<java.lang.StringBuilder> threadLocal = f907;
            if (threadLocal.get() == null) {
                threadLocal.set(new java.lang.StringBuilder());
            }
            return threadLocal.get();
        }

        @Override // androidx.emoji2.text.C0204.InterfaceC0213
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean mo890(java.lang.CharSequence charSequence, int i, int i2, int i3) {
            java.lang.StringBuilder sbM889 = m889();
            sbM889.setLength(0);
            while (i < i2) {
                sbM889.append(charSequence.charAt(i));
                i++;
            }
            return p029.C1095.m5219(this.f908, sbM889.toString());
        }
    }

    /* JADX INFO: renamed from: androidx.emoji2.text.㫗$ⰼ, reason: contains not printable characters */
    public static final class C0198 {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public final int[] f909;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final androidx.emoji2.text.C0215.C0216 f910;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public androidx.emoji2.text.C0215.C0216 f911;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public int f912;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int f913 = 1;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public final boolean f914;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public androidx.emoji2.text.C0215.C0216 f915;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int f916;

        public C0198(androidx.emoji2.text.C0215.C0216 c0216, boolean z, int[] iArr) {
            this.f910 = c0216;
            this.f911 = c0216;
            this.f914 = z;
            this.f909 = iArr;
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public static boolean m891(int i) {
            return i == 65038;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public static boolean m892(int i) {
            return i == 65039;
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public final boolean m893() {
            if (this.f911.m947().m879() || m892(this.f916)) {
                return true;
            }
            if (this.f914) {
                if (this.f909 == null) {
                    return true;
                }
                if (java.util.Arrays.binarySearch(this.f909, this.f911.m947().m872(0)) < 0) {
                    return true;
                }
            }
            return false;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public androidx.emoji2.text.C0194 m894() {
            return this.f911.m947();
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public androidx.emoji2.text.C0194 m895() {
            return this.f915.m947();
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int m896(int i) {
            androidx.emoji2.text.C0215.C0216 c0216M949 = this.f911.m949(i);
            int iM897 = 2;
            if (this.f913 != 2) {
                if (c0216M949 == null) {
                    iM897 = m897();
                } else {
                    this.f913 = 2;
                    this.f911 = c0216M949;
                    this.f912 = 1;
                }
            } else if (c0216M949 != null) {
                this.f911 = c0216M949;
                this.f912++;
            } else if (m891(i)) {
                iM897 = m897();
            } else if (!m892(i)) {
                if (this.f911.m947() != null) {
                    iM897 = 3;
                    if (this.f912 != 1 || m893()) {
                        this.f915 = this.f911;
                        m897();
                    } else {
                        iM897 = m897();
                    }
                } else {
                    iM897 = m897();
                }
            }
            this.f916 = i;
            return iM897;
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public final int m897() {
            this.f913 = 1;
            this.f911 = this.f910;
            this.f912 = 0;
            return 1;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public boolean m898() {
            if (this.f913 != 2 || this.f911.m947() == null) {
                return false;
            }
            return this.f912 > 1 || m893();
        }
    }

    /* JADX INFO: renamed from: androidx.emoji2.text.㫗$Ⲩ, reason: contains not printable characters */
    public static final class C0199 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static int m899(java.lang.CharSequence charSequence, int i, int i2) {
            int length = charSequence.length();
            if (i < 0 || length < i || i2 < 0) {
                return -1;
            }
            while (true) {
                boolean z = false;
                while (i2 != 0) {
                    if (i >= length) {
                        if (z) {
                            return -1;
                        }
                        return length;
                    }
                    char cCharAt = charSequence.charAt(i);
                    if (z) {
                        if (!java.lang.Character.isLowSurrogate(cCharAt)) {
                            return -1;
                        }
                        i2--;
                        i++;
                    } else if (!java.lang.Character.isSurrogate(cCharAt)) {
                        i2--;
                        i++;
                    } else {
                        if (java.lang.Character.isLowSurrogate(cCharAt)) {
                            return -1;
                        }
                        i++;
                        z = true;
                    }
                }
                return i;
            }
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static int m900(java.lang.CharSequence charSequence, int i, int i2) {
            int length = charSequence.length();
            if (i < 0 || length < i || i2 < 0) {
                return -1;
            }
            while (true) {
                boolean z = false;
                while (i2 != 0) {
                    i--;
                    if (i < 0) {
                        return z ? -1 : 0;
                    }
                    char cCharAt = charSequence.charAt(i);
                    if (z) {
                        if (!java.lang.Character.isHighSurrogate(cCharAt)) {
                            return -1;
                        }
                        i2--;
                    } else if (!java.lang.Character.isSurrogate(cCharAt)) {
                        i2--;
                    } else {
                        if (java.lang.Character.isHighSurrogate(cCharAt)) {
                            return -1;
                        }
                        z = true;
                    }
                }
                return i;
            }
        }
    }

    public C0196(androidx.emoji2.text.C0215 c0215, androidx.emoji2.text.C0204.C0206 c0206, androidx.emoji2.text.C0204.InterfaceC0213 interfaceC0213, boolean z, int[] iArr) {
        this.f904 = c0206;
        this.f902 = c0215;
        this.f903 = interfaceC0213;
        this.f905 = z;
        this.f906 = iArr;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m881(android.text.Editable editable, android.view.KeyEvent keyEvent, boolean z) {
        androidx.emoji2.text.AbstractC0182[] abstractC0182Arr;
        if (m884(keyEvent)) {
            return false;
        }
        int selectionStart = android.text.Selection.getSelectionStart(editable);
        int selectionEnd = android.text.Selection.getSelectionEnd(editable);
        if (!m883(selectionStart, selectionEnd) && (abstractC0182Arr = (androidx.emoji2.text.AbstractC0182[]) editable.getSpans(selectionStart, selectionEnd, androidx.emoji2.text.AbstractC0182.class)) != null && abstractC0182Arr.length > 0) {
            for (androidx.emoji2.text.AbstractC0182 abstractC0182 : abstractC0182Arr) {
                int spanStart = editable.getSpanStart(abstractC0182);
                int spanEnd = editable.getSpanEnd(abstractC0182);
                if ((z && spanStart == selectionStart) || ((!z && spanEnd == selectionStart) || (selectionStart > spanStart && selectionStart < spanEnd))) {
                    editable.delete(spanStart, spanEnd);
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static boolean m882(android.view.inputmethod.InputConnection inputConnection, android.text.Editable editable, int i, int i2, boolean z) {
        int iMax;
        int iMin;
        if (editable != null && inputConnection != null && i >= 0 && i2 >= 0) {
            int selectionStart = android.text.Selection.getSelectionStart(editable);
            int selectionEnd = android.text.Selection.getSelectionEnd(editable);
            if (m883(selectionStart, selectionEnd)) {
                return false;
            }
            if (z) {
                iMax = androidx.emoji2.text.C0196.C0199.m900(editable, selectionStart, java.lang.Math.max(i, 0));
                iMin = androidx.emoji2.text.C0196.C0199.m899(editable, selectionEnd, java.lang.Math.max(i2, 0));
                if (iMax == -1 || iMin == -1) {
                    return false;
                }
            } else {
                iMax = java.lang.Math.max(selectionStart - i, 0);
                iMin = java.lang.Math.min(selectionEnd + i2, editable.length());
            }
            androidx.emoji2.text.AbstractC0182[] abstractC0182Arr = (androidx.emoji2.text.AbstractC0182[]) editable.getSpans(iMax, iMin, androidx.emoji2.text.AbstractC0182.class);
            if (abstractC0182Arr != null && abstractC0182Arr.length > 0) {
                for (androidx.emoji2.text.AbstractC0182 abstractC0182 : abstractC0182Arr) {
                    int spanStart = editable.getSpanStart(abstractC0182);
                    int spanEnd = editable.getSpanEnd(abstractC0182);
                    iMax = java.lang.Math.min(spanStart, iMax);
                    iMin = java.lang.Math.max(spanEnd, iMin);
                }
                int iMax2 = java.lang.Math.max(iMax, 0);
                int iMin2 = java.lang.Math.min(iMin, editable.length());
                inputConnection.beginBatchEdit();
                editable.delete(iMax2, iMin2);
                inputConnection.endBatchEdit();
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static boolean m883(int i, int i2) {
        return i == -1 || i2 == -1 || i != i2;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static boolean m884(android.view.KeyEvent keyEvent) {
        return !android.view.KeyEvent.metaStateHasNoModifiers(keyEvent.getMetaState());
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static boolean m885(android.text.Editable editable, int i, android.view.KeyEvent keyEvent) {
        boolean zM881;
        if (i != 67) {
            zM881 = i != 112 ? false : m881(editable, keyEvent, true);
        } else {
            zM881 = m881(editable, keyEvent, false);
        }
        if (!zM881) {
            return false;
        }
        android.text.method.MetaKeyKeyListener.adjustMetaAfterKeypress(editable);
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:69:0x00f3 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:70:0x00f5 A[Catch: all -> 0x002a, TryCatch #0 {all -> 0x002a, blocks: (B:7:0x000e, B:10:0x0013, B:12:0x0017, B:14:0x0024, B:21:0x0035, B:23:0x003d, B:25:0x0040, B:27:0x0044, B:29:0x0050, B:30:0x0053, B:32:0x0060, B:38:0x006f, B:39:0x007b, B:43:0x0096, B:51:0x00a6, B:54:0x00b2, B:55:0x00b7, B:56:0x00c1, B:58:0x00c8, B:59:0x00cd, B:61:0x00d8, B:63:0x00df, B:67:0x00e9, B:70:0x00f5, B:71:0x00fa, B:18:0x002f), top: B:83:0x000e }] */
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public java.lang.CharSequence m886(java.lang.CharSequence charSequence, int i, int i2, int i3, boolean z) {
        android.text.Spannable spannableString;
        int iCharCount;
        androidx.emoji2.text.AbstractC0182[] abstractC0182Arr;
        boolean z2 = charSequence instanceof androidx.emoji2.text.C0218;
        if (z2) {
            ((androidx.emoji2.text.C0218) charSequence).m955();
        }
        if (!z2) {
            try {
                spannableString = charSequence instanceof android.text.Spannable ? (android.text.Spannable) charSequence : (!(charSequence instanceof android.text.Spanned) || ((android.text.Spanned) charSequence).nextSpanTransition(i + (-1), i2 + 1, androidx.emoji2.text.AbstractC0182.class) > i2) ? null : new android.text.SpannableString(charSequence);
            } finally {
                if (z2) {
                    ((androidx.emoji2.text.C0218) charSequence).m957();
                }
            }
        }
        if (spannableString != null && (abstractC0182Arr = (androidx.emoji2.text.AbstractC0182[]) spannableString.getSpans(i, i2, androidx.emoji2.text.AbstractC0182.class)) != null && abstractC0182Arr.length > 0) {
            for (androidx.emoji2.text.AbstractC0182 abstractC0182 : abstractC0182Arr) {
                int spanStart = spannableString.getSpanStart(abstractC0182);
                int spanEnd = spannableString.getSpanEnd(abstractC0182);
                if (spanStart != i2) {
                    spannableString.removeSpan(abstractC0182);
                }
                i = java.lang.Math.min(spanStart, i);
                i2 = java.lang.Math.max(spanEnd, i2);
            }
        }
        if (i != i2 && i < charSequence.length()) {
            if (i3 != Integer.MAX_VALUE && spannableString != null) {
                i3 -= ((androidx.emoji2.text.AbstractC0182[]) spannableString.getSpans(0, spannableString.length(), androidx.emoji2.text.AbstractC0182.class)).length;
            }
            androidx.emoji2.text.C0196.C0198 c0198 = new androidx.emoji2.text.C0196.C0198(this.f902.m942(), this.f905, this.f906);
            int iCodePointAt = java.lang.Character.codePointAt(charSequence, i);
            int i4 = 0;
            android.text.Spannable spannableString2 = spannableString;
            loop1: while (true) {
                iCharCount = i;
                while (true) {
                    if (i >= i2 || i4 >= i3) {
                        break loop1;
                    }
                    int iM896 = c0198.m896(iCodePointAt);
                    if (iM896 == 1) {
                        iCharCount += java.lang.Character.charCount(java.lang.Character.codePointAt(charSequence, iCharCount));
                        if (iCharCount < i2) {
                            iCodePointAt = java.lang.Character.codePointAt(charSequence, iCharCount);
                        }
                        i = iCharCount;
                    } else if (iM896 == 2) {
                        i += java.lang.Character.charCount(iCodePointAt);
                        if (i < i2) {
                            iCodePointAt = java.lang.Character.codePointAt(charSequence, i);
                        }
                    } else if (iM896 != 3) {
                    }
                }
                if (z || !m888(charSequence, iCharCount, i, c0198.m895())) {
                    if (spannableString2 == null) {
                        spannableString2 = new android.text.SpannableString(charSequence);
                    }
                    m887(spannableString2, c0198.m895(), iCharCount, i);
                    i4++;
                }
            }
            java.lang.CharSequence charSequence2 = spannableString2;
            charSequence2 = spannableString2;
            if (c0198.m898() && i4 < i3) {
                if (z) {
                    if (spannableString2 == null) {
                        spannableString2 = new android.text.SpannableString(charSequence);
                    }
                    m887(spannableString2, c0198.m894(), iCharCount, i);
                    charSequence2 = spannableString2;
                } else {
                    charSequence2 = spannableString2;
                    if (!m888(charSequence, iCharCount, i, c0198.m894())) {
                        if (spannableString2 == null) {
                            spannableString2 = new android.text.SpannableString(charSequence);
                        }
                        m887(spannableString2, c0198.m894(), iCharCount, i);
                        charSequence2 = spannableString2;
                    }
                }
            }
            if (charSequence2 == null) {
                charSequence2 = charSequence;
            }
            return charSequence2;
        }
        return charSequence;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m887(android.text.Spannable spannable, androidx.emoji2.text.C0194 c0194, int i, int i2) {
        spannable.setSpan(this.f904.m930(c0194), i, i2, 33);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final boolean m888(java.lang.CharSequence charSequence, int i, int i2, androidx.emoji2.text.C0194 c0194) {
        if (c0194.m878() == 0) {
            c0194.m877(this.f903.mo890(charSequence, i, i2, c0194.m870()));
        }
        return c0194.m878() == 2;
    }
}
