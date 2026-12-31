package p141;

/* JADX INFO: renamed from: 䆛.䅮, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2747 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p071.C1591 f11789;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.widget.EditText f11790;

    public C2747(android.widget.EditText editText) {
        this.f11790 = editText;
        this.f11789 = new p071.C1591(editText, false);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean m9793(android.text.method.KeyListener keyListener) {
        return !(keyListener instanceof android.text.method.NumberKeyListener);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m9794(android.util.AttributeSet attributeSet, int i) {
        android.content.res.TypedArray typedArrayObtainStyledAttributes = this.f11790.getContext().obtainStyledAttributes(attributeSet, p078.C1691.f8812, i, 0);
        try {
            int i2 = p078.C1691.f8615;
            boolean z = typedArrayObtainStyledAttributes.hasValue(i2) ? typedArrayObtainStyledAttributes.getBoolean(i2, true) : true;
            typedArrayObtainStyledAttributes.recycle();
            m9797(z);
        } catch (java.lang.Throwable th) {
            typedArrayObtainStyledAttributes.recycle();
            throw th;
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.text.method.KeyListener m9795(android.text.method.KeyListener keyListener) {
        return m9793(keyListener) ? this.f11789.m6764(keyListener) : keyListener;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public android.view.inputmethod.InputConnection m9796(android.view.inputmethod.InputConnection inputConnection, android.view.inputmethod.EditorInfo editorInfo) {
        return this.f11789.m6762(inputConnection, editorInfo);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m9797(boolean z) {
        this.f11789.m6763(z);
    }
}
