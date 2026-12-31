package p101;

/* JADX INFO: renamed from: 㛩.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2089 {

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean f9892;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.text.TextPaint f9893;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final int f9894;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.lang.CharSequence f9896;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f9900;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f9898 = 0;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public android.text.Layout.Alignment f9895 = android.text.Layout.Alignment.ALIGN_NORMAL;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f9897 = Integer.MAX_VALUE;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean f9891 = true;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public android.text.TextUtils.TruncateAt f9899 = null;

    /* JADX INFO: renamed from: 㛩.㫗$Ⲩ, reason: contains not printable characters */
    public static class C2090 extends java.lang.Exception {
    }

    public C2089(java.lang.CharSequence charSequence, android.text.TextPaint textPaint, int i) {
        this.f9896 = charSequence;
        this.f9893 = textPaint;
        this.f9894 = i;
        this.f9900 = charSequence.length();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p101.C2089 m7558(java.lang.CharSequence charSequence, android.text.TextPaint textPaint, int i) {
        return new p101.C2089(charSequence, textPaint, i);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p101.C2089 m7559(android.text.Layout.Alignment alignment) {
        this.f9895 = alignment;
        return this;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p101.C2089 m7560(boolean z) {
        this.f9892 = z;
        return this;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.text.StaticLayout m7561() {
        if (this.f9896 == null) {
            this.f9896 = "";
        }
        int iMax = java.lang.Math.max(0, this.f9894);
        java.lang.CharSequence charSequenceEllipsize = this.f9896;
        if (this.f9897 == 1) {
            charSequenceEllipsize = android.text.TextUtils.ellipsize(charSequenceEllipsize, this.f9893, iMax, this.f9899);
        }
        int iMin = java.lang.Math.min(charSequenceEllipsize.length(), this.f9900);
        this.f9900 = iMin;
        if (this.f9892) {
            this.f9895 = android.text.Layout.Alignment.ALIGN_OPPOSITE;
        }
        android.text.StaticLayout.Builder builderObtain = android.text.StaticLayout.Builder.obtain(charSequenceEllipsize, this.f9898, iMin, this.f9893, iMax);
        builderObtain.setAlignment(this.f9895);
        builderObtain.setIncludePad(this.f9891);
        builderObtain.setTextDirection(this.f9892 ? android.text.TextDirectionHeuristics.RTL : android.text.TextDirectionHeuristics.LTR);
        android.text.TextUtils.TruncateAt truncateAt = this.f9899;
        if (truncateAt != null) {
            builderObtain.setEllipsize(truncateAt);
        }
        builderObtain.setMaxLines(this.f9897);
        return builderObtain.build();
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public p101.C2089 m7562(int i) {
        this.f9897 = i;
        return this;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p101.C2089 m7563(android.text.TextUtils.TruncateAt truncateAt) {
        this.f9899 = truncateAt;
        return this;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public p101.C2089 m7564(boolean z) {
        this.f9891 = z;
        return this;
    }
}
