package androidx.lifecycle;

/* JADX INFO: renamed from: androidx.lifecycle.ⲏ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0364 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.util.HashMap<java.lang.String, androidx.lifecycle.AbstractC0374> f1466 = new java.util.HashMap<>();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final androidx.lifecycle.AbstractC0374 m1559(java.lang.String str) {
        return this.f1466.get(str);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.util.Set<java.lang.String> m1560() {
        return new java.util.HashSet(this.f1466.keySet());
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m1561() {
        java.util.Iterator<androidx.lifecycle.AbstractC0374> it = this.f1466.values().iterator();
        while (it.hasNext()) {
            it.next().m1583();
        }
        this.f1466.clear();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final void m1562(java.lang.String str, androidx.lifecycle.AbstractC0374 abstractC0374) {
        androidx.lifecycle.AbstractC0374 abstractC0374Put = this.f1466.put(str, abstractC0374);
        if (abstractC0374Put != null) {
            abstractC0374Put.mo1473();
        }
    }
}
