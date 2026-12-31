package p103;

/* JADX INFO: renamed from: 㝨.㨒, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC2133 implements java.io.Closeable {

    /* JADX INFO: renamed from: 㝨.㨒$Ⲩ, reason: contains not printable characters */
    public class C2134 extends p103.AbstractC2133 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ p103.C2111 f10180;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ long f10181;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ p027.InterfaceC1085 f10182;

        public C2134(p103.C2111 c2111, long j, p027.InterfaceC1085 interfaceC1085) {
            this.f10180 = c2111;
            this.f10181 = j;
            this.f10182 = interfaceC1085;
        }

        @Override // p103.AbstractC2133
        @javax.annotation.Nullable
        /* JADX INFO: renamed from: խ */
        public p103.C2111 mo7770() {
            return this.f10180;
        }

        @Override // p103.AbstractC2133
        /* JADX INFO: renamed from: ᐂ */
        public long mo7772() {
            return this.f10181;
        }

        @Override // p103.AbstractC2133
        /* JADX INFO: renamed from: 㾾 */
        public p027.InterfaceC1085 mo7774() {
            return this.f10182;
        }
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public static p103.AbstractC2133 m7767(@javax.annotation.Nullable p103.C2111 c2111, long j, p027.InterfaceC1085 interfaceC1085) {
        if (interfaceC1085 != null) {
            return new p103.AbstractC2133.C2134(c2111, j, interfaceC1085);
        }
        throw new java.lang.NullPointerException("source == null");
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static /* synthetic */ void m7768(java.lang.Throwable th, java.lang.AutoCloseable autoCloseable) throws java.lang.Exception {
        if (th == null) {
            p103.C2140.m7804(autoCloseable);
            return;
        }
        try {
            p103.C2140.m7804(autoCloseable);
        } catch (java.lang.Throwable th2) {
            th.addSuppressed(th2);
        }
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public static p103.AbstractC2133 m7769(@javax.annotation.Nullable p103.C2111 c2111, byte[] bArr) {
        return m7767(c2111, bArr.length, new p027.C1065().write(bArr));
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        p011.C0866.m4475(mo7774());
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public abstract p103.C2111 mo7770();

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public final java.lang.String m7771() throws java.lang.Exception {
        p027.InterfaceC1085 interfaceC1085Mo7774 = mo7774();
        try {
            java.lang.String strMo5102 = interfaceC1085Mo7774.mo5102(p011.C0866.m4466(interfaceC1085Mo7774, m7773()));
            m7768(null, interfaceC1085Mo7774);
            return strMo5102;
        } catch (java.lang.Throwable th) {
            try {
                throw th;
            } catch (java.lang.Throwable th2) {
                if (interfaceC1085Mo7774 != null) {
                    m7768(th, interfaceC1085Mo7774);
                }
                throw th2;
            }
        }
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public abstract long mo7772();

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public final java.nio.charset.Charset m7773() {
        p103.C2111 c2111Mo7770 = mo7770();
        return c2111Mo7770 != null ? c2111Mo7770.m7662(java.nio.charset.StandardCharsets.UTF_8) : java.nio.charset.StandardCharsets.UTF_8;
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public abstract p027.InterfaceC1085 mo7774();
}
