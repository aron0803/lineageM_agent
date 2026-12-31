package p054;

/* JADX INFO: renamed from: ᦱ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1324 implements java.io.Closeable, java.io.Flushable {

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public static final java.lang.String[] f6289;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean f6292;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public p105.EnumC2172 f6293;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.io.Writer f6294;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public java.lang.String f6296;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public java.lang.String f6297;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public java.lang.String f6298;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean f6300;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean f6301;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public p105.C2208 f6302;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public static final java.util.regex.Pattern f6291 = java.util.regex.Pattern.compile("-?(?:0|[1-9][0-9]*)(?:\\.[0-9]+)?(?:[eE][-+]?[0-9]+)?");

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static final java.lang.String[] f6290 = new java.lang.String[128];

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int[] f6295 = new int[32];

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f6299 = 0;

    static {
        for (int i = 0; i <= 31; i++) {
            f6290[i] = java.lang.String.format("\\u%04x", java.lang.Integer.valueOf(i));
        }
        java.lang.String[] strArr = f6290;
        strArr[34] = "\\\"";
        strArr[92] = "\\\\";
        strArr[9] = "\\t";
        strArr[8] = "\\b";
        strArr[10] = "\\n";
        strArr[13] = "\\r";
        strArr[12] = "\\f";
        java.lang.String[] strArr2 = (java.lang.String[]) strArr.clone();
        f6289 = strArr2;
        strArr2[60] = "\\u003c";
        strArr2[62] = "\\u003e";
        strArr2[38] = "\\u0026";
        strArr2[61] = "\\u003d";
        strArr2[39] = "\\u0027";
    }

    public C1324(java.io.Writer writer) {
        m6074(6);
        this.f6293 = p105.EnumC2172.LEGACY_STRICT;
        this.f6300 = true;
        java.util.Objects.requireNonNull(writer, "out == null");
        this.f6294 = writer;
        m6058(p105.C2208.f10362);
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public static boolean m6052(java.lang.Class<? extends java.lang.Number> cls) {
        return cls == java.lang.Integer.class || cls == java.lang.Long.class || cls == java.lang.Double.class || cls == java.lang.Float.class || cls == java.lang.Byte.class || cls == java.lang.Short.class || cls == java.math.BigDecimal.class || cls == java.math.BigInteger.class || cls == java.util.concurrent.atomic.AtomicInteger.class || cls == java.util.concurrent.atomic.AtomicLong.class;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws java.io.IOException {
        this.f6294.close();
        int i = this.f6299;
        if (i > 1 || (i == 1 && this.f6295[i - 1] != 7)) {
            throw new java.io.IOException("Incomplete document");
        }
        this.f6299 = 0;
    }

    @Override // java.io.Flushable
    public void flush() throws java.io.IOException {
        if (this.f6299 == 0) {
            throw new java.lang.IllegalStateException("JsonWriter is closed.");
        }
        this.f6294.flush();
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final p054.C1324 m6053(int i, int i2, char c) throws java.io.IOException {
        int iM6062 = m6062();
        if (iM6062 != i2 && iM6062 != i) {
            throw new java.lang.IllegalStateException("Nesting problem.");
        }
        if (this.f6298 != null) {
            throw new java.lang.IllegalStateException("Dangling name: " + this.f6298);
        }
        this.f6299--;
        if (iM6062 == i2) {
            m6075();
        }
        this.f6294.write(c);
        return this;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final void m6054() throws java.io.IOException {
        int iM6062 = m6062();
        if (iM6062 == 5) {
            this.f6294.write(this.f6297);
        } else if (iM6062 != 3) {
            throw new java.lang.IllegalStateException("Nesting problem.");
        }
        m6075();
        m6070(4);
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public p054.C1324 mo6055() throws java.io.IOException {
        m6063();
        return m6060(3, '{');
    }

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public p054.C1324 mo6056(long j) throws java.io.IOException {
        m6063();
        m6071();
        this.f6294.write(java.lang.Long.toString(j));
        return this;
    }

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public final void m6057(boolean z) {
        this.f6300 = z;
    }

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public final void m6058(p105.C2208 c2208) {
        java.util.Objects.requireNonNull(c2208);
        this.f6302 = c2208;
        this.f6297 = ",";
        if (c2208.m7950()) {
            this.f6296 = ": ";
            if (this.f6302.m7949().isEmpty()) {
                this.f6297 = ", ";
            }
        } else {
            this.f6296 = ":";
        }
        this.f6292 = this.f6302.m7949().isEmpty() && this.f6302.m7951().isEmpty();
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public final boolean m6059() {
        return this.f6300;
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public final p054.C1324 m6060(int i, char c) throws java.io.IOException {
        m6071();
        m6074(i);
        this.f6294.write(c);
        return this;
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public p054.C1324 mo6061() throws java.io.IOException {
        m6063();
        return m6060(1, '[');
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public final int m6062() {
        int i = this.f6299;
        if (i != 0) {
            return this.f6295[i - 1];
        }
        throw new java.lang.IllegalStateException("JsonWriter is closed.");
    }

    /* JADX INFO: renamed from: ᓶ, reason: contains not printable characters */
    public final void m6063() throws java.io.IOException {
        if (this.f6298 != null) {
            m6054();
            m6067(this.f6298);
            this.f6298 = null;
        }
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public p054.C1324 mo6064(java.lang.String str) {
        java.util.Objects.requireNonNull(str, "name == null");
        if (this.f6298 != null) {
            throw new java.lang.IllegalStateException("Already wrote a name, expecting a value.");
        }
        int iM6062 = m6062();
        if (iM6062 != 3 && iM6062 != 5) {
            throw new java.lang.IllegalStateException("Please begin an object before writing a name.");
        }
        this.f6298 = str;
        return this;
    }

    /* JADX INFO: renamed from: ឡ, reason: contains not printable characters */
    public p054.C1324 mo6065(boolean z) throws java.io.IOException {
        m6063();
        m6071();
        this.f6294.write(z ? "true" : "false");
        return this;
    }

    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public p054.C1324 mo6066(java.lang.Boolean bool) throws java.io.IOException {
        if (bool == null) {
            return mo6068();
        }
        m6063();
        m6071();
        this.f6294.write(bool.booleanValue() ? "true" : "false");
        return this;
    }

    /* JADX WARN: Code duplicated, block: B:20:0x0034  */
    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public final void m6067(java.lang.String str) throws java.io.IOException {
        java.lang.String str2;
        java.lang.String[] strArr = this.f6301 ? f6289 : f6290;
        this.f6294.write(34);
        int length = str.length();
        int i = 0;
        for (int i2 = 0; i2 < length; i2++) {
            char cCharAt = str.charAt(i2);
            if (cCharAt < 128) {
                str2 = strArr[cCharAt];
                if (str2 != null) {
                    if (i < i2) {
                        this.f6294.write(str, i, i2 - i);
                    }
                    this.f6294.write(str2);
                    i = i2 + 1;
                }
            } else {
                if (cCharAt == 8232) {
                    str2 = "\\u2028";
                } else if (cCharAt == 8233) {
                    str2 = "\\u2029";
                }
                if (i < i2) {
                    this.f6294.write(str, i, i2 - i);
                }
                this.f6294.write(str2);
                i = i2 + 1;
            }
        }
        if (i < length) {
            this.f6294.write(str, i, length - i);
        }
        this.f6294.write(34);
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public p054.C1324 mo6068() throws java.io.IOException {
        if (this.f6298 != null) {
            if (!this.f6300) {
                this.f6298 = null;
                return this;
            }
            m6063();
        }
        m6071();
        this.f6294.write("null");
        return this;
    }

    /* JADX INFO: renamed from: Ὗ, reason: contains not printable characters */
    public p054.C1324 mo6069(java.lang.String str) throws java.io.IOException {
        if (str == null) {
            return mo6068();
        }
        m6063();
        m6071();
        m6067(str);
        return this;
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public final void m6070(int i) {
        this.f6295[this.f6299 - 1] = i;
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public final void m6071() throws java.io.IOException {
        int iM6062 = m6062();
        if (iM6062 == 1) {
            m6070(2);
            m6075();
            return;
        }
        if (iM6062 == 2) {
            this.f6294.append((java.lang.CharSequence) this.f6297);
            m6075();
        } else {
            if (iM6062 == 4) {
                this.f6294.append((java.lang.CharSequence) this.f6296);
                m6070(5);
                return;
            }
            if (iM6062 != 6) {
                if (iM6062 != 7) {
                    throw new java.lang.IllegalStateException("Nesting problem.");
                }
                if (this.f6293 != p105.EnumC2172.LENIENT) {
                    throw new java.lang.IllegalStateException("JSON must have only one top-level value.");
                }
            }
            m6070(7);
        }
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public final p105.EnumC2172 m6072() {
        return this.f6293;
    }

    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public p054.C1324 mo6073(java.lang.Number number) throws java.io.IOException {
        if (number == null) {
            return mo6068();
        }
        m6063();
        java.lang.String string = number.toString();
        if (!string.equals("-Infinity") && !string.equals("Infinity") && !string.equals("NaN")) {
            java.lang.Class<?> cls = number.getClass();
            if (!m6052(cls) && !f6291.matcher(string).matches()) {
                throw new java.lang.IllegalArgumentException("String created by " + cls + " is not a valid JSON number: " + string);
            }
        } else if (this.f6293 != p105.EnumC2172.LENIENT) {
            throw new java.lang.IllegalArgumentException("Numeric values must be finite, but was " + string);
        }
        m6071();
        this.f6294.append((java.lang.CharSequence) string);
        return this;
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public final void m6074(int i) {
        int i2 = this.f6299;
        int[] iArr = this.f6295;
        if (i2 == iArr.length) {
            this.f6295 = java.util.Arrays.copyOf(iArr, i2 * 2);
        }
        int[] iArr2 = this.f6295;
        int i3 = this.f6299;
        this.f6299 = i3 + 1;
        iArr2[i3] = i;
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public final void m6075() throws java.io.IOException {
        if (this.f6292) {
            return;
        }
        this.f6294.write(this.f6302.m7949());
        int i = this.f6299;
        for (int i2 = 1; i2 < i; i2++) {
            this.f6294.write(this.f6302.m7951());
        }
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public boolean m6076() {
        return this.f6293 == p105.EnumC2172.LENIENT;
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public p054.C1324 mo6077(double d) throws java.io.IOException {
        m6063();
        if (this.f6293 == p105.EnumC2172.LENIENT || !(java.lang.Double.isNaN(d) || java.lang.Double.isInfinite(d))) {
            m6071();
            this.f6294.append((java.lang.CharSequence) java.lang.Double.toString(d));
            return this;
        }
        throw new java.lang.IllegalArgumentException("Numeric values must be finite, but was " + d);
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public p054.C1324 mo6078() {
        return m6053(3, 5, '}');
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public final boolean m6079() {
        return this.f6301;
    }

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public final void m6080(p105.EnumC2172 enumC2172) {
        java.util.Objects.requireNonNull(enumC2172);
        this.f6293 = enumC2172;
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public final void m6081(boolean z) {
        this.f6301 = z;
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public p054.C1324 mo6082() {
        return m6053(1, 2, ']');
    }
}
