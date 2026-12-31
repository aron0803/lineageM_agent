package p122;

/* JADX INFO: renamed from: 㶮.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2529 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final int f11086;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.lang.String f11087;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p103.EnumC2152 f11088;

    public C2529(p103.EnumC2152 enumC2152, int i, java.lang.String str) {
        this.f11088 = enumC2152;
        this.f11086 = i;
        this.f11087 = str;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static p122.C2529 m9060(java.lang.String str) throws java.net.ProtocolException {
        p103.EnumC2152 enumC2152;
        int i;
        java.lang.String strSubstring;
        if (str.startsWith("HTTP/1.")) {
            i = 9;
            if (str.length() < 9 || str.charAt(8) != ' ') {
                throw new java.net.ProtocolException("Unexpected status line: " + str);
            }
            int iCharAt = str.charAt(7) - '0';
            if (iCharAt == 0) {
                enumC2152 = p103.EnumC2152.HTTP_1_0;
            } else {
                if (iCharAt != 1) {
                    throw new java.net.ProtocolException("Unexpected status line: " + str);
                }
                enumC2152 = p103.EnumC2152.HTTP_1_1;
            }
        } else {
            if (!str.startsWith("ICY ")) {
                throw new java.net.ProtocolException("Unexpected status line: " + str);
            }
            enumC2152 = p103.EnumC2152.HTTP_1_0;
            i = 4;
        }
        int i2 = i + 3;
        if (str.length() < i2) {
            throw new java.net.ProtocolException("Unexpected status line: " + str);
        }
        try {
            int i3 = java.lang.Integer.parseInt(str.substring(i, i2));
            if (str.length() <= i2) {
                strSubstring = "";
            } else {
                if (str.charAt(i2) != ' ') {
                    throw new java.net.ProtocolException("Unexpected status line: " + str);
                }
                strSubstring = str.substring(i + 4);
            }
            return new p122.C2529(enumC2152, i3, strSubstring);
        } catch (java.lang.NumberFormatException unused) {
            throw new java.net.ProtocolException("Unexpected status line: " + str);
        }
    }

    public java.lang.String toString() {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        sb.append(this.f11088 == p103.EnumC2152.HTTP_1_0 ? "HTTP/1.0" : "HTTP/1.1");
        sb.append(' ');
        sb.append(this.f11086);
        if (this.f11087 != null) {
            sb.append(' ');
            sb.append(this.f11087);
        }
        return sb.toString();
    }
}
