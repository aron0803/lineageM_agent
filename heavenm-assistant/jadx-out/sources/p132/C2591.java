package p132;

/* JADX INFO: renamed from: 䀻.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2591<T> implements p132.InterfaceC2595<T> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f11271;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.Object[] f11272;

    public C2591(int i) {
        if (i <= 0) {
            throw new java.lang.IllegalArgumentException("The max pool size must be > 0");
        }
        this.f11272 = new java.lang.Object[i];
    }

    @Override // p132.InterfaceC2595
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public T mo9315() {
        int i = this.f11271;
        if (i <= 0) {
            return null;
        }
        int i2 = i - 1;
        java.lang.Object[] objArr = this.f11272;
        T t = (T) objArr[i2];
        objArr[i2] = null;
        this.f11271 = i - 1;
        return t;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final boolean m9316(T t) {
        for (int i = 0; i < this.f11271; i++) {
            if (this.f11272[i] == t) {
                return true;
            }
        }
        return false;
    }

    @Override // p132.InterfaceC2595
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public boolean mo9317(T t) {
        if (m9316(t)) {
            throw new java.lang.IllegalStateException("Already in the pool!");
        }
        int i = this.f11271;
        java.lang.Object[] objArr = this.f11272;
        if (i >= objArr.length) {
            return false;
        }
        objArr[i] = t;
        this.f11271 = i + 1;
        return true;
    }
}
