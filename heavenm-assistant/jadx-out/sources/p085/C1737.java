package p085;

/* JADX INFO: renamed from: ⵚ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1737 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    @javax.annotation.Nullable
    public final p103.C2146 f8985;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    @javax.annotation.Nullable
    public final p103.C2108 f8986;

    /* JADX INFO: renamed from: ⵚ.ᡋ$Ⲩ, reason: contains not printable characters */
    public static class C1738 {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public java.util.Date f8987;

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public long f8988;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p103.C2108 f8989;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final p103.C2146 f8990;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public java.util.Date f8991;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final long f8992;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public java.lang.String f8993;

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public java.lang.String f8994;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public java.util.Date f8995;

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public int f8996;

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public long f8997;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public java.lang.String f8998;

        public C1738(long j, p103.C2108 c2108, p103.C2146 c2146) {
            this.f8996 = -1;
            this.f8992 = j;
            this.f8989 = c2108;
            this.f8990 = c2146;
            if (c2146 != null) {
                this.f8988 = c2146.m7844();
                this.f8997 = c2146.m7848();
                p103.C2136 c2136M7849 = c2146.m7849();
                int iM7779 = c2136M7849.m7779();
                for (int i = 0; i < iM7779; i++) {
                    java.lang.String strM7784 = c2136M7849.m7784(i);
                    java.lang.String strM7780 = c2136M7849.m7780(i);
                    if ("Date".equalsIgnoreCase(strM7784)) {
                        this.f8995 = p122.C2530.m9061(strM7780);
                        this.f8998 = strM7780;
                    } else if ("Expires".equalsIgnoreCase(strM7784)) {
                        this.f8987 = p122.C2530.m9061(strM7780);
                    } else if ("Last-Modified".equalsIgnoreCase(strM7784)) {
                        this.f8991 = p122.C2530.m9061(strM7780);
                        this.f8993 = strM7780;
                    } else if ("ETag".equalsIgnoreCase(strM7784)) {
                        this.f8994 = strM7780;
                    } else if ("Age".equalsIgnoreCase(strM7784)) {
                        this.f8996 = p122.C2533.m9075(strM7780, -1);
                    }
                }
            }
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public static boolean m7086(p103.C2108 c2108) {
            return (c2108.m7644("If-Modified-Since") == null && c2108.m7644("If-None-Match") == null) ? false : true;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final long m7087() {
            p103.C2141 c2141M7845 = this.f8990.m7845();
            if (c2141M7845.m7813() != -1) {
                return java.util.concurrent.TimeUnit.SECONDS.toMillis(c2141M7845.m7813());
            }
            if (this.f8987 != null) {
                java.util.Date date = this.f8995;
                long time = this.f8987.getTime() - (date != null ? date.getTime() : this.f8997);
                if (time > 0) {
                    return time;
                }
                return 0L;
            }
            if (this.f8991 != null && this.f8990.m7847().m7642().m7690() == null) {
                java.util.Date date2 = this.f8995;
                long time2 = (date2 != null ? date2.getTime() : this.f8988) - this.f8991.getTime();
                if (time2 > 0) {
                    return time2 / 10;
                }
            }
            return 0L;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p085.C1737 m7088() {
            p085.C1737 c1737M7091 = m7091();
            return (c1737M7091.f8986 == null || !this.f8989.m7643().m7814()) ? c1737M7091 : new p085.C1737(null, null);
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final boolean m7089() {
            return this.f8990.m7845().m7813() == -1 && this.f8987 == null;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final long m7090() {
            java.util.Date date = this.f8995;
            long jMax = date != null ? java.lang.Math.max(0L, this.f8997 - date.getTime()) : 0L;
            int i = this.f8996;
            if (i != -1) {
                jMax = java.lang.Math.max(jMax, java.util.concurrent.TimeUnit.SECONDS.toMillis(i));
            }
            long j = this.f8997;
            return jMax + (j - this.f8988) + (this.f8992 - j);
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final p085.C1737 m7091() {
            java.lang.String str;
            if (this.f8990 == null) {
                return new p085.C1737(this.f8989, null);
            }
            if (this.f8989.m7649() && this.f8990.m7841() == null) {
                return new p085.C1737(this.f8989, null);
            }
            if (!p085.C1737.m7085(this.f8990, this.f8989)) {
                return new p085.C1737(this.f8989, null);
            }
            p103.C2141 c2141M7643 = this.f8989.m7643();
            if (c2141M7643.m7806() || m7086(this.f8989)) {
                return new p085.C1737(this.f8989, null);
            }
            p103.C2141 c2141M7845 = this.f8990.m7845();
            long jM7090 = m7090();
            long jM7087 = m7087();
            if (c2141M7643.m7813() != -1) {
                jM7087 = java.lang.Math.min(jM7087, java.util.concurrent.TimeUnit.SECONDS.toMillis(c2141M7643.m7813()));
            }
            long millis = 0;
            long millis2 = c2141M7643.m7810() != -1 ? java.util.concurrent.TimeUnit.SECONDS.toMillis(c2141M7643.m7810()) : 0L;
            if (!c2141M7845.m7812() && c2141M7643.m7815() != -1) {
                millis = java.util.concurrent.TimeUnit.SECONDS.toMillis(c2141M7643.m7815());
            }
            if (!c2141M7845.m7806()) {
                long j = millis2 + jM7090;
                if (j < millis + jM7087) {
                    p103.C2146.C2147 c2147M7846 = this.f8990.m7846();
                    if (j >= jM7087) {
                        c2147M7846.m7861("Warning", "110 HttpURLConnection \"Response is stale\"");
                    }
                    if (jM7090 > 86400000 && m7089()) {
                        c2147M7846.m7861("Warning", "113 HttpURLConnection \"Heuristic expiration\"");
                    }
                    return new p085.C1737(null, c2147M7846.m7859());
                }
            }
            java.lang.String str2 = this.f8994;
            if (str2 != null) {
                str = "If-None-Match";
            } else {
                if (this.f8991 != null) {
                    str2 = this.f8993;
                } else {
                    if (this.f8995 == null) {
                        return new p085.C1737(this.f8989, null);
                    }
                    str2 = this.f8998;
                }
                str = "If-Modified-Since";
            }
            p103.C2136.C2137 c2137M7782 = this.f8989.m7648().m7782();
            p011.AbstractC0864.f3754.mo4443(c2137M7782, str, str2);
            return new p085.C1737(this.f8989.m7647().m7652(c2137M7782.m7789()).m7654(), this.f8990);
        }
    }

    public C1737(p103.C2108 c2108, p103.C2146 c2146) {
        this.f8986 = c2108;
        this.f8985 = c2146;
    }

    /* JADX WARN: Code restructure failed: missing block: B:31:0x0056, code lost:
    
        if (r3.m7845().m7808() == false) goto L33;
     */
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static boolean m7085(p103.C2146 r3, p103.C2108 r4) {
        /*
            int r0 = r3.m7843()
            r1 = 200(0xc8, float:2.8E-43)
            r2 = 0
            if (r0 == r1) goto L5a
            r1 = 410(0x19a, float:5.75E-43)
            if (r0 == r1) goto L5a
            r1 = 414(0x19e, float:5.8E-43)
            if (r0 == r1) goto L5a
            r1 = 501(0x1f5, float:7.02E-43)
            if (r0 == r1) goto L5a
            r1 = 203(0xcb, float:2.84E-43)
            if (r0 == r1) goto L5a
            r1 = 204(0xcc, float:2.86E-43)
            if (r0 == r1) goto L5a
            r1 = 307(0x133, float:4.3E-43)
            if (r0 == r1) goto L31
            r1 = 308(0x134, float:4.32E-43)
            if (r0 == r1) goto L5a
            r1 = 404(0x194, float:5.66E-43)
            if (r0 == r1) goto L5a
            r1 = 405(0x195, float:5.68E-43)
            if (r0 == r1) goto L5a
            switch(r0) {
                case 300: goto L5a;
                case 301: goto L5a;
                case 302: goto L31;
                default: goto L30;
            }
        L30:
            goto L59
        L31:
            java.lang.String r0 = "Expires"
            java.lang.String r0 = r3.m7839(r0)
            if (r0 != 0) goto L5a
            㝨.㷘 r0 = r3.m7845()
            int r0 = r0.m7813()
            r1 = -1
            if (r0 != r1) goto L5a
            㝨.㷘 r0 = r3.m7845()
            boolean r0 = r0.m7809()
            if (r0 != 0) goto L5a
            㝨.㷘 r0 = r3.m7845()
            boolean r0 = r0.m7808()
            if (r0 == 0) goto L59
            goto L5a
        L59:
            return r2
        L5a:
            㝨.㷘 r3 = r3.m7845()
            boolean r3 = r3.m7807()
            if (r3 != 0) goto L70
            㝨.㷘 r3 = r4.m7643()
            boolean r3 = r3.m7807()
            if (r3 != 0) goto L70
            r3 = 1
            return r3
        L70:
            return r2
        */
        throw new UnsupportedOperationException("Method not decompiled: p085.C1737.m7085(㝨.䀻, 㝨.ཝ):boolean");
    }
}
