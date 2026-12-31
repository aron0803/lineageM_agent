package p103;

/* JADX INFO: renamed from: 㝨.ᐂ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2111 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.String f10114;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.lang.String f10115;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.String f10116;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    @javax.annotation.Nullable
    public final java.lang.String f10117;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final java.util.regex.Pattern f10113 = java.util.regex.Pattern.compile("([a-zA-Z0-9-!#$%&'*+.^_`{|}~]+)/([a-zA-Z0-9-!#$%&'*+.^_`{|}~]+)");

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final java.util.regex.Pattern f10112 = java.util.regex.Pattern.compile(";\\s*(?:([a-zA-Z0-9-!#$%&'*+.^_`{|}~]+)=(?:([a-zA-Z0-9-!#$%&'*+.^_`{|}~]+)|\"([^\"]*)\"))?");

    public C2111(java.lang.String str, java.lang.String str2, java.lang.String str3, @javax.annotation.Nullable java.lang.String str4) {
        this.f10116 = str;
        this.f10114 = str2;
        this.f10115 = str3;
        this.f10117 = str4;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p103.C2111 m7660(java.lang.String str) {
        java.util.regex.Matcher matcher = f10113.matcher(str);
        if (!matcher.lookingAt()) {
            throw new java.lang.IllegalArgumentException("No subtype found for: \"" + str + '\"');
        }
        java.lang.String strGroup = matcher.group(1);
        java.util.Locale locale = java.util.Locale.US;
        java.lang.String lowerCase = strGroup.toLowerCase(locale);
        java.lang.String lowerCase2 = matcher.group(2).toLowerCase(locale);
        java.util.regex.Matcher matcher2 = f10112.matcher(str);
        java.lang.String str2 = null;
        for (int iEnd = matcher.end(); iEnd < str.length(); iEnd = matcher2.end()) {
            matcher2.region(iEnd, str.length());
            if (!matcher2.lookingAt()) {
                throw new java.lang.IllegalArgumentException("Parameter is not formatted correctly: \"" + str.substring(iEnd) + "\" for: \"" + str + '\"');
            }
            java.lang.String strGroup2 = matcher2.group(1);
            if (strGroup2 != null && strGroup2.equalsIgnoreCase("charset")) {
                java.lang.String strGroup3 = matcher2.group(2);
                if (strGroup3 == null) {
                    strGroup3 = matcher2.group(3);
                } else if (strGroup3.startsWith("'") && strGroup3.endsWith("'") && strGroup3.length() > 2) {
                    strGroup3 = strGroup3.substring(1, strGroup3.length() - 1);
                }
                if (str2 != null && !strGroup3.equalsIgnoreCase(str2)) {
                    throw new java.lang.IllegalArgumentException("Multiple charsets defined: \"" + str2 + "\" and: \"" + strGroup3 + "\" for: \"" + str + '\"');
                }
                str2 = strGroup3;
            }
        }
        return new p103.C2111(str, lowerCase, lowerCase2, str2);
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static p103.C2111 m7661(java.lang.String str) {
        try {
            return m7660(str);
        } catch (java.lang.IllegalArgumentException unused) {
            return null;
        }
    }

    public boolean equals(@javax.annotation.Nullable java.lang.Object obj) {
        return (obj instanceof p103.C2111) && ((p103.C2111) obj).f10116.equals(this.f10116);
    }

    public int hashCode() {
        return this.f10116.hashCode();
    }

    public java.lang.String toString() {
        return this.f10116;
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.nio.charset.Charset m7662(@javax.annotation.Nullable java.nio.charset.Charset charset) {
        try {
            java.lang.String str = this.f10117;
            return str != null ? java.nio.charset.Charset.forName(str) : charset;
        } catch (java.lang.IllegalArgumentException unused) {
            return charset;
        }
    }
}
