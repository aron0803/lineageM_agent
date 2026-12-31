package p132;

/* JADX INFO: renamed from: 䀻.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2593<T> extends p132.C2591<T> {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.lang.Object f11273;

    public C2593(int i) {
        super(i);
        this.f11273 = new java.lang.Object();
    }

    @Override // p132.C2591, p132.InterfaceC2595
    /* JADX INFO: renamed from: ᡋ */
    public T mo9315() {
        T t;
        synchronized (this.f11273) {
            t = (T) super.mo9315();
        }
        return t;
    }

    @Override // p132.C2591, p132.InterfaceC2595
    /* JADX INFO: renamed from: Ⲩ */
    public boolean mo9317(T t) {
        boolean zMo9317;
        synchronized (this.f11273) {
            zMo9317 = super.mo9317(t);
        }
        return zMo9317;
    }
}
