package p021;

/* JADX INFO: renamed from: ཝ.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1016 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.String f4605;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.lang.String f4606;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final java.lang.String f4607;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.String f4608;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final java.util.List<java.util.List<byte[]>> f4609;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final int f4610 = 0;

    public C1016(java.lang.String str, java.lang.String str2, java.lang.String str3, java.util.List<java.util.List<byte[]>> list) {
        this.f4608 = (java.lang.String) p132.C2588.m9306(str);
        this.f4605 = (java.lang.String) p132.C2588.m9306(str2);
        this.f4606 = (java.lang.String) p132.C2588.m9306(str3);
        this.f4609 = (java.util.List) p132.C2588.m9306(list);
        this.f4607 = m4948(str, str2, str3);
    }

    public java.lang.String toString() {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        sb.append("FontRequest {mProviderAuthority: " + this.f4608 + ", mProviderPackage: " + this.f4605 + ", mQuery: " + this.f4606 + ", mCertificates:");
        for (int i = 0; i < this.f4609.size(); i++) {
            sb.append(" [");
            java.util.List<byte[]> list = this.f4609.get(i);
            for (int i2 = 0; i2 < list.size(); i2++) {
                sb.append(" \"");
                sb.append(android.util.Base64.encodeToString(list.get(i2), 0));
                sb.append("\"");
            }
            sb.append(" ]");
        }
        sb.append("}");
        sb.append("mCertificatesArray: " + this.f4610);
        return sb.toString();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.util.List<java.util.List<byte[]>> m4945() {
        return this.f4609;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int m4946() {
        return this.f4610;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public java.lang.String m4947() {
        return this.f4605;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.String m4948(java.lang.String str, java.lang.String str2, java.lang.String str3) {
        return str + "-" + str2 + "-" + str3;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public java.lang.String m4949() {
        return this.f4606;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.lang.String m4950() {
        return this.f4607;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.lang.String m4951() {
        return this.f4608;
    }
}
