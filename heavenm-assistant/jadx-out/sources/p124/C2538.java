package p124;

/* JADX INFO: renamed from: 㺹.ᜩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2538 implements p124.InterfaceC2541 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final float f11095;

    public C2538(float f) {
        this.f11095 = f;
    }

    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof p124.C2538) && this.f11095 == ((p124.C2538) obj).f11095;
    }

    public int hashCode() {
        return java.util.Arrays.hashCode(new java.lang.Object[]{java.lang.Float.valueOf(this.f11095)});
    }

    @Override // p124.InterfaceC2541
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public float mo9085(android.graphics.RectF rectF) {
        return this.f11095 * rectF.height();
    }
}
