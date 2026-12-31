package p041;

/* JADX INFO: renamed from: ᔫ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1209<K, V> extends p041.C1202<K, V> {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public java.util.HashMap<K, p041.C1202.C1204<K, V>> f5158 = new java.util.HashMap<>();

    public boolean contains(K k) {
        return this.f5158.containsKey(k);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public java.util.Map.Entry<K, V> m5721(K k) {
        if (contains(k)) {
            return this.f5158.get(k).f5152;
        }
        return null;
    }

    @Override // p041.C1202
    /* JADX INFO: renamed from: ᡋ */
    public p041.C1202.C1204<K, V> mo5708(K k) {
        return this.f5158.get(k);
    }

    @Override // p041.C1202
    /* JADX INFO: renamed from: ⱍ */
    public V mo5710(K k, V v) {
        p041.C1202.C1204<K, V> c1204Mo5708 = mo5708(k);
        if (c1204Mo5708 != null) {
            return c1204Mo5708.f5150;
        }
        this.f5158.put(k, m5714(k, v));
        return null;
    }

    @Override // p041.C1202
    /* JADX INFO: renamed from: 㫗 */
    public V mo5712(K k) {
        V v = (V) super.mo5712(k);
        this.f5158.remove(k);
        return v;
    }
}
