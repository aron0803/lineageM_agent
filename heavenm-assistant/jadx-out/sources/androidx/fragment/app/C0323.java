package androidx.fragment.app;

/* JADX INFO: renamed from: androidx.fragment.app.㾾, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C0323 extends java.io.Writer {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.String f1384;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.lang.StringBuilder f1385 = new java.lang.StringBuilder(128);

    public C0323(java.lang.String str) {
        this.f1384 = str;
    }

    @Override // java.io.Writer, java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        m1465();
    }

    @Override // java.io.Writer, java.io.Flushable
    public void flush() {
        m1465();
    }

    @Override // java.io.Writer
    public void write(char[] cArr, int i, int i2) {
        for (int i3 = 0; i3 < i2; i3++) {
            char c = cArr[i + i3];
            if (c == '\n') {
                m1465();
            } else {
                this.f1385.append(c);
            }
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final void m1465() {
        if (this.f1385.length() > 0) {
            this.f1385.toString();
            java.lang.StringBuilder sb = this.f1385;
            sb.delete(0, sb.length());
        }
    }
}
