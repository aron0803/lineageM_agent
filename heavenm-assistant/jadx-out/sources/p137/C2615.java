package p137;

/* JADX INFO: renamed from: 䅗.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2615<K, V> {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static int f11327;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static int f11328;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static java.lang.Object[] f11329;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static java.lang.Object[] f11330;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int[] f11331;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.lang.Object[] f11332;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f11333;

    public C2615() {
        this.f11331 = p137.C2606.f11309;
        this.f11332 = p137.C2606.f11308;
        this.f11333 = 0;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static int m9387(int[] iArr, int i, int i2) {
        try {
            return p137.C2606.m9371(iArr, i, i2);
        } catch (java.lang.ArrayIndexOutOfBoundsException unused) {
            throw new java.util.ConcurrentModificationException();
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static void m9388(int[] iArr, java.lang.Object[] objArr, int i) {
        if (iArr.length == 8) {
            synchronized (p137.C2615.class) {
                try {
                    if (f11327 < 10) {
                        objArr[0] = f11329;
                        objArr[1] = iArr;
                        for (int i2 = (i << 1) - 1; i2 >= 2; i2--) {
                            objArr[i2] = null;
                        }
                        f11329 = objArr;
                        f11327++;
                    }
                } catch (java.lang.Throwable th) {
                    throw th;
                }
            }
            return;
        }
        if (iArr.length == 4) {
            synchronized (p137.C2615.class) {
                try {
                    if (f11328 < 10) {
                        objArr[0] = f11330;
                        objArr[1] = iArr;
                        for (int i3 = (i << 1) - 1; i3 >= 2; i3--) {
                            objArr[i3] = null;
                        }
                        f11330 = objArr;
                        f11328++;
                    }
                } catch (java.lang.Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    public void clear() {
        int i = this.f11333;
        if (i > 0) {
            int[] iArr = this.f11331;
            java.lang.Object[] objArr = this.f11332;
            this.f11331 = p137.C2606.f11309;
            this.f11332 = p137.C2606.f11308;
            this.f11333 = 0;
            m9388(iArr, objArr, i);
        }
        if (this.f11333 > 0) {
            throw new java.util.ConcurrentModificationException();
        }
    }

    public boolean containsKey(java.lang.Object obj) {
        return m9392(obj) >= 0;
    }

    public boolean containsValue(java.lang.Object obj) {
        return m9389(obj) >= 0;
    }

    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof p137.C2615) {
            p137.C2615 c2615 = (p137.C2615) obj;
            if (size() != c2615.size()) {
                return false;
            }
            for (int i = 0; i < this.f11333; i++) {
                try {
                    K kM9390 = m9390(i);
                    V vM9398 = m9398(i);
                    java.lang.Object obj2 = c2615.get(kM9390);
                    if (vM9398 == null) {
                        if (obj2 != null || !c2615.containsKey(kM9390)) {
                            return false;
                        }
                    } else if (!vM9398.equals(obj2)) {
                        return false;
                    }
                } catch (java.lang.ClassCastException | java.lang.NullPointerException unused) {
                    return false;
                }
            }
            return true;
        }
        if (obj instanceof java.util.Map) {
            java.util.Map map = (java.util.Map) obj;
            if (size() != map.size()) {
                return false;
            }
            for (int i2 = 0; i2 < this.f11333; i2++) {
                try {
                    K kM9391 = m9390(i2);
                    V vM9399 = m9398(i2);
                    java.lang.Object obj3 = map.get(kM9391);
                    if (vM9399 == null) {
                        if (obj3 != null || !map.containsKey(kM9391)) {
                            return false;
                        }
                    } else if (!vM9399.equals(obj3)) {
                        return false;
                    }
                } catch (java.lang.ClassCastException | java.lang.NullPointerException unused2) {
                }
            }
            return true;
        }
        return false;
    }

    public V get(java.lang.Object obj) {
        return getOrDefault(obj, null);
    }

    public V getOrDefault(java.lang.Object obj, V v) {
        int iM9392 = m9392(obj);
        return iM9392 >= 0 ? (V) this.f11332[(iM9392 << 1) + 1] : v;
    }

    public int hashCode() {
        int[] iArr = this.f11331;
        java.lang.Object[] objArr = this.f11332;
        int i = this.f11333;
        int i2 = 1;
        int i3 = 0;
        int iHashCode = 0;
        while (i3 < i) {
            java.lang.Object obj = objArr[i2];
            iHashCode += (obj == null ? 0 : obj.hashCode()) ^ iArr[i3];
            i3++;
            i2 += 2;
        }
        return iHashCode;
    }

    public boolean isEmpty() {
        return this.f11333 <= 0;
    }

    public V put(K k, V v) {
        int i;
        int iM9399;
        int i2 = this.f11333;
        if (k == null) {
            iM9399 = m9394();
            i = 0;
        } else {
            int iHashCode = k.hashCode();
            i = iHashCode;
            iM9399 = m9399(k, iHashCode);
        }
        if (iM9399 >= 0) {
            int i3 = (iM9399 << 1) + 1;
            java.lang.Object[] objArr = this.f11332;
            V v2 = (V) objArr[i3];
            objArr[i3] = v;
            return v2;
        }
        int i4 = ~iM9399;
        int[] iArr = this.f11331;
        if (i2 >= iArr.length) {
            int i5 = 8;
            if (i2 >= 8) {
                i5 = (i2 >> 1) + i2;
            } else if (i2 < 4) {
                i5 = 4;
            }
            java.lang.Object[] objArr2 = this.f11332;
            m9393(i5);
            if (i2 != this.f11333) {
                throw new java.util.ConcurrentModificationException();
            }
            int[] iArr2 = this.f11331;
            if (iArr2.length > 0) {
                java.lang.System.arraycopy(iArr, 0, iArr2, 0, iArr.length);
                java.lang.System.arraycopy(objArr2, 0, this.f11332, 0, objArr2.length);
            }
            m9388(iArr, objArr2, i2);
        }
        if (i4 < i2) {
            int[] iArr3 = this.f11331;
            int i6 = i4 + 1;
            java.lang.System.arraycopy(iArr3, i4, iArr3, i6, i2 - i4);
            java.lang.Object[] objArr3 = this.f11332;
            java.lang.System.arraycopy(objArr3, i4 << 1, objArr3, i6 << 1, (this.f11333 - i4) << 1);
        }
        int i7 = this.f11333;
        if (i2 == i7) {
            int[] iArr4 = this.f11331;
            if (i4 < iArr4.length) {
                iArr4[i4] = i;
                java.lang.Object[] objArr4 = this.f11332;
                int i8 = i4 << 1;
                objArr4[i8] = k;
                objArr4[i8 + 1] = v;
                this.f11333 = i7 + 1;
                return null;
            }
        }
        throw new java.util.ConcurrentModificationException();
    }

    public V putIfAbsent(K k, V v) {
        V v2 = get(k);
        return v2 == null ? put(k, v) : v2;
    }

    public V remove(java.lang.Object obj) {
        int iM9392 = m9392(obj);
        if (iM9392 >= 0) {
            return m9395(iM9392);
        }
        return null;
    }

    public V replace(K k, V v) {
        int iM9392 = m9392(k);
        if (iM9392 >= 0) {
            return m9396(iM9392, v);
        }
        return null;
    }

    public int size() {
        return this.f11333;
    }

    public java.lang.String toString() {
        if (isEmpty()) {
            return "{}";
        }
        java.lang.StringBuilder sb = new java.lang.StringBuilder(this.f11333 * 28);
        sb.append('{');
        for (int i = 0; i < this.f11333; i++) {
            if (i > 0) {
                sb.append(", ");
            }
            K kM9390 = m9390(i);
            if (kM9390 != this) {
                sb.append(kM9390);
            } else {
                sb.append("(this Map)");
            }
            sb.append('=');
            V vM9398 = m9398(i);
            if (vM9398 != this) {
                sb.append(vM9398);
            } else {
                sb.append("(this Map)");
            }
        }
        sb.append('}');
        return sb.toString();
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int m9389(java.lang.Object obj) {
        int i = this.f11333 * 2;
        java.lang.Object[] objArr = this.f11332;
        if (obj == null) {
            for (int i2 = 1; i2 < i; i2 += 2) {
                if (objArr[i2] == null) {
                    return i2 >> 1;
                }
            }
            return -1;
        }
        for (int i3 = 1; i3 < i; i3 += 2) {
            if (obj.equals(objArr[i3])) {
                return i3 >> 1;
            }
        }
        return -1;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public K m9390(int i) {
        return (K) this.f11332[i << 1];
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m9391(int i) {
        int i2 = this.f11333;
        int[] iArr = this.f11331;
        if (iArr.length < i) {
            java.lang.Object[] objArr = this.f11332;
            m9393(i);
            if (this.f11333 > 0) {
                java.lang.System.arraycopy(iArr, 0, this.f11331, 0, i2);
                java.lang.System.arraycopy(objArr, 0, this.f11332, 0, i2 << 1);
            }
            m9388(iArr, objArr, i2);
        }
        if (this.f11333 != i2) {
            throw new java.util.ConcurrentModificationException();
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int m9392(java.lang.Object obj) {
        return obj == null ? m9394() : m9399(obj, obj.hashCode());
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m9393(int i) {
        if (i == 8) {
            synchronized (p137.C2615.class) {
                try {
                    java.lang.Object[] objArr = f11329;
                    if (objArr != null) {
                        this.f11332 = objArr;
                        f11329 = (java.lang.Object[]) objArr[0];
                        this.f11331 = (int[]) objArr[1];
                        objArr[1] = null;
                        objArr[0] = null;
                        f11327--;
                        return;
                    }
                } catch (java.lang.Throwable th) {
                    throw th;
                }
            }
        } else if (i == 4) {
            synchronized (p137.C2615.class) {
                try {
                    java.lang.Object[] objArr2 = f11330;
                    if (objArr2 != null) {
                        this.f11332 = objArr2;
                        f11330 = (java.lang.Object[]) objArr2[0];
                        this.f11331 = (int[]) objArr2[1];
                        objArr2[1] = null;
                        objArr2[0] = null;
                        f11328--;
                        return;
                    }
                } catch (java.lang.Throwable th2) {
                    throw th2;
                }
            }
        }
        this.f11331 = new int[i];
        this.f11332 = new java.lang.Object[i << 1];
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int m9394() {
        int i = this.f11333;
        if (i == 0) {
            return -1;
        }
        int iM9387 = m9387(this.f11331, i, 0);
        if (iM9387 < 0 || this.f11332[iM9387 << 1] == null) {
            return iM9387;
        }
        int i2 = iM9387 + 1;
        while (i2 < i && this.f11331[i2] == 0) {
            if (this.f11332[i2 << 1] == null) {
                return i2;
            }
            i2++;
        }
        for (int i3 = iM9387 - 1; i3 >= 0 && this.f11331[i3] == 0; i3--) {
            if (this.f11332[i3 << 1] == null) {
                return i3;
            }
        }
        return ~i2;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public V m9395(int i) {
        java.lang.Object[] objArr = this.f11332;
        int i2 = i << 1;
        V v = (V) objArr[i2 + 1];
        int i3 = this.f11333;
        int i4 = 0;
        if (i3 <= 1) {
            m9388(this.f11331, objArr, i3);
            this.f11331 = p137.C2606.f11309;
            this.f11332 = p137.C2606.f11308;
        } else {
            int i5 = i3 - 1;
            int[] iArr = this.f11331;
            if (iArr.length <= 8 || i3 >= iArr.length / 3) {
                if (i < i5) {
                    int i6 = i + 1;
                    int i7 = i5 - i;
                    java.lang.System.arraycopy(iArr, i6, iArr, i, i7);
                    java.lang.Object[] objArr2 = this.f11332;
                    java.lang.System.arraycopy(objArr2, i6 << 1, objArr2, i2, i7 << 1);
                }
                java.lang.Object[] objArr3 = this.f11332;
                int i8 = i5 << 1;
                objArr3[i8] = null;
                objArr3[i8 + 1] = null;
            } else {
                m9393(i3 > 8 ? i3 + (i3 >> 1) : 8);
                if (i3 != this.f11333) {
                    throw new java.util.ConcurrentModificationException();
                }
                if (i > 0) {
                    java.lang.System.arraycopy(iArr, 0, this.f11331, 0, i);
                    java.lang.System.arraycopy(objArr, 0, this.f11332, 0, i2);
                }
                if (i < i5) {
                    int i9 = i + 1;
                    int i10 = i5 - i;
                    java.lang.System.arraycopy(iArr, i9, this.f11331, i, i10);
                    java.lang.System.arraycopy(objArr, i9 << 1, this.f11332, i2, i10 << 1);
                }
            }
            i4 = i5;
        }
        if (i3 != this.f11333) {
            throw new java.util.ConcurrentModificationException();
        }
        this.f11333 = i4;
        return v;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public V m9396(int i, V v) {
        int i2 = (i << 1) + 1;
        java.lang.Object[] objArr = this.f11332;
        V v2 = (V) objArr[i2];
        objArr[i2] = v;
        return v2;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m9397(p137.C2615<? extends K, ? extends V> c2615) {
        int i = c2615.f11333;
        m9391(this.f11333 + i);
        if (this.f11333 != 0) {
            for (int i2 = 0; i2 < i; i2++) {
                put(c2615.m9390(i2), c2615.m9398(i2));
            }
        } else if (i > 0) {
            java.lang.System.arraycopy(c2615.f11331, 0, this.f11331, 0, i);
            java.lang.System.arraycopy(c2615.f11332, 0, this.f11332, 0, i << 1);
            this.f11333 = i;
        }
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public V m9398(int i) {
        return (V) this.f11332[(i << 1) + 1];
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int m9399(java.lang.Object obj, int i) {
        int i2 = this.f11333;
        if (i2 == 0) {
            return -1;
        }
        int iM9387 = m9387(this.f11331, i2, i);
        if (iM9387 < 0 || obj.equals(this.f11332[iM9387 << 1])) {
            return iM9387;
        }
        int i3 = iM9387 + 1;
        while (i3 < i2 && this.f11331[i3] == i) {
            if (obj.equals(this.f11332[i3 << 1])) {
                return i3;
            }
            i3++;
        }
        for (int i4 = iM9387 - 1; i4 >= 0 && this.f11331[i4] == i; i4--) {
            if (obj.equals(this.f11332[i4 << 1])) {
                return i4;
            }
        }
        return ~i3;
    }

    public boolean remove(java.lang.Object obj, java.lang.Object obj2) {
        int iM9392 = m9392(obj);
        if (iM9392 < 0) {
            return false;
        }
        V vM9398 = m9398(iM9392);
        if (obj2 != vM9398 && (obj2 == null || !obj2.equals(vM9398))) {
            return false;
        }
        m9395(iM9392);
        return true;
    }

    public boolean replace(K k, V v, V v2) {
        int iM9392 = m9392(k);
        if (iM9392 < 0) {
            return false;
        }
        V vM9398 = m9398(iM9392);
        if (vM9398 != v && (v == null || !v.equals(vM9398))) {
            return false;
        }
        m9396(iM9392, v2);
        return true;
    }

    public C2615(int i) {
        if (i == 0) {
            this.f11331 = p137.C2606.f11309;
            this.f11332 = p137.C2606.f11308;
        } else {
            m9393(i);
        }
        this.f11333 = 0;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public C2615(p137.C2615<K, V> c2615) {
        this();
        if (c2615 != 0) {
            m9397(c2615);
        }
    }
}
