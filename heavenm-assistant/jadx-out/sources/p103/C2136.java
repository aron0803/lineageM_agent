package p103;

/* JADX INFO: renamed from: 㝨.㬸, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2136 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.String[] f10183;

    /* JADX INFO: renamed from: 㝨.㬸$Ⲩ, reason: contains not printable characters */
    public static final class C2137 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.util.List<java.lang.String> f10184 = new java.util.ArrayList(20);

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p103.C2136.C2137 m7785(java.lang.String str) {
            int iIndexOf = str.indexOf(":", 1);
            if (iIndexOf != -1) {
                return m7786(str.substring(0, iIndexOf), str.substring(iIndexOf + 1));
            }
            return str.startsWith(":") ? m7786("", str.substring(1)) : m7786("", str);
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p103.C2136.C2137 m7786(java.lang.String str, java.lang.String str2) {
            this.f10184.add(str);
            this.f10184.add(str2.trim());
            return this;
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public p103.C2136.C2137 m7787(java.lang.String str, java.lang.String str2) {
            p103.C2136.m7776(str);
            p103.C2136.m7775(str2, str);
            m7790(str);
            m7786(str, str2);
            return this;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public p103.C2136.C2137 m7788(java.lang.String str, java.lang.String str2) {
            p103.C2136.m7776(str);
            p103.C2136.m7775(str2, str);
            return m7786(str, str2);
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public p103.C2136 m7789() {
            return new p103.C2136(this);
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public p103.C2136.C2137 m7790(java.lang.String str) {
            int i = 0;
            while (i < this.f10184.size()) {
                if (str.equalsIgnoreCase(this.f10184.get(i))) {
                    this.f10184.remove(i);
                    this.f10184.remove(i);
                    i -= 2;
                }
                i += 2;
            }
            return this;
        }
    }

    public C2136(p103.C2136.C2137 c2137) {
        java.util.List<java.lang.String> list = c2137.f10184;
        this.f10183 = (java.lang.String[]) list.toArray(new java.lang.String[list.size()]);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m7775(java.lang.String str, java.lang.String str2) {
        if (str == null) {
            throw new java.lang.NullPointerException("value for name " + str2 + " == null");
        }
        int length = str.length();
        for (int i = 0; i < length; i++) {
            char cCharAt = str.charAt(i);
            if ((cCharAt <= 31 && cCharAt != '\t') || cCharAt >= 127) {
                throw new java.lang.IllegalArgumentException(p011.C0866.m4483("Unexpected char %#04x at %d in %s value: %s", java.lang.Integer.valueOf(cCharAt), java.lang.Integer.valueOf(i), str2, str));
            }
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m7776(java.lang.String str) {
        if (str == null) {
            throw new java.lang.NullPointerException("name == null");
        }
        if (str.isEmpty()) {
            throw new java.lang.IllegalArgumentException("name is empty");
        }
        int length = str.length();
        for (int i = 0; i < length; i++) {
            char cCharAt = str.charAt(i);
            if (cCharAt <= ' ' || cCharAt >= 127) {
                throw new java.lang.IllegalArgumentException(p011.C0866.m4483("Unexpected char %#04x at %d in header name: %s", java.lang.Integer.valueOf(cCharAt), java.lang.Integer.valueOf(i), str));
            }
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static p103.C2136 m7777(java.lang.String... strArr) {
        if (strArr == null) {
            throw new java.lang.NullPointerException("namesAndValues == null");
        }
        if (strArr.length % 2 != 0) {
            throw new java.lang.IllegalArgumentException("Expected alternating header names and values");
        }
        java.lang.String[] strArr2 = (java.lang.String[]) strArr.clone();
        for (int i = 0; i < strArr2.length; i++) {
            java.lang.String str = strArr2[i];
            if (str == null) {
                throw new java.lang.IllegalArgumentException("Headers cannot be null");
            }
            strArr2[i] = str.trim();
        }
        for (int i2 = 0; i2 < strArr2.length; i2 += 2) {
            java.lang.String str2 = strArr2[i2];
            java.lang.String str3 = strArr2[i2 + 1];
            m7776(str2);
            m7775(str3, str2);
        }
        return new p103.C2136(strArr2);
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.lang.String m7778(java.lang.String[] strArr, java.lang.String str) {
        for (int length = strArr.length - 2; length >= 0; length -= 2) {
            if (str.equalsIgnoreCase(strArr[length])) {
                return strArr[length + 1];
            }
        }
        return null;
    }

    public boolean equals(@javax.annotation.Nullable java.lang.Object obj) {
        return (obj instanceof p103.C2136) && java.util.Arrays.equals(((p103.C2136) obj).f10183, this.f10183);
    }

    public int hashCode() {
        return java.util.Arrays.hashCode(this.f10183);
    }

    public java.lang.String toString() {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        int iM7779 = m7779();
        for (int i = 0; i < iM7779; i++) {
            sb.append(m7784(i));
            sb.append(": ");
            sb.append(m7780(i));
            sb.append("\n");
        }
        return sb.toString();
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int m7779() {
        return this.f10183.length / 2;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public java.lang.String m7780(int i) {
        return this.f10183[(i * 2) + 1];
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.lang.String m7781(java.lang.String str) {
        return m7778(this.f10183, str);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p103.C2136.C2137 m7782() {
        p103.C2136.C2137 c2137 = new p103.C2136.C2137();
        java.util.Collections.addAll(c2137.f10184, this.f10183);
        return c2137;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public java.util.List<java.lang.String> m7783(java.lang.String str) {
        int iM7779 = m7779();
        java.util.ArrayList arrayList = null;
        for (int i = 0; i < iM7779; i++) {
            if (str.equalsIgnoreCase(m7784(i))) {
                if (arrayList == null) {
                    arrayList = new java.util.ArrayList(2);
                }
                arrayList.add(m7780(i));
            }
        }
        return arrayList != null ? java.util.Collections.unmodifiableList(arrayList) : java.util.Collections.EMPTY_LIST;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.lang.String m7784(int i) {
        return this.f10183[i * 2];
    }

    public C2136(java.lang.String[] strArr) {
        this.f10183 = strArr;
    }
}
