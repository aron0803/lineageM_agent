package p103;

/* JADX INFO: renamed from: 㝨.㿊, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2145 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final boolean f10233;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final boolean f10234;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.String f10235;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final long f10236;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final boolean f10237;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.String f10238;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final boolean f10239;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final java.lang.String f10240;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final java.lang.String f10241;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static final java.util.regex.Pattern f10231 = java.util.regex.Pattern.compile("(\\d{2,4})[^\\d]*");

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static final java.util.regex.Pattern f10229 = java.util.regex.Pattern.compile("(?i)(jan|feb|mar|apr|may|jun|jul|aug|sep|oct|nov|dec).*");

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static final java.util.regex.Pattern f10230 = java.util.regex.Pattern.compile("(\\d{1,2})[^\\d]*");

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public static final java.util.regex.Pattern f10232 = java.util.regex.Pattern.compile("(\\d{1,2}):(\\d{1,2}):(\\d{1,2})[^\\d]*");

    public C2145(java.lang.String str, java.lang.String str2, long j, java.lang.String str3, java.lang.String str4, boolean z, boolean z2, boolean z3, boolean z4) {
        this.f10238 = str;
        this.f10235 = str2;
        this.f10236 = j;
        this.f10240 = str3;
        this.f10241 = str4;
        this.f10237 = z;
        this.f10239 = z2;
        this.f10234 = z3;
        this.f10233 = z4;
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0081  */
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static long m7828(java.lang.String str, int i, int i2) {
        int iM7832 = m7832(str, i, i2, false);
        java.util.regex.Matcher matcher = f10232.matcher(str);
        int i3 = -1;
        int i4 = -1;
        int i5 = -1;
        int iIndexOf = -1;
        int i6 = -1;
        int i7 = -1;
        while (iM7832 < i2) {
            int iM7833 = m7832(str, iM7832 + 1, i2, true);
            matcher.region(iM7832, iM7833);
            if (i4 == -1 && matcher.usePattern(f10232).matches()) {
                i4 = java.lang.Integer.parseInt(matcher.group(1));
                i6 = java.lang.Integer.parseInt(matcher.group(2));
                i7 = java.lang.Integer.parseInt(matcher.group(3));
            } else if (i5 == -1 && matcher.usePattern(f10230).matches()) {
                i5 = java.lang.Integer.parseInt(matcher.group(1));
            } else if (iIndexOf == -1) {
                java.util.regex.Pattern pattern = f10229;
                if (matcher.usePattern(pattern).matches()) {
                    iIndexOf = pattern.pattern().indexOf(matcher.group(1).toLowerCase(java.util.Locale.US)) / 4;
                } else if (i3 != -1 && matcher.usePattern(f10231).matches()) {
                    i3 = java.lang.Integer.parseInt(matcher.group(1));
                }
            } else if (i3 != -1) {
            }
            iM7832 = m7832(str, iM7833 + 1, i2, false);
        }
        if (i3 >= 70 && i3 <= 99) {
            i3 += 1900;
        }
        if (i3 >= 0 && i3 <= 69) {
            i3 += 2000;
        }
        if (i3 < 1601) {
            throw new java.lang.IllegalArgumentException();
        }
        if (iIndexOf == -1) {
            throw new java.lang.IllegalArgumentException();
        }
        if (i5 < 1 || i5 > 31) {
            throw new java.lang.IllegalArgumentException();
        }
        if (i4 < 0 || i4 > 23) {
            throw new java.lang.IllegalArgumentException();
        }
        if (i6 < 0 || i6 > 59) {
            throw new java.lang.IllegalArgumentException();
        }
        if (i7 < 0 || i7 > 59) {
            throw new java.lang.IllegalArgumentException();
        }
        java.util.GregorianCalendar gregorianCalendar = new java.util.GregorianCalendar(p011.C0866.f3758);
        gregorianCalendar.setLenient(false);
        gregorianCalendar.set(1, i3);
        gregorianCalendar.set(2, iIndexOf - 1);
        gregorianCalendar.set(5, i5);
        gregorianCalendar.set(11, i4);
        gregorianCalendar.set(12, i6);
        gregorianCalendar.set(13, i7);
        gregorianCalendar.set(14, 0);
        return gregorianCalendar.getTimeInMillis();
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static long m7829(java.lang.String str) {
        try {
            long j = java.lang.Long.parseLong(str);
            if (j <= 0) {
                return Long.MIN_VALUE;
            }
            return j;
        } catch (java.lang.NumberFormatException e) {
            if (str.matches("-?\\d+")) {
                return str.startsWith("-") ? Long.MIN_VALUE : Long.MAX_VALUE;
            }
            throw e;
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m7830(java.lang.String str, java.lang.String str2) {
        if (str.equals(str2)) {
            return true;
        }
        return str.endsWith(str2) && str.charAt((str.length() - str2.length()) - 1) == '.' && !p011.C0866.m4458(str);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static java.util.List<p103.C2145> m7831(p103.C2118 c2118, p103.C2136 c2136) {
        java.util.List<java.lang.String> listM7783 = c2136.m7783("Set-Cookie");
        int size = listM7783.size();
        java.util.ArrayList arrayList = null;
        for (int i = 0; i < size; i++) {
            p103.C2145 c2145M7835 = m7835(c2118, listM7783.get(i));
            if (c2145M7835 != null) {
                if (arrayList == null) {
                    arrayList = new java.util.ArrayList();
                }
                arrayList.add(c2145M7835);
            }
        }
        return arrayList != null ? java.util.Collections.unmodifiableList(arrayList) : java.util.Collections.EMPTY_LIST;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static int m7832(java.lang.String str, int i, int i2, boolean z) {
        while (i < i2) {
            char cCharAt = str.charAt(i);
            if (((cCharAt < ' ' && cCharAt != '\t') || cCharAt >= 127 || (cCharAt >= '0' && cCharAt <= '9') || ((cCharAt >= 'a' && cCharAt <= 'z') || ((cCharAt >= 'A' && cCharAt <= 'Z') || cCharAt == ':'))) == (!z)) {
                return i;
            }
            i++;
        }
        return i2;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static java.lang.String m7833(java.lang.String str) {
        if (str.endsWith(".")) {
            throw new java.lang.IllegalArgumentException();
        }
        if (str.startsWith(".")) {
            str = str.substring(1);
        }
        java.lang.String strM4479 = p011.C0866.m4479(str);
        if (strM4479 != null) {
            return strM4479;
        }
        throw new java.lang.IllegalArgumentException();
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static p103.C2145 m7834(long j, p103.C2118 c2118, java.lang.String str) {
        long j2;
        java.lang.String str2;
        int length = str.length();
        char c = ';';
        int iM4462 = p011.C0866.m4462(str, 0, length, ';');
        int iM4463 = p011.C0866.m4462(str, 0, iM4462, '=');
        java.lang.String strM7833 = null;
        if (iM4463 == iM4462) {
            return null;
        }
        java.lang.String strM4456 = p011.C0866.m4456(str, 0, iM4463);
        if (strM4456.isEmpty() || p011.C0866.m4457(strM4456) != -1) {
            return null;
        }
        java.lang.String strM4457 = p011.C0866.m4456(str, iM4463 + 1, iM4462);
        if (p011.C0866.m4457(strM4457) != -1) {
            return null;
        }
        int i = iM4462 + 1;
        boolean z = false;
        boolean z2 = false;
        boolean z3 = false;
        boolean z4 = true;
        long jM7828 = 253402300799999L;
        long jM7829 = -1;
        java.lang.String strSubstring = null;
        while (i < length) {
            int iM4464 = p011.C0866.m4462(str, i, length, c);
            int iM4465 = p011.C0866.m4462(str, i, iM4464, '=');
            java.lang.String strM4458 = p011.C0866.m4456(str, i, iM4465);
            java.lang.String strM4459 = iM4465 < iM4464 ? p011.C0866.m4456(str, iM4465 + 1, iM4464) : "";
            if (strM4458.equalsIgnoreCase("expires")) {
                try {
                    jM7828 = m7828(strM4459, 0, strM4459.length());
                    z3 = true;
                } catch (java.lang.NumberFormatException | java.lang.IllegalArgumentException unused) {
                }
            } else if (strM4458.equalsIgnoreCase("max-age")) {
                jM7829 = m7829(strM4459);
                z3 = true;
            } else if (strM4458.equalsIgnoreCase("domain")) {
                strM7833 = m7833(strM4459);
                z4 = false;
            } else if (strM4458.equalsIgnoreCase("path")) {
                strSubstring = strM4459;
            } else if (strM4458.equalsIgnoreCase("secure")) {
                z = true;
            } else if (strM4458.equalsIgnoreCase("httponly")) {
                z2 = true;
            }
            i = iM4464 + 1;
            c = ';';
        }
        if (jM7829 == Long.MIN_VALUE) {
            j2 = Long.MIN_VALUE;
        } else if (jM7829 != -1) {
            long j3 = j + (jM7829 <= 9223372036854775L ? jM7829 * 1000 : Long.MAX_VALUE);
            j2 = (j3 < j || j3 > 253402300799999L) ? 253402300799999L : j3;
        } else {
            j2 = jM7828;
        }
        java.lang.String strM7704 = c2118.m7704();
        if (strM7833 == null) {
            str2 = strM7704;
        } else {
            if (!m7830(strM7704, strM7833)) {
                return null;
            }
            str2 = strM7833;
        }
        if (strM7704.length() != str2.length() && okhttp3.internal.publicsuffix.PublicSuffixDatabase.m4298().m4302(str2) == null) {
            return null;
        }
        if (strSubstring == null || !strSubstring.startsWith("/")) {
            java.lang.String strM7689 = c2118.m7689();
            int iLastIndexOf = strM7689.lastIndexOf(47);
            strSubstring = iLastIndexOf != 0 ? strM7689.substring(0, iLastIndexOf) : "/";
        }
        return new p103.C2145(strM4456, strM4457, j2, str2, strSubstring, z, z2, z4, z3);
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static p103.C2145 m7835(p103.C2118 c2118, java.lang.String str) {
        return m7834(java.lang.System.currentTimeMillis(), c2118, str);
    }

    public boolean equals(@javax.annotation.Nullable java.lang.Object obj) {
        if (!(obj instanceof p103.C2145)) {
            return false;
        }
        p103.C2145 c2145 = (p103.C2145) obj;
        return c2145.f10238.equals(this.f10238) && c2145.f10235.equals(this.f10235) && c2145.f10240.equals(this.f10240) && c2145.f10241.equals(this.f10241) && c2145.f10236 == this.f10236 && c2145.f10237 == this.f10237 && c2145.f10239 == this.f10239 && c2145.f10233 == this.f10233 && c2145.f10234 == this.f10234;
    }

    public int hashCode() {
        int iHashCode = (((((((527 + this.f10238.hashCode()) * 31) + this.f10235.hashCode()) * 31) + this.f10240.hashCode()) * 31) + this.f10241.hashCode()) * 31;
        long j = this.f10236;
        return ((((((((iHashCode + ((int) (j ^ (j >>> 32)))) * 31) + (!this.f10237 ? 1 : 0)) * 31) + (!this.f10239 ? 1 : 0)) * 31) + (!this.f10233 ? 1 : 0)) * 31) + (!this.f10234 ? 1 : 0);
    }

    public java.lang.String toString() {
        return m7838(false);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.lang.String m7836() {
        return this.f10238;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public java.lang.String m7837() {
        return this.f10235;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public java.lang.String m7838(boolean z) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        sb.append(this.f10238);
        sb.append('=');
        sb.append(this.f10235);
        if (this.f10233) {
            if (this.f10236 == Long.MIN_VALUE) {
                sb.append("; max-age=0");
            } else {
                sb.append("; expires=");
                sb.append(p122.C2530.m9062(new java.util.Date(this.f10236)));
            }
        }
        if (!this.f10234) {
            sb.append("; domain=");
            if (z) {
                sb.append(".");
            }
            sb.append(this.f10240);
        }
        sb.append("; path=");
        sb.append(this.f10241);
        if (this.f10237) {
            sb.append("; secure");
        }
        if (this.f10239) {
            sb.append("; httponly");
        }
        return sb.toString();
    }
}
