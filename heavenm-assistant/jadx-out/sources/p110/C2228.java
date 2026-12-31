package p110;

/* JADX INFO: renamed from: 㨒.ᠰ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2228 implements p116.InterfaceC2393 {

    /* JADX INFO: renamed from: 㨒.ᠰ$Ⲩ, reason: contains not printable characters */
    public static final class C2229 {
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static java.lang.CharSequence m7980(android.content.Context context, android.content.ClipData.Item item, int i) {
            if ((i & 1) == 0) {
                return item.coerceToStyledText(context);
            }
            java.lang.CharSequence charSequenceCoerceToText = item.coerceToText(context);
            return charSequenceCoerceToText instanceof android.text.Spanned ? charSequenceCoerceToText.toString() : charSequenceCoerceToText;
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.lang.CharSequence m7977(android.content.Context context, android.content.ClipData.Item item, int i) {
        return p110.C2228.C2229.m7980(context, item, i);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static void m7978(android.text.Editable editable, java.lang.CharSequence charSequence) {
        int selectionStart = android.text.Selection.getSelectionStart(editable);
        int selectionEnd = android.text.Selection.getSelectionEnd(editable);
        int iMax = java.lang.Math.max(0, java.lang.Math.min(selectionStart, selectionEnd));
        int iMax2 = java.lang.Math.max(0, java.lang.Math.max(selectionStart, selectionEnd));
        android.text.Selection.setSelection(editable, iMax2);
        editable.replace(iMax, iMax2, charSequence);
    }

    @Override // p116.InterfaceC2393
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p116.C2449 mo7979(android.view.View view, p116.C2449 c2449) {
        if (android.util.Log.isLoggable("ReceiveContent", 3)) {
            java.util.Objects.toString(c2449);
        }
        if (c2449.m8904() == 2) {
            return c2449;
        }
        android.content.ClipData clipDataM8901 = c2449.m8901();
        int iM8902 = c2449.m8902();
        android.widget.TextView textView = (android.widget.TextView) view;
        android.text.Editable editable = (android.text.Editable) textView.getText();
        android.content.Context context = textView.getContext();
        boolean z = false;
        for (int i = 0; i < clipDataM8901.getItemCount(); i++) {
            java.lang.CharSequence charSequenceM7977 = m7977(context, clipDataM8901.getItemAt(i), iM8902);
            if (charSequenceM7977 != null) {
                if (z) {
                    editable.insert(android.text.Selection.getSelectionEnd(editable), "\n");
                    editable.insert(android.text.Selection.getSelectionEnd(editable), charSequenceM7977);
                } else {
                    m7978(editable, charSequenceM7977);
                    z = true;
                }
            }
        }
        return null;
    }
}
