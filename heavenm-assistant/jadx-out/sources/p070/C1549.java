package p070;

/* JADX INFO: renamed from: Ὗ.わ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1549 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.view.View f8166;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.util.Map<java.lang.String, java.lang.Object> f8168 = new java.util.HashMap();

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.util.ArrayList<p070.AbstractC1565> f8167 = new java.util.ArrayList<>();

    @java.lang.Deprecated
    public C1549() {
    }

    public boolean equals(java.lang.Object obj) {
        if (!(obj instanceof p070.C1549)) {
            return false;
        }
        p070.C1549 c1549 = (p070.C1549) obj;
        return this.f8166 == c1549.f8166 && this.f8168.equals(c1549.f8168);
    }

    public int hashCode() {
        return (this.f8166.hashCode() * 31) + this.f8168.hashCode();
    }

    public java.lang.String toString() {
        java.lang.String str = (("TransitionValues@" + java.lang.Integer.toHexString(hashCode()) + ":\n") + "    view = " + this.f8166 + "\n") + "    values:";
        for (java.lang.String str2 : this.f8168.keySet()) {
            str = str + "    " + str2 + ": " + this.f8168.get(str2) + "\n";
        }
        return str;
    }

    public C1549(android.view.View view) {
        this.f8166 = view;
    }
}
