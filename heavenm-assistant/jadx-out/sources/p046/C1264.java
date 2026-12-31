package p046;

/* JADX INFO: renamed from: ᛸ.ᜩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1264 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final p046.C1264.C1267 f6085;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final p046.C1264.C1266 f6086;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public long f6087;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final int f6088;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean f6089;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public long f6090 = 0;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final p046.C1264.C1265 f6091;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    @javax.annotation.Nullable
    public p046.EnumC1269 f6092;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p046.C1271 f6093;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    @javax.annotation.Nullable
    public java.io.IOException f6094;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final p046.C1264.C1266 f6095;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final java.util.Deque<p103.C2136> f6096;

    /* JADX INFO: renamed from: ᛸ.ᜩ$ᡋ, reason: contains not printable characters */
    public final class C1265 implements p027.InterfaceC1072 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p027.C1065 f6098 = new p027.C1065();

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final p027.C1065 f6099 = new p027.C1065();

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public boolean f6100;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public boolean f6101;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final long f6102;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public p103.C2136 f6103;

        public C1265(long j) {
            this.f6102 = j;
        }

        @Override // p027.InterfaceC1072, java.io.Closeable, java.lang.AutoCloseable
        public void close() {
            long size;
            synchronized (p046.C1264.this) {
                this.f6100 = true;
                size = this.f6099.size();
                this.f6099.m5151();
                p046.C1264.this.notifyAll();
            }
            if (size > 0) {
                m5889(size);
            }
            p046.C1264.this.m5876();
        }

        /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
        public final void m5889(long j) {
            p046.C1264.this.f6093.m5914(j);
        }

        @Override // p027.InterfaceC1072
        /* JADX INFO: renamed from: ᡋ */
        public p027.C1074 mo4333() {
            return p046.C1264.this.f6086;
        }

        /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
        public void m5890(p027.InterfaceC1085 interfaceC1085, long j) throws java.io.EOFException {
            boolean z;
            boolean z2;
            long size;
            while (j > 0) {
                synchronized (p046.C1264.this) {
                    z = this.f6101;
                    z2 = this.f6099.size() + j > this.f6102;
                }
                if (z2) {
                    interfaceC1085.skip(j);
                    p046.C1264.this.m5878(p046.EnumC1269.FLOW_CONTROL_ERROR);
                    return;
                }
                if (z) {
                    interfaceC1085.skip(j);
                    return;
                }
                long jMo4334 = interfaceC1085.mo4334(this.f6098, j);
                if (jMo4334 == -1) {
                    throw new java.io.EOFException();
                }
                j -= jMo4334;
                synchronized (p046.C1264.this) {
                    try {
                        if (this.f6100) {
                            size = this.f6098.size();
                            this.f6098.m5151();
                        } else {
                            boolean z3 = this.f6099.size() == 0;
                            this.f6099.mo5125(this.f6098);
                            if (z3) {
                                p046.C1264.this.notifyAll();
                            }
                            size = 0;
                        }
                    } catch (java.lang.Throwable th) {
                        throw th;
                    }
                }
                if (size > 0) {
                    m5889(size);
                }
            }
        }

        /* JADX WARN: Code duplicated, block: B:39:0x0092  */
        /* JADX WARN: Code duplicated, block: B:41:0x0096 A[DONT_INVERT] */
        /* JADX WARN: Code duplicated, block: B:42:0x0098 A[RETURN] */
        /* JADX WARN: Code duplicated, block: B:43:0x0099  */
        @Override // p027.InterfaceC1072
        /* JADX INFO: renamed from: 㷘 */
        public long mo4334(p027.C1065 c1065, long j) throws java.lang.Throwable {
            java.lang.Throwable c1268;
            long jMo4334;
            if (j < 0) {
                throw new java.lang.IllegalArgumentException("byteCount < 0: " + j);
            }
            while (true) {
                synchronized (p046.C1264.this) {
                    try {
                        p046.C1264.this.f6086.m5180();
                        try {
                            p046.C1264 c1264 = p046.C1264.this;
                            if (c1264.f6092 != null) {
                                c1268 = c1264.f6094;
                                if (c1268 == null) {
                                    c1268 = new p046.C1268(p046.C1264.this.f6092);
                                }
                            } else {
                                c1268 = null;
                            }
                            if (this.f6100) {
                                throw new java.io.IOException("stream closed");
                            }
                            if (this.f6099.size() > 0) {
                                p027.C1065 c1066 = this.f6099;
                                jMo4334 = c1066.mo4334(c1065, java.lang.Math.min(j, c1066.size()));
                                p046.C1264 c1265 = p046.C1264.this;
                                long j2 = c1265.f6090 + jMo4334;
                                c1265.f6090 = j2;
                                if (c1268 != null || j2 < c1265.f6093.f6151.m5996() / 2) {
                                    break;
                                    break;
                                }
                                p046.C1264 c1266 = p046.C1264.this;
                                c1266.f6093.m5907(c1266.f6088, c1266.f6090);
                                p046.C1264.this.f6090 = 0L;
                                break;
                            }
                            if (this.f6101 || c1268 != null) {
                                jMo4334 = -1;
                                break;
                            }
                            p046.C1264.this.m5884();
                            p046.C1264.this.f6086.m5891();
                        } catch (java.lang.Throwable th) {
                            p046.C1264.this.f6086.m5891();
                            throw th;
                        }
                    } catch (java.lang.Throwable th2) {
                        throw th2;
                    }
                }
                if (jMo4334 != -1) {
                    m5889(jMo4334);
                    return jMo4334;
                }
                if (c1268 == null) {
                    return -1L;
                }
                throw c1268;
            }
            p046.C1264.this.f6086.m5891();
            if (jMo4334 != -1) {
                m5889(jMo4334);
                return jMo4334;
            }
            if (c1268 == null) {
                return -1L;
            }
            throw c1268;
        }
    }

    /* JADX INFO: renamed from: ᛸ.ᜩ$ⰼ, reason: contains not printable characters */
    public class C1266 extends p027.C1067 {
        public C1266() {
        }

        @Override // p027.C1067
        /* JADX INFO: renamed from: ᔫ */
        public java.io.IOException mo5177(java.io.IOException iOException) {
            java.net.SocketTimeoutException socketTimeoutException = new java.net.SocketTimeoutException("timeout");
            if (iOException != null) {
                socketTimeoutException.initCause(iOException);
            }
            return socketTimeoutException;
        }

        @Override // p027.C1067
        /* JADX INFO: renamed from: 㧷 */
        public void mo5026() {
            p046.C1264.this.m5878(p046.EnumC1269.CANCEL);
            p046.C1264.this.f6093.m5905();
        }

        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public void m5891() throws java.io.IOException {
            if (m5178()) {
                throw mo5177(null);
            }
        }
    }

    /* JADX INFO: renamed from: ᛸ.ᜩ$Ⲩ, reason: contains not printable characters */
    public final class C1267 implements p027.InterfaceC1071 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p027.C1065 f6105 = new p027.C1065();

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p103.C2136 f6106;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public boolean f6108;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public boolean f6109;

        public C1267() {
        }

        @Override // p027.InterfaceC1071, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws java.io.IOException {
            synchronized (p046.C1264.this) {
                try {
                    if (this.f6108) {
                        return;
                    }
                    if (!p046.C1264.this.f6085.f6109) {
                        boolean z = this.f6105.size() > 0;
                        if (this.f6106 != null) {
                            while (this.f6105.size() > 0) {
                                m5892(false);
                            }
                            p046.C1264 c1264 = p046.C1264.this;
                            c1264.f6093.m5918(c1264.f6088, true, p011.C0866.m4474(this.f6106));
                        } else if (z) {
                            while (this.f6105.size() > 0) {
                                m5892(true);
                            }
                        } else {
                            p046.C1264 c1265 = p046.C1264.this;
                            c1265.f6093.m5912(c1265.f6088, true, null, 0L);
                        }
                    }
                    synchronized (p046.C1264.this) {
                        this.f6108 = true;
                    }
                    p046.C1264.this.f6093.flush();
                    p046.C1264.this.m5876();
                } catch (java.lang.Throwable th) {
                    throw th;
                }
            }
        }

        @Override // p027.InterfaceC1071, java.io.Flushable
        public void flush() throws java.io.IOException {
            synchronized (p046.C1264.this) {
                p046.C1264.this.m5877();
            }
            while (this.f6105.size() > 0) {
                m5892(false);
                p046.C1264.this.f6093.flush();
            }
        }

        /* JADX WARN: Code duplicated, block: B:27:0x005e  */
        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public final void m5892(boolean z) throws java.io.IOException {
            p046.C1264 c1264;
            long jMin;
            p046.C1264 c1265;
            boolean z2;
            synchronized (p046.C1264.this) {
                p046.C1264.this.f6095.m5180();
                while (true) {
                    try {
                        c1264 = p046.C1264.this;
                        if (c1264.f6087 > 0 || this.f6109 || this.f6108 || c1264.f6092 != null) {
                            break;
                        } else {
                            c1264.m5884();
                        }
                    } catch (java.lang.Throwable th) {
                        p046.C1264.this.f6095.m5891();
                        throw th;
                    }
                }
                c1264.f6095.m5891();
                p046.C1264.this.m5877();
                jMin = java.lang.Math.min(p046.C1264.this.f6087, this.f6105.size());
                c1265 = p046.C1264.this;
                c1265.f6087 -= jMin;
            }
            c1265.f6095.m5180();
            if (z) {
                try {
                    if (jMin == this.f6105.size()) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                } finally {
                    p046.C1264.this.f6095.m5891();
                }
            } else {
                z2 = false;
            }
            boolean z3 = z2;
            p046.C1264 c1266 = p046.C1264.this;
            c1266.f6093.m5912(c1266.f6088, z3, this.f6105, jMin);
        }

        @Override // p027.InterfaceC1071
        /* JADX INFO: renamed from: ᔫ */
        public void mo4335(p027.C1065 c1065, long j) throws java.io.IOException {
            this.f6105.mo4335(c1065, j);
            while (this.f6105.size() >= 16384) {
                m5892(false);
            }
        }

        @Override // p027.InterfaceC1071
        /* JADX INFO: renamed from: ᡋ */
        public p027.C1074 mo4336() {
            return p046.C1264.this.f6095;
        }
    }

    public C1264(int i, p046.C1271 c1271, boolean z, boolean z2, @javax.annotation.Nullable p103.C2136 c2136) {
        java.util.ArrayDeque arrayDeque = new java.util.ArrayDeque();
        this.f6096 = arrayDeque;
        this.f6086 = new p046.C1264.C1266();
        this.f6095 = new p046.C1264.C1266();
        if (c1271 == null) {
            throw new java.lang.NullPointerException("connection == null");
        }
        this.f6088 = i;
        this.f6093 = c1271;
        this.f6087 = c1271.f6144.m5996();
        p046.C1264.C1265 c1265 = new p046.C1264.C1265(c1271.f6151.m5996());
        this.f6091 = c1265;
        p046.C1264.C1267 c1267 = new p046.C1264.C1267();
        this.f6085 = c1267;
        c1265.f6101 = z2;
        c1267.f6109 = z;
        if (c2136 != null) {
            arrayDeque.add(c2136);
        }
        if (m5885() && c2136 != null) {
            throw new java.lang.IllegalStateException("locally-initiated streams shouldn't have headers yet");
        }
        if (!m5885() && c2136 == null) {
            throw new java.lang.IllegalStateException("remotely-initiated streams should have headers");
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public p027.InterfaceC1071 m5870() {
        synchronized (this) {
            try {
                if (!this.f6089 && !m5885()) {
                    throw new java.lang.IllegalStateException("reply before requesting the sink");
                }
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
        return this.f6085;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public synchronized p103.C2136 m5871() throws java.io.IOException {
        this.f6086.m5180();
        while (this.f6096.isEmpty() && this.f6092 == null) {
            try {
                m5884();
            } catch (java.lang.Throwable th) {
                this.f6086.m5891();
                throw th;
            }
        }
        this.f6086.m5891();
        if (this.f6096.isEmpty()) {
            java.io.IOException iOException = this.f6094;
            if (iOException != null) {
                throw iOException;
            }
            throw new p046.C1268(this.f6092);
        }
        return this.f6096.removeFirst();
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public p027.C1074 m5872() {
        return this.f6095;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public synchronized void m5873(p046.EnumC1269 enumC1269) {
        if (this.f6092 == null) {
            this.f6092 = enumC1269;
            notifyAll();
        }
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public p027.InterfaceC1072 m5874() {
        return this.f6091;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public void m5875(p103.C2136 c2136, boolean z) {
        boolean zM5881;
        synchronized (this) {
            try {
                if (this.f6089 && z) {
                    this.f6091.f6103 = c2136;
                } else {
                    this.f6089 = true;
                    this.f6096.add(c2136);
                }
                if (z) {
                    this.f6091.f6101 = true;
                }
                zM5881 = m5881();
                notifyAll();
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
        if (zM5881) {
            return;
        }
        this.f6093.m5927(this.f6088);
    }

    /* JADX WARN: Code duplicated, block: B:15:0x001a  */
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m5876() {
        boolean z;
        boolean zM5881;
        synchronized (this) {
            try {
                p046.C1264.C1265 c1265 = this.f6091;
                if (c1265.f6101 || !c1265.f6100) {
                    z = false;
                } else {
                    p046.C1264.C1267 c1267 = this.f6085;
                    if (c1267.f6109 || c1267.f6108) {
                        z = true;
                    } else {
                        z = false;
                    }
                }
                zM5881 = m5881();
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
        if (z) {
            m5882(p046.EnumC1269.CANCEL, null);
        } else {
            if (zM5881) {
                return;
            }
            this.f6093.m5927(this.f6088);
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m5877() throws java.io.IOException {
        p046.C1264.C1267 c1267 = this.f6085;
        if (c1267.f6108) {
            throw new java.io.IOException("stream closed");
        }
        if (c1267.f6109) {
            throw new java.io.IOException("stream finished");
        }
        if (this.f6092 != null) {
            java.io.IOException iOException = this.f6094;
            if (iOException == null) {
                throw new p046.C1268(this.f6092);
            }
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m5878(p046.EnumC1269 enumC1269) {
        if (m5887(enumC1269, null)) {
            this.f6093.m5909(this.f6088, enumC1269);
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m5879(long j) {
        this.f6087 += j;
        if (j > 0) {
            notifyAll();
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int m5880() {
        return this.f6088;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public synchronized boolean m5881() {
        try {
            if (this.f6092 != null) {
                return false;
            }
            p046.C1264.C1265 c1265 = this.f6091;
            if (c1265.f6101 || c1265.f6100) {
                p046.C1264.C1267 c1267 = this.f6085;
                if ((c1267.f6109 || c1267.f6108) && this.f6089) {
                    return false;
                }
            }
            return true;
        } catch (java.lang.Throwable th) {
            throw th;
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m5882(p046.EnumC1269 enumC1269, @javax.annotation.Nullable java.io.IOException iOException) {
        if (m5887(enumC1269, iOException)) {
            this.f6093.m5921(this.f6088, enumC1269);
        }
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public p027.C1074 m5883() {
        return this.f6086;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public void m5884() throws java.io.InterruptedIOException {
        try {
            wait();
        } catch (java.lang.InterruptedException unused) {
            java.lang.Thread.currentThread().interrupt();
            throw new java.io.InterruptedIOException();
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean m5885() {
        return this.f6093.f6143 == ((this.f6088 & 1) == 1);
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public void m5886(p027.InterfaceC1085 interfaceC1085, int i) throws java.io.EOFException {
        this.f6091.m5890(interfaceC1085, i);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final boolean m5887(p046.EnumC1269 enumC1269, @javax.annotation.Nullable java.io.IOException iOException) {
        synchronized (this) {
            try {
                if (this.f6092 != null) {
                    return false;
                }
                if (this.f6091.f6101 && this.f6085.f6109) {
                    return false;
                }
                this.f6092 = enumC1269;
                this.f6094 = iOException;
                notifyAll();
                this.f6093.m5927(this.f6088);
                return true;
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }
}
