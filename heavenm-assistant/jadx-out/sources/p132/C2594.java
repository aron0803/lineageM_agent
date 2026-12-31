package p132;

/* JADX INFO: renamed from: 䀻.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2594<F, S> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final S f11274;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final F f11275;

    public boolean equals(java.lang.Object obj) {
        if (!(obj instanceof p132.C2594)) {
            return false;
        }
        p132.C2594 c2594 = (p132.C2594) obj;
        return p132.C2590.m9314(c2594.f11275, this.f11275) && p132.C2590.m9314(c2594.f11274, this.f11274);
    }

    public int hashCode() {
        F f = this.f11275;
        int iHashCode = f == null ? 0 : f.hashCode();
        S s = this.f11274;
        return iHashCode ^ (s != null ? s.hashCode() : 0);
    }

    public java.lang.String toString() {
        return "Pair{" + this.f11275 + " " + this.f11274 + "}";
    }
}
