package p105;

/* JADX INFO: renamed from: 㠇.ܓ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2165 extends p105.AbstractC2201 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.Object f10297;

    public C2165(java.lang.Boolean bool) {
        java.util.Objects.requireNonNull(bool);
        this.f10297 = bool;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public static boolean m7881(p105.C2165 c2165) {
        java.lang.Object obj = c2165.f10297;
        if (!(obj instanceof java.lang.Number)) {
            return false;
        }
        java.lang.Number number = (java.lang.Number) obj;
        return (number instanceof java.math.BigInteger) || (number instanceof java.lang.Long) || (number instanceof java.lang.Integer) || (number instanceof java.lang.Short) || (number instanceof java.lang.Byte);
    }

    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || p105.C2165.class != obj.getClass()) {
            return false;
        }
        p105.C2165 c2165 = (p105.C2165) obj;
        if (this.f10297 == null) {
            return c2165.f10297 == null;
        }
        if (m7881(this) && m7881(c2165)) {
            if ((this.f10297 instanceof java.math.BigInteger) || (c2165.f10297 instanceof java.math.BigInteger)) {
                return m7884().equals(c2165.m7884());
            }
            return m7887().longValue() == c2165.m7887().longValue();
        }
        java.lang.Object obj2 = this.f10297;
        if (obj2 instanceof java.lang.Number) {
            java.lang.Object obj3 = c2165.f10297;
            if (obj3 instanceof java.lang.Number) {
                if ((obj2 instanceof java.math.BigDecimal) && (obj3 instanceof java.math.BigDecimal)) {
                    return m7882().compareTo(c2165.m7882()) == 0;
                }
                double dM7886 = m7886();
                double dM7887 = c2165.m7886();
                return dM7886 == dM7887 || (java.lang.Double.isNaN(dM7886) && java.lang.Double.isNaN(dM7887));
            }
        }
        return obj2.equals(c2165.f10297);
    }

    public int hashCode() {
        long jDoubleToLongBits;
        if (this.f10297 == null) {
            return 31;
        }
        if (m7881(this)) {
            jDoubleToLongBits = m7887().longValue();
        } else {
            java.lang.Object obj = this.f10297;
            if (!(obj instanceof java.lang.Number)) {
                return obj.hashCode();
            }
            jDoubleToLongBits = java.lang.Double.doubleToLongBits(m7887().doubleValue());
        }
        return (int) ((jDoubleToLongBits >>> 32) ^ jDoubleToLongBits);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public java.math.BigDecimal m7882() {
        java.lang.Object obj = this.f10297;
        return obj instanceof java.math.BigDecimal ? (java.math.BigDecimal) obj : p059.C1367.m6217(m7890());
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public boolean m7883() {
        return this.f10297 instanceof java.lang.Number;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public java.math.BigInteger m7884() {
        java.lang.Object obj = this.f10297;
        if (obj instanceof java.math.BigInteger) {
            return (java.math.BigInteger) obj;
        }
        return m7881(this) ? java.math.BigInteger.valueOf(m7887().longValue()) : p059.C1367.m6218(m7890());
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean m7885() {
        return this.f10297 instanceof java.lang.Boolean;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public double m7886() {
        return m7883() ? m7887().doubleValue() : java.lang.Double.parseDouble(m7890());
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public java.lang.Number m7887() {
        java.lang.Object obj = this.f10297;
        if (obj instanceof java.lang.Number) {
            return (java.lang.Number) obj;
        }
        if (obj instanceof java.lang.String) {
            return new p059.C1399((java.lang.String) obj);
        }
        throw new java.lang.UnsupportedOperationException("Primitive is neither a number nor a string");
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public boolean m7888() {
        return this.f10297 instanceof java.lang.String;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean m7889() {
        return m7885() ? ((java.lang.Boolean) this.f10297).booleanValue() : java.lang.Boolean.parseBoolean(m7890());
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public java.lang.String m7890() {
        java.lang.Object obj = this.f10297;
        if (obj instanceof java.lang.String) {
            return (java.lang.String) obj;
        }
        if (m7883()) {
            return m7887().toString();
        }
        if (m7885()) {
            return ((java.lang.Boolean) this.f10297).toString();
        }
        throw new java.lang.AssertionError("Unexpected value type: " + this.f10297.getClass());
    }

    public C2165(java.lang.Number number) {
        java.util.Objects.requireNonNull(number);
        this.f10297 = number;
    }

    public C2165(java.lang.String str) {
        java.util.Objects.requireNonNull(str);
        this.f10297 = str;
    }
}
