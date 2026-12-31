package p088;

/* JADX INFO: renamed from: わ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1770<T> {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p132.InterfaceC2595<java.util.ArrayList<T>> f9050 = new p132.C2591(10);

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p137.C2615<T, java.util.ArrayList<T>> f9048 = new p137.C2615<>();

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.util.ArrayList<T> f9049 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final java.util.HashSet<T> f9051 = new java.util.HashSet<>();

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public java.util.List<T> m7147(T t) {
        int size = this.f9048.size();
        java.util.ArrayList arrayList = null;
        for (int i = 0; i < size; i++) {
            java.util.ArrayList<T> arrayListM9398 = this.f9048.m9398(i);
            if (arrayListM9398 != null && arrayListM9398.contains(t)) {
                if (arrayList == null) {
                    arrayList = new java.util.ArrayList();
                }
                arrayList.add(this.f9048.m9390(i));
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public java.util.ArrayList<T> m7148() {
        this.f9049.clear();
        this.f9051.clear();
        int size = this.f9048.size();
        for (int i = 0; i < size; i++) {
            m7157(this.f9048.m9390(i), this.f9049, this.f9051);
        }
        return this.f9049;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m7149(T t) {
        if (this.f9048.containsKey(t)) {
            return;
        }
        this.f9048.put(t, null);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m7150() {
        int size = this.f9048.size();
        for (int i = 0; i < size; i++) {
            java.util.ArrayList<T> arrayListM9398 = this.f9048.m9398(i);
            if (arrayListM9398 != null) {
                m7154(arrayListM9398);
            }
        }
        this.f9048.clear();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final java.util.ArrayList<T> m7151() {
        java.util.ArrayList<T> arrayListMo9315 = this.f9050.mo9315();
        return arrayListMo9315 == null ? new java.util.ArrayList<>() : arrayListMo9315;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m7152(T t, T t2) {
        if (!this.f9048.containsKey(t) || !this.f9048.containsKey(t2)) {
            throw new java.lang.IllegalArgumentException("All nodes must be present in the graph before being added as an edge");
        }
        java.util.ArrayList<T> arrayListM7151 = this.f9048.get(t);
        if (arrayListM7151 == null) {
            arrayListM7151 = m7151();
            this.f9048.put(t, arrayListM7151);
        }
        arrayListM7151.add(t2);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public java.util.List m7153(T t) {
        return this.f9048.get(t);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final void m7154(java.util.ArrayList<T> arrayList) {
        arrayList.clear();
        this.f9050.mo9317(arrayList);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean m7155(T t) {
        return this.f9048.containsKey(t);
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean m7156(T t) {
        int size = this.f9048.size();
        for (int i = 0; i < size; i++) {
            java.util.ArrayList<T> arrayListM9398 = this.f9048.m9398(i);
            if (arrayListM9398 != null && arrayListM9398.contains(t)) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final void m7157(T t, java.util.ArrayList<T> arrayList, java.util.HashSet<T> hashSet) {
        if (arrayList.contains(t)) {
            return;
        }
        if (hashSet.contains(t)) {
            throw new java.lang.RuntimeException("This graph contains cyclic dependencies");
        }
        hashSet.add(t);
        java.util.ArrayList<T> arrayList2 = this.f9048.get(t);
        if (arrayList2 != null) {
            int size = arrayList2.size();
            for (int i = 0; i < size; i++) {
                m7157(arrayList2.get(i), arrayList, hashSet);
            }
        }
        hashSet.remove(t);
        arrayList.add(t);
    }
}
