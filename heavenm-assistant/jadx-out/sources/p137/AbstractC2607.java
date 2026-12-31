package p137;

/* JADX INFO: renamed from: 䅗.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC2607<K, V> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p137.AbstractC2607<K, V>.C2609 f11310;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p137.AbstractC2607<K, V>.C2612 f11311;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p137.AbstractC2607<K, V>.C2608 f11312;

    /* JADX INFO: renamed from: 䅗.ⱍ$ᡋ, reason: contains not printable characters */
    public final class C2608 implements java.util.Set<java.util.Map.Entry<K, V>> {
        public C2608() {
        }

        @Override // java.util.Set, java.util.Collection
        public boolean addAll(java.util.Collection<? extends java.util.Map.Entry<K, V>> collection) {
            int iMo9366 = p137.AbstractC2607.this.mo9366();
            for (java.util.Map.Entry<K, V> entry : collection) {
                p137.AbstractC2607.this.mo9365(entry.getKey(), entry.getValue());
            }
            return iMo9366 != p137.AbstractC2607.this.mo9366();
        }

        @Override // java.util.Set, java.util.Collection
        public void clear() {
            p137.AbstractC2607.this.mo9364();
        }

        @Override // java.util.Set, java.util.Collection
        public boolean contains(java.lang.Object obj) {
            if (!(obj instanceof java.util.Map.Entry)) {
                return false;
            }
            java.util.Map.Entry entry = (java.util.Map.Entry) obj;
            int iMo9367 = p137.AbstractC2607.this.mo9367(entry.getKey());
            if (iMo9367 < 0) {
                return false;
            }
            return p137.C2606.m9369(p137.AbstractC2607.this.mo9361(iMo9367, 1), entry.getValue());
        }

        @Override // java.util.Set, java.util.Collection
        public boolean containsAll(java.util.Collection<?> collection) {
            java.util.Iterator<?> it = collection.iterator();
            while (it.hasNext()) {
                if (!contains(it.next())) {
                    return false;
                }
            }
            return true;
        }

        @Override // java.util.Set, java.util.Collection
        public boolean equals(java.lang.Object obj) {
            return p137.AbstractC2607.m9376(this, obj);
        }

        @Override // java.util.Set, java.util.Collection
        public int hashCode() {
            int iHashCode = 0;
            for (int iMo9366 = p137.AbstractC2607.this.mo9366() - 1; iMo9366 >= 0; iMo9366--) {
                java.lang.Object objMo9361 = p137.AbstractC2607.this.mo9361(iMo9366, 0);
                java.lang.Object objMo9362 = p137.AbstractC2607.this.mo9361(iMo9366, 1);
                iHashCode += (objMo9361 == null ? 0 : objMo9361.hashCode()) ^ (objMo9362 == null ? 0 : objMo9362.hashCode());
            }
            return iHashCode;
        }

        @Override // java.util.Set, java.util.Collection
        public boolean isEmpty() {
            return p137.AbstractC2607.this.mo9366() == 0;
        }

        @Override // java.util.Set, java.util.Collection, java.lang.Iterable
        public java.util.Iterator<java.util.Map.Entry<K, V>> iterator() {
            return new p137.AbstractC2607.C2611();
        }

        @Override // java.util.Set, java.util.Collection
        public boolean remove(java.lang.Object obj) {
            throw new java.lang.UnsupportedOperationException();
        }

        @Override // java.util.Set, java.util.Collection
        public boolean removeAll(java.util.Collection<?> collection) {
            throw new java.lang.UnsupportedOperationException();
        }

        @Override // java.util.Set, java.util.Collection
        public boolean retainAll(java.util.Collection<?> collection) {
            throw new java.lang.UnsupportedOperationException();
        }

        @Override // java.util.Set, java.util.Collection
        public int size() {
            return p137.AbstractC2607.this.mo9366();
        }

        @Override // java.util.Set, java.util.Collection
        public java.lang.Object[] toArray() {
            throw new java.lang.UnsupportedOperationException();
        }

        @Override // java.util.Set, java.util.Collection
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public boolean add(java.util.Map.Entry<K, V> entry) {
            throw new java.lang.UnsupportedOperationException();
        }

        @Override // java.util.Set, java.util.Collection
        public <T> T[] toArray(T[] tArr) {
            throw new java.lang.UnsupportedOperationException();
        }
    }

    /* JADX INFO: renamed from: 䅗.ⱍ$ⰼ, reason: contains not printable characters */
    public final class C2609 implements java.util.Set<K> {
        public C2609() {
        }

        @Override // java.util.Set, java.util.Collection
        public boolean add(K k) {
            throw new java.lang.UnsupportedOperationException();
        }

        @Override // java.util.Set, java.util.Collection
        public boolean addAll(java.util.Collection<? extends K> collection) {
            throw new java.lang.UnsupportedOperationException();
        }

        @Override // java.util.Set, java.util.Collection
        public void clear() {
            p137.AbstractC2607.this.mo9364();
        }

        @Override // java.util.Set, java.util.Collection
        public boolean contains(java.lang.Object obj) {
            return p137.AbstractC2607.this.mo9367(obj) >= 0;
        }

        @Override // java.util.Set, java.util.Collection
        public boolean containsAll(java.util.Collection<?> collection) {
            return p137.AbstractC2607.m9377(p137.AbstractC2607.this.mo9362(), collection);
        }

        @Override // java.util.Set, java.util.Collection
        public boolean equals(java.lang.Object obj) {
            return p137.AbstractC2607.m9376(this, obj);
        }

        @Override // java.util.Set, java.util.Collection
        public int hashCode() {
            int iHashCode = 0;
            for (int iMo9366 = p137.AbstractC2607.this.mo9366() - 1; iMo9366 >= 0; iMo9366--) {
                java.lang.Object objMo9361 = p137.AbstractC2607.this.mo9361(iMo9366, 0);
                iHashCode += objMo9361 == null ? 0 : objMo9361.hashCode();
            }
            return iHashCode;
        }

        @Override // java.util.Set, java.util.Collection
        public boolean isEmpty() {
            return p137.AbstractC2607.this.mo9366() == 0;
        }

        @Override // java.util.Set, java.util.Collection, java.lang.Iterable
        public java.util.Iterator<K> iterator() {
            return new p137.AbstractC2607.C2610(0);
        }

        @Override // java.util.Set, java.util.Collection
        public boolean remove(java.lang.Object obj) {
            int iMo9367 = p137.AbstractC2607.this.mo9367(obj);
            if (iMo9367 < 0) {
                return false;
            }
            p137.AbstractC2607.this.mo9359(iMo9367);
            return true;
        }

        @Override // java.util.Set, java.util.Collection
        public boolean removeAll(java.util.Collection<?> collection) {
            return p137.AbstractC2607.m9375(p137.AbstractC2607.this.mo9362(), collection);
        }

        @Override // java.util.Set, java.util.Collection
        public boolean retainAll(java.util.Collection<?> collection) {
            return p137.AbstractC2607.m9374(p137.AbstractC2607.this.mo9362(), collection);
        }

        @Override // java.util.Set, java.util.Collection
        public int size() {
            return p137.AbstractC2607.this.mo9366();
        }

        @Override // java.util.Set, java.util.Collection
        public java.lang.Object[] toArray() {
            return p137.AbstractC2607.this.m9381(0);
        }

        @Override // java.util.Set, java.util.Collection
        public <T> T[] toArray(T[] tArr) {
            return (T[]) p137.AbstractC2607.this.m9378(tArr, 0);
        }
    }

    /* JADX INFO: renamed from: 䅗.ⱍ$Ⲩ, reason: contains not printable characters */
    public final class C2610<T> implements java.util.Iterator<T> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final int f11315;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f11316;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f11318;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public boolean f11319 = false;

        public C2610(int i) {
            this.f11315 = i;
            this.f11316 = p137.AbstractC2607.this.mo9366();
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this.f11318 < this.f11316;
        }

        @Override // java.util.Iterator
        public T next() {
            if (!hasNext()) {
                throw new java.util.NoSuchElementException();
            }
            T t = (T) p137.AbstractC2607.this.mo9361(this.f11318, this.f11315);
            this.f11318++;
            this.f11319 = true;
            return t;
        }

        @Override // java.util.Iterator
        public void remove() {
            if (!this.f11319) {
                throw new java.lang.IllegalStateException();
            }
            int i = this.f11318 - 1;
            this.f11318 = i;
            this.f11316--;
            this.f11319 = false;
            p137.AbstractC2607.this.mo9359(i);
        }
    }

    /* JADX INFO: renamed from: 䅗.ⱍ$㷘, reason: contains not printable characters */
    public final class C2611 implements java.util.Iterator<java.util.Map.Entry<K, V>>, java.util.Map.Entry<K, V> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f11320;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public boolean f11322 = false;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f11321 = -1;

        public C2611() {
            this.f11320 = p137.AbstractC2607.this.mo9366() - 1;
        }

        @Override // java.util.Map.Entry
        public boolean equals(java.lang.Object obj) {
            if (!this.f11322) {
                throw new java.lang.IllegalStateException("This container does not support retaining Map.Entry objects");
            }
            if (!(obj instanceof java.util.Map.Entry)) {
                return false;
            }
            java.util.Map.Entry entry = (java.util.Map.Entry) obj;
            return p137.C2606.m9369(entry.getKey(), p137.AbstractC2607.this.mo9361(this.f11321, 0)) && p137.C2606.m9369(entry.getValue(), p137.AbstractC2607.this.mo9361(this.f11321, 1));
        }

        @Override // java.util.Map.Entry
        public K getKey() {
            if (this.f11322) {
                return (K) p137.AbstractC2607.this.mo9361(this.f11321, 0);
            }
            throw new java.lang.IllegalStateException("This container does not support retaining Map.Entry objects");
        }

        @Override // java.util.Map.Entry
        public V getValue() {
            if (this.f11322) {
                return (V) p137.AbstractC2607.this.mo9361(this.f11321, 1);
            }
            throw new java.lang.IllegalStateException("This container does not support retaining Map.Entry objects");
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this.f11321 < this.f11320;
        }

        @Override // java.util.Map.Entry
        public int hashCode() {
            if (!this.f11322) {
                throw new java.lang.IllegalStateException("This container does not support retaining Map.Entry objects");
            }
            java.lang.Object objMo9361 = p137.AbstractC2607.this.mo9361(this.f11321, 0);
            java.lang.Object objMo9362 = p137.AbstractC2607.this.mo9361(this.f11321, 1);
            return (objMo9361 == null ? 0 : objMo9361.hashCode()) ^ (objMo9362 != null ? objMo9362.hashCode() : 0);
        }

        @Override // java.util.Iterator
        public void remove() {
            if (!this.f11322) {
                throw new java.lang.IllegalStateException();
            }
            p137.AbstractC2607.this.mo9359(this.f11321);
            this.f11321--;
            this.f11320--;
            this.f11322 = false;
        }

        @Override // java.util.Map.Entry
        public V setValue(V v) {
            if (this.f11322) {
                return (V) p137.AbstractC2607.this.mo9360(this.f11321, v);
            }
            throw new java.lang.IllegalStateException("This container does not support retaining Map.Entry objects");
        }

        public java.lang.String toString() {
            return getKey() + "=" + getValue();
        }

        @Override // java.util.Iterator
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public java.util.Map.Entry<K, V> next() {
            if (!hasNext()) {
                throw new java.util.NoSuchElementException();
            }
            this.f11321++;
            this.f11322 = true;
            return this;
        }
    }

    /* JADX INFO: renamed from: 䅗.ⱍ$䊌, reason: contains not printable characters */
    public final class C2612 implements java.util.Collection<V> {
        public C2612() {
        }

        @Override // java.util.Collection
        public boolean add(V v) {
            throw new java.lang.UnsupportedOperationException();
        }

        @Override // java.util.Collection
        public boolean addAll(java.util.Collection<? extends V> collection) {
            throw new java.lang.UnsupportedOperationException();
        }

        @Override // java.util.Collection
        public void clear() {
            p137.AbstractC2607.this.mo9364();
        }

        @Override // java.util.Collection
        public boolean contains(java.lang.Object obj) {
            return p137.AbstractC2607.this.mo9363(obj) >= 0;
        }

        @Override // java.util.Collection
        public boolean containsAll(java.util.Collection<?> collection) {
            java.util.Iterator<?> it = collection.iterator();
            while (it.hasNext()) {
                if (!contains(it.next())) {
                    return false;
                }
            }
            return true;
        }

        @Override // java.util.Collection
        public boolean isEmpty() {
            return p137.AbstractC2607.this.mo9366() == 0;
        }

        @Override // java.util.Collection, java.lang.Iterable
        public java.util.Iterator<V> iterator() {
            return new p137.AbstractC2607.C2610(1);
        }

        @Override // java.util.Collection
        public boolean remove(java.lang.Object obj) {
            int iMo9363 = p137.AbstractC2607.this.mo9363(obj);
            if (iMo9363 < 0) {
                return false;
            }
            p137.AbstractC2607.this.mo9359(iMo9363);
            return true;
        }

        @Override // java.util.Collection
        public boolean removeAll(java.util.Collection<?> collection) {
            int iMo9366 = p137.AbstractC2607.this.mo9366();
            int i = 0;
            boolean z = false;
            while (i < iMo9366) {
                if (collection.contains(p137.AbstractC2607.this.mo9361(i, 1))) {
                    p137.AbstractC2607.this.mo9359(i);
                    i--;
                    iMo9366--;
                    z = true;
                }
                i++;
            }
            return z;
        }

        @Override // java.util.Collection
        public boolean retainAll(java.util.Collection<?> collection) {
            int iMo9366 = p137.AbstractC2607.this.mo9366();
            int i = 0;
            boolean z = false;
            while (i < iMo9366) {
                if (!collection.contains(p137.AbstractC2607.this.mo9361(i, 1))) {
                    p137.AbstractC2607.this.mo9359(i);
                    i--;
                    iMo9366--;
                    z = true;
                }
                i++;
            }
            return z;
        }

        @Override // java.util.Collection
        public int size() {
            return p137.AbstractC2607.this.mo9366();
        }

        @Override // java.util.Collection
        public java.lang.Object[] toArray() {
            return p137.AbstractC2607.this.m9381(1);
        }

        @Override // java.util.Collection
        public <T> T[] toArray(T[] tArr) {
            return (T[]) p137.AbstractC2607.this.m9378(tArr, 1);
        }
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public static <K, V> boolean m9374(java.util.Map<K, V> map, java.util.Collection<?> collection) {
        int size = map.size();
        java.util.Iterator<K> it = map.keySet().iterator();
        while (it.hasNext()) {
            if (!collection.contains(it.next())) {
                it.remove();
            }
        }
        return size != map.size();
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public static <K, V> boolean m9375(java.util.Map<K, V> map, java.util.Collection<?> collection) {
        int size = map.size();
        java.util.Iterator<?> it = collection.iterator();
        while (it.hasNext()) {
            map.remove(it.next());
        }
        return size != map.size();
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static <T> boolean m9376(java.util.Set<T> set, java.lang.Object obj) {
        if (set == obj) {
            return true;
        }
        if (obj instanceof java.util.Set) {
            java.util.Set set2 = (java.util.Set) obj;
            try {
                if (set.size() == set2.size() && set.containsAll(set2)) {
                    return true;
                }
            } catch (java.lang.ClassCastException | java.lang.NullPointerException unused) {
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static <K, V> boolean m9377(java.util.Map<K, V> map, java.util.Collection<?> collection) {
        java.util.Iterator<?> it = collection.iterator();
        while (it.hasNext()) {
            if (!map.containsKey(it.next())) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: Խ */
    public abstract void mo9359(int i);

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public <T> T[] m9378(T[] tArr, int i) {
        int iMo9366 = mo9366();
        if (tArr.length < iMo9366) {
            tArr = (T[]) ((java.lang.Object[]) java.lang.reflect.Array.newInstance(tArr.getClass().getComponentType(), iMo9366));
        }
        for (int i2 = 0; i2 < iMo9366; i2++) {
            tArr[i2] = mo9361(i2, i);
        }
        if (tArr.length > iMo9366) {
            tArr[iMo9366] = null;
        }
        return tArr;
    }

    /* JADX INFO: renamed from: ᜩ */
    public abstract V mo9360(int i, V v);

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public java.util.Collection<V> m9379() {
        if (this.f11311 == null) {
            this.f11311 = new p137.AbstractC2607.C2612();
        }
        return this.f11311;
    }

    /* JADX INFO: renamed from: ᡋ */
    public abstract java.lang.Object mo9361(int i, int i2);

    /* JADX INFO: renamed from: ⰼ */
    public abstract java.util.Map<K, V> mo9362();

    /* JADX INFO: renamed from: ⱍ */
    public abstract int mo9363(java.lang.Object obj);

    /* JADX INFO: renamed from: Ⲩ */
    public abstract void mo9364();

    /* JADX INFO: renamed from: 㫗 */
    public abstract void mo9365(K k, V v);

    /* JADX INFO: renamed from: 㷘 */
    public abstract int mo9366();

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public java.util.Set<java.util.Map.Entry<K, V>> m9380() {
        if (this.f11312 == null) {
            this.f11312 = new p137.AbstractC2607.C2608();
        }
        return this.f11312;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public java.lang.Object[] m9381(int i) {
        int iMo9366 = mo9366();
        java.lang.Object[] objArr = new java.lang.Object[iMo9366];
        for (int i2 = 0; i2 < iMo9366; i2++) {
            objArr[i2] = mo9361(i2, i);
        }
        return objArr;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public java.util.Set<K> m9382() {
        if (this.f11310 == null) {
            this.f11310 = new p137.AbstractC2607.C2609();
        }
        return this.f11310;
    }

    /* JADX INFO: renamed from: 䊌 */
    public abstract int mo9367(java.lang.Object obj);
}
