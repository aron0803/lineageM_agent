package p103;

/* JADX INFO: renamed from: 㝨.ཝ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2108 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.String f10094;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p103.C2136 f10095;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    @javax.annotation.Nullable
    public volatile p103.C2141 f10096;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p103.C2118 f10097;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    @javax.annotation.Nullable
    public final p103.AbstractC2129 f10098;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final java.util.Map<java.lang.Class<?>, java.lang.Object> f10099;

    public C2108(p103.C2108.C2109 c2109) {
        this.f10097 = c2109.f10102;
        this.f10094 = c2109.f10100;
        this.f10095 = c2109.f10101.m7789();
        this.f10098 = c2109.f10103;
        this.f10099 = p011.C0866.m4465(c2109.f10104);
    }

    public java.lang.String toString() {
        return "Request{method=" + this.f10094 + ", url=" + this.f10097 + ", tags=" + this.f10099 + '}';
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public p103.C2118 m7642() {
        return this.f10097;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p103.C2141 m7643() {
        p103.C2141 c2141 = this.f10096;
        if (c2141 != null) {
            return c2141;
        }
        p103.C2141 c2141M7805 = p103.C2141.m7805(this.f10095);
        this.f10096 = c2141M7805;
        return c2141M7805;
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.lang.String m7644(java.lang.String str) {
        return this.f10095.m7781(str);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public java.lang.String m7645() {
        return this.f10094;
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p103.AbstractC2129 m7646() {
        return this.f10098;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public p103.C2108.C2109 m7647() {
        return new p103.C2108.C2109(this);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p103.C2136 m7648() {
        return this.f10095;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean m7649() {
        return this.f10097.m7695();
    }

    /* JADX INFO: renamed from: 㝨.ཝ$Ⲩ, reason: contains not printable characters */
    public static class C2109 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public java.lang.String f10100;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p103.C2136.C2137 f10101;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        @javax.annotation.Nullable
        public p103.C2118 f10102;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        @javax.annotation.Nullable
        public p103.AbstractC2129 f10103;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public java.util.Map<java.lang.Class<?>, java.lang.Object> f10104;

        public C2109() {
            this.f10104 = java.util.Collections.EMPTY_MAP;
            this.f10100 = "GET";
            this.f10101 = new p103.C2136.C2137();
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public p103.C2108.C2109 m7650(p103.C2118 c2118) {
            if (c2118 == null) {
                throw new java.lang.NullPointerException("url == null");
            }
            this.f10102 = c2118;
            return this;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p103.C2108.C2109 m7651(java.lang.String str, java.lang.String str2) {
            this.f10101.m7787(str, str2);
            return this;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p103.C2108.C2109 m7652(p103.C2136 c2136) {
            this.f10101 = c2136.m7782();
            return this;
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public p103.C2108.C2109 m7653(java.lang.String str) {
            this.f10101.m7790(str);
            return this;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public p103.C2108 m7654() {
            if (this.f10102 != null) {
                return new p103.C2108(this);
            }
            throw new java.lang.IllegalStateException("url == null");
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public p103.C2108.C2109 m7655(java.lang.String str) {
            java.lang.String str2;
            if (str == null) {
                throw new java.lang.NullPointerException("url == null");
            }
            if (str.regionMatches(true, 0, "ws:", 0, 3)) {
                str2 = "http:" + str.substring(3);
            } else if (str.regionMatches(true, 0, "wss:", 0, 4)) {
                str2 = "https:" + str.substring(4);
            } else {
                str2 = str;
            }
            return m7650(p103.C2118.m7687(str2));
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public p103.C2108.C2109 m7656(java.lang.String str, @javax.annotation.Nullable p103.AbstractC2129 abstractC2129) {
            if (str == null) {
                throw new java.lang.NullPointerException("method == null");
            }
            if (str.length() == 0) {
                throw new java.lang.IllegalArgumentException("method.length() == 0");
            }
            if (abstractC2129 != null && !p122.C2526.m9054(str)) {
                throw new java.lang.IllegalArgumentException("method " + str + " must not have a request body.");
            }
            if (abstractC2129 != null || !p122.C2526.m9055(str)) {
                this.f10100 = str;
                this.f10103 = abstractC2129;
                return this;
            }
            throw new java.lang.IllegalArgumentException("method " + str + " must have a request body.");
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public p103.C2108.C2109 m7657(p103.AbstractC2129 abstractC2129) {
            return m7656("POST", abstractC2129);
        }

        public C2109(p103.C2108 c2108) {
            java.util.Map<java.lang.Class<?>, java.lang.Object> map = java.util.Collections.EMPTY_MAP;
            this.f10104 = map;
            this.f10102 = c2108.f10097;
            this.f10100 = c2108.f10094;
            this.f10103 = c2108.f10098;
            this.f10104 = c2108.f10099.isEmpty() ? map : new java.util.LinkedHashMap<>(c2108.f10099);
            this.f10101 = c2108.f10095.m7782();
        }
    }
}
