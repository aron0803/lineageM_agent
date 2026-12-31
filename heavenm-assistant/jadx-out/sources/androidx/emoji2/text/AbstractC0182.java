package androidx.emoji2.text;

/* JADX INFO: renamed from: androidx.emoji2.text.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0182 extends android.text.style.ReplacementSpan {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final androidx.emoji2.text.C0194 f880;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.graphics.Paint.FontMetricsInt f879 = new android.graphics.Paint.FontMetricsInt();

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public short f882 = -1;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public short f883 = -1;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public float f881 = 1.0f;

    public AbstractC0182(androidx.emoji2.text.C0194 c0194) {
        p132.C2588.m9308(c0194, "metadata cannot be null");
        this.f880 = c0194;
    }

    @Override // android.text.style.ReplacementSpan
    public int getSize(android.graphics.Paint paint, @android.annotation.SuppressLint({"UnknownNullness"}) java.lang.CharSequence charSequence, int i, int i2, android.graphics.Paint.FontMetricsInt fontMetricsInt) {
        paint.getFontMetricsInt(this.f879);
        android.graphics.Paint.FontMetricsInt fontMetricsInt2 = this.f879;
        this.f881 = (java.lang.Math.abs(fontMetricsInt2.descent - fontMetricsInt2.ascent) * 1.0f) / this.f880.m880();
        this.f883 = (short) (this.f880.m880() * this.f881);
        short sM871 = (short) (this.f880.m871() * this.f881);
        this.f882 = sM871;
        if (fontMetricsInt != null) {
            android.graphics.Paint.FontMetricsInt fontMetricsInt3 = this.f879;
            fontMetricsInt.ascent = fontMetricsInt3.ascent;
            fontMetricsInt.descent = fontMetricsInt3.descent;
            fontMetricsInt.top = fontMetricsInt3.top;
            fontMetricsInt.bottom = fontMetricsInt3.bottom;
        }
        return sM871;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final int m842() {
        return this.f882;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final androidx.emoji2.text.C0194 m843() {
        return this.f880;
    }
}
