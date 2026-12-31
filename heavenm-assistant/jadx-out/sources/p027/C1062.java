package p027;

/* JADX INFO: renamed from: ኵ.ᠰ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1062 implements p027.InterfaceC1077 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p027.C1065 f4746 = new p027.C1065();

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p027.InterfaceC1071 f4747;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean f4748;

    public C1062(p027.InterfaceC1071 interfaceC1071) {
        if (interfaceC1071 == null) {
            throw new java.lang.NullPointerException("sink == null");
        }
        this.f4747 = interfaceC1071;
    }

    @Override // p027.InterfaceC1071, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws java.lang.Throwable {
        if (this.f4748) {
            return;
        }
        p027.C1065 c1065 = this.f4746;
        long j = c1065.f4754;
        if (j > 0) {
            this.f4747.mo4335(c1065, j);
        }
        th = null;
        try {
            this.f4747.close();
        } catch (java.lang.Throwable th) {
            if (th == null) {
                th = th;
            }
        }
        this.f4748 = true;
        if (th != null) {
            p027.C1064.m5136(th);
        }
    }

    @Override // p027.InterfaceC1077, p027.InterfaceC1071, java.io.Flushable
    public void flush() {
        if (this.f4748) {
            throw new java.lang.IllegalStateException("closed");
        }
        p027.C1065 c1065 = this.f4746;
        long j = c1065.f4754;
        if (j > 0) {
            this.f4747.mo4335(c1065, j);
        }
        this.f4747.flush();
    }

    @Override // java.nio.channels.Channel
    public boolean isOpen() {
        return !this.f4748;
    }

    public java.lang.String toString() {
        return "buffer(" + this.f4747 + ")";
    }

    @Override // p027.InterfaceC1077
    public p027.InterfaceC1077 write(byte[] bArr) {
        if (this.f4748) {
            throw new java.lang.IllegalStateException("closed");
        }
        this.f4746.write(bArr);
        return m5124();
    }

    @Override // p027.InterfaceC1077
    public p027.InterfaceC1077 writeByte(int i) {
        if (this.f4748) {
            throw new java.lang.IllegalStateException("closed");
        }
        this.f4746.writeByte(i);
        return m5124();
    }

    @Override // p027.InterfaceC1077
    public p027.InterfaceC1077 writeInt(int i) {
        if (this.f4748) {
            throw new java.lang.IllegalStateException("closed");
        }
        this.f4746.writeInt(i);
        return m5124();
    }

    @Override // p027.InterfaceC1077
    public p027.InterfaceC1077 writeShort(int i) {
        if (this.f4748) {
            throw new java.lang.IllegalStateException("closed");
        }
        this.f4746.writeShort(i);
        return m5124();
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public p027.InterfaceC1077 m5124() {
        if (this.f4748) {
            throw new java.lang.IllegalStateException("closed");
        }
        long jM5138 = this.f4746.m5138();
        if (jM5138 > 0) {
            this.f4747.mo4335(this.f4746, jM5138);
        }
        return this;
    }

    @Override // p027.InterfaceC1077
    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public long mo5125(p027.InterfaceC1072 interfaceC1072) {
        if (interfaceC1072 == null) {
            throw new java.lang.IllegalArgumentException("source == null");
        }
        long j = 0;
        while (true) {
            long jMo4334 = interfaceC1072.mo4334(this.f4746, 8192L);
            if (jMo4334 == -1) {
                return j;
            }
            j += jMo4334;
            m5124();
        }
    }

    @Override // p027.InterfaceC1071
    /* JADX INFO: renamed from: ᔫ */
    public void mo4335(p027.C1065 c1065, long j) {
        if (this.f4748) {
            throw new java.lang.IllegalStateException("closed");
        }
        this.f4746.mo4335(c1065, j);
        m5124();
    }

    @Override // p027.InterfaceC1071
    /* JADX INFO: renamed from: ᡋ */
    public p027.C1074 mo4336() {
        return this.f4747.mo4336();
    }

    @Override // p027.InterfaceC1077
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p027.InterfaceC1077 mo5126(long j) {
        if (this.f4748) {
            throw new java.lang.IllegalStateException("closed");
        }
        this.f4746.mo5126(j);
        return m5124();
    }

    @Override // p027.InterfaceC1077
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p027.C1065 mo5127() {
        return this.f4746;
    }

    @Override // p027.InterfaceC1077
    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public p027.InterfaceC1077 mo5128(java.lang.String str) {
        if (this.f4748) {
            throw new java.lang.IllegalStateException("closed");
        }
        this.f4746.mo5128(str);
        return m5124();
    }

    @Override // p027.InterfaceC1077
    public p027.InterfaceC1077 write(byte[] bArr, int i, int i2) {
        if (!this.f4748) {
            this.f4746.write(bArr, i, i2);
            return m5124();
        }
        throw new java.lang.IllegalStateException("closed");
    }

    @Override // java.nio.channels.WritableByteChannel
    public int write(java.nio.ByteBuffer byteBuffer) {
        if (!this.f4748) {
            int iWrite = this.f4746.write(byteBuffer);
            m5124();
            return iWrite;
        }
        throw new java.lang.IllegalStateException("closed");
    }
}
