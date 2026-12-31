package p122;

/* JADX INFO: renamed from: 㶮.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2533 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final p027.C1066 f11094 = p027.C1066.m5167("\"\\");

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final p027.C1066 f11093 = p027.C1066.m5167("\t ,=");

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static long m9069(java.lang.String str) {
        if (str == null) {
            return -1L;
        }
        try {
            return java.lang.Long.parseLong(str);
        } catch (java.lang.NumberFormatException unused) {
            return -1L;
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static long m9070(p103.C2146 c2146) {
        return m9073(c2146.m7849());
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static boolean m9071(p103.C2146 c2146) {
        if (c2146.m7847().m7645().equals("HEAD")) {
            return false;
        }
        int iM7843 = c2146.m7843();
        return (((iM7843 >= 100 && iM7843 < 200) || iM7843 == 204 || iM7843 == 304) && m9070(c2146) == -1 && !"chunked".equalsIgnoreCase(c2146.m7839("Transfer-Encoding"))) ? false : true;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static int m9072(java.lang.String str, int i, java.lang.String str2) {
        while (i < str.length() && str2.indexOf(str.charAt(i)) == -1) {
            i++;
        }
        return i;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static long m9073(p103.C2136 c2136) {
        return m9069(c2136.m7781("Content-Length"));
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static int m9074(java.lang.String str, int i) {
        char cCharAt;
        while (i < str.length() && ((cCharAt = str.charAt(i)) == ' ' || cCharAt == '\t')) {
            i++;
        }
        return i;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static int m9075(java.lang.String str, int i) {
        try {
            long j = java.lang.Long.parseLong(str);
            if (j > 2147483647L) {
                return Integer.MAX_VALUE;
            }
            if (j < 0) {
                return 0;
            }
            return (int) j;
        } catch (java.lang.NumberFormatException unused) {
            return i;
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static void m9076(p103.InterfaceC2150 interfaceC2150, p103.C2118 c2118, p103.C2136 c2136) {
        if (interfaceC2150 == p103.InterfaceC2150.f10271) {
            return;
        }
        java.util.List<p103.C2145> listM7831 = p103.C2145.m7831(c2118, c2136);
        if (listM7831.isEmpty()) {
            return;
        }
        interfaceC2150.mo7870(c2118, listM7831);
    }
}
