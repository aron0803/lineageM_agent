package p137;

/* JADX INFO: renamed from: 䅗.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2603<E> implements java.lang.Cloneable {

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final java.lang.Object f11291 = new java.lang.Object();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean f11292;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int[] f11293;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.lang.Object[] f11294;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f11295;

    public C2603() {
        this(10);
    }

    public java.lang.String toString() {
        if (m9346() <= 0) {
            return "{}";
        }
        java.lang.StringBuilder sb = new java.lang.StringBuilder(this.f11295 * 28);
        sb.append('{');
        for (int i = 0; i < this.f11295; i++) {
            if (i > 0) {
                sb.append(", ");
            }
            sb.append(m9340(i));
            sb.append('=');
            E eM9348 = m9348(i);
            if (eM9348 != this) {
                sb.append(eM9348);
            } else {
                sb.append("(this Map)");
            }
        }
        sb.append('}');
        return sb.toString();
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int m9340(int i) {
        if (this.f11292) {
            m9347();
        }
        return this.f11293[i];
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m9341() {
        int i = this.f11295;
        java.lang.Object[] objArr = this.f11294;
        for (int i2 = 0; i2 < i; i2++) {
            objArr[i2] = null;
        }
        this.f11295 = 0;
        this.f11292 = false;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public p137.C2603<E> clone() {
        try {
            p137.C2603<E> c2603 = (p137.C2603) super.clone();
            c2603.f11293 = (int[]) this.f11293.clone();
            c2603.f11294 = (java.lang.Object[]) this.f11294.clone();
            return c2603;
        } catch (java.lang.CloneNotSupportedException e) {
            throw new java.lang.AssertionError(e);
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public E m9343(int i, E e) {
        E e2;
        int iM9371 = p137.C2606.m9371(this.f11293, this.f11295, i);
        return (iM9371 < 0 || (e2 = (E) this.f11294[iM9371]) == f11291) ? e : e2;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m9344(int i, E e) {
        int i2 = this.f11295;
        if (i2 != 0 && i <= this.f11293[i2 - 1]) {
            m9349(i, e);
            return;
        }
        if (this.f11292 && i2 >= this.f11293.length) {
            m9347();
        }
        int i3 = this.f11295;
        if (i3 >= this.f11293.length) {
            int iM9373 = p137.C2606.m9373(i3 + 1);
            int[] iArr = new int[iM9373];
            java.lang.Object[] objArr = new java.lang.Object[iM9373];
            int[] iArr2 = this.f11293;
            java.lang.System.arraycopy(iArr2, 0, iArr, 0, iArr2.length);
            java.lang.Object[] objArr2 = this.f11294;
            java.lang.System.arraycopy(objArr2, 0, objArr, 0, objArr2.length);
            this.f11293 = iArr;
            this.f11294 = objArr;
        }
        this.f11293[i3] = i;
        this.f11294[i3] = e;
        this.f11295 = i3 + 1;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int m9345(E e) {
        if (this.f11292) {
            m9347();
        }
        for (int i = 0; i < this.f11295; i++) {
            if (this.f11294[i] == e) {
                return i;
            }
        }
        return -1;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int m9346() {
        if (this.f11292) {
            m9347();
        }
        return this.f11295;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final void m9347() {
        int i = this.f11295;
        int[] iArr = this.f11293;
        java.lang.Object[] objArr = this.f11294;
        int i2 = 0;
        for (int i3 = 0; i3 < i; i3++) {
            java.lang.Object obj = objArr[i3];
            if (obj != f11291) {
                if (i3 != i2) {
                    iArr[i2] = iArr[i3];
                    objArr[i2] = obj;
                    objArr[i3] = null;
                }
                i2++;
            }
        }
        this.f11292 = false;
        this.f11295 = i2;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public E m9348(int i) {
        if (this.f11292) {
            m9347();
        }
        return (E) this.f11294[i];
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m9349(int i, E e) {
        int iM9371 = p137.C2606.m9371(this.f11293, this.f11295, i);
        if (iM9371 >= 0) {
            this.f11294[iM9371] = e;
            return;
        }
        int i2 = ~iM9371;
        int i3 = this.f11295;
        if (i2 < i3) {
            java.lang.Object[] objArr = this.f11294;
            if (objArr[i2] == f11291) {
                this.f11293[i2] = i;
                objArr[i2] = e;
                return;
            }
        }
        if (this.f11292 && i3 >= this.f11293.length) {
            m9347();
            i2 = ~p137.C2606.m9371(this.f11293, this.f11295, i);
        }
        int i4 = this.f11295;
        if (i4 >= this.f11293.length) {
            int iM9373 = p137.C2606.m9373(i4 + 1);
            int[] iArr = new int[iM9373];
            java.lang.Object[] objArr2 = new java.lang.Object[iM9373];
            int[] iArr2 = this.f11293;
            java.lang.System.arraycopy(iArr2, 0, iArr, 0, iArr2.length);
            java.lang.Object[] objArr3 = this.f11294;
            java.lang.System.arraycopy(objArr3, 0, objArr2, 0, objArr3.length);
            this.f11293 = iArr;
            this.f11294 = objArr2;
        }
        int i5 = this.f11295;
        if (i5 - i2 != 0) {
            int[] iArr3 = this.f11293;
            int i6 = i2 + 1;
            java.lang.System.arraycopy(iArr3, i2, iArr3, i6, i5 - i2);
            java.lang.Object[] objArr4 = this.f11294;
            java.lang.System.arraycopy(objArr4, i2, objArr4, i6, this.f11295 - i2);
        }
        this.f11293[i2] = i;
        this.f11294[i2] = e;
        this.f11295++;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public E m9350(int i) {
        return m9343(i, null);
    }

    public C2603(int i) {
        this.f11292 = false;
        if (i == 0) {
            this.f11293 = p137.C2606.f11309;
            this.f11294 = p137.C2606.f11308;
        } else {
            int iM9373 = p137.C2606.m9373(i);
            this.f11293 = new int[iM9373];
            this.f11294 = new java.lang.Object[iM9373];
        }
    }
}
