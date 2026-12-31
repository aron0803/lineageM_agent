package p070;

/* JADX INFO: renamed from: Ὗ.䅮, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1574 implements android.animation.TypeEvaluator<android.graphics.Rect> {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.graphics.Rect f8227;

    @Override // android.animation.TypeEvaluator
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public android.graphics.Rect evaluate(float f, android.graphics.Rect rect, android.graphics.Rect rect2) {
        int i = rect.left;
        int i2 = i + ((int) ((rect2.left - i) * f));
        int i3 = rect.top;
        int i4 = i3 + ((int) ((rect2.top - i3) * f));
        int i5 = rect.right;
        int i6 = i5 + ((int) ((rect2.right - i5) * f));
        int i7 = rect.bottom;
        int i8 = i7 + ((int) ((rect2.bottom - i7) * f));
        android.graphics.Rect rect3 = this.f8227;
        if (rect3 == null) {
            return new android.graphics.Rect(i2, i4, i6, i8);
        }
        rect3.set(i2, i4, i6, i8);
        return this.f8227;
    }
}
