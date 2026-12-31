package p059;

/* JADX INFO: renamed from: ᮋ.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1399 extends java.lang.Number {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.String f6447;

    public C1399(java.lang.String str) {
        this.f6447 = str;
    }

    @Override // java.lang.Number
    public double doubleValue() {
        return java.lang.Double.parseDouble(this.f6447);
    }

    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof p059.C1399) {
            return this.f6447.equals(((p059.C1399) obj).f6447);
        }
        return false;
    }

    @Override // java.lang.Number
    public float floatValue() {
        return java.lang.Float.parseFloat(this.f6447);
    }

    public int hashCode() {
        return this.f6447.hashCode();
    }

    @Override // java.lang.Number
    public int intValue() {
        try {
            try {
                return java.lang.Integer.parseInt(this.f6447);
            } catch (java.lang.NumberFormatException unused) {
                return (int) java.lang.Long.parseLong(this.f6447);
            }
        } catch (java.lang.NumberFormatException unused2) {
            return m6254().intValue();
        }
    }

    @Override // java.lang.Number
    public long longValue() {
        try {
            return java.lang.Long.parseLong(this.f6447);
        } catch (java.lang.NumberFormatException unused) {
            return m6254().longValue();
        }
    }

    public java.lang.String toString() {
        return this.f6447;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.math.BigDecimal m6254() {
        return p059.C1367.m6217(this.f6447);
    }
}
