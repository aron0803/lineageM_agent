package p124;

/* JADX INFO: renamed from: 㺹.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2540 implements p124.InterfaceC2541 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final float f11096;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p124.InterfaceC2541 f11097;

    public C2540(float f, p124.InterfaceC2541 interfaceC2541) {
        while (interfaceC2541 instanceof p124.C2540) {
            interfaceC2541 = ((p124.C2540) interfaceC2541).f11097;
            f += ((p124.C2540) interfaceC2541).f11096;
        }
        this.f11097 = interfaceC2541;
        this.f11096 = f;
    }

    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof p124.C2540)) {
            return false;
        }
        p124.C2540 c2540 = (p124.C2540) obj;
        return this.f11097.equals(c2540.f11097) && this.f11096 == c2540.f11096;
    }

    public int hashCode() {
        return java.util.Arrays.hashCode(new java.lang.Object[]{this.f11097, java.lang.Float.valueOf(this.f11096)});
    }

    @Override // p124.InterfaceC2541
    /* JADX INFO: renamed from: Ⲩ */
    public float mo9085(android.graphics.RectF rectF) {
        return java.lang.Math.max(0.0f, this.f11097.mo9085(rectF) + this.f11096);
    }
}
