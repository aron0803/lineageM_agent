package p141;

/* JADX INFO: renamed from: 䆛.㿊, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2740 {
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static android.view.inputmethod.InputConnection m9776(android.view.inputmethod.InputConnection inputConnection, android.view.inputmethod.EditorInfo editorInfo, android.view.View view) {
        if (inputConnection != null && editorInfo.hintText == null) {
            for (android.view.ViewParent parent = view.getParent(); parent instanceof android.view.View; parent = parent.getParent()) {
                if (parent instanceof p141.InterfaceC2664) {
                    editorInfo.hintText = ((p141.InterfaceC2664) parent).m9494();
                    return inputConnection;
                }
            }
        }
        return inputConnection;
    }
}
