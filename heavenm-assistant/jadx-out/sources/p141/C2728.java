package p141;

/* JADX INFO: renamed from: 䆛.㬸, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2728 {

    /* JADX INFO: renamed from: 䆛.㬸$Ⲩ, reason: contains not printable characters */
    public static final class C2729 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static boolean m9732(android.view.DragEvent dragEvent, android.view.View view, android.app.Activity activity) {
            activity.requestDragAndDropPermissions(dragEvent);
            p116.C2415.m8667(view, new p116.C2449.C2453(dragEvent.getClipData(), 3).m8913());
            return true;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static boolean m9733(android.view.DragEvent dragEvent, android.widget.TextView textView, android.app.Activity activity) {
            activity.requestDragAndDropPermissions(dragEvent);
            int offsetForPosition = textView.getOffsetForPosition(dragEvent.getX(), dragEvent.getY());
            textView.beginBatchEdit();
            try {
                android.text.Selection.setSelection((android.text.Spannable) textView.getText(), offsetForPosition);
                p116.C2415.m8667(textView, new p116.C2449.C2453(dragEvent.getClipData(), 3).m8913());
                return true;
            } finally {
                textView.endBatchEdit();
            }
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m9729(android.widget.TextView textView, int i) {
        if (android.os.Build.VERSION.SDK_INT >= 31 || p116.C2415.m8713(textView) == null || !(i == 16908322 || i == 16908337)) {
            return false;
        }
        android.content.ClipboardManager clipboardManager = (android.content.ClipboardManager) textView.getContext().getSystemService("clipboard");
        android.content.ClipData primaryClip = clipboardManager == null ? null : clipboardManager.getPrimaryClip();
        if (primaryClip != null && primaryClip.getItemCount() > 0) {
            p116.C2415.m8667(textView, new p116.C2449.C2453(primaryClip, 1).m8912(i != 16908322 ? 1 : 0).m8913());
        }
        return true;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static android.app.Activity m9730(android.view.View view) {
        for (android.content.Context context = view.getContext(); context instanceof android.content.ContextWrapper; context = ((android.content.ContextWrapper) context).getBaseContext()) {
            if (context instanceof android.app.Activity) {
                return (android.app.Activity) context;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static boolean m9731(android.view.View view, android.view.DragEvent dragEvent) {
        if (android.os.Build.VERSION.SDK_INT < 31 && dragEvent.getLocalState() == null && p116.C2415.m8713(view) != null) {
            android.app.Activity activityM9730 = m9730(view);
            if (activityM9730 == null) {
                java.util.Objects.toString(view);
                return false;
            }
            if (dragEvent.getAction() == 1) {
                return !(view instanceof android.widget.TextView);
            }
            if (dragEvent.getAction() == 3) {
                return view instanceof android.widget.TextView ? p141.C2728.C2729.m9733(dragEvent, (android.widget.TextView) view, activityM9730) : p141.C2728.C2729.m9732(dragEvent, view, activityM9730);
            }
        }
        return false;
    }
}
