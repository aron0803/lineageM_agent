package p046;

/* JADX INFO: renamed from: ᛸ.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1261 implements java.io.Closeable {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final java.util.logging.Logger f6074 = java.util.logging.Logger.getLogger(p046.C1299.class.getName());

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p027.InterfaceC1085 f6075;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p046.C1261.C1263 f6076;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final boolean f6077;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p046.C1292.C1294 f6078;

    /* JADX INFO: renamed from: ᛸ.Խ$ᡋ, reason: contains not printable characters */
    public interface InterfaceC1262 {
        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        void mo5859(int i, p046.EnumC1269 enumC1269);

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        void mo5860(int i, long j);

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        void mo5861();

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        void mo5862(boolean z, int i, int i2);

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        void mo5863(int i, int i2, int i3, boolean z);

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        void mo5864(boolean z, p046.C1298 c1298);

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        void mo5865(boolean z, int i, int i2, java.util.List<p046.C1270> list);

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        void mo5866(boolean z, int i, p027.InterfaceC1085 interfaceC1085, int i2);

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        void mo5867(int i, int i2, java.util.List<p046.C1270> list);

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        void mo5868(int i, p046.EnumC1269 enumC1269, p027.C1066 c1066);
    }

    public C1261(p027.InterfaceC1085 interfaceC1085, boolean z) {
        this.f6075 = interfaceC1085;
        this.f6077 = z;
        p046.C1261.C1263 c1263 = new p046.C1261.C1263(interfaceC1085);
        this.f6076 = c1263;
        this.f6078 = new p046.C1292.C1294(4096, c1263);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static int m5844(int i, byte b, short s) throws java.io.IOException {
        if ((b & 8) != 0) {
            i--;
        }
        if (s <= i) {
            return (short) (i - s);
        }
        throw p046.C1299.m6002("PROTOCOL_ERROR padding %s > remaining length %s", java.lang.Short.valueOf(s), java.lang.Integer.valueOf(i));
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public static int m5845(p027.InterfaceC1085 interfaceC1085) {
        return (interfaceC1085.readByte() & 255) | ((interfaceC1085.readByte() & 255) << 16) | ((interfaceC1085.readByte() & 255) << 8);
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        this.f6075.close();
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final void m5846(p046.C1261.InterfaceC1262 interfaceC1262, int i, byte b, int i2) throws java.io.IOException {
        if (i < 8) {
            throw p046.C1299.m6002("TYPE_GOAWAY length < 8: %s", java.lang.Integer.valueOf(i));
        }
        if (i2 != 0) {
            throw p046.C1299.m6002("TYPE_GOAWAY streamId != 0", new java.lang.Object[0]);
        }
        int i3 = this.f6075.readInt();
        int i4 = this.f6075.readInt();
        int i5 = i - 8;
        p046.EnumC1269 enumC1269M5893 = p046.EnumC1269.m5893(i4);
        if (enumC1269M5893 == null) {
            throw p046.C1299.m6002("TYPE_GOAWAY unexpected error code: %d", java.lang.Integer.valueOf(i4));
        }
        p027.C1066 c1066Mo5114 = p027.C1066.f4755;
        if (i5 > 0) {
            c1066Mo5114 = this.f6075.mo5114(i5);
        }
        interfaceC1262.mo5868(i3, enumC1269M5893, c1066Mo5114);
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final void m5847(p046.C1261.InterfaceC1262 interfaceC1262, int i, byte b, int i2) throws java.io.IOException {
        if (i2 == 0) {
            throw p046.C1299.m6002("PROTOCOL_ERROR: TYPE_DATA streamId == 0", new java.lang.Object[0]);
        }
        boolean z = (b & 1) != 0;
        if ((b & 32) != 0) {
            throw p046.C1299.m6002("PROTOCOL_ERROR: FLAG_COMPRESSED without SETTINGS_COMPRESS_DATA", new java.lang.Object[0]);
        }
        short s = (b & 8) != 0 ? (short) (this.f6075.readByte() & 255) : (short) 0;
        interfaceC1262.mo5866(z, i2, this.f6075, m5844(i, b, s));
        this.f6075.skip(s);
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public void m5848(p046.C1261.InterfaceC1262 interfaceC1262) throws java.io.IOException {
        if (this.f6077) {
            if (!m5851(true, interfaceC1262)) {
                throw p046.C1299.m6002("Required SETTINGS preface not received", new java.lang.Object[0]);
            }
            return;
        }
        p027.InterfaceC1085 interfaceC1085 = this.f6075;
        p027.C1066 c1066 = p046.C1299.f6250;
        p027.C1066 c1066Mo5114 = interfaceC1085.mo5114(c1066.size());
        java.util.logging.Logger logger = f6074;
        if (logger.isLoggable(java.util.logging.Level.FINE)) {
            logger.fine(p011.C0866.m4483("<< CONNECTION %s", c1066Mo5114.mo5097()));
        }
        if (!c1066.equals(c1066Mo5114)) {
            throw p046.C1299.m6002("Expected a connection header but was %s", c1066Mo5114.mo5089());
        }
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public final void m5849(p046.C1261.InterfaceC1262 interfaceC1262, int i, byte b, int i2) throws java.io.IOException {
        if (i != 4) {
            throw p046.C1299.m6002("TYPE_RST_STREAM length: %d != 4", java.lang.Integer.valueOf(i));
        }
        if (i2 == 0) {
            throw p046.C1299.m6002("TYPE_RST_STREAM streamId == 0", new java.lang.Object[0]);
        }
        int i3 = this.f6075.readInt();
        p046.EnumC1269 enumC1269M5893 = p046.EnumC1269.m5893(i3);
        if (enumC1269M5893 == null) {
            throw p046.C1299.m6002("TYPE_RST_STREAM unexpected error code: %d", java.lang.Integer.valueOf(i3));
        }
        interfaceC1262.mo5859(i2, enumC1269M5893);
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public final void m5850(p046.C1261.InterfaceC1262 interfaceC1262, int i, byte b, int i2) throws java.io.IOException {
        if (i != 4) {
            throw p046.C1299.m6002("TYPE_WINDOW_UPDATE length !=4: %s", java.lang.Integer.valueOf(i));
        }
        long j = ((long) this.f6075.readInt()) & 2147483647L;
        if (j == 0) {
            throw p046.C1299.m6002("windowSizeIncrement was 0", java.lang.Long.valueOf(j));
        }
        interfaceC1262.mo5860(i2, j);
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public boolean m5851(boolean z, p046.C1261.InterfaceC1262 interfaceC1262) throws java.io.IOException {
        try {
            this.f6075.mo5111(9L);
            int iM5845 = m5845(this.f6075);
            if (iM5845 < 0 || iM5845 > 16384) {
                throw p046.C1299.m6002("FRAME_SIZE_ERROR: %s", java.lang.Integer.valueOf(iM5845));
            }
            byte b = (byte) (this.f6075.readByte() & 255);
            if (z && b != 4) {
                throw p046.C1299.m6002("Expected a SETTINGS frame but was %s", java.lang.Byte.valueOf(b));
            }
            byte b2 = (byte) (this.f6075.readByte() & 255);
            int i = this.f6075.readInt() & Integer.MAX_VALUE;
            java.util.logging.Logger logger = f6074;
            if (logger.isLoggable(java.util.logging.Level.FINE)) {
                logger.fine(p046.C1299.m5999(true, i, iM5845, b, b2));
            }
            switch (b) {
                case 0:
                    m5847(interfaceC1262, iM5845, b2, i);
                    return true;
                case 1:
                    m5856(interfaceC1262, iM5845, b2, i);
                    return true;
                case 2:
                    m5855(interfaceC1262, iM5845, b2, i);
                    return true;
                case 3:
                    m5849(interfaceC1262, iM5845, b2, i);
                    return true;
                case 4:
                    m5854(interfaceC1262, iM5845, b2, i);
                    return true;
                case 5:
                    m5853(interfaceC1262, iM5845, b2, i);
                    return true;
                case 6:
                    m5852(interfaceC1262, iM5845, b2, i);
                    return true;
                case 7:
                    m5846(interfaceC1262, iM5845, b2, i);
                    return true;
                case 8:
                    m5850(interfaceC1262, iM5845, b2, i);
                    return true;
                default:
                    this.f6075.skip(iM5845);
                    return true;
            }
        } catch (java.io.EOFException unused) {
            return false;
        }
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public final void m5852(p046.C1261.InterfaceC1262 interfaceC1262, int i, byte b, int i2) throws java.io.IOException {
        if (i != 8) {
            throw p046.C1299.m6002("TYPE_PING length != 8: %s", java.lang.Integer.valueOf(i));
        }
        if (i2 != 0) {
            throw p046.C1299.m6002("TYPE_PING streamId != 0", new java.lang.Object[0]);
        }
        interfaceC1262.mo5862((b & 1) != 0, this.f6075.readInt(), this.f6075.readInt());
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public final void m5853(p046.C1261.InterfaceC1262 interfaceC1262, int i, byte b, int i2) throws java.io.IOException {
        if (i2 == 0) {
            throw p046.C1299.m6002("PROTOCOL_ERROR: TYPE_PUSH_PROMISE streamId == 0", new java.lang.Object[0]);
        }
        short s = (b & 8) != 0 ? (short) (this.f6075.readByte() & 255) : (short) 0;
        interfaceC1262.mo5867(i2, this.f6075.readInt() & Integer.MAX_VALUE, m5858(m5844(i - 4, b, s), s, b, i2));
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public final void m5854(p046.C1261.InterfaceC1262 interfaceC1262, int i, byte b, int i2) throws java.io.IOException {
        if (i2 != 0) {
            throw p046.C1299.m6002("TYPE_SETTINGS streamId != 0", new java.lang.Object[0]);
        }
        if ((b & 1) != 0) {
            if (i != 0) {
                throw p046.C1299.m6002("FRAME_SIZE_ERROR ack frame should be empty!", new java.lang.Object[0]);
            }
            interfaceC1262.mo5861();
            return;
        }
        if (i % 6 != 0) {
            throw p046.C1299.m6002("TYPE_SETTINGS length %% 6 != 0: %s", java.lang.Integer.valueOf(i));
        }
        p046.C1298 c1298 = new p046.C1298();
        for (int i3 = 0; i3 < i; i3 += 6) {
            int i4 = this.f6075.readShort() & 65535;
            int i5 = this.f6075.readInt();
            if (i4 == 2) {
                if (i5 != 0 && i5 != 1) {
                    throw p046.C1299.m6002("PROTOCOL_ERROR SETTINGS_ENABLE_PUSH != 0 or 1", new java.lang.Object[0]);
                }
            } else if (i4 == 3) {
                i4 = 4;
            } else if (i4 != 4) {
                if (i4 == 5 && (i5 < 16384 || i5 > 16777215)) {
                    throw p046.C1299.m6002("PROTOCOL_ERROR SETTINGS_MAX_FRAME_SIZE: %s", java.lang.Integer.valueOf(i5));
                }
            } else {
                if (i5 < 0) {
                    throw p046.C1299.m6002("PROTOCOL_ERROR SETTINGS_INITIAL_WINDOW_SIZE > 2^31 - 1", new java.lang.Object[0]);
                }
                i4 = 7;
            }
            c1298.m5990(i4, i5);
        }
        interfaceC1262.mo5864(false, c1298);
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public final void m5855(p046.C1261.InterfaceC1262 interfaceC1262, int i, byte b, int i2) throws java.io.IOException {
        if (i != 5) {
            throw p046.C1299.m6002("TYPE_PRIORITY length: %d != 5", java.lang.Integer.valueOf(i));
        }
        if (i2 == 0) {
            throw p046.C1299.m6002("TYPE_PRIORITY streamId == 0", new java.lang.Object[0]);
        }
        m5857(interfaceC1262, i2);
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public final void m5856(p046.C1261.InterfaceC1262 interfaceC1262, int i, byte b, int i2) throws java.io.IOException {
        if (i2 == 0) {
            throw p046.C1299.m6002("PROTOCOL_ERROR: TYPE_HEADERS streamId == 0", new java.lang.Object[0]);
        }
        boolean z = (b & 1) != 0;
        short s = (b & 8) != 0 ? (short) (this.f6075.readByte() & 255) : (short) 0;
        if ((b & 32) != 0) {
            m5857(interfaceC1262, i2);
            i -= 5;
        }
        interfaceC1262.mo5865(z, i2, -1, m5858(m5844(i, b, s), s, b, i2));
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public final void m5857(p046.C1261.InterfaceC1262 interfaceC1262, int i) {
        int i2 = this.f6075.readInt();
        interfaceC1262.mo5863(i, i2 & Integer.MAX_VALUE, (this.f6075.readByte() & 255) + 1, (Integer.MIN_VALUE & i2) != 0);
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public final java.util.List<p046.C1270> m5858(int i, short s, byte b, int i2) throws java.io.IOException {
        p046.C1261.C1263 c1263 = this.f6076;
        c1263.f6081 = i;
        c1263.f6080 = i;
        c1263.f6082 = s;
        c1263.f6083 = b;
        c1263.f6084 = i2;
        this.f6078.m5963();
        return this.f6078.m5969();
    }

    /* JADX INFO: renamed from: ᛸ.Խ$Ⲩ, reason: contains not printable characters */
    public static final class C1263 implements p027.InterfaceC1072 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p027.InterfaceC1085 f6079;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f6080;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public int f6081;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public short f6082;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public byte f6083;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int f6084;

        public C1263(p027.InterfaceC1085 interfaceC1085) {
            this.f6079 = interfaceC1085;
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public final void m5869() throws java.io.IOException {
            int i = this.f6084;
            int iM5845 = p046.C1261.m5845(this.f6079);
            this.f6081 = iM5845;
            this.f6080 = iM5845;
            byte b = (byte) (this.f6079.readByte() & 255);
            this.f6083 = (byte) (this.f6079.readByte() & 255);
            java.util.logging.Logger logger = p046.C1261.f6074;
            if (logger.isLoggable(java.util.logging.Level.FINE)) {
                logger.fine(p046.C1299.m5999(true, this.f6084, this.f6080, b, this.f6083));
            }
            int i2 = this.f6079.readInt() & Integer.MAX_VALUE;
            this.f6084 = i2;
            if (b != 9) {
                throw p046.C1299.m6002("%s != TYPE_CONTINUATION", java.lang.Byte.valueOf(b));
            }
            if (i2 != i) {
                throw p046.C1299.m6002("TYPE_CONTINUATION streamId changed", new java.lang.Object[0]);
            }
        }

        @Override // p027.InterfaceC1072
        /* JADX INFO: renamed from: ᡋ */
        public p027.C1074 mo4333() {
            return this.f6079.mo4333();
        }

        @Override // p027.InterfaceC1072
        /* JADX INFO: renamed from: 㷘 */
        public long mo4334(p027.C1065 c1065, long j) throws java.io.IOException {
            while (true) {
                int i = this.f6081;
                if (i != 0) {
                    long jMo4334 = this.f6079.mo4334(c1065, java.lang.Math.min(j, i));
                    if (jMo4334 == -1) {
                        return -1L;
                    }
                    this.f6081 = (int) (((long) this.f6081) - jMo4334);
                    return jMo4334;
                }
                this.f6079.skip(this.f6082);
                this.f6082 = (short) 0;
                if ((this.f6083 & 4) != 0) {
                    return -1L;
                }
                m5869();
            }
        }

        @Override // p027.InterfaceC1072, java.io.Closeable, java.lang.AutoCloseable
        public void close() {
        }
    }
}
