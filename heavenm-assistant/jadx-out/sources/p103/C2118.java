package p103;

/* JADX INFO: renamed from: 㝨.Ṝ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2118 {

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static final char[] f10128 = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'A', 'B', 'C', 'D', 'E', 'F'};

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    @javax.annotation.Nullable
    public final java.lang.String f10129;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final java.lang.String f10130;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.String f10131;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.lang.String f10132;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final java.util.List<java.lang.String> f10133;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.String f10134;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    @javax.annotation.Nullable
    public final java.util.List<java.lang.String> f10135;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final java.lang.String f10136;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final int f10137;

    /* JADX INFO: renamed from: 㝨.Ṝ$Ⲩ, reason: contains not printable characters */
    public static final class C2119 {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        @javax.annotation.Nullable
        public java.lang.String f10138;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final java.util.List<java.lang.String> f10141;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        @javax.annotation.Nullable
        public java.lang.String f10142;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        @javax.annotation.Nullable
        public java.util.List<java.lang.String> f10143;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        @javax.annotation.Nullable
        public java.lang.String f10144;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public java.lang.String f10139 = "";

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public java.lang.String f10140 = "";

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int f10145 = -1;

        public C2119() {
            java.util.ArrayList arrayList = new java.util.ArrayList();
            this.f10141 = arrayList;
            arrayList.add("");
        }

        /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
        public static int m7706(java.lang.String str, int i, int i2) {
            if (i2 - i < 2) {
                return -1;
            }
            char cCharAt = str.charAt(i);
            if ((cCharAt >= 'a' && cCharAt <= 'z') || (cCharAt >= 'A' && cCharAt <= 'Z')) {
                while (true) {
                    i++;
                    if (i >= i2) {
                        break;
                    }
                    char cCharAt2 = str.charAt(i);
                    if (cCharAt2 < 'a' || cCharAt2 > 'z') {
                        if (cCharAt2 < 'A' || cCharAt2 > 'Z') {
                            if (cCharAt2 < '0' || cCharAt2 > '9') {
                                if (cCharAt2 != '+' && cCharAt2 != '-' && cCharAt2 != '.') {
                                    if (cCharAt2 == ':') {
                                        return i;
                                    }
                                }
                            }
                        }
                    }
                }
            }
            return -1;
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public static int m7707(java.lang.String str, int i, int i2) {
            try {
                int i3 = java.lang.Integer.parseInt(p103.C2118.m7683(str, i, i2, "", false, false, false, true, null));
                if (i3 <= 0 || i3 > 65535) {
                    return -1;
                }
                return i3;
            } catch (java.lang.NumberFormatException unused) {
            }
        }

        @javax.annotation.Nullable
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static java.lang.String m7708(java.lang.String str, int i, int i2) {
            return p011.C0866.m4479(p103.C2118.m7684(str, i, i2, false));
        }

        /* JADX INFO: renamed from: わ, reason: contains not printable characters */
        public static int m7709(java.lang.String str, int i, int i2) {
            int i3 = 0;
            while (i < i2) {
                char cCharAt = str.charAt(i);
                if (cCharAt != '\\' && cCharAt != '/') {
                    break;
                }
                i3++;
                i++;
            }
            return i3;
        }

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public static int m7710(java.lang.String str, int i, int i2) {
            while (i < i2) {
                char cCharAt = str.charAt(i);
                if (cCharAt == ':') {
                    return i;
                }
                if (cCharAt == '[') {
                    do {
                        i++;
                        if (i >= i2) {
                            break;
                        }
                    } while (str.charAt(i) != ']');
                }
                i++;
            }
            return i2;
        }

        public java.lang.String toString() {
            java.lang.StringBuilder sb = new java.lang.StringBuilder();
            java.lang.String str = this.f10142;
            if (str != null) {
                sb.append(str);
                sb.append("://");
            } else {
                sb.append("//");
            }
            if (!this.f10139.isEmpty() || !this.f10140.isEmpty()) {
                sb.append(this.f10139);
                if (!this.f10140.isEmpty()) {
                    sb.append(':');
                    sb.append(this.f10140);
                }
                sb.append('@');
            }
            java.lang.String str2 = this.f10144;
            if (str2 != null) {
                if (str2.indexOf(58) != -1) {
                    sb.append('[');
                    sb.append(this.f10144);
                    sb.append(']');
                } else {
                    sb.append(this.f10144);
                }
            }
            if (this.f10145 != -1 || this.f10142 != null) {
                int iM7715 = m7715();
                java.lang.String str3 = this.f10142;
                if (str3 == null || iM7715 != p103.C2118.m7688(str3)) {
                    sb.append(':');
                    sb.append(iM7715);
                }
            }
            p103.C2118.m7677(sb, this.f10141);
            if (this.f10143 != null) {
                sb.append('?');
                p103.C2118.m7678(sb, this.f10143);
            }
            if (this.f10138 != null) {
                sb.append('#');
                sb.append(this.f10138);
            }
            return sb.toString();
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public p103.C2118.C2119 m7711(@javax.annotation.Nullable p103.C2118 c2118, java.lang.String str) {
            int iM4459;
            java.lang.String str2;
            int i;
            java.lang.String str3;
            java.lang.String str4 = str;
            int iM4478 = p011.C0866.m4478(str4, 0, str4.length());
            int iM4472 = p011.C0866.m4472(str4, iM4478, str4.length());
            int iM7706 = m7706(str4, iM4478, iM4472);
            if (iM7706 != -1) {
                if (str4.regionMatches(true, iM4478, "https:", 0, 6)) {
                    this.f10142 = "https";
                    iM4478 += 6;
                    str4 = str;
                } else {
                    str4 = str;
                    if (!str4.regionMatches(true, iM4478, "http:", 0, 5)) {
                        throw new java.lang.IllegalArgumentException("Expected URL scheme 'http' or 'https' but was '" + str4.substring(0, iM7706) + "'");
                    }
                    this.f10142 = "http";
                    iM4478 += 5;
                }
            } else {
                if (c2118 == null) {
                    throw new java.lang.IllegalArgumentException("Expected URL scheme 'http' or 'https' but no colon was found");
                }
                this.f10142 = c2118.f10134;
            }
            int iM7709 = m7709(str4, iM4478, iM4472);
            char c = '#';
            if (iM7709 >= 2 || c2118 == null || !c2118.f10134.equals(this.f10142)) {
                int i2 = iM4478 + iM7709;
                boolean z = false;
                boolean z2 = false;
                while (true) {
                    iM4459 = p011.C0866.m4459(str4, i2, iM4472, "@/\\?#");
                    byte bCharAt = iM4459 != iM4472 ? str4.charAt(iM4459) : (byte) -1;
                    if (bCharAt == -1 || bCharAt == c || bCharAt == 47 || bCharAt == 92 || bCharAt == 63) {
                        break;
                    }
                    if (bCharAt != 64) {
                        str3 = str4;
                    } else {
                        if (z) {
                            i = iM4459;
                            java.lang.StringBuilder sb = new java.lang.StringBuilder();
                            sb.append(this.f10140);
                            sb.append("%40");
                            str3 = str;
                            sb.append(p103.C2118.m7683(str3, i2, i, " \"':;<=>@[]^`{}|/\\?#", true, false, false, true, null));
                            this.f10140 = sb.toString();
                        } else {
                            int iM4462 = p011.C0866.m4462(str4, i2, iM4459, ':');
                            java.lang.String strM7683 = p103.C2118.m7683(str, i2, iM4462, " \"':;<=>@[]^`{}|/\\?#", true, false, false, true, null);
                            if (z2) {
                                strM7683 = this.f10139 + "%40" + strM7683;
                            }
                            this.f10139 = strM7683;
                            if (iM4462 != iM4459) {
                                i = iM4459;
                                this.f10140 = p103.C2118.m7683(str, iM4462 + 1, i, " \"':;<=>@[]^`{}|/\\?#", true, false, false, true, null);
                                z = true;
                            } else {
                                i = iM4459;
                            }
                            str3 = str;
                            z2 = true;
                        }
                        i2 = i + 1;
                    }
                    str4 = str3;
                    c = '#';
                }
                str2 = str4;
                int i3 = i2;
                int iM7710 = m7710(str2, i3, iM4459);
                int i4 = iM7710 + 1;
                if (i4 < iM4459) {
                    this.f10144 = m7708(str2, i3, iM7710);
                    int iM7707 = m7707(str2, i4, iM4459);
                    this.f10145 = iM7707;
                    if (iM7707 == -1) {
                        throw new java.lang.IllegalArgumentException("Invalid URL port: \"" + str2.substring(i4, iM4459) + '\"');
                    }
                } else {
                    this.f10144 = m7708(str2, i3, iM7710);
                    this.f10145 = p103.C2118.m7688(this.f10142);
                }
                if (this.f10144 == null) {
                    throw new java.lang.IllegalArgumentException("Invalid URL host: \"" + str2.substring(i3, iM7710) + '\"');
                }
                iM4478 = iM4459;
            } else {
                this.f10139 = c2118.m7700();
                this.f10140 = c2118.m7698();
                this.f10144 = c2118.f10136;
                this.f10145 = c2118.f10137;
                this.f10141.clear();
                this.f10141.addAll(c2118.m7694());
                if (iM4478 == iM4472 || str4.charAt(iM4478) == '#') {
                    m7721(c2118.m7703());
                }
                str2 = str4;
            }
            int iM44510 = p011.C0866.m4459(str2, iM4478, iM4472, "?#");
            m7712(str2, iM4478, iM44510);
            if (iM44510 < iM4472 && str2.charAt(iM44510) == '?') {
                int iM4463 = p011.C0866.m4462(str2, iM44510, iM4472, '#');
                this.f10143 = p103.C2118.m7676(p103.C2118.m7683(str2, iM44510 + 1, iM4463, " \"'<>#", true, false, true, true, null));
                iM44510 = iM4463;
            }
            if (iM44510 < iM4472 && str2.charAt(iM44510) == '#') {
                this.f10138 = p103.C2118.m7683(str2, iM44510 + 1, iM4472, "", true, false, false, false, null);
            }
            return this;
        }

        /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
        public final void m7712(java.lang.String str, int i, int i2) {
            if (i == i2) {
                return;
            }
            char cCharAt = str.charAt(i);
            if (cCharAt == '/' || cCharAt == '\\') {
                this.f10141.clear();
                this.f10141.add("");
                i++;
            } else {
                java.util.List<java.lang.String> list = this.f10141;
                list.set(list.size() - 1, "");
            }
            int i3 = i;
            while (i3 < i2) {
                int iM4459 = p011.C0866.m4459(str, i3, i2, "/\\");
                boolean z = iM4459 < i2;
                java.lang.String str2 = str;
                m7714(str2, i3, iM4459, z, true);
                if (z) {
                    iM4459++;
                }
                i3 = iM4459;
                str = str2;
            }
        }

        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public p103.C2118.C2119 m7713() {
            int size = this.f10141.size();
            for (int i = 0; i < size; i++) {
                this.f10141.set(i, p103.C2118.m7679(this.f10141.get(i), "[]", true, true, false, true));
            }
            java.util.List<java.lang.String> list = this.f10143;
            if (list != null) {
                int size2 = list.size();
                for (int i2 = 0; i2 < size2; i2++) {
                    java.lang.String str = this.f10143.get(i2);
                    if (str != null) {
                        this.f10143.set(i2, p103.C2118.m7679(str, "\\^`{|}", true, true, true, true));
                    }
                }
            }
            java.lang.String str2 = this.f10138;
            if (str2 != null) {
                this.f10138 = p103.C2118.m7679(str2, " \"#<>\\^`{|}", true, true, false, false);
            }
            return this;
        }

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public final void m7714(java.lang.String str, int i, int i2, boolean z, boolean z2) {
            java.lang.String strM7683 = p103.C2118.m7683(str, i, i2, " \"<>^`{}|/\\?#", z2, false, false, true, null);
            if (m7716(strM7683)) {
                return;
            }
            if (m7719(strM7683)) {
                m7720();
                return;
            }
            java.util.List<java.lang.String> list = this.f10141;
            if (list.get(list.size() - 1).isEmpty()) {
                java.util.List<java.lang.String> list2 = this.f10141;
                list2.set(list2.size() - 1, strM7683);
            } else {
                this.f10141.add(strM7683);
            }
            if (z) {
                this.f10141.add("");
            }
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int m7715() {
            int i = this.f10145;
            return i != -1 ? i : p103.C2118.m7688(this.f10142);
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final boolean m7716(java.lang.String str) {
            return str.equals(".") || str.equalsIgnoreCase("%2e");
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public p103.C2118 m7717() {
            if (this.f10142 == null) {
                throw new java.lang.IllegalStateException("scheme == null");
            }
            if (this.f10144 != null) {
                return new p103.C2118(this);
            }
            throw new java.lang.IllegalStateException("host == null");
        }

        /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
        public p103.C2118.C2119 m7718(java.lang.String str) {
            if (str == null) {
                throw new java.lang.NullPointerException("username == null");
            }
            this.f10139 = p103.C2118.m7679(str, " \"':;<=>@[]^`{}|/\\?#", false, false, false, true);
            return this;
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public final boolean m7719(java.lang.String str) {
            return str.equals("..") || str.equalsIgnoreCase("%2e.") || str.equalsIgnoreCase(".%2e") || str.equalsIgnoreCase("%2e%2e");
        }

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public final void m7720() {
            java.util.List<java.lang.String> list = this.f10141;
            if (!list.remove(list.size() - 1).isEmpty() || this.f10141.isEmpty()) {
                this.f10141.add("");
            } else {
                java.util.List<java.lang.String> list2 = this.f10141;
                list2.set(list2.size() - 1, "");
            }
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public p103.C2118.C2119 m7721(@javax.annotation.Nullable java.lang.String str) {
            this.f10143 = str != null ? p103.C2118.m7676(p103.C2118.m7679(str, " \"'<>#", true, false, true, true)) : null;
            return this;
        }

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public p103.C2118.C2119 m7722(int i) {
            if (i > 0 && i <= 65535) {
                this.f10145 = i;
                return this;
            }
            throw new java.lang.IllegalArgumentException("unexpected port: " + i);
        }

        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public p103.C2118.C2119 m7723(java.lang.String str) {
            if (str == null) {
                throw new java.lang.NullPointerException("scheme == null");
            }
            if (str.equalsIgnoreCase("http")) {
                this.f10142 = "http";
                return this;
            }
            if (str.equalsIgnoreCase("https")) {
                this.f10142 = "https";
                return this;
            }
            throw new java.lang.IllegalArgumentException("unexpected scheme: " + str);
        }

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public p103.C2118.C2119 m7724(java.lang.String str) {
            if (str == null) {
                throw new java.lang.NullPointerException("password == null");
            }
            this.f10140 = p103.C2118.m7679(str, " \"':;<=>@[]^`{}|/\\?#", false, false, false, true);
            return this;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public p103.C2118.C2119 m7725(java.lang.String str) {
            if (str == null) {
                throw new java.lang.NullPointerException("host == null");
            }
            java.lang.String strM7708 = m7708(str, 0, str.length());
            if (strM7708 != null) {
                this.f10144 = strM7708;
                return this;
            }
            throw new java.lang.IllegalArgumentException("unexpected host: " + str);
        }
    }

    public C2118(p103.C2118.C2119 c2119) {
        this.f10134 = c2119.f10142;
        this.f10131 = m7685(c2119.f10139, false);
        this.f10132 = m7685(c2119.f10140, false);
        this.f10136 = c2119.f10144;
        this.f10137 = c2119.m7715();
        this.f10133 = m7699(c2119.f10141, false);
        java.util.List<java.lang.String> list = c2119.f10143;
        this.f10135 = list != null ? m7699(list, true) : null;
        java.lang.String str = c2119.f10138;
        this.f10129 = str != null ? m7685(str, false) : null;
        this.f10130 = c2119.toString();
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public static java.util.List<java.lang.String> m7676(java.lang.String str) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        int i = 0;
        while (i <= str.length()) {
            int iIndexOf = str.indexOf(38, i);
            if (iIndexOf == -1) {
                iIndexOf = str.length();
            }
            int iIndexOf2 = str.indexOf(61, i);
            if (iIndexOf2 == -1 || iIndexOf2 > iIndexOf) {
                arrayList.add(str.substring(i, iIndexOf));
                arrayList.add(null);
            } else {
                arrayList.add(str.substring(i, iIndexOf2));
                arrayList.add(str.substring(iIndexOf2 + 1, iIndexOf));
            }
            i = iIndexOf + 1;
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public static void m7677(java.lang.StringBuilder sb, java.util.List<java.lang.String> list) {
        int size = list.size();
        for (int i = 0; i < size; i++) {
            sb.append('/');
            sb.append(list.get(i));
        }
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public static void m7678(java.lang.StringBuilder sb, java.util.List<java.lang.String> list) {
        int size = list.size();
        for (int i = 0; i < size; i += 2) {
            java.lang.String str = list.get(i);
            java.lang.String str2 = list.get(i + 1);
            if (i > 0) {
                sb.append('&');
            }
            sb.append(str);
            if (str2 != null) {
                sb.append('=');
                sb.append(str2);
            }
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.lang.String m7679(java.lang.String str, java.lang.String str2, boolean z, boolean z2, boolean z3, boolean z4) {
        return m7683(str, 0, str.length(), str2, z, z2, z3, z4, null);
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0039  */
    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public static void m7680(p027.C1065 c1065, java.lang.String str, int i, int i2, boolean z) {
        int i3;
        while (i < i2) {
            int iCodePointAt = str.codePointAt(i);
            if (iCodePointAt == 37 && (i3 = i + 2) < i2) {
                int iM4477 = p011.C0866.m4477(str.charAt(i + 1));
                int iM4478 = p011.C0866.m4477(str.charAt(i3));
                if (iM4477 == -1 || iM4478 == -1) {
                    c1065.m5153(iCodePointAt);
                } else {
                    c1065.writeByte((iM4477 << 4) + iM4478);
                    i = i3;
                }
            } else if (iCodePointAt == 43 && z) {
                c1065.writeByte(32);
            } else {
                c1065.m5153(iCodePointAt);
            }
            i += java.lang.Character.charCount(iCodePointAt);
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.lang.String m7681(java.lang.String str, java.lang.String str2, boolean z, boolean z2, boolean z3, boolean z4, @javax.annotation.Nullable java.nio.charset.Charset charset) {
        return m7683(str, 0, str.length(), str2, z, z2, z3, z4, charset);
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public static boolean m7682(java.lang.String str, int i, int i2) {
        int i3 = i + 2;
        return i3 < i2 && str.charAt(i) == '%' && p011.C0866.m4477(str.charAt(i + 1)) != -1 && p011.C0866.m4477(str.charAt(i3)) != -1;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.String m7683(java.lang.String str, int i, int i2, java.lang.String str2, boolean z, boolean z2, boolean z3, boolean z4, @javax.annotation.Nullable java.nio.charset.Charset charset) {
        int iCharCount = i;
        while (iCharCount < i2) {
            int iCodePointAt = str.codePointAt(iCharCount);
            if (iCodePointAt < 32 || iCodePointAt == 127 || ((iCodePointAt >= 128 && z4) || str2.indexOf(iCodePointAt) != -1 || ((iCodePointAt == 37 && (!z || (z2 && !m7682(str, iCharCount, i2)))) || (iCodePointAt == 43 && z3)))) {
                p027.C1065 c1065 = new p027.C1065();
                c1065.m5147(str, i, iCharCount);
                m7686(c1065, str, iCharCount, i2, str2, z, z2, z3, z4, charset);
                return c1065.m5157();
            }
            iCharCount += java.lang.Character.charCount(iCodePointAt);
        }
        return str.substring(i, i2);
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public static java.lang.String m7684(java.lang.String str, int i, int i2, boolean z) {
        for (int i3 = i; i3 < i2; i3++) {
            char cCharAt = str.charAt(i3);
            if (cCharAt == '%' || (cCharAt == '+' && z)) {
                p027.C1065 c1065 = new p027.C1065();
                c1065.m5147(str, i, i3);
                m7680(c1065, str, i3, i2, z);
                return c1065.m5157();
            }
        }
        return str.substring(i, i2);
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public static java.lang.String m7685(java.lang.String str, boolean z) {
        return m7684(str, 0, str.length(), z);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static void m7686(p027.C1065 c1065, java.lang.String str, int i, int i2, java.lang.String str2, boolean z, boolean z2, boolean z3, boolean z4, @javax.annotation.Nullable java.nio.charset.Charset charset) {
        p027.C1065 c1066 = null;
        while (i < i2) {
            int iCodePointAt = str.codePointAt(i);
            if (!z || (iCodePointAt != 9 && iCodePointAt != 10 && iCodePointAt != 12 && iCodePointAt != 13)) {
                if (iCodePointAt == 43 && z3) {
                    c1065.mo5128(z ? "+" : "%2B");
                } else if (iCodePointAt < 32 || iCodePointAt == 127 || ((iCodePointAt >= 128 && z4) || str2.indexOf(iCodePointAt) != -1 || (iCodePointAt == 37 && (!z || (z2 && !m7682(str, i, i2)))))) {
                    if (c1066 == null) {
                        c1066 = new p027.C1065();
                    }
                    if (charset == null || charset.equals(java.nio.charset.StandardCharsets.UTF_8)) {
                        c1066.m5153(iCodePointAt);
                    } else {
                        c1066.m5158(str, i, java.lang.Character.charCount(iCodePointAt) + i, charset);
                    }
                    while (!c1066.mo5109()) {
                        byte b = c1066.readByte();
                        c1065.writeByte(37);
                        char[] cArr = f10128;
                        c1065.writeByte(cArr[((b & 255) >> 4) & 15]);
                        c1065.writeByte(cArr[b & 15]);
                    }
                } else {
                    c1065.m5153(iCodePointAt);
                }
            }
            i += java.lang.Character.charCount(iCodePointAt);
        }
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static p103.C2118 m7687(java.lang.String str) {
        return new p103.C2118.C2119().m7711(null, str).m7717();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static int m7688(java.lang.String str) {
        if (str.equals("http")) {
            return 80;
        }
        return str.equals("https") ? 443 : -1;
    }

    public boolean equals(@javax.annotation.Nullable java.lang.Object obj) {
        return (obj instanceof p103.C2118) && ((p103.C2118) obj).f10130.equals(this.f10130);
    }

    public int hashCode() {
        return this.f10130.hashCode();
    }

    public java.lang.String toString() {
        return this.f10130;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public java.lang.String m7689() {
        int iIndexOf = this.f10130.indexOf(47, this.f10134.length() + 3);
        java.lang.String str = this.f10130;
        return this.f10130.substring(iIndexOf, p011.C0866.m4459(str, iIndexOf, str.length(), "?#"));
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public java.lang.String m7690() {
        if (this.f10135 == null) {
            return null;
        }
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        m7678(sb, this.f10135);
        return sb.toString();
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public p103.C2118.C2119 m7691() {
        p103.C2118.C2119 c2119 = new p103.C2118.C2119();
        c2119.f10142 = this.f10134;
        c2119.f10139 = m7700();
        c2119.f10140 = m7698();
        c2119.f10144 = this.f10136;
        c2119.f10145 = this.f10137 != m7688(this.f10134) ? this.f10137 : -1;
        c2119.f10141.clear();
        c2119.f10141.addAll(m7694());
        c2119.m7721(m7703());
        c2119.f10138 = m7696();
        return c2119;
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public java.lang.String m7692() {
        return this.f10134;
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public int m7693() {
        return this.f10137;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public java.util.List<java.lang.String> m7694() {
        int iIndexOf = this.f10130.indexOf(47, this.f10134.length() + 3);
        java.lang.String str = this.f10130;
        int iM4459 = p011.C0866.m4459(str, iIndexOf, str.length(), "?#");
        java.util.ArrayList arrayList = new java.util.ArrayList();
        while (iIndexOf < iM4459) {
            int i = iIndexOf + 1;
            int iM4462 = p011.C0866.m4462(this.f10130, i, iM4459, '/');
            arrayList.add(this.f10130.substring(i, iM4462));
            iIndexOf = iM4462;
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean m7695() {
        return this.f10134.equals("https");
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public java.lang.String m7696() {
        if (this.f10129 == null) {
            return null;
        }
        return this.f10130.substring(this.f10130.indexOf(35) + 1);
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public java.net.URI m7697() {
        java.lang.String string = m7691().m7713().toString();
        try {
            return new java.net.URI(string);
        } catch (java.net.URISyntaxException e) {
            try {
                return java.net.URI.create(string.replaceAll("[\\u0000-\\u001F\\u007F-\\u009F\\p{javaWhitespace}]", ""));
            } catch (java.lang.Exception unused) {
                throw new java.lang.RuntimeException(e);
            }
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public java.lang.String m7698() {
        if (this.f10132.isEmpty()) {
            return "";
        }
        return this.f10130.substring(this.f10130.indexOf(58, this.f10134.length() + 3) + 1, this.f10130.indexOf(64));
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public final java.util.List<java.lang.String> m7699(java.util.List<java.lang.String> list, boolean z) {
        int size = list.size();
        java.util.ArrayList arrayList = new java.util.ArrayList(size);
        for (int i = 0; i < size; i++) {
            java.lang.String str = list.get(i);
            arrayList.add(str != null ? m7685(str, z) : null);
        }
        return java.util.Collections.unmodifiableList(arrayList);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public java.lang.String m7700() {
        if (this.f10131.isEmpty()) {
            return "";
        }
        int length = this.f10134.length() + 3;
        java.lang.String str = this.f10130;
        return this.f10130.substring(length, p011.C0866.m4459(str, length, str.length(), ":@"));
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public p103.C2118 m7701(java.lang.String str) {
        p103.C2118.C2119 c2119M7702 = m7702(str);
        if (c2119M7702 != null) {
            return c2119M7702.m7717();
        }
        return null;
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public p103.C2118.C2119 m7702(java.lang.String str) {
        try {
            return new p103.C2118.C2119().m7711(this, str);
        } catch (java.lang.IllegalArgumentException unused) {
            return null;
        }
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public java.lang.String m7703() {
        if (this.f10135 == null) {
            return null;
        }
        int iIndexOf = this.f10130.indexOf(63) + 1;
        java.lang.String str = this.f10130;
        return this.f10130.substring(iIndexOf, p011.C0866.m4462(str, iIndexOf, str.length(), '#'));
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public java.lang.String m7704() {
        return this.f10136;
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public java.lang.String m7705() {
        return m7702("/...").m7718("").m7724("").m7717().toString();
    }
}
