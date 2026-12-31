package p145;

/* JADX INFO: renamed from: 䊋.䅮, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2787 extends java.lang.IllegalArgumentException {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final java.lang.Number f11882;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public java.lang.String f11883;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p145.AbstractC2783 f11884;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p145.AbstractC2770 f11885;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final java.lang.String f11886;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final java.lang.Number f11887;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final java.lang.String f11888;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final java.lang.Number f11889;

    public C2787(p145.AbstractC2783 abstractC2783, java.lang.Number number, java.lang.Number number2, java.lang.Number number3) {
        super(m9897(abstractC2783.m9895(), number, number2, number3, null));
        this.f11884 = abstractC2783;
        this.f11885 = null;
        this.f11888 = abstractC2783.m9895();
        this.f11889 = number;
        this.f11886 = null;
        this.f11887 = number2;
        this.f11882 = number3;
        this.f11883 = super.getMessage();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.lang.String m9896(java.lang.String str, java.lang.String str2) {
        java.lang.StringBuffer stringBuffer = new java.lang.StringBuffer();
        stringBuffer.append("Value ");
        if (str2 == null) {
            stringBuffer.append("null");
        } else {
            stringBuffer.append('\"');
            stringBuffer.append(str2);
            stringBuffer.append('\"');
        }
        stringBuffer.append(" for ");
        stringBuffer.append(str);
        stringBuffer.append(' ');
        stringBuffer.append("is not supported");
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.String m9897(java.lang.String str, java.lang.Number number, java.lang.Number number2, java.lang.Number number3, java.lang.String str2) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        sb.append("Value ");
        sb.append(number);
        sb.append(" for ");
        sb.append(str);
        sb.append(' ');
        if (number2 == null) {
            if (number3 == null) {
                sb.append("is not supported");
            } else {
                sb.append("must not be larger than ");
                sb.append(number3);
            }
        } else if (number3 == null) {
            sb.append("must not be smaller than ");
            sb.append(number2);
        } else {
            sb.append("must be in the range [");
            sb.append(number2);
            sb.append(',');
            sb.append(number3);
            sb.append(']');
        }
        if (str2 != null) {
            sb.append(": ");
            sb.append(str2);
        }
        return sb.toString();
    }

    @Override // java.lang.Throwable
    public java.lang.String getMessage() {
        return this.f11883;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m9898(java.lang.String str) {
        if (this.f11883 == null) {
            this.f11883 = str;
            return;
        }
        if (str != null) {
            this.f11883 = str + ": " + this.f11883;
        }
    }

    public C2787(p145.AbstractC2783 abstractC2783, java.lang.Number number, java.lang.String str) {
        super(m9897(abstractC2783.m9895(), number, null, null, str));
        this.f11884 = abstractC2783;
        this.f11885 = null;
        this.f11888 = abstractC2783.m9895();
        this.f11889 = number;
        this.f11886 = null;
        this.f11887 = null;
        this.f11882 = null;
        this.f11883 = super.getMessage();
    }

    public C2787(p145.AbstractC2783 abstractC2783, java.lang.String str) {
        super(m9896(abstractC2783.m9895(), str));
        this.f11884 = abstractC2783;
        this.f11885 = null;
        this.f11888 = abstractC2783.m9895();
        this.f11886 = str;
        this.f11889 = null;
        this.f11887 = null;
        this.f11882 = null;
        this.f11883 = super.getMessage();
    }
}
