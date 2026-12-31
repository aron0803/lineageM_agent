package p054;

/* JADX INFO: renamed from: ᦱ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1325 implements java.io.Closeable {

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public int[] f6304;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public java.lang.String[] f6305;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.io.Reader f6308;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int f6312;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public java.lang.String f6314;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public long f6315;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public int[] f6316;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p105.EnumC2172 f6309 = p105.EnumC2172.LEGACY_STRICT;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final char[] f6313 = new char[1024];

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f6317 = 0;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f6310 = 0;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f6311 = 0;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int f6303 = 0;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int f6306 = 0;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public int f6307 = 1;

    /* JADX INFO: renamed from: ᦱ.Ⲩ$Ⲩ, reason: contains not printable characters */
    public class C1326 extends p059.AbstractC1397 {
        @Override // p059.AbstractC1397
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo6123(p054.C1325 c1325) throws java.io.IOException {
            if (c1325 instanceof p075.C1678) {
                ((p075.C1678) c1325).m6896();
                return;
            }
            int iM6122 = c1325.f6306;
            if (iM6122 == 0) {
                iM6122 = c1325.m6122();
            }
            if (iM6122 == 13) {
                c1325.f6306 = 9;
            } else if (iM6122 == 12) {
                c1325.f6306 = 8;
            } else {
                if (iM6122 != 14) {
                    throw c1325.m6113("a name");
                }
                c1325.f6306 = 10;
            }
        }
    }

    static {
        p059.AbstractC1397.f6446 = new p054.C1325.C1326();
    }

    public C1325(java.io.Reader reader) {
        int[] iArr = new int[32];
        this.f6316 = iArr;
        iArr[0] = 6;
        this.f6305 = new java.lang.String[32];
        this.f6304 = new int[32];
        java.util.Objects.requireNonNull(reader, "in == null");
        this.f6308 = reader;
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    private java.lang.String m6084(boolean z) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        sb.append('$');
        int i = 0;
        while (true) {
            int i2 = this.f6307;
            if (i >= i2) {
                return sb.toString();
            }
            int i3 = this.f6316[i];
            switch (i3) {
                case 1:
                case 2:
                    int i4 = this.f6304[i];
                    if (z && i4 > 0 && i == i2 - 1) {
                        i4--;
                    }
                    sb.append('[');
                    sb.append(i4);
                    sb.append(']');
                    break;
                case 3:
                case 4:
                case 5:
                    sb.append('.');
                    java.lang.String str = this.f6305[i];
                    if (str != null) {
                        sb.append(str);
                    }
                    break;
                case 6:
                case 7:
                case 8:
                    break;
                default:
                    throw new java.lang.AssertionError("Unknown scope value: " + i3);
            }
            i++;
        }
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws java.io.IOException {
        this.f6306 = 0;
        this.f6316[0] = 8;
        this.f6307 = 1;
        this.f6308.close();
    }

    public java.lang.String toString() {
        return getClass().getSimpleName() + m6096();
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final void m6085() throws java.io.IOException {
        m6119(true);
        int i = this.f6317;
        this.f6317 = i - 1;
        if (i + 4 <= this.f6310 || m6108(5)) {
            int i2 = this.f6317;
            char[] cArr = this.f6313;
            if (cArr[i2] == ')' && cArr[i2 + 1] == ']' && cArr[i2 + 2] == '}' && cArr[i2 + 3] == '\'' && cArr[i2 + 4] == '\n') {
                this.f6317 = i2 + 5;
            }
        }
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final void m6086() throws p054.C1327 {
        if (this.f6309 != p105.EnumC2172.LENIENT) {
            throw m6095("Use JsonReader.setStrictness(Strictness.LENIENT) to accept malformed JSON");
        }
    }

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public java.lang.String m6087() throws java.io.IOException {
        java.lang.String str;
        int iM6122 = this.f6306;
        if (iM6122 == 0) {
            iM6122 = m6122();
        }
        if (iM6122 == 10) {
            str = m6100();
        } else if (iM6122 == 8) {
            str = m6115('\'');
        } else if (iM6122 == 9) {
            str = m6115('\"');
        } else if (iM6122 == 11) {
            str = this.f6314;
            this.f6314 = null;
        } else if (iM6122 == 15) {
            str = java.lang.Long.toString(this.f6315);
        } else {
            if (iM6122 != 16) {
                throw m6113("a string");
            }
            str = new java.lang.String(this.f6313, this.f6317, this.f6312);
            this.f6317 += this.f6312;
        }
        this.f6306 = 0;
        int[] iArr = this.f6304;
        int i = this.f6307 - 1;
        iArr[i] = iArr[i] + 1;
        return str;
    }

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public java.lang.String m6088() throws java.io.IOException {
        java.lang.String strM6115;
        int iM6122 = this.f6306;
        if (iM6122 == 0) {
            iM6122 = m6122();
        }
        if (iM6122 == 14) {
            strM6115 = m6100();
        } else if (iM6122 == 12) {
            strM6115 = m6115('\'');
        } else {
            if (iM6122 != 13) {
                throw m6113("a name");
            }
            strM6115 = m6115('\"');
        }
        this.f6306 = 0;
        this.f6305[this.f6307 - 1] = strM6115;
        return strM6115;
    }

    /* JADX INFO: renamed from: ࠇ, reason: contains not printable characters */
    public final void m6089() {
        char c;
        do {
            if (this.f6317 >= this.f6310 && !m6108(1)) {
                return;
            }
            char[] cArr = this.f6313;
            int i = this.f6317;
            int i2 = i + 1;
            this.f6317 = i2;
            c = cArr[i];
            if (c == '\n') {
                this.f6311++;
                this.f6303 = i2;
                return;
            }
        } while (c != '\r');
    }

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public int m6090() throws java.io.IOException {
        int iM6122 = this.f6306;
        if (iM6122 == 0) {
            iM6122 = m6122();
        }
        if (iM6122 == 15) {
            long j = this.f6315;
            int i = (int) j;
            if (j == i) {
                this.f6306 = 0;
                int[] iArr = this.f6304;
                int i2 = this.f6307 - 1;
                iArr[i2] = iArr[i2] + 1;
                return i;
            }
            throw new java.lang.NumberFormatException("Expected an int but was " + this.f6315 + m6096());
        }
        if (iM6122 == 16) {
            this.f6314 = new java.lang.String(this.f6313, this.f6317, this.f6312);
            this.f6317 += this.f6312;
        } else {
            if (iM6122 != 8 && iM6122 != 9 && iM6122 != 10) {
                throw m6113("an int");
            }
            if (iM6122 == 10) {
                this.f6314 = m6100();
            } else {
                this.f6314 = m6115(iM6122 == 8 ? '\'' : '\"');
            }
            try {
                int i3 = java.lang.Integer.parseInt(this.f6314);
                this.f6306 = 0;
                int[] iArr2 = this.f6304;
                int i4 = this.f6307 - 1;
                iArr2[i4] = iArr2[i4] + 1;
                return i3;
            } catch (java.lang.NumberFormatException unused) {
            }
        }
        this.f6306 = 11;
        double d = java.lang.Double.parseDouble(this.f6314);
        int i5 = (int) d;
        if (i5 != d) {
            throw new java.lang.NumberFormatException("Expected an int but was " + this.f6314 + m6096());
        }
        this.f6314 = null;
        this.f6306 = 0;
        int[] iArr3 = this.f6304;
        int i6 = this.f6307 - 1;
        iArr3[i6] = iArr3[i6] + 1;
        return i5;
    }

    /* JADX INFO: renamed from: མ, reason: contains not printable characters */
    public final boolean m6091(java.lang.String str) {
        int length = str.length();
        while (true) {
            if (this.f6317 + length > this.f6310 && !m6108(length)) {
                return false;
            }
            char[] cArr = this.f6313;
            int i = this.f6317;
            if (cArr[i] != '\n') {
                for (int i2 = 0; i2 < length; i2++) {
                    if (this.f6313[this.f6317 + i2] == str.charAt(i2)) {
                    }
                }
                return true;
            }
            this.f6311++;
            this.f6303 = i + 1;
            this.f6317++;
        }
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public void m6092() throws java.io.IOException {
        int iM6122 = this.f6306;
        if (iM6122 == 0) {
            iM6122 = m6122();
        }
        if (iM6122 != 2) {
            throw m6113("END_OBJECT");
        }
        int i = this.f6307;
        int i2 = i - 1;
        this.f6307 = i2;
        this.f6305[i2] = null;
        int[] iArr = this.f6304;
        int i3 = i - 2;
        iArr[i3] = iArr[i3] + 1;
        this.f6306 = 0;
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public final boolean m6093(char c) throws p054.C1327 {
        if (c == '\t' || c == '\n' || c == '\f' || c == '\r' || c == ' ') {
            return false;
        }
        if (c != '#') {
            if (c == ',') {
                return false;
            }
            if (c != '/' && c != '=') {
                if (c == '{' || c == '}' || c == ':') {
                    return false;
                }
                if (c != ';') {
                    switch (c) {
                        case '[':
                        case ']':
                            return false;
                        case '\\':
                            break;
                        default:
                            return true;
                    }
                }
            }
        }
        m6086();
        return false;
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public void m6094() throws java.io.IOException {
        int iM6122 = this.f6306;
        if (iM6122 == 0) {
            iM6122 = m6122();
        }
        if (iM6122 != 1) {
            throw m6113("BEGIN_OBJECT");
        }
        m6097(3);
        this.f6306 = 0;
    }

    /* JADX INFO: renamed from: ᑯ, reason: contains not printable characters */
    public final p054.C1327 m6095(java.lang.String str) throws p054.C1327 {
        throw new p054.C1327(str + m6096() + "\nSee " + p059.C1366.m6216("malformed-json"));
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public java.lang.String m6096() {
        return " at line " + (this.f6311 + 1) + " column " + ((this.f6317 - this.f6303) + 1) + " path " + m6118();
    }

    /* JADX INFO: renamed from: ᓶ, reason: contains not printable characters */
    public final void m6097(int i) {
        int i2 = this.f6307;
        int[] iArr = this.f6316;
        if (i2 == iArr.length) {
            int i3 = i2 * 2;
            this.f6316 = java.util.Arrays.copyOf(iArr, i3);
            this.f6304 = java.util.Arrays.copyOf(this.f6304, i3);
            this.f6305 = (java.lang.String[]) java.util.Arrays.copyOf(this.f6305, i3);
        }
        int[] iArr2 = this.f6316;
        int i4 = this.f6307;
        this.f6307 = i4 + 1;
        iArr2[i4] = i;
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public final p105.EnumC2172 m6098() {
        return this.f6309;
    }

    /* JADX WARN: Code duplicated, block: B:104:0x00eb A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:14:0x0036  */
    /* JADX WARN: Code duplicated, block: B:85:0x00d8 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:86:0x00da  */
    /* JADX WARN: Code duplicated, block: B:91:0x00e1  */
    /* JADX INFO: renamed from: ឡ, reason: contains not printable characters */
    public final int m6099() {
        char c;
        int i;
        char[] cArr = this.f6313;
        int i2 = this.f6317;
        int i3 = this.f6310;
        int i4 = 0;
        int i5 = 0;
        char c2 = 0;
        boolean z = false;
        int i6 = 1;
        long j = 0;
        while (true) {
            char c3 = 2;
            if (i2 + i5 != i3) {
                c = cArr[i2 + i5];
                i = i4;
                if (c != '+') {
                    if (c != 'E' || c == 'e') {
                        if (c2 == 2 && c2 != 4) {
                            return i;
                        }
                        c2 = 5;
                    } else if (c == '-') {
                        c3 = 6;
                        if (c2 == 0) {
                            c2 = 1;
                            z = true;
                        } else if (c2 != 5) {
                            return i;
                        }
                    } else if (c != '.') {
                        if (c < '0' || c > '9') {
                            if (!m6093(c)) {
                                break;
                            }
                            return i;
                        }
                        if (c2 == 1 || c2 == 0) {
                            j = -(c - '0');
                        } else if (c2 == 2) {
                            if (j == 0) {
                                return i;
                            }
                            long j2 = (10 * j) - ((long) (c - '0'));
                            i6 &= (j > -922337203685477580L || (j == -922337203685477580L && j2 < j)) ? 1 : i;
                            j = j2;
                        } else if (c2 == 3) {
                            c2 = 4;
                        } else if (c2 == 5 || c2 == 6) {
                            c2 = 7;
                        }
                    } else {
                        if (c2 != 2) {
                            return i;
                        }
                        c2 = 3;
                    }
                    i5++;
                    i4 = i;
                } else {
                    c3 = 6;
                    if (c2 != 5) {
                        return i;
                    }
                }
                c2 = c3;
                i5++;
                i4 = i;
            } else {
                if (i5 == cArr.length) {
                    return i4;
                }
                if (!m6108(i5 + 1)) {
                    i = i4;
                    break;
                }
                i2 = this.f6317;
                i3 = this.f6310;
                c = cArr[i2 + i5];
                i = i4;
                if (c != '+') {
                    if (c != 'E') {
                        if (c2 == 2) {
                        }
                        c2 = 5;
                    } else {
                        if (c2 == 2) {
                        }
                        c2 = 5;
                    }
                    i5++;
                    i4 = i;
                } else {
                    c3 = 6;
                    if (c2 != 5) {
                        return i;
                    }
                }
                c2 = c3;
                i5++;
                i4 = i;
            }
        }
        if (c2 == 2 && i6 != 0 && ((j != Long.MIN_VALUE || z) && (j != 0 || !z))) {
            if (!z) {
                j = -j;
            }
            this.f6315 = j;
            this.f6317 += i5;
            this.f6306 = 15;
            return 15;
        }
        if (c2 != 2 && c2 != 4 && c2 != 7) {
            return i;
        }
        this.f6312 = i5;
        this.f6306 = 16;
        return 16;
    }

    /* JADX WARN: Failed to find 'out' block for switch in B:32:0x0044. Please report as an issue. */
    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public final java.lang.String m6100() throws p054.C1327 {
        java.lang.String string;
        java.lang.StringBuilder sb = null;
        int i = 0;
        while (true) {
            int i2 = 0;
            while (true) {
                int i3 = this.f6317;
                if (i3 + i2 < this.f6310) {
                    char c = this.f6313[i3 + i2];
                    if (c != '\t' && c != '\n' && c != '\f' && c != '\r' && c != ' ') {
                        if (c != '#') {
                            if (c != ',') {
                                if (c != '/' && c != '=') {
                                    if (c != '{' && c != '}' && c != ':') {
                                        if (c != ';') {
                                            switch (c) {
                                                case '[':
                                                case ']':
                                                    break;
                                                case '\\':
                                                    break;
                                                default:
                                                    i2++;
                                                    break;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        m6086();
                    }
                    i = i2;
                } else if (i2 >= this.f6313.length) {
                    if (sb == null) {
                        sb = new java.lang.StringBuilder(java.lang.Math.max(i2, 16));
                    }
                    sb.append(this.f6313, this.f6317, i2);
                    this.f6317 += i2;
                    if (!m6108(1)) {
                    }
                } else if (!m6108(i2 + 1)) {
                    i = i2;
                }
                if (sb == null) {
                    string = new java.lang.String(this.f6313, this.f6317, i);
                } else {
                    sb.append(this.f6313, this.f6317, i);
                    string = sb.toString();
                }
                this.f6317 += i;
                return string;
            }
        }
    }

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public void m6101() {
        int iM6122 = this.f6306;
        if (iM6122 == 0) {
            iM6122 = m6122();
        }
        if (iM6122 != 7) {
            throw m6113("null");
        }
        this.f6306 = 0;
        int[] iArr = this.f6304;
        int i = this.f6307 - 1;
        iArr[i] = iArr[i] + 1;
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public final boolean m6102() {
        return this.f6309 == p105.EnumC2172.LENIENT;
    }

    /* JADX INFO: renamed from: Ḙ, reason: contains not printable characters */
    public final char m6103() throws p054.C1327 {
        int i;
        if (this.f6317 == this.f6310 && !m6108(1)) {
            throw m6095("Unterminated escape sequence");
        }
        char[] cArr = this.f6313;
        int i2 = this.f6317;
        int i3 = i2 + 1;
        this.f6317 = i3;
        char c = cArr[i2];
        if (c != '\n') {
            if (c != '\"') {
                if (c != '\'') {
                    if (c != '/' && c != '\\') {
                        if (c == 'b') {
                            return '\b';
                        }
                        if (c == 'f') {
                            return '\f';
                        }
                        if (c == 'n') {
                            return '\n';
                        }
                        if (c == 'r') {
                            return '\r';
                        }
                        if (c == 't') {
                            return '\t';
                        }
                        if (c != 'u') {
                            throw m6095("Invalid escape sequence");
                        }
                        if (i2 + 5 > this.f6310 && !m6108(4)) {
                            throw m6095("Unterminated escape sequence");
                        }
                        int i4 = this.f6317;
                        int i5 = i4 + 4;
                        int i6 = 0;
                        while (i4 < i5) {
                            char c2 = this.f6313[i4];
                            int i7 = i6 << 4;
                            if (c2 >= '0' && c2 <= '9') {
                                i = c2 - '0';
                            } else if (c2 >= 'a' && c2 <= 'f') {
                                i = c2 - 'W';
                            } else {
                                if (c2 < 'A' || c2 > 'F') {
                                    throw m6095("Malformed Unicode escape \\u" + new java.lang.String(this.f6313, this.f6317, 4));
                                }
                                i = c2 - '7';
                            }
                            i6 = i7 + i;
                            i4++;
                        }
                        this.f6317 += 4;
                        return (char) i6;
                    }
                }
            }
            return c;
        }
        if (this.f6309 == p105.EnumC2172.STRICT) {
            throw m6095("Cannot escape a newline character in strict mode");
        }
        this.f6311++;
        this.f6303 = i3;
        if (this.f6309 == p105.EnumC2172.STRICT) {
            throw m6095("Invalid escaped character \"'\" in strict mode");
        }
        return c;
    }

    /* JADX INFO: renamed from: Ὗ, reason: contains not printable characters */
    public final int m6104() {
        java.lang.String str;
        java.lang.String str2;
        int i;
        char c = this.f6313[this.f6317];
        if (c == 't' || c == 'T') {
            str = "true";
            str2 = "TRUE";
            i = 5;
        } else if (c == 'f' || c == 'F') {
            str = "false";
            str2 = "FALSE";
            i = 6;
        } else {
            if (c != 'n' && c != 'N') {
                return 0;
            }
            str = "null";
            str2 = "NULL";
            i = 7;
        }
        boolean z = this.f6309 != p105.EnumC2172.STRICT;
        int length = str.length();
        for (int i2 = 0; i2 < length; i2++) {
            if (this.f6317 + i2 >= this.f6310 && !m6108(i2 + 1)) {
                return 0;
            }
            char c2 = this.f6313[this.f6317 + i2];
            if (c2 != str.charAt(i2) && (!z || c2 != str2.charAt(i2))) {
                return 0;
            }
        }
        if ((this.f6317 + length < this.f6310 || m6108(length + 1)) && m6093(this.f6313[this.f6317 + length])) {
            return 0;
        }
        this.f6317 += length;
        this.f6306 = i;
        return i;
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public double m6105() throws java.io.IOException {
        int iM6122 = this.f6306;
        if (iM6122 == 0) {
            iM6122 = m6122();
        }
        if (iM6122 == 15) {
            this.f6306 = 0;
            int[] iArr = this.f6304;
            int i = this.f6307 - 1;
            iArr[i] = iArr[i] + 1;
            return this.f6315;
        }
        if (iM6122 == 16) {
            this.f6314 = new java.lang.String(this.f6313, this.f6317, this.f6312);
            this.f6317 += this.f6312;
        } else if (iM6122 == 8 || iM6122 == 9) {
            this.f6314 = m6115(iM6122 == 8 ? '\'' : '\"');
        } else if (iM6122 == 10) {
            this.f6314 = m6100();
        } else if (iM6122 != 11) {
            throw m6113("a double");
        }
        this.f6306 = 11;
        double d = java.lang.Double.parseDouble(this.f6314);
        if (this.f6309 != p105.EnumC2172.LENIENT && (java.lang.Double.isNaN(d) || java.lang.Double.isInfinite(d))) {
            throw m6095("JSON forbids NaN and infinities: " + d);
        }
        this.f6314 = null;
        this.f6306 = 0;
        int[] iArr2 = this.f6304;
        int i2 = this.f6307 - 1;
        iArr2[i2] = iArr2[i2] + 1;
        return d;
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public void m6106() {
        int iM6122 = this.f6306;
        if (iM6122 == 0) {
            iM6122 = m6122();
        }
        if (iM6122 != 3) {
            throw m6113("BEGIN_ARRAY");
        }
        m6097(1);
        this.f6304[this.f6307 - 1] = 0;
        this.f6306 = 0;
    }

    /* JADX INFO: renamed from: ⲻ, reason: contains not printable characters */
    public final void m6107(char c) throws p054.C1327 {
        char[] cArr = this.f6313;
        do {
            int i = this.f6317;
            int i2 = this.f6310;
            while (i < i2) {
                int i3 = i + 1;
                char c2 = cArr[i];
                if (c2 == c) {
                    this.f6317 = i3;
                    return;
                }
                if (c2 == '\\') {
                    this.f6317 = i3;
                    m6103();
                    i = this.f6317;
                    i2 = this.f6310;
                } else {
                    if (c2 == '\n') {
                        this.f6311++;
                        this.f6303 = i3;
                    }
                    i = i3;
                }
            }
            this.f6317 = i;
        } while (m6108(1));
        throw m6095("Unterminated string");
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public final boolean m6108(int i) throws java.io.IOException {
        int i2;
        int i3;
        char[] cArr = this.f6313;
        int i4 = this.f6303;
        int i5 = this.f6317;
        this.f6303 = i4 - i5;
        int i6 = this.f6310;
        if (i6 != i5) {
            int i7 = i6 - i5;
            this.f6310 = i7;
            java.lang.System.arraycopy(cArr, i5, cArr, 0, i7);
        } else {
            this.f6310 = 0;
        }
        this.f6317 = 0;
        do {
            java.io.Reader reader = this.f6308;
            int i8 = this.f6310;
            int i9 = reader.read(cArr, i8, cArr.length - i8);
            if (i9 == -1) {
                return false;
            }
            i2 = this.f6310 + i9;
            this.f6310 = i2;
            if (this.f6311 == 0 && (i3 = this.f6303) == 0 && i2 > 0 && cArr[0] == 65279) {
                this.f6317++;
                this.f6303 = i3 + 1;
                i++;
            }
        } while (i2 < i);
        return true;
    }

    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public p054.EnumC1323 m6109() throws java.io.IOException {
        int iM6122 = this.f6306;
        if (iM6122 == 0) {
            iM6122 = m6122();
        }
        switch (iM6122) {
            case 1:
                return p054.EnumC1323.BEGIN_OBJECT;
            case 2:
                return p054.EnumC1323.END_OBJECT;
            case 3:
                return p054.EnumC1323.BEGIN_ARRAY;
            case 4:
                return p054.EnumC1323.END_ARRAY;
            case 5:
            case 6:
                return p054.EnumC1323.BOOLEAN;
            case 7:
                return p054.EnumC1323.NULL;
            case 8:
            case 9:
            case 10:
            case 11:
                return p054.EnumC1323.STRING;
            case 12:
            case 13:
            case 14:
                return p054.EnumC1323.NAME;
            case 15:
            case 16:
                return p054.EnumC1323.NUMBER;
            case 17:
                return p054.EnumC1323.END_DOCUMENT;
            default:
                throw new java.lang.AssertionError();
        }
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public boolean m6110() throws java.io.IOException {
        int iM6122 = this.f6306;
        if (iM6122 == 0) {
            iM6122 = m6122();
        }
        if (iM6122 == 5) {
            this.f6306 = 0;
            int[] iArr = this.f6304;
            int i = this.f6307 - 1;
            iArr[i] = iArr[i] + 1;
            return true;
        }
        if (iM6122 != 6) {
            throw m6113("a boolean");
        }
        this.f6306 = 0;
        int[] iArr2 = this.f6304;
        int i2 = this.f6307 - 1;
        iArr2[i2] = iArr2[i2] + 1;
        return false;
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public java.lang.String m6111() {
        return m6084(true);
    }

    /* JADX INFO: renamed from: 㜿, reason: contains not printable characters */
    public final void m6112(p105.EnumC2172 enumC2172) {
        java.util.Objects.requireNonNull(enumC2172);
        this.f6309 = enumC2172;
    }

    /* JADX INFO: renamed from: 㡅, reason: contains not printable characters */
    public final java.lang.IllegalStateException m6113(java.lang.String str) {
        return new java.lang.IllegalStateException("Expected " + str + " but was " + m6109() + m6096() + "\nSee " + p059.C1366.m6216(m6109() == p054.EnumC1323.NULL ? "adapter-not-null-safe" : "unexpected-json-structure"));
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public boolean m6114() throws java.io.IOException {
        int iM6122 = this.f6306;
        if (iM6122 == 0) {
            iM6122 = m6122();
        }
        return (iM6122 == 2 || iM6122 == 4 || iM6122 == 17) ? false : true;
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public final java.lang.String m6115(char c) throws p054.C1327 {
        int i;
        char[] cArr = this.f6313;
        java.lang.StringBuilder sb = null;
        do {
            int i2 = this.f6317;
            int i3 = this.f6310;
            while (true) {
                int i4 = i3;
                i = i2;
                while (true) {
                    if (i2 < i4) {
                        int i5 = i2 + 1;
                        char c2 = cArr[i2];
                        if (this.f6309 == p105.EnumC2172.STRICT && c2 < ' ') {
                            throw m6095("Unescaped control characters (\\u0000-\\u001F) are not allowed in strict mode");
                        }
                        if (c2 == c) {
                            this.f6317 = i5;
                            int i6 = (i5 - i) - 1;
                            if (sb == null) {
                                return new java.lang.String(cArr, i, i6);
                            }
                            sb.append(cArr, i, i6);
                            return sb.toString();
                        }
                        if (c2 == '\\') {
                            this.f6317 = i5;
                            int i7 = i5 - i;
                            int i8 = i7 - 1;
                            if (sb == null) {
                                sb = new java.lang.StringBuilder(java.lang.Math.max(i7 * 2, 16));
                            }
                            sb.append(cArr, i, i8);
                            sb.append(m6103());
                            i2 = this.f6317;
                            i3 = this.f6310;
                        } else {
                            if (c2 == '\n') {
                                this.f6311++;
                                this.f6303 = i5;
                            }
                            i2 = i5;
                        }
                    }
                }
            }
            if (sb == null) {
                sb = new java.lang.StringBuilder(java.lang.Math.max((i2 - i) * 2, 16));
            }
            sb.append(cArr, i, i2 - i);
            this.f6317 = i2;
        } while (m6108(1));
        throw m6095("Unterminated string");
    }

    /* JADX INFO: renamed from: 㾪, reason: contains not printable characters */
    public final void m6116() throws p054.C1327 {
        do {
            int i = 0;
            while (true) {
                int i2 = this.f6317;
                if (i2 + i < this.f6310) {
                    char c = this.f6313[i2 + i];
                    if (c != '\t' && c != '\n' && c != '\f' && c != '\r' && c != ' ') {
                        if (c != '#') {
                            if (c != ',') {
                                if (c != '/' && c != '=') {
                                    if (c != '{' && c != '}' && c != ':') {
                                        if (c != ';') {
                                            switch (c) {
                                                case '[':
                                                case ']':
                                                    break;
                                                case '\\':
                                                    break;
                                                default:
                                                    i++;
                                                    break;
                                            }
                                            return;
                                        }
                                    }
                                }
                            }
                        }
                        m6086();
                    }
                    this.f6317 += i;
                    return;
                }
                this.f6317 = i2 + i;
            }
        } while (m6108(1));
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public void m6117() {
        int iM6122 = this.f6306;
        if (iM6122 == 0) {
            iM6122 = m6122();
        }
        if (iM6122 != 4) {
            throw m6113("END_ARRAY");
        }
        int i = this.f6307;
        this.f6307 = i - 1;
        int[] iArr = this.f6304;
        int i2 = i - 2;
        iArr[i2] = iArr[i2] + 1;
        this.f6306 = 0;
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public java.lang.String m6118() {
        return m6084(false);
    }

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public final int m6119(boolean z) throws java.io.IOException {
        char[] cArr = this.f6313;
        int i = this.f6317;
        int i2 = this.f6310;
        while (true) {
            if (i == i2) {
                this.f6317 = i;
                if (!m6108(1)) {
                    if (!z) {
                        return -1;
                    }
                    throw new java.io.EOFException("End of input" + m6096());
                }
                i = this.f6317;
                i2 = this.f6310;
            }
            int i3 = i + 1;
            char c = cArr[i];
            if (c == '\n') {
                this.f6311++;
                this.f6303 = i3;
            } else if (c != ' ' && c != '\r' && c != '\t') {
                if (c == '/') {
                    this.f6317 = i3;
                    if (i3 == i2) {
                        this.f6317 = i;
                        boolean zM6108 = m6108(2);
                        this.f6317++;
                        if (!zM6108) {
                        }
                        return c;
                    }
                    m6086();
                    int i4 = this.f6317;
                    char c2 = cArr[i4];
                    if (c2 == '*') {
                        this.f6317 = i4 + 1;
                        if (!m6091("*/")) {
                            throw m6095("Unterminated comment");
                        }
                        i = this.f6317 + 2;
                        i2 = this.f6310;
                    } else {
                        if (c2 != '/') {
                            return c;
                        }
                        this.f6317 = i4 + 1;
                        m6089();
                        i = this.f6317;
                        i2 = this.f6310;
                    }
                } else {
                    if (c != '#') {
                        this.f6317 = i3;
                        return c;
                    }
                    this.f6317 = i3;
                    m6086();
                    m6089();
                    i = this.f6317;
                    i2 = this.f6310;
                }
            }
            i = i3;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX INFO: renamed from: 䆚, reason: contains not printable characters */
    public void m6120() throws java.io.IOException {
        int i = 0;
        do {
            int iM6122 = this.f6306;
            if (iM6122 == 0) {
                iM6122 = m6122();
            }
            switch (iM6122) {
                case 1:
                    m6097(3);
                    i++;
                    this.f6306 = 0;
                    break;
                case 2:
                    if (i == 0) {
                        this.f6305[this.f6307 - 1] = null;
                    }
                    this.f6307--;
                    i--;
                    this.f6306 = 0;
                    break;
                case 3:
                    m6097(1);
                    i++;
                    this.f6306 = 0;
                    break;
                case 4:
                    this.f6307--;
                    i--;
                    this.f6306 = 0;
                    break;
                case 5:
                case 6:
                case 7:
                case 11:
                case 15:
                default:
                    this.f6306 = 0;
                    break;
                case 8:
                    m6107('\'');
                    this.f6306 = 0;
                    break;
                case 9:
                    m6107('\"');
                    this.f6306 = 0;
                    break;
                case 10:
                    m6116();
                    this.f6306 = 0;
                    break;
                case 12:
                    m6107('\'');
                    if (i == 0) {
                        this.f6305[this.f6307 - 1] = "<skipped>";
                    }
                    this.f6306 = 0;
                    break;
                case 13:
                    m6107('\"');
                    if (i == 0) {
                        this.f6305[this.f6307 - 1] = "<skipped>";
                    }
                    this.f6306 = 0;
                    break;
                case 14:
                    m6116();
                    if (i == 0) {
                        this.f6305[this.f6307 - 1] = "<skipped>";
                    }
                    this.f6306 = 0;
                    break;
                case 16:
                    this.f6317 += this.f6312;
                    this.f6306 = 0;
                    break;
                case 17:
                    break;
            }
            return;
        } while (i > 0);
        int[] iArr = this.f6304;
        int i2 = this.f6307 - 1;
        iArr[i2] = iArr[i2] + 1;
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public long m6121() throws java.io.IOException {
        int iM6122 = this.f6306;
        if (iM6122 == 0) {
            iM6122 = m6122();
        }
        if (iM6122 == 15) {
            this.f6306 = 0;
            int[] iArr = this.f6304;
            int i = this.f6307 - 1;
            iArr[i] = iArr[i] + 1;
            return this.f6315;
        }
        if (iM6122 == 16) {
            this.f6314 = new java.lang.String(this.f6313, this.f6317, this.f6312);
            this.f6317 += this.f6312;
        } else {
            if (iM6122 != 8 && iM6122 != 9 && iM6122 != 10) {
                throw m6113("a long");
            }
            if (iM6122 == 10) {
                this.f6314 = m6100();
            } else {
                this.f6314 = m6115(iM6122 == 8 ? '\'' : '\"');
            }
            try {
                long j = java.lang.Long.parseLong(this.f6314);
                this.f6306 = 0;
                int[] iArr2 = this.f6304;
                int i2 = this.f6307 - 1;
                iArr2[i2] = iArr2[i2] + 1;
                return j;
            } catch (java.lang.NumberFormatException unused) {
            }
        }
        this.f6306 = 11;
        double d = java.lang.Double.parseDouble(this.f6314);
        long j2 = (long) d;
        if (j2 != d) {
            throw new java.lang.NumberFormatException("Expected a long but was " + this.f6314 + m6096());
        }
        this.f6314 = null;
        this.f6306 = 0;
        int[] iArr3 = this.f6304;
        int i3 = this.f6307 - 1;
        iArr3[i3] = iArr3[i3] + 1;
        return j2;
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public int m6122() throws java.io.IOException {
        int iM6119;
        int[] iArr = this.f6316;
        int i = this.f6307;
        int i2 = iArr[i - 1];
        if (i2 == 1) {
            iArr[i - 1] = 2;
        } else if (i2 == 2) {
            int iM61110 = m6119(true);
            if (iM61110 != 44) {
                if (iM61110 != 59) {
                    if (iM61110 != 93) {
                        throw m6095("Unterminated array");
                    }
                    this.f6306 = 4;
                    return 4;
                }
                m6086();
            }
        } else {
            if (i2 == 3 || i2 == 5) {
                iArr[i - 1] = 4;
                if (i2 == 5 && (iM6119 = m6119(true)) != 44) {
                    if (iM6119 != 59) {
                        if (iM6119 != 125) {
                            throw m6095("Unterminated object");
                        }
                        this.f6306 = 2;
                        return 2;
                    }
                    m6086();
                }
                int iM61111 = m6119(true);
                if (iM61111 == 34) {
                    this.f6306 = 13;
                    return 13;
                }
                if (iM61111 == 39) {
                    m6086();
                    this.f6306 = 12;
                    return 12;
                }
                if (iM61111 == 125) {
                    if (i2 == 5) {
                        throw m6095("Expected name");
                    }
                    this.f6306 = 2;
                    return 2;
                }
                m6086();
                this.f6317--;
                if (!m6093((char) iM61111)) {
                    throw m6095("Expected name");
                }
                this.f6306 = 14;
                return 14;
            }
            if (i2 == 4) {
                iArr[i - 1] = 5;
                int iM61112 = m6119(true);
                if (iM61112 != 58) {
                    if (iM61112 != 61) {
                        throw m6095("Expected ':'");
                    }
                    m6086();
                    if (this.f6317 < this.f6310 || m6108(1)) {
                        char[] cArr = this.f6313;
                        int i3 = this.f6317;
                        if (cArr[i3] == '>') {
                            this.f6317 = i3 + 1;
                        }
                    }
                }
            } else if (i2 == 6) {
                if (this.f6309 == p105.EnumC2172.LENIENT) {
                    m6085();
                }
                this.f6316[this.f6307 - 1] = 7;
            } else if (i2 == 7) {
                if (m6119(false) == -1) {
                    this.f6306 = 17;
                    return 17;
                }
                m6086();
                this.f6317--;
            } else if (i2 == 8) {
                throw new java.lang.IllegalStateException("JsonReader is closed");
            }
        }
        int iM61113 = m6119(true);
        if (iM61113 == 34) {
            this.f6306 = 9;
            return 9;
        }
        if (iM61113 == 39) {
            m6086();
            this.f6306 = 8;
            return 8;
        }
        if (iM61113 != 44 && iM61113 != 59) {
            if (iM61113 == 91) {
                this.f6306 = 3;
                return 3;
            }
            if (iM61113 != 93) {
                if (iM61113 == 123) {
                    this.f6306 = 1;
                    return 1;
                }
                this.f6317--;
                int iM6104 = m6104();
                if (iM6104 != 0) {
                    return iM6104;
                }
                int iM6099 = m6099();
                if (iM6099 != 0) {
                    return iM6099;
                }
                if (!m6093(this.f6313[this.f6317])) {
                    throw m6095("Expected value");
                }
                m6086();
                this.f6306 = 10;
                return 10;
            }
            if (i2 == 1) {
                this.f6306 = 4;
                return 4;
            }
        }
        if (i2 != 1 && i2 != 2) {
            throw m6095("Unexpected value");
        }
        m6086();
        this.f6317--;
        this.f6306 = 7;
        return 7;
    }
}
