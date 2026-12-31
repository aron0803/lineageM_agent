package p103;

/* JADX INFO: renamed from: 㝨.ܓ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public interface InterfaceC2104 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final p103.InterfaceC2104 f10092 = new p103.InterfaceC2104() { // from class: 㝨.ᔫ
        @Override // p103.InterfaceC2104
        /* JADX INFO: renamed from: Ⲩ */
        public final java.util.List mo7616(java.lang.String str) {
            return p103.InterfaceC2104.m7615(str);
        }
    };

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    static /* synthetic */ java.util.List m7615(java.lang.String str) throws java.net.UnknownHostException {
        if (str == null) {
            throw new java.net.UnknownHostException("hostname == null");
        }
        try {
            return java.util.Arrays.asList(java.net.InetAddress.getAllByName(str));
        } catch (java.lang.NullPointerException e) {
            java.net.UnknownHostException unknownHostException = new java.net.UnknownHostException("Broken system behaviour for dns lookup of " + str);
            unknownHostException.initCause(e);
            throw unknownHostException;
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    java.util.List<java.net.InetAddress> mo7616(java.lang.String str);
}
