package p141;

/* JADX INFO: renamed from: 䆛.ཝ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2670 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.view.textclassifier.TextClassifier f11539;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.widget.TextView f11540;

    public C2670(android.widget.TextView textView) {
        this.f11540 = (android.widget.TextView) p132.C2588.m9306(textView);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m9503(android.view.textclassifier.TextClassifier textClassifier) {
        this.f11539 = textClassifier;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.view.textclassifier.TextClassifier m9504() {
        android.view.textclassifier.TextClassifier textClassifier = this.f11539;
        if (textClassifier != null) {
            return textClassifier;
        }
        android.view.textclassifier.TextClassificationManager textClassificationManagerM9462 = p141.C2656.m9462(this.f11540.getContext().getSystemService(p141.C2675.m9534()));
        return textClassificationManagerM9462 != null ? textClassificationManagerM9462.getTextClassifier() : android.view.textclassifier.TextClassifier.NO_OP;
    }
}
