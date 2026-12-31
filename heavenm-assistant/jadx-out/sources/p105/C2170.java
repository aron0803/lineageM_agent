package p105;

/* JADX INFO: renamed from: 㠇.ᠰ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2170 extends p105.AbstractC2201 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p059.C1353<java.lang.String, p105.AbstractC2201> f10298 = new p059.C1353<>(false);

    public boolean equals(java.lang.Object obj) {
        if (obj != this) {
            return (obj instanceof p105.C2170) && ((p105.C2170) obj).f10298.equals(this.f10298);
        }
        return true;
    }

    public int hashCode() {
        return this.f10298.hashCode();
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m7893(java.lang.String str, p105.AbstractC2201 abstractC2201) {
        p059.C1353<java.lang.String, p105.AbstractC2201> c1353 = this.f10298;
        if (abstractC2201 == null) {
            abstractC2201 = p105.C2206.f10361;
        }
        c1353.put(str, abstractC2201);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public java.util.Set<java.util.Map.Entry<java.lang.String, p105.AbstractC2201>> m7894() {
        return this.f10298.entrySet();
    }
}
