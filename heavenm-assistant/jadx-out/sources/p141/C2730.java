package p141;

/* JADX INFO: renamed from: 䆛.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2730 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p071.C1587 f11732;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.widget.TextView f11733;

    public C2730(android.widget.TextView textView) {
        this.f11733 = textView;
        this.f11732 = new p071.C1587(textView, false);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m9734(android.util.AttributeSet attributeSet, int i) {
        android.content.res.TypedArray typedArrayObtainStyledAttributes = this.f11733.getContext().obtainStyledAttributes(attributeSet, p078.C1691.f8812, i, 0);
        try {
            int i2 = p078.C1691.f8615;
            boolean z = typedArrayObtainStyledAttributes.hasValue(i2) ? typedArrayObtainStyledAttributes.getBoolean(i2, true) : true;
            typedArrayObtainStyledAttributes.recycle();
            m9737(z);
        } catch (java.lang.Throwable th) {
            typedArrayObtainStyledAttributes.recycle();
            throw th;
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m9735(boolean z) {
        this.f11732.m6746(z);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.text.InputFilter[] m9736(android.text.InputFilter[] inputFilterArr) {
        return this.f11732.m6748(inputFilterArr);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m9737(boolean z) {
        this.f11732.m6747(z);
    }
}
