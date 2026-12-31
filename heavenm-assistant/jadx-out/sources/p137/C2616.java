package p137;

/* JADX INFO: renamed from: 䅗.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2616<E> implements java.lang.Cloneable {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final java.lang.Object f11334 = new java.lang.Object();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean f11335;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public long[] f11336;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.lang.Object[] f11337;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f11338;

    public C2616() {
        this(10);
    }

    public java.lang.String toString() {
        if (m9408() <= 0) {
            return "{}";
        }
        java.lang.StringBuilder sb = new java.lang.StringBuilder(this.f11338 * 28);
        sb.append('{');
        for (int i = 0; i < this.f11338; i++) {
            if (i > 0) {
                sb.append(", ");
            }
            sb.append(m9405(i));
            sb.append('=');
            E eM9410 = m9410(i);
            if (eM9410 != this) {
                sb.append(eM9410);
            } else {
                sb.append("(this Map)");
            }
        }
        sb.append('}');
        return sb.toString();
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public void m9400(long j, E e) {
        int iM9368 = p137.C2606.m9368(this.f11336, this.f11338, j);
        if (iM9368 >= 0) {
            this.f11337[iM9368] = e;
            return;
        }
        int i = ~iM9368;
        int i2 = this.f11338;
        if (i < i2) {
            java.lang.Object[] objArr = this.f11337;
            if (objArr[i] == f11334) {
                this.f11336[i] = j;
                objArr[i] = e;
                return;
            }
        }
        if (this.f11335 && i2 >= this.f11336.length) {
            m9402();
            i = ~p137.C2606.m9368(this.f11336, this.f11338, j);
        }
        int i3 = this.f11338;
        if (i3 >= this.f11336.length) {
            int iM9370 = p137.C2606.m9370(i3 + 1);
            long[] jArr = new long[iM9370];
            java.lang.Object[] objArr2 = new java.lang.Object[iM9370];
            long[] jArr2 = this.f11336;
            java.lang.System.arraycopy(jArr2, 0, jArr, 0, jArr2.length);
            java.lang.Object[] objArr3 = this.f11337;
            java.lang.System.arraycopy(objArr3, 0, objArr2, 0, objArr3.length);
            this.f11336 = jArr;
            this.f11337 = objArr2;
        }
        int i4 = this.f11338;
        if (i4 - i != 0) {
            long[] jArr3 = this.f11336;
            int i5 = i + 1;
            java.lang.System.arraycopy(jArr3, i, jArr3, i5, i4 - i);
            java.lang.Object[] objArr4 = this.f11337;
            java.lang.System.arraycopy(objArr4, i, objArr4, i5, this.f11338 - i);
        }
        this.f11336[i] = j;
        this.f11337[i] = e;
        this.f11338++;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p137.C2616<E> clone() {
        try {
            p137.C2616<E> c2616 = (p137.C2616) super.clone();
            c2616.f11336 = (long[]) this.f11336.clone();
            c2616.f11337 = (java.lang.Object[]) this.f11337.clone();
            return c2616;
        } catch (java.lang.CloneNotSupportedException e) {
            throw new java.lang.AssertionError(e);
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final void m9402() {
        int i = this.f11338;
        long[] jArr = this.f11336;
        java.lang.Object[] objArr = this.f11337;
        int i2 = 0;
        for (int i3 = 0; i3 < i; i3++) {
            java.lang.Object obj = objArr[i3];
            if (obj != f11334) {
                if (i3 != i2) {
                    jArr[i2] = jArr[i3];
                    objArr[i2] = obj;
                    objArr[i3] = null;
                }
                i2++;
            }
        }
        this.f11335 = false;
        this.f11338 = i2;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int m9403(long j) {
        if (this.f11335) {
            m9402();
        }
        return p137.C2606.m9368(this.f11336, this.f11338, j);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m9404() {
        int i = this.f11338;
        java.lang.Object[] objArr = this.f11337;
        for (int i2 = 0; i2 < i; i2++) {
            objArr[i2] = null;
        }
        this.f11338 = 0;
        this.f11335 = false;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public long m9405(int i) {
        if (this.f11335) {
            m9402();
        }
        return this.f11336[i];
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public void m9406(int i) {
        java.lang.Object[] objArr = this.f11337;
        java.lang.Object obj = objArr[i];
        java.lang.Object obj2 = f11334;
        if (obj != obj2) {
            objArr[i] = obj2;
            this.f11335 = true;
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public E m9407(long j) {
        return m9411(j, null);
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public int m9408() {
        if (this.f11335) {
            m9402();
        }
        return this.f11338;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m9409(long j) {
        int iM9368 = p137.C2606.m9368(this.f11336, this.f11338, j);
        if (iM9368 >= 0) {
            java.lang.Object[] objArr = this.f11337;
            java.lang.Object obj = objArr[iM9368];
            java.lang.Object obj2 = f11334;
            if (obj != obj2) {
                objArr[iM9368] = obj2;
                this.f11335 = true;
            }
        }
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public E m9410(int i) {
        if (this.f11335) {
            m9402();
        }
        return (E) this.f11337[i];
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public E m9411(long j, E e) {
        E e2;
        int iM9368 = p137.C2606.m9368(this.f11336, this.f11338, j);
        return (iM9368 < 0 || (e2 = (E) this.f11337[iM9368]) == f11334) ? e : e2;
    }

    public C2616(int i) {
        this.f11335 = false;
        if (i == 0) {
            this.f11336 = p137.C2606.f11307;
            this.f11337 = p137.C2606.f11308;
        } else {
            int iM9370 = p137.C2606.m9370(i);
            this.f11336 = new long[iM9370];
            this.f11337 = new java.lang.Object[iM9370];
        }
    }
}
