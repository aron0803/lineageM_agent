package p137;

/* JADX INFO: renamed from: 䅗.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2613<K, V> extends p137.C2615<K, V> implements java.util.Map<K, V> {

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public p137.AbstractC2607<K, V> f11325;

    /* JADX INFO: renamed from: 䅗.Ⲩ$Ⲩ, reason: contains not printable characters */
    public class C2614 extends p137.AbstractC2607<K, V> {
        public C2614() {
        }

        @Override // p137.AbstractC2607
        /* JADX INFO: renamed from: Խ */
        public void mo9359(int i) {
            p137.C2613.this.m9395(i);
        }

        @Override // p137.AbstractC2607
        /* JADX INFO: renamed from: ᜩ */
        public V mo9360(int i, V v) {
            return p137.C2613.this.m9396(i, v);
        }

        @Override // p137.AbstractC2607
        /* JADX INFO: renamed from: ᡋ */
        public java.lang.Object mo9361(int i, int i2) {
            return p137.C2613.this.f11332[(i << 1) + i2];
        }

        @Override // p137.AbstractC2607
        /* JADX INFO: renamed from: ⰼ */
        public java.util.Map<K, V> mo9362() {
            return p137.C2613.this;
        }

        @Override // p137.AbstractC2607
        /* JADX INFO: renamed from: ⱍ */
        public int mo9363(java.lang.Object obj) {
            return p137.C2613.this.m9389(obj);
        }

        @Override // p137.AbstractC2607
        /* JADX INFO: renamed from: Ⲩ */
        public void mo9364() {
            p137.C2613.this.clear();
        }

        @Override // p137.AbstractC2607
        /* JADX INFO: renamed from: 㫗 */
        public void mo9365(K k, V v) {
            p137.C2613.this.put(k, v);
        }

        @Override // p137.AbstractC2607
        /* JADX INFO: renamed from: 㷘 */
        public int mo9366() {
            return p137.C2613.this.f11333;
        }

        @Override // p137.AbstractC2607
        /* JADX INFO: renamed from: 䊌 */
        public int mo9367(java.lang.Object obj) {
            return p137.C2613.this.m9392(obj);
        }
    }

    public C2613() {
    }

    @Override // java.util.Map
    public java.util.Set<java.util.Map.Entry<K, V>> entrySet() {
        return m9386().m9380();
    }

    @Override // java.util.Map
    public java.util.Set<K> keySet() {
        return m9386().m9382();
    }

    @Override // java.util.Map
    public void putAll(java.util.Map<? extends K, ? extends V> map) {
        m9391(this.f11333 + map.size());
        for (java.util.Map.Entry<? extends K, ? extends V> entry : map.entrySet()) {
            put(entry.getKey(), entry.getValue());
        }
    }

    @Override // java.util.Map
    public java.util.Collection<V> values() {
        return m9386().m9379();
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean m9385(java.util.Collection<?> collection) {
        return p137.AbstractC2607.m9374(this, collection);
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public final p137.AbstractC2607<K, V> m9386() {
        if (this.f11325 == null) {
            this.f11325 = new p137.C2613.C2614();
        }
        return this.f11325;
    }

    public C2613(p137.C2615 c2615) {
        super(c2615);
    }
}
