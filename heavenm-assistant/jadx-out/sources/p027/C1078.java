package p027;

/* JADX INFO: renamed from: ኵ.㿊, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1078 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.util.logging.Logger f4779 = java.util.logging.Logger.getLogger(p027.C1078.class.getName());

    /* JADX INFO: renamed from: ኵ.㿊$ᡋ, reason: contains not printable characters */
    public class C1079 implements p027.InterfaceC1072 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ p027.C1074 f4780;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ java.io.InputStream f4781;

        public C1079(p027.C1074 c1074, java.io.InputStream inputStream) {
            this.f4780 = c1074;
            this.f4781 = inputStream;
        }

        @Override // p027.InterfaceC1072, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws java.io.IOException {
            this.f4781.close();
        }

        public java.lang.String toString() {
            return "source(" + this.f4781 + ")";
        }

        @Override // p027.InterfaceC1072
        /* JADX INFO: renamed from: ᡋ */
        public p027.C1074 mo4333() {
            return this.f4780;
        }

        @Override // p027.InterfaceC1072
        /* JADX INFO: renamed from: 㷘 */
        public long mo4334(p027.C1065 c1065, long j) throws java.io.IOException {
            if (j < 0) {
                throw new java.lang.IllegalArgumentException("byteCount < 0: " + j);
            }
            if (j == 0) {
                return 0L;
            }
            try {
                this.f4780.mo5118();
                p027.C1058 c1058M5145 = c1065.m5145(1);
                int i = this.f4781.read(c1058M5145.f4736, c1058M5145.f4734, (int) java.lang.Math.min(j, 8192 - c1058M5145.f4734));
                if (i == -1) {
                    return -1L;
                }
                c1058M5145.f4734 += i;
                long j2 = i;
                c1065.f4754 += j2;
                return j2;
            } catch (java.lang.AssertionError e) {
                if (p027.C1078.m5189(e)) {
                    throw new java.io.IOException(e);
                }
                throw e;
            }
        }
    }

    /* JADX INFO: renamed from: ኵ.㿊$ⰼ, reason: contains not printable characters */
    public class C1080 extends p027.C1067 {

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public final /* synthetic */ java.net.Socket f4782;

        public C1080(java.net.Socket socket) {
            this.f4782 = socket;
        }

        @Override // p027.C1067
        /* JADX INFO: renamed from: ᔫ */
        public java.io.IOException mo5177(@javax.annotation.Nullable java.io.IOException iOException) {
            java.net.SocketTimeoutException socketTimeoutException = new java.net.SocketTimeoutException("timeout");
            if (iOException != null) {
                socketTimeoutException.initCause(iOException);
            }
            return socketTimeoutException;
        }

        @Override // p027.C1067
        /* JADX INFO: renamed from: 㧷 */
        public void mo5026() {
            try {
                this.f4782.close();
            } catch (java.lang.AssertionError e) {
                if (!p027.C1078.m5189(e)) {
                    throw e;
                }
                p027.C1078.f4779.log(java.util.logging.Level.WARNING, "Failed to close timed out socket " + this.f4782, (java.lang.Throwable) e);
            } catch (java.lang.Exception e2) {
                p027.C1078.f4779.log(java.util.logging.Level.WARNING, "Failed to close timed out socket " + this.f4782, (java.lang.Throwable) e2);
            }
        }
    }

    /* JADX INFO: renamed from: ኵ.㿊$Ⲩ, reason: contains not printable characters */
    public class C1081 implements p027.InterfaceC1071 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ p027.C1074 f4783;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ java.io.OutputStream f4784;

        public C1081(p027.C1074 c1074, java.io.OutputStream outputStream) {
            this.f4783 = c1074;
            this.f4784 = outputStream;
        }

        @Override // p027.InterfaceC1071, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws java.io.IOException {
            this.f4784.close();
        }

        @Override // p027.InterfaceC1071, java.io.Flushable
        public void flush() throws java.io.IOException {
            this.f4784.flush();
        }

        public java.lang.String toString() {
            return "sink(" + this.f4784 + ")";
        }

        @Override // p027.InterfaceC1071
        /* JADX INFO: renamed from: ᔫ */
        public void mo4335(p027.C1065 c1065, long j) throws java.io.IOException {
            p027.C1064.m5131(c1065.f4754, 0L, j);
            while (j > 0) {
                this.f4783.mo5118();
                p027.C1058 c1058 = c1065.f4753;
                int iMin = (int) java.lang.Math.min(j, c1058.f4734 - c1058.f4733);
                this.f4784.write(c1058.f4736, c1058.f4733, iMin);
                int i = c1058.f4733 + iMin;
                c1058.f4733 = i;
                long j2 = iMin;
                j -= j2;
                c1065.f4754 -= j2;
                if (i == c1058.f4734) {
                    c1065.f4753 = c1058.m5079();
                    p027.C1082.m5198(c1058);
                }
            }
        }

        @Override // p027.InterfaceC1071
        /* JADX INFO: renamed from: ᡋ */
        public p027.C1074 mo4336() {
            return this.f4783;
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static p027.InterfaceC1072 m5186(java.io.InputStream inputStream) {
        return m5187(inputStream, new p027.C1074());
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static p027.InterfaceC1072 m5187(java.io.InputStream inputStream, p027.C1074 c1074) {
        if (inputStream == null) {
            throw new java.lang.IllegalArgumentException("in == null");
        }
        if (c1074 != null) {
            return new p027.C1078.C1079(c1074, inputStream);
        }
        throw new java.lang.IllegalArgumentException("timeout == null");
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p027.InterfaceC1085 m5188(p027.InterfaceC1072 interfaceC1072) {
        return new p027.C1060(interfaceC1072);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static boolean m5189(java.lang.AssertionError assertionError) {
        return (assertionError.getCause() == null || assertionError.getMessage() == null || !assertionError.getMessage().contains("getsockname failed")) ? false : true;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static p027.InterfaceC1071 m5190(java.io.OutputStream outputStream, p027.C1074 c1074) {
        if (outputStream == null) {
            throw new java.lang.IllegalArgumentException("out == null");
        }
        if (c1074 != null) {
            return new p027.C1078.C1081(c1074, outputStream);
        }
        throw new java.lang.IllegalArgumentException("timeout == null");
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static p027.InterfaceC1077 m5191(p027.InterfaceC1071 interfaceC1071) {
        return new p027.C1062(interfaceC1071);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static p027.InterfaceC1071 m5192(java.net.Socket socket) throws java.io.IOException {
        if (socket == null) {
            throw new java.lang.IllegalArgumentException("socket == null");
        }
        if (socket.getOutputStream() == null) {
            throw new java.io.IOException("socket's output stream == null");
        }
        p027.C1067 c1067M5193 = m5193(socket);
        return c1067M5193.m5176(m5190(socket.getOutputStream(), c1067M5193));
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static p027.C1067 m5193(java.net.Socket socket) {
        return new p027.C1078.C1080(socket);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static p027.InterfaceC1071 m5194(java.io.File file) {
        if (file != null) {
            return m5196(new java.io.FileOutputStream(file));
        }
        throw new java.lang.IllegalArgumentException("file == null");
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static p027.InterfaceC1072 m5195(java.net.Socket socket) throws java.io.IOException {
        if (socket == null) {
            throw new java.lang.IllegalArgumentException("socket == null");
        }
        if (socket.getInputStream() == null) {
            throw new java.io.IOException("socket's input stream == null");
        }
        p027.C1067 c1067M5193 = m5193(socket);
        return c1067M5193.m5179(m5187(socket.getInputStream(), c1067M5193));
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static p027.InterfaceC1071 m5196(java.io.OutputStream outputStream) {
        return m5190(outputStream, new p027.C1074());
    }
}
