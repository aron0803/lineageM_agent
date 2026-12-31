package p071;

/* JADX INFO: renamed from: ₪.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1583 implements android.text.method.TransformationMethod {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.text.method.TransformationMethod f8243;

    public C1583(android.text.method.TransformationMethod transformationMethod) {
        this.f8243 = transformationMethod;
    }

    @Override // android.text.method.TransformationMethod
    public java.lang.CharSequence getTransformation(java.lang.CharSequence charSequence, android.view.View view) {
        if (view.isInEditMode()) {
            return charSequence;
        }
        android.text.method.TransformationMethod transformationMethod = this.f8243;
        if (transformationMethod != null) {
            charSequence = transformationMethod.getTransformation(charSequence, view);
        }
        return (charSequence == null || androidx.emoji2.text.C0204.m910().m925() != 1) ? charSequence : androidx.emoji2.text.C0204.m910().m917(charSequence);
    }

    @Override // android.text.method.TransformationMethod
    public void onFocusChanged(android.view.View view, java.lang.CharSequence charSequence, boolean z, int i, android.graphics.Rect rect) {
        android.text.method.TransformationMethod transformationMethod = this.f8243;
        if (transformationMethod != null) {
            transformationMethod.onFocusChanged(view, charSequence, z, i, rect);
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.text.method.TransformationMethod m6742() {
        return this.f8243;
    }
}
