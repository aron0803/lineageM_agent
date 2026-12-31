package p037;

/* JADX INFO: renamed from: ᓨ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1191 extends p037.AbstractC1190 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p037.InterfaceC1193 f5128;

    public C1191(p037.InterfaceC1193 interfaceC1193) {
        this.f5128 = interfaceC1193;
    }

    public boolean equals(java.lang.Object obj) {
        if (obj == this) {
            return true;
        }
        return (obj instanceof p037.C1191) && ((p037.C1191) obj).f5128.equals(this.f5128);
    }

    public int hashCode() {
        return this.f5128.hashCode();
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final boolean m5655(java.security.cert.X509Certificate x509Certificate, java.security.cert.X509Certificate x509Certificate2) {
        if (!x509Certificate.getIssuerDN().equals(x509Certificate2.getSubjectDN())) {
            return false;
        }
        try {
            x509Certificate.verify(x509Certificate2.getPublicKey());
            return true;
        } catch (java.security.GeneralSecurityException unused) {
            return false;
        }
    }

    @Override // p037.AbstractC1190
    /* JADX INFO: renamed from: Ⲩ */
    public java.util.List<java.security.cert.Certificate> mo5546(java.util.List<java.security.cert.Certificate> list, java.lang.String str) throws javax.net.ssl.SSLPeerUnverifiedException {
        java.security.cert.X509Certificate x509Certificate;
        java.util.ArrayDeque arrayDeque = new java.util.ArrayDeque(list);
        java.util.ArrayList arrayList = new java.util.ArrayList();
        arrayList.add((java.security.cert.Certificate) arrayDeque.removeFirst());
        boolean z = false;
        for (int i = 0; i < 9; i++) {
            java.security.cert.X509Certificate x509Certificate2 = (java.security.cert.X509Certificate) arrayList.get(arrayList.size() - 1);
            java.security.cert.X509Certificate x509CertificateMo5545 = this.f5128.mo5545(x509Certificate2);
            if (x509CertificateMo5545 != null) {
                if (arrayList.size() > 1 || !x509Certificate2.equals(x509CertificateMo5545)) {
                    arrayList.add(x509CertificateMo5545);
                }
                if (m5655(x509CertificateMo5545, x509CertificateMo5545)) {
                    return arrayList;
                }
                z = true;
            } else {
                java.util.Iterator it = arrayDeque.iterator();
                do {
                    if (!it.hasNext()) {
                        if (!z) {
                            throw new javax.net.ssl.SSLPeerUnverifiedException("Failed to find a trusted cert that signed " + x509Certificate2);
                        }
                        return arrayList;
                    }
                    x509Certificate = (java.security.cert.X509Certificate) it.next();
                } while (!m5655(x509Certificate2, x509Certificate));
                it.remove();
                arrayList.add(x509Certificate);
            }
        }
        throw new javax.net.ssl.SSLPeerUnverifiedException("Certificate chain too long: " + arrayList);
    }
}
