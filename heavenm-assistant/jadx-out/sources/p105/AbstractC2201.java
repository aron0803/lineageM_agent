package p105;

/* JADX INFO: renamed from: 㠇.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC2201 {
    @java.lang.Deprecated
    public AbstractC2201() {
    }

    public java.lang.String toString() {
        try {
            java.io.StringWriter stringWriter = new java.io.StringWriter();
            p054.C1324 c1324 = new p054.C1324(stringWriter);
            c1324.m6080(p105.EnumC2172.LENIENT);
            p059.C1368.m6220(this, c1324);
            return stringWriter.toString();
        } catch (java.io.IOException e) {
            throw new java.lang.AssertionError(e);
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p105.C2170 m7941() {
        if (m7943()) {
            return (p105.C2170) this;
        }
        throw new java.lang.IllegalStateException("Not a JSON Object: " + this);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p105.C2165 m7942() {
        if (m7945()) {
            return (p105.C2165) this;
        }
        throw new java.lang.IllegalStateException("Not a JSON Primitive: " + this);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean m7943() {
        return this instanceof p105.C2170;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p105.C2164 m7944() {
        if (m7946()) {
            return (p105.C2164) this;
        }
        throw new java.lang.IllegalStateException("Not a JSON Array: " + this);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean m7945() {
        return this instanceof p105.C2165;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean m7946() {
        return this instanceof p105.C2164;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean m7947() {
        return this instanceof p105.C2206;
    }
}
