package p103;

/* JADX INFO: renamed from: 㝨.䀻, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2146 implements java.io.Closeable {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    @javax.annotation.Nullable
    public final p103.AbstractC2133 f10242;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    @javax.annotation.Nullable
    public volatile p103.C2141 f10243;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    @javax.annotation.Nullable
    public final p103.C2146 f10244;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    @javax.annotation.Nullable
    public final p024.C1037 f10245;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p103.C2108 f10246;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p103.EnumC2152 f10247;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    @javax.annotation.Nullable
    public final p103.C2132 f10248;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final p103.C2136 f10249;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    @javax.annotation.Nullable
    public final p103.C2146 f10250;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final int f10251;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final long f10252;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    @javax.annotation.Nullable
    public final p103.C2146 f10253;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final long f10254;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final java.lang.String f10255;

    public C2146(p103.C2146.C2147 c2147) {
        this.f10246 = c2147.f10261;
        this.f10247 = c2147.f10258;
        this.f10251 = c2147.f10259;
        this.f10255 = c2147.f10264;
        this.f10248 = c2147.f10268;
        this.f10249 = c2147.f10260.m7789();
        this.f10242 = c2147.f10262;
        this.f10244 = c2147.f10256;
        this.f10253 = c2147.f10257;
        this.f10250 = c2147.f10266;
        this.f10252 = c2147.f10263;
        this.f10254 = c2147.f10265;
        this.f10245 = c2147.f10267;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        p103.AbstractC2133 abstractC2133 = this.f10242;
        if (abstractC2133 == null) {
            throw new java.lang.IllegalStateException("response is not eligible for a body and must not be closed");
        }
        abstractC2133.close();
    }

    public java.lang.String toString() {
        return "Response{protocol=" + this.f10247 + ", code=" + this.f10251 + ", message=" + this.f10255 + ", url=" + this.f10246.m7642() + '}';
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public java.lang.String m7839(java.lang.String str) {
        return m7851(str, null);
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public p103.AbstractC2133 m7840() {
        return this.f10242;
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public p103.C2132 m7841() {
        return this.f10248;
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public boolean m7842() {
        int i = this.f10251;
        return i >= 200 && i < 300;
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public int m7843() {
        return this.f10251;
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public long m7844() {
        return this.f10252;
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public p103.C2141 m7845() {
        p103.C2141 c2141 = this.f10243;
        if (c2141 != null) {
            return c2141;
        }
        p103.C2141 c2141M7805 = p103.C2141.m7805(this.f10249);
        this.f10243 = c2141M7805;
        return c2141M7805;
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public p103.C2146.C2147 m7846() {
        return new p103.C2146.C2147(this);
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public p103.C2108 m7847() {
        return this.f10246;
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public long m7848() {
        return this.f10254;
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public p103.C2136 m7849() {
        return this.f10249;
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public p103.C2146 m7850() {
        return this.f10250;
    }

    @javax.annotation.Nullable
    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public java.lang.String m7851(java.lang.String str, @javax.annotation.Nullable java.lang.String str2) {
        java.lang.String strM7781 = this.f10249.m7781(str);
        return strM7781 != null ? strM7781 : str2;
    }

    /* JADX INFO: renamed from: 㝨.䀻$Ⲩ, reason: contains not printable characters */
    public static class C2147 {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        @javax.annotation.Nullable
        public p103.C2146 f10256;

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        @javax.annotation.Nullable
        public p103.C2146 f10257;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        @javax.annotation.Nullable
        public p103.EnumC2152 f10258;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f10259;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public p103.C2136.C2137 f10260;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        @javax.annotation.Nullable
        public p103.C2108 f10261;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        @javax.annotation.Nullable
        public p103.AbstractC2133 f10262;

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public long f10263;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public java.lang.String f10264;

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public long f10265;

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        @javax.annotation.Nullable
        public p103.C2146 f10266;

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        @javax.annotation.Nullable
        public p024.C1037 f10267;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        @javax.annotation.Nullable
        public p103.C2132 f10268;

        public C2147() {
            this.f10259 = -1;
            this.f10260 = new p103.C2136.C2137();
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public p103.C2146.C2147 m7852(@javax.annotation.Nullable p103.C2132 c2132) {
            this.f10268 = c2132;
            return this;
        }

        /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
        public p103.C2146.C2147 m7853(long j) {
            this.f10265 = j;
            return this;
        }

        /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
        public p103.C2146.C2147 m7854(long j) {
            this.f10263 = j;
            return this;
        }

        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public p103.C2146.C2147 m7855(p103.EnumC2152 enumC2152) {
            this.f10258 = enumC2152;
            return this;
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public p103.C2146.C2147 m7856(java.lang.String str, java.lang.String str2) {
            this.f10260.m7787(str, str2);
            return this;
        }

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public p103.C2146.C2147 m7857(@javax.annotation.Nullable p103.C2146 c2146) {
            if (c2146 != null) {
                m7869(c2146);
            }
            this.f10266 = c2146;
            return this;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p103.C2146.C2147 m7858(@javax.annotation.Nullable p103.AbstractC2133 abstractC2133) {
            this.f10262 = abstractC2133;
            return this;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p103.C2146 m7859() {
            if (this.f10261 == null) {
                throw new java.lang.IllegalStateException("request == null");
            }
            if (this.f10258 == null) {
                throw new java.lang.IllegalStateException("protocol == null");
            }
            if (this.f10259 >= 0) {
                if (this.f10264 != null) {
                    return new p103.C2146(this);
                }
                throw new java.lang.IllegalStateException("message == null");
            }
            throw new java.lang.IllegalStateException("code < 0: " + this.f10259);
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final void m7860(java.lang.String str, p103.C2146 c2146) {
            if (c2146.f10242 != null) {
                throw new java.lang.IllegalArgumentException(str + ".body != null");
            }
            if (c2146.f10244 != null) {
                throw new java.lang.IllegalArgumentException(str + ".networkResponse != null");
            }
            if (c2146.f10253 != null) {
                throw new java.lang.IllegalArgumentException(str + ".cacheResponse != null");
            }
            if (c2146.f10250 == null) {
                return;
            }
            throw new java.lang.IllegalArgumentException(str + ".priorResponse != null");
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public p103.C2146.C2147 m7861(java.lang.String str, java.lang.String str2) {
            this.f10260.m7788(str, str2);
            return this;
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public p103.C2146.C2147 m7862(int i) {
            this.f10259 = i;
            return this;
        }

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public void m7863(p024.C1037 c1037) {
            this.f10267 = c1037;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public p103.C2146.C2147 m7864(@javax.annotation.Nullable p103.C2146 c2146) {
            if (c2146 != null) {
                m7860("cacheResponse", c2146);
            }
            this.f10257 = c2146;
            return this;
        }

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public p103.C2146.C2147 m7865(java.lang.String str) {
            this.f10264 = str;
            return this;
        }

        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public p103.C2146.C2147 m7866(p103.C2108 c2108) {
            this.f10261 = c2108;
            return this;
        }

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public p103.C2146.C2147 m7867(p103.C2136 c2136) {
            this.f10260 = c2136.m7782();
            return this;
        }

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public p103.C2146.C2147 m7868(@javax.annotation.Nullable p103.C2146 c2146) {
            if (c2146 != null) {
                m7860("networkResponse", c2146);
            }
            this.f10256 = c2146;
            return this;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final void m7869(p103.C2146 c2146) {
            if (c2146.f10242 != null) {
                throw new java.lang.IllegalArgumentException("priorResponse.body != null");
            }
        }

        public C2147(p103.C2146 c2146) {
            this.f10259 = -1;
            this.f10261 = c2146.f10246;
            this.f10258 = c2146.f10247;
            this.f10259 = c2146.f10251;
            this.f10264 = c2146.f10255;
            this.f10268 = c2146.f10248;
            this.f10260 = c2146.f10249.m7782();
            this.f10262 = c2146.f10242;
            this.f10256 = c2146.f10244;
            this.f10257 = c2146.f10253;
            this.f10266 = c2146.f10250;
            this.f10263 = c2146.f10252;
            this.f10265 = c2146.f10254;
            this.f10267 = c2146.f10245;
        }
    }
}
