package androidx.emoji2.text;

/* JADX INFO: renamed from: androidx.emoji2.text.ᠰ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C0186 extends androidx.emoji2.text.AbstractC0182 {

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static android.graphics.Paint f895;

    public C0186(androidx.emoji2.text.C0194 c0194) {
        super(c0194);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static android.graphics.Paint m853() {
        if (f895 == null) {
            android.text.TextPaint textPaint = new android.text.TextPaint();
            f895 = textPaint;
            textPaint.setColor(androidx.emoji2.text.C0204.m910().m920());
            f895.setStyle(android.graphics.Paint.Style.FILL);
        }
        return f895;
    }

    @Override // android.text.style.ReplacementSpan
    public void draw(android.graphics.Canvas canvas, @android.annotation.SuppressLint({"UnknownNullness"}) java.lang.CharSequence charSequence, int i, int i2, float f, int i3, int i4, int i5, android.graphics.Paint paint) {
        android.graphics.Canvas canvas2;
        float f2;
        if (androidx.emoji2.text.C0204.m910().m918()) {
            canvas2 = canvas;
            f2 = f;
            canvas2.drawRect(f2, i3, f + m842(), i5, m853());
        } else {
            canvas2 = canvas;
            f2 = f;
        }
        m843().m875(canvas2, f2, i4, paint);
    }
}
