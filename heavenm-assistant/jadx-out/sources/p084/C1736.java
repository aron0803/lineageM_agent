package p084;

/* JADX INFO: renamed from: ⴢ.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1736 extends java.io.Writer implements java.io.Serializable {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.StringBuilder f8984 = new java.lang.StringBuilder();

    public java.lang.String toString() {
        return this.f8984.toString();
    }

    @Override // java.io.Writer
    public void write(java.lang.String str) {
        if (str != null) {
            this.f8984.append(str);
        }
    }

    @Override // java.io.Writer
    public void write(char[] cArr, int i, int i2) {
        if (cArr != null) {
            this.f8984.append(cArr, i, i2);
        }
    }

    @Override // java.io.Writer, java.lang.Appendable
    public java.io.Writer append(char c) {
        this.f8984.append(c);
        return this;
    }

    @Override // java.io.Writer, java.lang.Appendable
    public java.io.Writer append(java.lang.CharSequence charSequence) {
        this.f8984.append(charSequence);
        return this;
    }

    @Override // java.io.Writer, java.lang.Appendable
    public java.io.Writer append(java.lang.CharSequence charSequence, int i, int i2) {
        this.f8984.append(charSequence, i, i2);
        return this;
    }

    @Override // java.io.Writer, java.io.Closeable, java.lang.AutoCloseable
    public void close() {
    }

    @Override // java.io.Writer, java.io.Flushable
    public void flush() {
    }
}
