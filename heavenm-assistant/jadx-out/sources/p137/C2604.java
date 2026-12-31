package p137;

/* JADX INFO: renamed from: 䅗.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2604<E> implements java.util.Collection<E>, java.util.Set<E> {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static java.lang.Object[] f11296;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static int f11297;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final int[] f11298 = new int[0];

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static final java.lang.Object[] f11299 = new java.lang.Object[0];

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static int f11300;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static java.lang.Object[] f11301;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int[] f11302;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.lang.Object[] f11303;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f11304;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public p137.AbstractC2607<E, E> f11305;

    /* JADX INFO: renamed from: 䅗.ᡋ$Ⲩ, reason: contains not printable characters */
    public class C2605 extends p137.AbstractC2607<E, E> {
        public C2605() {
        }

        @Override // p137.AbstractC2607
        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public void mo9359(int i) {
            p137.C2604.this.m9356(i);
        }

        @Override // p137.AbstractC2607
        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public E mo9360(int i, E e) {
            throw new java.lang.UnsupportedOperationException("not a map");
        }

        @Override // p137.AbstractC2607
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public java.lang.Object mo9361(int i, int i2) {
            return p137.C2604.this.f11303[i];
        }

        @Override // p137.AbstractC2607
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public java.util.Map<E, E> mo9362() {
            throw new java.lang.UnsupportedOperationException("not a map");
        }

        @Override // p137.AbstractC2607
        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public int mo9363(java.lang.Object obj) {
            return p137.C2604.this.indexOf(obj);
        }

        @Override // p137.AbstractC2607
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo9364() {
            p137.C2604.this.clear();
        }

        @Override // p137.AbstractC2607
        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public void mo9365(E e, E e2) {
            p137.C2604.this.add(e);
        }

        @Override // p137.AbstractC2607
        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int mo9366() {
            return p137.C2604.this.f11304;
        }

        @Override // p137.AbstractC2607
        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int mo9367(java.lang.Object obj) {
            return p137.C2604.this.indexOf(obj);
        }
    }

    public C2604() {
        this(0);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static void m9351(int[] iArr, java.lang.Object[] objArr, int i) {
        if (iArr.length == 8) {
            synchronized (p137.C2604.class) {
                try {
                    if (f11300 < 10) {
                        objArr[0] = f11301;
                        objArr[1] = iArr;
                        for (int i2 = i - 1; i2 >= 2; i2--) {
                            objArr[i2] = null;
                        }
                        f11301 = objArr;
                        f11300++;
                    }
                } catch (java.lang.Throwable th) {
                    throw th;
                }
            }
            return;
        }
        if (iArr.length == 4) {
            synchronized (p137.C2604.class) {
                try {
                    if (f11297 < 10) {
                        objArr[0] = f11296;
                        objArr[1] = iArr;
                        for (int i3 = i - 1; i3 >= 2; i3--) {
                            objArr[i3] = null;
                        }
                        f11296 = objArr;
                        f11297++;
                    }
                } catch (java.lang.Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    @Override // java.util.Collection, java.util.Set
    public boolean add(E e) {
        int i;
        int iM9358;
        if (e == null) {
            iM9358 = m9354();
            i = 0;
        } else {
            int iHashCode = e.hashCode();
            i = iHashCode;
            iM9358 = m9358(e, iHashCode);
        }
        if (iM9358 >= 0) {
            return false;
        }
        int i2 = ~iM9358;
        int i3 = this.f11304;
        int[] iArr = this.f11302;
        if (i3 >= iArr.length) {
            int i4 = 8;
            if (i3 >= 8) {
                i4 = (i3 >> 1) + i3;
            } else if (i3 < 4) {
                i4 = 4;
            }
            java.lang.Object[] objArr = this.f11303;
            m9355(i4);
            int[] iArr2 = this.f11302;
            if (iArr2.length > 0) {
                java.lang.System.arraycopy(iArr, 0, iArr2, 0, iArr.length);
                java.lang.System.arraycopy(objArr, 0, this.f11303, 0, objArr.length);
            }
            m9351(iArr, objArr, this.f11304);
        }
        int i5 = this.f11304;
        if (i2 < i5) {
            int[] iArr3 = this.f11302;
            int i6 = i2 + 1;
            java.lang.System.arraycopy(iArr3, i2, iArr3, i6, i5 - i2);
            java.lang.Object[] objArr2 = this.f11303;
            java.lang.System.arraycopy(objArr2, i2, objArr2, i6, this.f11304 - i2);
        }
        this.f11302[i2] = i;
        this.f11303[i2] = e;
        this.f11304++;
        return true;
    }

    @Override // java.util.Collection, java.util.Set
    public boolean addAll(java.util.Collection<? extends E> collection) {
        m9353(this.f11304 + collection.size());
        java.util.Iterator<? extends E> it = collection.iterator();
        boolean zAdd = false;
        while (it.hasNext()) {
            zAdd |= add(it.next());
        }
        return zAdd;
    }

    @Override // java.util.Collection, java.util.Set
    public void clear() {
        int i = this.f11304;
        if (i != 0) {
            m9351(this.f11302, this.f11303, i);
            this.f11302 = f11298;
            this.f11303 = f11299;
            this.f11304 = 0;
        }
    }

    @Override // java.util.Collection, java.util.Set
    public boolean contains(java.lang.Object obj) {
        return indexOf(obj) >= 0;
    }

    @Override // java.util.Collection, java.util.Set
    public boolean containsAll(java.util.Collection<?> collection) {
        java.util.Iterator<?> it = collection.iterator();
        while (it.hasNext()) {
            if (!contains(it.next())) {
                return false;
            }
        }
        return true;
    }

    @Override // java.util.Collection, java.util.Set
    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof java.util.Set) {
            java.util.Set set = (java.util.Set) obj;
            if (size() != set.size()) {
                return false;
            }
            for (int i = 0; i < this.f11304; i++) {
                try {
                    if (!set.contains(m9352(i))) {
                        return false;
                    }
                } catch (java.lang.ClassCastException | java.lang.NullPointerException unused) {
                }
            }
            return true;
        }
        return false;
    }

    @Override // java.util.Collection, java.util.Set
    public int hashCode() {
        int[] iArr = this.f11302;
        int i = this.f11304;
        int i2 = 0;
        for (int i3 = 0; i3 < i; i3++) {
            i2 += iArr[i3];
        }
        return i2;
    }

    public int indexOf(java.lang.Object obj) {
        return obj == null ? m9354() : m9358(obj, obj.hashCode());
    }

    @Override // java.util.Collection, java.util.Set
    public boolean isEmpty() {
        return this.f11304 <= 0;
    }

    @Override // java.util.Collection, java.lang.Iterable, java.util.Set
    public java.util.Iterator<E> iterator() {
        return m9357().m9382().iterator();
    }

    @Override // java.util.Collection, java.util.Set
    public boolean remove(java.lang.Object obj) {
        int iIndexOf = indexOf(obj);
        if (iIndexOf < 0) {
            return false;
        }
        m9356(iIndexOf);
        return true;
    }

    @Override // java.util.Collection, java.util.Set
    public boolean removeAll(java.util.Collection<?> collection) {
        java.util.Iterator<?> it = collection.iterator();
        boolean zRemove = false;
        while (it.hasNext()) {
            zRemove |= remove(it.next());
        }
        return zRemove;
    }

    @Override // java.util.Collection, java.util.Set
    public boolean retainAll(java.util.Collection<?> collection) {
        boolean z = false;
        for (int i = this.f11304 - 1; i >= 0; i--) {
            if (!collection.contains(this.f11303[i])) {
                m9356(i);
                z = true;
            }
        }
        return z;
    }

    @Override // java.util.Collection, java.util.Set
    public int size() {
        return this.f11304;
    }

    @Override // java.util.Collection, java.util.Set
    public java.lang.Object[] toArray() {
        int i = this.f11304;
        java.lang.Object[] objArr = new java.lang.Object[i];
        java.lang.System.arraycopy(this.f11303, 0, objArr, 0, i);
        return objArr;
    }

    public java.lang.String toString() {
        if (isEmpty()) {
            return "{}";
        }
        java.lang.StringBuilder sb = new java.lang.StringBuilder(this.f11304 * 14);
        sb.append('{');
        for (int i = 0; i < this.f11304; i++) {
            if (i > 0) {
                sb.append(", ");
            }
            E eM9352 = m9352(i);
            if (eM9352 != this) {
                sb.append(eM9352);
            } else {
                sb.append("(this Set)");
            }
        }
        sb.append('}');
        return sb.toString();
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public E m9352(int i) {
        return (E) this.f11303[i];
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m9353(int i) {
        int[] iArr = this.f11302;
        if (iArr.length < i) {
            java.lang.Object[] objArr = this.f11303;
            m9355(i);
            int i2 = this.f11304;
            if (i2 > 0) {
                java.lang.System.arraycopy(iArr, 0, this.f11302, 0, i2);
                java.lang.System.arraycopy(objArr, 0, this.f11303, 0, this.f11304);
            }
            m9351(iArr, objArr, this.f11304);
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final int m9354() {
        int i = this.f11304;
        if (i == 0) {
            return -1;
        }
        int iM9371 = p137.C2606.m9371(this.f11302, i, 0);
        if (iM9371 < 0 || this.f11303[iM9371] == null) {
            return iM9371;
        }
        int i2 = iM9371 + 1;
        while (i2 < i && this.f11302[i2] == 0) {
            if (this.f11303[i2] == null) {
                return i2;
            }
            i2++;
        }
        for (int i3 = iM9371 - 1; i3 >= 0 && this.f11302[i3] == 0; i3--) {
            if (this.f11303[i3] == null) {
                return i3;
            }
        }
        return ~i2;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m9355(int i) {
        if (i == 8) {
            synchronized (p137.C2604.class) {
                try {
                    java.lang.Object[] objArr = f11301;
                    if (objArr != null) {
                        this.f11303 = objArr;
                        f11301 = (java.lang.Object[]) objArr[0];
                        this.f11302 = (int[]) objArr[1];
                        objArr[1] = null;
                        objArr[0] = null;
                        f11300--;
                        return;
                    }
                } catch (java.lang.Throwable th) {
                    throw th;
                }
            }
        } else if (i == 4) {
            synchronized (p137.C2604.class) {
                try {
                    java.lang.Object[] objArr2 = f11296;
                    if (objArr2 != null) {
                        this.f11303 = objArr2;
                        f11296 = (java.lang.Object[]) objArr2[0];
                        this.f11302 = (int[]) objArr2[1];
                        objArr2[1] = null;
                        objArr2[0] = null;
                        f11297--;
                        return;
                    }
                } catch (java.lang.Throwable th2) {
                    throw th2;
                }
            }
        }
        this.f11302 = new int[i];
        this.f11303 = new java.lang.Object[i];
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public E m9356(int i) {
        java.lang.Object[] objArr = this.f11303;
        E e = (E) objArr[i];
        int i2 = this.f11304;
        if (i2 <= 1) {
            m9351(this.f11302, objArr, i2);
            this.f11302 = f11298;
            this.f11303 = f11299;
            this.f11304 = 0;
            return e;
        }
        int[] iArr = this.f11302;
        if (iArr.length <= 8 || i2 >= iArr.length / 3) {
            int i3 = i2 - 1;
            this.f11304 = i3;
            if (i < i3) {
                int i4 = i + 1;
                java.lang.System.arraycopy(iArr, i4, iArr, i, i3 - i);
                java.lang.Object[] objArr2 = this.f11303;
                java.lang.System.arraycopy(objArr2, i4, objArr2, i, this.f11304 - i);
            }
            this.f11303[this.f11304] = null;
            return e;
        }
        m9355(i2 > 8 ? i2 + (i2 >> 1) : 8);
        this.f11304--;
        if (i > 0) {
            java.lang.System.arraycopy(iArr, 0, this.f11302, 0, i);
            java.lang.System.arraycopy(objArr, 0, this.f11303, 0, i);
        }
        int i5 = this.f11304;
        if (i < i5) {
            int i6 = i + 1;
            java.lang.System.arraycopy(iArr, i6, this.f11302, i, i5 - i);
            java.lang.System.arraycopy(objArr, i6, this.f11303, i, this.f11304 - i);
        }
        return e;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p137.AbstractC2607<E, E> m9357() {
        if (this.f11305 == null) {
            this.f11305 = new p137.C2604.C2605();
        }
        return this.f11305;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final int m9358(java.lang.Object obj, int i) {
        int i2 = this.f11304;
        if (i2 == 0) {
            return -1;
        }
        int iM9371 = p137.C2606.m9371(this.f11302, i2, i);
        if (iM9371 < 0 || obj.equals(this.f11303[iM9371])) {
            return iM9371;
        }
        int i3 = iM9371 + 1;
        while (i3 < i2 && this.f11302[i3] == i) {
            if (obj.equals(this.f11303[i3])) {
                return i3;
            }
            i3++;
        }
        for (int i4 = iM9371 - 1; i4 >= 0 && this.f11302[i4] == i; i4--) {
            if (obj.equals(this.f11303[i4])) {
                return i4;
            }
        }
        return ~i3;
    }

    public C2604(int i) {
        if (i == 0) {
            this.f11302 = f11298;
            this.f11303 = f11299;
        } else {
            m9355(i);
        }
        this.f11304 = 0;
    }

    @Override // java.util.Collection, java.util.Set
    public <T> T[] toArray(T[] tArr) {
        if (tArr.length < this.f11304) {
            tArr = (T[]) ((java.lang.Object[]) java.lang.reflect.Array.newInstance(tArr.getClass().getComponentType(), this.f11304));
        }
        java.lang.System.arraycopy(this.f11303, 0, tArr, 0, this.f11304);
        int length = tArr.length;
        int i = this.f11304;
        if (length > i) {
            tArr[i] = null;
        }
        return tArr;
    }
}
