package p027;

/* JADX INFO: renamed from: ኵ.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC1073 implements p027.InterfaceC1071 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p027.InterfaceC1071 f4770;

    public AbstractC1073(p027.InterfaceC1071 interfaceC1071) {
        if (interfaceC1071 == null) {
            throw new java.lang.IllegalArgumentException("delegate == null");
        }
        this.f4770 = interfaceC1071;
    }

    @Override // p027.InterfaceC1071, java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        this.f4770.close();
    }

    @Override // p027.InterfaceC1071, java.io.Flushable
    public void flush() {
        this.f4770.flush();
    }

    public java.lang.String toString() {
        return getClass().getSimpleName() + "(" + this.f4770.toString() + ")";
    }

    @Override // p027.InterfaceC1071
    /* JADX INFO: renamed from: ᔫ */
    public void mo4335(p027.C1065 c1065, long j) {
        this.f4770.mo4335(c1065, j);
    }

    @Override // p027.InterfaceC1071
    /* JADX INFO: renamed from: ᡋ */
    public p027.C1074 mo4336() {
        return this.f4770.mo4336();
    }
}
