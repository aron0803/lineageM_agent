package p124;

/* JADX INFO: renamed from: 㺹.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2543 implements p124.InterfaceC2541 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final float f11098;

    public C2543(float f) {
        this.f11098 = f;
    }

    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof p124.C2543) && this.f11098 == ((p124.C2543) obj).f11098;
    }

    public int hashCode() {
        return java.util.Arrays.hashCode(new java.lang.Object[]{java.lang.Float.valueOf(this.f11098)});
    }

    @Override // p124.InterfaceC2541
    /* JADX INFO: renamed from: Ⲩ */
    public float mo9085(android.graphics.RectF rectF) {
        return this.f11098;
    }
}
