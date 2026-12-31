package p059;

/* JADX INFO: renamed from: ᮋ.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1353<K, V> extends java.util.AbstractMap<K, V> implements java.io.Serializable {

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static final java.util.Comparator<java.lang.Comparable> f6381 = new p059.C1353.C1358();

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public p059.C1353<K, V>.C1354 f6382;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public p059.C1353<K, V>.C1356 f6383;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.util.Comparator<? super K> f6384;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final boolean f6385;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f6386;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final p059.C1353.C1360<K, V> f6387;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p059.C1353.C1360<K, V> f6388;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f6389;

    /* JADX INFO: renamed from: ᮋ.Խ$ᡋ, reason: contains not printable characters */
    public class C1354 extends java.util.AbstractSet<java.util.Map.Entry<K, V>> {

        /* JADX INFO: renamed from: ᮋ.Խ$ᡋ$Ⲩ, reason: contains not printable characters */
        public class C1355 extends p059.C1353<K, V>.AbstractC1359<java.util.Map.Entry<K, V>> {
            public C1355() {
                super();
            }

            @Override // java.util.Iterator
            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public java.util.Map.Entry<K, V> next() {
                return m6209();
            }
        }

        public C1354() {
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public void clear() {
            p059.C1353.this.clear();
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public boolean contains(java.lang.Object obj) {
            return (obj instanceof java.util.Map.Entry) && p059.C1353.this.m6201((java.util.Map.Entry) obj) != null;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
        public java.util.Iterator<java.util.Map.Entry<K, V>> iterator() {
            return new p059.C1353.C1354.C1355();
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public boolean remove(java.lang.Object obj) {
            p059.C1353.C1360<K, V> c1360M6201;
            if (!(obj instanceof java.util.Map.Entry) || (c1360M6201 = p059.C1353.this.m6201((java.util.Map.Entry) obj)) == null) {
                return false;
            }
            p059.C1353.this.m6202(c1360M6201, true);
            return true;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public int size() {
            return p059.C1353.this.f6389;
        }
    }

    /* JADX INFO: renamed from: ᮋ.Խ$ⰼ, reason: contains not printable characters */
    public final class C1356 extends java.util.AbstractSet<K> {

        /* JADX INFO: renamed from: ᮋ.Խ$ⰼ$Ⲩ, reason: contains not printable characters */
        public class C1357 extends p059.C1353<K, V>.AbstractC1359<K> {
            public C1357() {
                super();
            }

            @Override // java.util.Iterator
            public K next() {
                return m6209().f6403;
            }
        }

        public C1356() {
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public void clear() {
            p059.C1353.this.clear();
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public boolean contains(java.lang.Object obj) {
            return p059.C1353.this.containsKey(obj);
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
        public java.util.Iterator<K> iterator() {
            return new p059.C1353.C1356.C1357();
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public boolean remove(java.lang.Object obj) {
            return p059.C1353.this.m6203(obj) != null;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public int size() {
            return p059.C1353.this.f6389;
        }
    }

    /* JADX INFO: renamed from: ᮋ.Խ$Ⲩ, reason: contains not printable characters */
    public class C1358 implements java.util.Comparator<java.lang.Comparable> {
        @Override // java.util.Comparator
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public int compare(java.lang.Comparable comparable, java.lang.Comparable comparable2) {
            return comparable.compareTo(comparable2);
        }
    }

    /* JADX INFO: renamed from: ᮋ.Խ$㷘, reason: contains not printable characters */
    public abstract class AbstractC1359<T> implements java.util.Iterator<T> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p059.C1353.C1360<K, V> f6394;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p059.C1353.C1360<K, V> f6395 = null;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f6396;

        public AbstractC1359() {
            this.f6394 = p059.C1353.this.f6387.f6406;
            this.f6396 = p059.C1353.this.f6386;
        }

        @Override // java.util.Iterator
        public final boolean hasNext() {
            return this.f6394 != p059.C1353.this.f6387;
        }

        @Override // java.util.Iterator
        public final void remove() {
            p059.C1353.C1360<K, V> c1360 = this.f6395;
            if (c1360 == null) {
                throw new java.lang.IllegalStateException();
            }
            p059.C1353.this.m6202(c1360, true);
            this.f6395 = null;
            this.f6396 = p059.C1353.this.f6386;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final p059.C1353.C1360<K, V> m6209() {
            p059.C1353.C1360<K, V> c1360 = this.f6394;
            p059.C1353 c1353 = p059.C1353.this;
            if (c1360 == c1353.f6387) {
                throw new java.util.NoSuchElementException();
            }
            if (c1353.f6386 != this.f6396) {
                throw new java.util.ConcurrentModificationException();
            }
            this.f6394 = c1360.f6406;
            this.f6395 = c1360;
            return c1360;
        }
    }

    public C1353() {
        this(f6381, true);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static boolean m6197(java.lang.Object obj, java.lang.Object obj2) {
        return java.util.Objects.equals(obj, obj2);
    }

    @Override // java.util.AbstractMap, java.util.Map
    public void clear() {
        this.f6388 = null;
        this.f6389 = 0;
        this.f6386++;
        p059.C1353.C1360<K, V> c1360 = this.f6387;
        c1360.f6402 = c1360;
        c1360.f6406 = c1360;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public boolean containsKey(java.lang.Object obj) {
        return m6204(obj) != null;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public java.util.Set<java.util.Map.Entry<K, V>> entrySet() {
        p059.C1353<K, V>.C1354 c1354 = this.f6382;
        if (c1354 != null) {
            return c1354;
        }
        p059.C1353<K, V>.C1354 c1355 = new p059.C1353.C1354();
        this.f6382 = c1355;
        return c1355;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public V get(java.lang.Object obj) {
        p059.C1353.C1360<K, V> c1360M6204 = m6204(obj);
        if (c1360M6204 != null) {
            return c1360M6204.f6399;
        }
        return null;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public java.util.Set<K> keySet() {
        p059.C1353<K, V>.C1356 c1356 = this.f6383;
        if (c1356 != null) {
            return c1356;
        }
        p059.C1353<K, V>.C1356 c1357 = new p059.C1353.C1356();
        this.f6383 = c1357;
        return c1357;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public V put(K k, V v) {
        if (k == null) {
            throw new java.lang.NullPointerException("key == null");
        }
        if (v == null && !this.f6385) {
            throw new java.lang.NullPointerException("value == null");
        }
        p059.C1353.C1360<K, V> c1360M6200 = m6200(k, true);
        V v2 = c1360M6200.f6399;
        c1360M6200.f6399 = v;
        return v2;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public V remove(java.lang.Object obj) {
        p059.C1353.C1360<K, V> c1360M6203 = m6203(obj);
        if (c1360M6203 != null) {
            return c1360M6203.f6399;
        }
        return null;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public int size() {
        return this.f6389;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final void m6198(p059.C1353.C1360<K, V> c1360, p059.C1353.C1360<K, V> c1361) {
        p059.C1353.C1360<K, V> c1362 = c1360.f6400;
        c1360.f6400 = null;
        if (c1361 != null) {
            c1361.f6400 = c1362;
        }
        if (c1362 == null) {
            this.f6388 = c1361;
        } else if (c1362.f6401 == c1360) {
            c1362.f6401 = c1361;
        } else {
            c1362.f6404 = c1361;
        }
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final void m6199(p059.C1353.C1360<K, V> c1360) {
        p059.C1353.C1360<K, V> c1361 = c1360.f6401;
        p059.C1353.C1360<K, V> c1362 = c1360.f6404;
        p059.C1353.C1360<K, V> c1363 = c1362.f6401;
        p059.C1353.C1360<K, V> c1364 = c1362.f6404;
        c1360.f6404 = c1363;
        if (c1363 != null) {
            c1363.f6400 = c1360;
        }
        m6198(c1360, c1362);
        c1362.f6401 = c1360;
        c1360.f6400 = c1362;
        int iMax = java.lang.Math.max(c1361 != null ? c1361.f6405 : 0, c1363 != null ? c1363.f6405 : 0) + 1;
        c1360.f6405 = iMax;
        c1362.f6405 = java.lang.Math.max(iMax, c1364 != null ? c1364.f6405 : 0) + 1;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p059.C1353.C1360<K, V> m6200(K k, boolean z) {
        int iCompareTo;
        p059.C1353.C1360<K, V> c1360;
        java.util.Comparator<? super K> comparator = this.f6384;
        p059.C1353.C1360<K, V> c1361 = this.f6388;
        if (c1361 != null) {
            java.lang.Comparable comparable = comparator == f6381 ? (java.lang.Comparable) k : null;
            while (true) {
                iCompareTo = comparable != null ? comparable.compareTo(c1361.f6403) : comparator.compare(k, c1361.f6403);
                if (iCompareTo == 0) {
                    return c1361;
                }
                p059.C1353.C1360<K, V> c1362 = iCompareTo < 0 ? c1361.f6401 : c1361.f6404;
                if (c1362 == null) {
                    break;
                }
                c1361 = c1362;
            }
        } else {
            iCompareTo = 0;
        }
        p059.C1353.C1360<K, V> c1363 = c1361;
        if (!z) {
            return null;
        }
        p059.C1353.C1360<K, V> c1364 = this.f6387;
        if (c1363 != null) {
            c1360 = new p059.C1353.C1360<>(this.f6385, c1363, k, c1364, c1364.f6402);
            if (iCompareTo < 0) {
                c1363.f6401 = c1360;
            } else {
                c1363.f6404 = c1360;
            }
            m6206(c1363, true);
        } else {
            if (comparator == f6381 && !(k instanceof java.lang.Comparable)) {
                throw new java.lang.ClassCastException(k.getClass().getName() + " is not Comparable");
            }
            c1360 = new p059.C1353.C1360<>(this.f6385, c1363, k, c1364, c1364.f6402);
            this.f6388 = c1360;
        }
        this.f6389++;
        this.f6386++;
        return c1360;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p059.C1353.C1360<K, V> m6201(java.util.Map.Entry<?, ?> entry) {
        p059.C1353.C1360<K, V> c1360M6204 = m6204(entry.getKey());
        if (c1360M6204 == null || !m6197(c1360M6204.f6399, entry.getValue())) {
            return null;
        }
        return c1360M6204;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m6202(p059.C1353.C1360<K, V> c1360, boolean z) {
        int i;
        if (z) {
            p059.C1353.C1360<K, V> c1361 = c1360.f6402;
            c1361.f6406 = c1360.f6406;
            c1360.f6406.f6402 = c1361;
        }
        p059.C1353.C1360<K, V> c1362 = c1360.f6401;
        p059.C1353.C1360<K, V> c1363 = c1360.f6404;
        p059.C1353.C1360<K, V> c1364 = c1360.f6400;
        int i2 = 0;
        if (c1362 == null || c1363 == null) {
            if (c1362 != null) {
                m6198(c1360, c1362);
                c1360.f6401 = null;
            } else if (c1363 != null) {
                m6198(c1360, c1363);
                c1360.f6404 = null;
            } else {
                m6198(c1360, null);
            }
            m6206(c1364, false);
            this.f6389--;
            this.f6386++;
            return;
        }
        p059.C1353.C1360<K, V> c1360M6210 = c1362.f6405 > c1363.f6405 ? c1362.m6210() : c1363.m6211();
        m6202(c1360M6210, false);
        p059.C1353.C1360<K, V> c1365 = c1360.f6401;
        if (c1365 != null) {
            i = c1365.f6405;
            c1360M6210.f6401 = c1365;
            c1365.f6400 = c1360M6210;
            c1360.f6401 = null;
        } else {
            i = 0;
        }
        p059.C1353.C1360<K, V> c1366 = c1360.f6404;
        if (c1366 != null) {
            i2 = c1366.f6405;
            c1360M6210.f6404 = c1366;
            c1366.f6400 = c1360M6210;
            c1360.f6404 = null;
        }
        c1360M6210.f6405 = java.lang.Math.max(i, i2) + 1;
        m6198(c1360, c1360M6210);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public p059.C1353.C1360<K, V> m6203(java.lang.Object obj) {
        p059.C1353.C1360<K, V> c1360M6204 = m6204(obj);
        if (c1360M6204 != null) {
            m6202(c1360M6204, true);
        }
        return c1360M6204;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p059.C1353.C1360<K, V> m6204(java.lang.Object obj) {
        if (obj != 0) {
            try {
                return m6200(obj, false);
            } catch (java.lang.ClassCastException unused) {
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final void m6205(p059.C1353.C1360<K, V> c1360) {
        p059.C1353.C1360<K, V> c1361 = c1360.f6401;
        p059.C1353.C1360<K, V> c1362 = c1360.f6404;
        p059.C1353.C1360<K, V> c1363 = c1361.f6401;
        p059.C1353.C1360<K, V> c1364 = c1361.f6404;
        c1360.f6401 = c1364;
        if (c1364 != null) {
            c1364.f6400 = c1360;
        }
        m6198(c1360, c1361);
        c1361.f6404 = c1360;
        c1360.f6400 = c1361;
        int iMax = java.lang.Math.max(c1362 != null ? c1362.f6405 : 0, c1364 != null ? c1364.f6405 : 0) + 1;
        c1360.f6405 = iMax;
        c1361.f6405 = java.lang.Math.max(iMax, c1363 != null ? c1363.f6405 : 0) + 1;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final void m6206(p059.C1353.C1360<K, V> c1360, boolean z) {
        while (c1360 != null) {
            p059.C1353.C1360<K, V> c1361 = c1360.f6401;
            p059.C1353.C1360<K, V> c1362 = c1360.f6404;
            int i = c1361 != null ? c1361.f6405 : 0;
            int i2 = c1362 != null ? c1362.f6405 : 0;
            int i3 = i - i2;
            if (i3 == -2) {
                p059.C1353.C1360<K, V> c1363 = c1362.f6401;
                p059.C1353.C1360<K, V> c1364 = c1362.f6404;
                int i4 = (c1363 != null ? c1363.f6405 : 0) - (c1364 != null ? c1364.f6405 : 0);
                if (i4 == -1 || (i4 == 0 && !z)) {
                    m6199(c1360);
                } else {
                    m6205(c1362);
                    m6199(c1360);
                }
                if (z) {
                    return;
                }
            } else if (i3 == 2) {
                p059.C1353.C1360<K, V> c1365 = c1361.f6401;
                p059.C1353.C1360<K, V> c1366 = c1361.f6404;
                int i5 = (c1365 != null ? c1365.f6405 : 0) - (c1366 != null ? c1366.f6405 : 0);
                if (i5 == 1 || (i5 == 0 && !z)) {
                    m6205(c1360);
                } else {
                    m6199(c1361);
                    m6205(c1360);
                }
                if (z) {
                    return;
                }
            } else if (i3 == 0) {
                c1360.f6405 = i + 1;
                if (z) {
                    return;
                }
            } else {
                c1360.f6405 = java.lang.Math.max(i, i2) + 1;
                if (!z) {
                    return;
                }
            }
            c1360 = c1360.f6400;
        }
    }

    public C1353(boolean z) {
        this(f6381, z);
    }

    public C1353(java.util.Comparator<? super K> comparator, boolean z) {
        this.f6389 = 0;
        this.f6386 = 0;
        this.f6384 = comparator == null ? f6381 : comparator;
        this.f6385 = z;
        this.f6387 = new p059.C1353.C1360<>(z);
    }

    /* JADX INFO: renamed from: ᮋ.Խ$䊌, reason: contains not printable characters */
    public static final class C1360<K, V> implements java.util.Map.Entry<K, V> {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public final boolean f6398;

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public V f6399;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p059.C1353.C1360<K, V> f6400;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p059.C1353.C1360<K, V> f6401;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public p059.C1353.C1360<K, V> f6402;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public final K f6403;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public p059.C1353.C1360<K, V> f6404;

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public int f6405;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public p059.C1353.C1360<K, V> f6406;

        public C1360(boolean z) {
            this.f6403 = null;
            this.f6398 = z;
            this.f6402 = this;
            this.f6406 = this;
        }

        @Override // java.util.Map.Entry
        public boolean equals(java.lang.Object obj) {
            if (obj instanceof java.util.Map.Entry) {
                java.util.Map.Entry entry = (java.util.Map.Entry) obj;
                K k = this.f6403;
                if (k != null ? k.equals(entry.getKey()) : entry.getKey() == null) {
                    V v = this.f6399;
                    if (v == null) {
                        if (entry.getValue() == null) {
                            return true;
                        }
                    } else if (v.equals(entry.getValue())) {
                        return true;
                    }
                }
            }
            return false;
        }

        @Override // java.util.Map.Entry
        public K getKey() {
            return this.f6403;
        }

        @Override // java.util.Map.Entry
        public V getValue() {
            return this.f6399;
        }

        @Override // java.util.Map.Entry
        public int hashCode() {
            K k = this.f6403;
            int iHashCode = k == null ? 0 : k.hashCode();
            V v = this.f6399;
            return iHashCode ^ (v != null ? v.hashCode() : 0);
        }

        @Override // java.util.Map.Entry
        public V setValue(V v) {
            if (v == null && !this.f6398) {
                throw new java.lang.NullPointerException("value == null");
            }
            V v2 = this.f6399;
            this.f6399 = v;
            return v2;
        }

        public java.lang.String toString() {
            return this.f6403 + "=" + this.f6399;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p059.C1353.C1360<K, V> m6210() {
            p059.C1353.C1360<K, V> c1360 = this;
            for (p059.C1353.C1360<K, V> c1361 = this.f6404; c1361 != null; c1361 = c1361.f6404) {
                c1360 = c1361;
            }
            return c1360;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public p059.C1353.C1360<K, V> m6211() {
            p059.C1353.C1360<K, V> c1360 = this;
            for (p059.C1353.C1360<K, V> c1361 = this.f6401; c1361 != null; c1361 = c1361.f6401) {
                c1360 = c1361;
            }
            return c1360;
        }

        public C1360(boolean z, p059.C1353.C1360<K, V> c1360, K k, p059.C1353.C1360<K, V> c1361, p059.C1353.C1360<K, V> c1362) {
            this.f6400 = c1360;
            this.f6403 = k;
            this.f6398 = z;
            this.f6405 = 1;
            this.f6406 = c1361;
            this.f6402 = c1362;
            c1362.f6406 = this;
            c1361.f6402 = this;
        }
    }
}
