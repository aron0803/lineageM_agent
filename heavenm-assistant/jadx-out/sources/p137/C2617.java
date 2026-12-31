package p137;

/* JADX INFO: renamed from: 䅗.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2617<K, V> {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int f11339;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f11340;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f11341;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f11342;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.util.LinkedHashMap<K, V> f11343;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f11344;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f11345;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f11346;

    public C2617(int i) {
        if (i <= 0) {
            throw new java.lang.IllegalArgumentException("maxSize <= 0");
        }
        this.f11341 = i;
        this.f11343 = new java.util.LinkedHashMap<>(0, 0.75f, true);
    }

    public final synchronized java.lang.String toString() {
        int i;
        int i2;
        try {
            i = this.f11344;
            i2 = this.f11339 + i;
        } catch (java.lang.Throwable th) {
            throw th;
        }
        return java.lang.String.format(java.util.Locale.US, "LruCache[maxSize=%d,hits=%d,misses=%d,hitRate=%d%%]", java.lang.Integer.valueOf(this.f11341), java.lang.Integer.valueOf(this.f11344), java.lang.Integer.valueOf(this.f11339), java.lang.Integer.valueOf(i2 != 0 ? (i * 100) / i2 : 0));
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final V m9413(K k) {
        V vPut;
        if (k == null) {
            throw new java.lang.NullPointerException("key == null");
        }
        synchronized (this) {
            try {
                V v = this.f11343.get(k);
                if (v != null) {
                    this.f11344++;
                    return v;
                }
                this.f11339++;
                V vM9415 = m9415(k);
                if (vM9415 == null) {
                    return null;
                }
                synchronized (this) {
                    try {
                        this.f11346++;
                        vPut = this.f11343.put(k, vM9415);
                        if (vPut != null) {
                            this.f11343.put(k, vPut);
                        } else {
                            this.f11340 += m9418(k, vM9415);
                        }
                    } catch (java.lang.Throwable th) {
                        throw th;
                    }
                }
                if (vPut != null) {
                    m9412(false, k, vM9415, vPut);
                    return vPut;
                }
                m9416(this.f11341);
                return vM9415;
            } catch (java.lang.Throwable th2) {
                throw th2;
            }
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int m9414(K k, V v) {
        return 1;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public V m9415(K k) {
        return null;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m9416(int i) {
        K key;
        V value;
        while (true) {
            synchronized (this) {
                try {
                    if (this.f11340 < 0 || (this.f11343.isEmpty() && this.f11340 != 0)) {
                        break;
                    }
                    if (this.f11340 > i && !this.f11343.isEmpty()) {
                        java.util.Map.Entry<K, V> next = this.f11343.entrySet().iterator().next();
                        key = next.getKey();
                        value = next.getValue();
                        this.f11343.remove(key);
                        this.f11340 -= m9418(key, value);
                        this.f11342++;
                    }
                    return;
                } catch (java.lang.Throwable th) {
                    throw th;
                }
            }
            m9412(true, key, value, null);
        }
        throw new java.lang.IllegalStateException(getClass().getName() + ".sizeOf() is reporting inconsistent results!");
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final V m9417(K k, V v) {
        V vPut;
        if (k == null || v == null) {
            throw new java.lang.NullPointerException("key == null || value == null");
        }
        synchronized (this) {
            try {
                this.f11345++;
                this.f11340 += m9418(k, v);
                vPut = this.f11343.put(k, v);
                if (vPut != null) {
                    this.f11340 -= m9418(k, vPut);
                }
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
        if (vPut != null) {
            m9412(false, k, vPut, v);
        }
        m9416(this.f11341);
        return vPut;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final int m9418(K k, V v) {
        int iM9414 = m9414(k, v);
        if (iM9414 >= 0) {
            return iM9414;
        }
        throw new java.lang.IllegalStateException("Negative size: " + k + "=" + v);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m9412(boolean z, K k, V v, V v2) {
    }
}
