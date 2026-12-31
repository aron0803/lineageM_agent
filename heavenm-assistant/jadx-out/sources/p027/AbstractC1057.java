package p027;

/* JADX INFO: renamed from: ኵ.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC1057 implements p027.InterfaceC1072 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p027.InterfaceC1072 f4732;

    public AbstractC1057(p027.InterfaceC1072 interfaceC1072) {
        if (interfaceC1072 == null) {
            throw new java.lang.IllegalArgumentException("delegate == null");
        }
        this.f4732 = interfaceC1072;
    }

    @Override // p027.InterfaceC1072, java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        this.f4732.close();
    }

    public java.lang.String toString() {
        return getClass().getSimpleName() + "(" + this.f4732.toString() + ")";
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final p027.InterfaceC1072 m5078() {
        return this.f4732;
    }

    @Override // p027.InterfaceC1072
    /* JADX INFO: renamed from: ᡋ */
    public p027.C1074 mo4333() {
        return this.f4732.mo4333();
    }
}
