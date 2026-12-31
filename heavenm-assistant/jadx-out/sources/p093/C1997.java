package p093;

/* JADX INFO: renamed from: 㔋.䅗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1997 implements android.text.Spannable {

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final java.lang.Object f9657 = new java.lang.Object();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.text.Spannable f9658;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p093.C1997.C1998 f9659;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final android.text.PrecomputedText f9660;

    @Override // java.lang.CharSequence
    public char charAt(int i) {
        return this.f9658.charAt(i);
    }

    @Override // android.text.Spanned
    public int getSpanEnd(java.lang.Object obj) {
        return this.f9658.getSpanEnd(obj);
    }

    @Override // android.text.Spanned
    public int getSpanFlags(java.lang.Object obj) {
        return this.f9658.getSpanFlags(obj);
    }

    @Override // android.text.Spanned
    public int getSpanStart(java.lang.Object obj) {
        return this.f9658.getSpanStart(obj);
    }

    @Override // android.text.Spanned
    public <T> T[] getSpans(int i, int i2, java.lang.Class<T> cls) {
        return android.os.Build.VERSION.SDK_INT >= 29 ? (T[]) this.f9660.getSpans(i, i2, cls) : (T[]) this.f9658.getSpans(i, i2, cls);
    }

    @Override // java.lang.CharSequence
    public int length() {
        return this.f9658.length();
    }

    @Override // android.text.Spanned
    public int nextSpanTransition(int i, int i2, java.lang.Class cls) {
        return this.f9658.nextSpanTransition(i, i2, cls);
    }

    @Override // android.text.Spannable
    public void removeSpan(java.lang.Object obj) {
        if (obj instanceof android.text.style.MetricAffectingSpan) {
            throw new java.lang.IllegalArgumentException("MetricAffectingSpan can not be removed from PrecomputedText.");
        }
        if (android.os.Build.VERSION.SDK_INT >= 29) {
            this.f9660.removeSpan(obj);
        } else {
            this.f9658.removeSpan(obj);
        }
    }

    @Override // android.text.Spannable
    public void setSpan(java.lang.Object obj, int i, int i2, int i3) {
        if (obj instanceof android.text.style.MetricAffectingSpan) {
            throw new java.lang.IllegalArgumentException("MetricAffectingSpan can not be set to PrecomputedText.");
        }
        if (android.os.Build.VERSION.SDK_INT >= 29) {
            this.f9660.setSpan(obj, i, i2, i3);
        } else {
            this.f9658.setSpan(obj, i, i2, i3);
        }
    }

    @Override // java.lang.CharSequence
    public java.lang.CharSequence subSequence(int i, int i2) {
        return this.f9658.subSequence(i, i2);
    }

    @Override // java.lang.CharSequence
    public java.lang.String toString() {
        return this.f9658.toString();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.text.PrecomputedText m7221() {
        if (p093.C1979.m7185(this.f9658)) {
            return p093.C1980.m7186(this.f9658);
        }
        return null;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p093.C1997.C1998 m7222() {
        return this.f9659;
    }

    /* JADX INFO: renamed from: 㔋.䅗$Ⲩ, reason: contains not printable characters */
    public static final class C1998 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final android.text.TextDirectionHeuristic f9661;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final int f9662;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.text.TextPaint f9663;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final int f9664;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final android.text.PrecomputedText.Params f9665;

        /* JADX INFO: renamed from: 㔋.䅗$Ⲩ$Ⲩ, reason: contains not printable characters */
        public static class C1999 {

            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
            public final android.text.TextPaint f9668;

            /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
            public int f9667 = 1;

            /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
            public int f9669 = 1;

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public android.text.TextDirectionHeuristic f9666 = android.text.TextDirectionHeuristics.FIRSTSTRONG_LTR;

            public C1999(android.text.TextPaint textPaint) {
                this.f9668 = textPaint;
            }

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public p093.C1997.C1998.C1999 m7228(int i) {
                this.f9667 = i;
                return this;
            }

            /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
            public p093.C1997.C1998.C1999 m7229(int i) {
                this.f9669 = i;
                return this;
            }

            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
            public p093.C1997.C1998 m7230() {
                return new p093.C1997.C1998(this.f9668, this.f9666, this.f9667, this.f9669);
            }

            /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
            public p093.C1997.C1998.C1999 m7231(android.text.TextDirectionHeuristic textDirectionHeuristic) {
                this.f9666 = textDirectionHeuristic;
                return this;
            }
        }

        public C1998(android.text.TextPaint textPaint, android.text.TextDirectionHeuristic textDirectionHeuristic, int i, int i2) {
            if (android.os.Build.VERSION.SDK_INT >= 29) {
                this.f9665 = p093.C1974.m7181(textPaint).setBreakStrategy(i).setHyphenationFrequency(i2).setTextDirection(textDirectionHeuristic).build();
            } else {
                this.f9665 = null;
            }
            this.f9663 = textPaint;
            this.f9661 = textDirectionHeuristic;
            this.f9662 = i;
            this.f9664 = i2;
        }

        public boolean equals(java.lang.Object obj) {
            if (obj == this) {
                return true;
            }
            if (!(obj instanceof p093.C1997.C1998)) {
                return false;
            }
            p093.C1997.C1998 c1998 = (p093.C1997.C1998) obj;
            return m7225(c1998) && this.f9661 == c1998.m7226();
        }

        public int hashCode() {
            return p132.C2590.m9312(java.lang.Float.valueOf(this.f9663.getTextSize()), java.lang.Float.valueOf(this.f9663.getTextScaleX()), java.lang.Float.valueOf(this.f9663.getTextSkewX()), java.lang.Float.valueOf(this.f9663.getLetterSpacing()), java.lang.Integer.valueOf(this.f9663.getFlags()), this.f9663.getTextLocales(), this.f9663.getTypeface(), java.lang.Boolean.valueOf(this.f9663.isElegantTextHeight()), this.f9661, java.lang.Integer.valueOf(this.f9662), java.lang.Integer.valueOf(this.f9664));
        }

        public java.lang.String toString() {
            java.lang.StringBuilder sb = new java.lang.StringBuilder("{");
            sb.append("textSize=" + this.f9663.getTextSize());
            sb.append(", textScaleX=" + this.f9663.getTextScaleX());
            sb.append(", textSkewX=" + this.f9663.getTextSkewX());
            int i = android.os.Build.VERSION.SDK_INT;
            sb.append(", letterSpacing=" + this.f9663.getLetterSpacing());
            sb.append(", elegantTextHeight=" + this.f9663.isElegantTextHeight());
            sb.append(", textLocale=" + this.f9663.getTextLocales());
            sb.append(", typeface=" + this.f9663.getTypeface());
            if (i >= 26) {
                sb.append(", variationSettings=" + this.f9663.getFontVariationSettings());
            }
            sb.append(", textDir=" + this.f9661);
            sb.append(", breakStrategy=" + this.f9662);
            sb.append(", hyphenationFrequency=" + this.f9664);
            sb.append("}");
            return sb.toString();
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int m7223() {
            return this.f9662;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int m7224() {
            return this.f9664;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean m7225(p093.C1997.C1998 c1998) {
            if (this.f9662 != c1998.m7223() || this.f9664 != c1998.m7224() || this.f9663.getTextSize() != c1998.m7227().getTextSize() || this.f9663.getTextScaleX() != c1998.m7227().getTextScaleX() || this.f9663.getTextSkewX() != c1998.m7227().getTextSkewX() || this.f9663.getLetterSpacing() != c1998.m7227().getLetterSpacing() || !android.text.TextUtils.equals(this.f9663.getFontFeatureSettings(), c1998.m7227().getFontFeatureSettings()) || this.f9663.getFlags() != c1998.m7227().getFlags() || !this.f9663.getTextLocales().equals(c1998.m7227().getTextLocales())) {
                return false;
            }
            if (this.f9663.getTypeface() == null) {
                return c1998.m7227().getTypeface() == null;
            }
            return this.f9663.getTypeface().equals(c1998.m7227().getTypeface());
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public android.text.TextDirectionHeuristic m7226() {
            return this.f9661;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public android.text.TextPaint m7227() {
            return this.f9663;
        }

        public C1998(android.text.PrecomputedText.Params params) {
            this.f9663 = params.getTextPaint();
            this.f9661 = params.getTextDirection();
            this.f9662 = params.getBreakStrategy();
            this.f9664 = params.getHyphenationFrequency();
            this.f9665 = android.os.Build.VERSION.SDK_INT < 29 ? null : params;
        }
    }
}
