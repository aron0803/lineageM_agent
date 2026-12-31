package p045;

/* JADX INFO: renamed from: ᚑ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
@android.annotation.SuppressLint({"PrivateConstructorForUtilityClass"})
public final class C1248 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.lang.String[] f6065 = new java.lang.String[0];

    /* JADX INFO: renamed from: ᚑ.ⰼ$Ⲩ, reason: contains not printable characters */
    public static class C1249 {
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static void m5825(android.view.inputmethod.EditorInfo editorInfo, java.lang.CharSequence charSequence, int i) {
            editorInfo.setInitialSurroundingSubText(charSequence, i);
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static void m5817(android.view.inputmethod.EditorInfo editorInfo, java.lang.CharSequence charSequence, int i, int i2) {
        int i3 = i2 - i;
        int i4 = i3 > 1024 ? 0 : i3;
        int i5 = 2048 - i4;
        int iMin = java.lang.Math.min(charSequence.length() - i2, i5 - java.lang.Math.min(i, (int) (((double) i5) * 0.8d)));
        int iMin2 = java.lang.Math.min(i, i5 - iMin);
        int i6 = i - iMin2;
        if (m5818(charSequence, i6, 0)) {
            i6++;
            iMin2--;
        }
        if (m5818(charSequence, (i2 + iMin) - 1, 1)) {
            iMin--;
        }
        m5822(editorInfo, i4 != i3 ? android.text.TextUtils.concat(charSequence.subSequence(i6, i6 + iMin2), charSequence.subSequence(i2, iMin + i2)) : charSequence.subSequence(i6, iMin2 + i4 + iMin + i6), iMin2, i4 + iMin2);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m5818(java.lang.CharSequence charSequence, int i, int i2) {
        if (i2 == 0) {
            return java.lang.Character.isLowSurrogate(charSequence.charAt(i));
        }
        if (i2 != 1) {
            return false;
        }
        return java.lang.Character.isHighSurrogate(charSequence.charAt(i));
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static boolean m5819(int i) {
        int i2 = i & 4095;
        return i2 == 129 || i2 == 225 || i2 == 18;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static void m5820(android.view.inputmethod.EditorInfo editorInfo, java.lang.CharSequence charSequence) {
        if (android.os.Build.VERSION.SDK_INT >= 30) {
            p045.C1248.C1249.m5825(editorInfo, charSequence, 0);
        } else {
            m5824(editorInfo, charSequence, 0);
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.String[] m5821(android.view.inputmethod.EditorInfo editorInfo) {
        if (android.os.Build.VERSION.SDK_INT >= 25) {
            java.lang.String[] strArr = editorInfo.contentMimeTypes;
            return strArr != null ? strArr : f6065;
        }
        android.os.Bundle bundle = editorInfo.extras;
        if (bundle == null) {
            return f6065;
        }
        java.lang.String[] stringArray = bundle.getStringArray("androidx.core.view.inputmethod.EditorInfoCompat.CONTENT_MIME_TYPES");
        if (stringArray == null) {
            stringArray = editorInfo.extras.getStringArray("android.support.v13.view.inputmethod.EditorInfoCompat.CONTENT_MIME_TYPES");
        }
        return stringArray != null ? stringArray : f6065;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static void m5822(android.view.inputmethod.EditorInfo editorInfo, java.lang.CharSequence charSequence, int i, int i2) {
        if (editorInfo.extras == null) {
            editorInfo.extras = new android.os.Bundle();
        }
        editorInfo.extras.putCharSequence("androidx.core.view.inputmethod.EditorInfoCompat.CONTENT_SURROUNDING_TEXT", charSequence != null ? new android.text.SpannableStringBuilder(charSequence) : null);
        editorInfo.extras.putInt("androidx.core.view.inputmethod.EditorInfoCompat.CONTENT_SELECTION_HEAD", i);
        editorInfo.extras.putInt("androidx.core.view.inputmethod.EditorInfoCompat.CONTENT_SELECTION_END", i2);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static void m5823(android.view.inputmethod.EditorInfo editorInfo, java.lang.String[] strArr) {
        if (android.os.Build.VERSION.SDK_INT >= 25) {
            editorInfo.contentMimeTypes = strArr;
            return;
        }
        if (editorInfo.extras == null) {
            editorInfo.extras = new android.os.Bundle();
        }
        editorInfo.extras.putStringArray("androidx.core.view.inputmethod.EditorInfoCompat.CONTENT_MIME_TYPES", strArr);
        editorInfo.extras.putStringArray("android.support.v13.view.inputmethod.EditorInfoCompat.CONTENT_MIME_TYPES", strArr);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static void m5824(android.view.inputmethod.EditorInfo editorInfo, java.lang.CharSequence charSequence, int i) {
        p132.C2588.m9306(charSequence);
        if (android.os.Build.VERSION.SDK_INT >= 30) {
            p045.C1248.C1249.m5825(editorInfo, charSequence, i);
            return;
        }
        int i2 = editorInfo.initialSelStart;
        int i3 = editorInfo.initialSelEnd;
        int i4 = i2 > i3 ? i3 - i : i2 - i;
        int i5 = i2 > i3 ? i2 - i : i3 - i;
        int length = charSequence.length();
        if (i < 0 || i4 < 0 || i5 > length) {
            m5822(editorInfo, null, 0, 0);
            return;
        }
        if (m5819(editorInfo.inputType)) {
            m5822(editorInfo, null, 0, 0);
        } else if (length <= 2048) {
            m5822(editorInfo, charSequence, i4, i5);
        } else {
            m5817(editorInfo, charSequence, i4, i5);
        }
    }
}
