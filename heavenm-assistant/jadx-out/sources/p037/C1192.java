package p037;

/* JADX INFO: renamed from: ᓨ.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1192 implements javax.net.ssl.HostnameVerifier {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final p037.C1192 f5129 = new p037.C1192();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.util.List<java.lang.String> m5656(java.security.cert.X509Certificate x509Certificate, int i) {
        java.lang.Integer num;
        java.lang.String str;
        java.util.ArrayList arrayList = new java.util.ArrayList();
        try {
            java.util.Collection<java.util.List<?>> subjectAlternativeNames = x509Certificate.getSubjectAlternativeNames();
            if (subjectAlternativeNames == null) {
                return java.util.Collections.EMPTY_LIST;
            }
            for (java.util.List<?> list : subjectAlternativeNames) {
                if (list != null && list.size() >= 2 && (num = (java.lang.Integer) list.get(0)) != null && num.intValue() == i && (str = (java.lang.String) list.get(1)) != null) {
                    arrayList.add(str);
                }
            }
            return arrayList;
        } catch (java.security.cert.CertificateParsingException unused) {
            return java.util.Collections.EMPTY_LIST;
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.util.List<java.lang.String> m5657(java.security.cert.X509Certificate x509Certificate) {
        java.util.List<java.lang.String> listM5656 = m5656(x509Certificate, 7);
        java.util.List<java.lang.String> listM5657 = m5656(x509Certificate, 2);
        java.util.ArrayList arrayList = new java.util.ArrayList(listM5656.size() + listM5657.size());
        arrayList.addAll(listM5656);
        arrayList.addAll(listM5657);
        return arrayList;
    }

    @Override // javax.net.ssl.HostnameVerifier
    public boolean verify(java.lang.String str, javax.net.ssl.SSLSession sSLSession) {
        try {
            return m5658(str, (java.security.cert.X509Certificate) sSLSession.getPeerCertificates()[0]);
        } catch (javax.net.ssl.SSLException unused) {
            return false;
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public boolean m5658(java.lang.String str, java.security.cert.X509Certificate x509Certificate) {
        return p011.C0866.m4458(str) ? m5659(str, x509Certificate) : m5661(str, x509Certificate);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final boolean m5659(java.lang.String str, java.security.cert.X509Certificate x509Certificate) {
        java.util.List<java.lang.String> listM5656 = m5656(x509Certificate, 7);
        int size = listM5656.size();
        for (int i = 0; i < size; i++) {
            if (str.equalsIgnoreCase(listM5656.get(i))) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean m5660(java.lang.String str, java.lang.String str2) {
        if (str != null && str.length() != 0 && !str.startsWith(".") && !str.endsWith("..") && str2 != null && str2.length() != 0 && !str2.startsWith(".") && !str2.endsWith("..")) {
            if (!str.endsWith(".")) {
                str = str + '.';
            }
            if (!str2.endsWith(".")) {
                str2 = str2 + '.';
            }
            java.lang.String lowerCase = str2.toLowerCase(java.util.Locale.US);
            if (!lowerCase.contains("*")) {
                return str.equals(lowerCase);
            }
            if (!lowerCase.startsWith("*.") || lowerCase.indexOf(42, 1) != -1 || str.length() < lowerCase.length() || "*.".equals(lowerCase)) {
                return false;
            }
            java.lang.String strSubstring = lowerCase.substring(1);
            if (!str.endsWith(strSubstring)) {
                return false;
            }
            int length = str.length() - strSubstring.length();
            return length <= 0 || str.lastIndexOf(46, length - 1) == -1;
        }
        return false;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final boolean m5661(java.lang.String str, java.security.cert.X509Certificate x509Certificate) {
        java.lang.String lowerCase = str.toLowerCase(java.util.Locale.US);
        java.util.Iterator<java.lang.String> it = m5656(x509Certificate, 2).iterator();
        while (it.hasNext()) {
            if (m5660(lowerCase, it.next())) {
                return true;
            }
        }
        return false;
    }
}
