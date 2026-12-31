package p105;

/* JADX INFO: renamed from: 㠇.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2164 extends p105.AbstractC2201 implements java.lang.Iterable<p105.AbstractC2201> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.util.ArrayList<p105.AbstractC2201> f10296 = new java.util.ArrayList<>();

    public boolean equals(java.lang.Object obj) {
        if (obj != this) {
            return (obj instanceof p105.C2164) && ((p105.C2164) obj).f10296.equals(this.f10296);
        }
        return true;
    }

    public int hashCode() {
        return this.f10296.hashCode();
    }

    @Override // java.lang.Iterable
    public java.util.Iterator<p105.AbstractC2201> iterator() {
        return this.f10296.iterator();
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m7880(p105.AbstractC2201 abstractC2201) {
        if (abstractC2201 == null) {
            abstractC2201 = p105.C2206.f10361;
        }
        this.f10296.add(abstractC2201);
    }
}
