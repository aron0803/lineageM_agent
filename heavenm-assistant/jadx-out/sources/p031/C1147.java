package p031;

/* JADX INFO: renamed from: ᐫ.わ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1147 extends p031.AbstractC1145 {

    /* JADX INFO: renamed from: ᐫ.わ$ᡋ, reason: contains not printable characters */
    public static class C1148 extends p042.AbstractC1218 {

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final p145.AbstractC2765 f4985;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final boolean f4986;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final p145.AbstractC2779 f4987;

        public C1148(p145.AbstractC2765 abstractC2765, p145.AbstractC2779 abstractC2779) {
            super(abstractC2765.mo5730());
            if (!abstractC2765.mo5729()) {
                throw new java.lang.IllegalArgumentException();
            }
            this.f4985 = abstractC2765;
            this.f4986 = p031.C1147.m5437(abstractC2765);
            this.f4987 = abstractC2779;
        }

        public boolean equals(java.lang.Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj instanceof p031.C1147.C1148) {
                p031.C1147.C1148 c1148 = (p031.C1147.C1148) obj;
                if (this.f4985.equals(c1148.f4985) && this.f4987.equals(c1148.f4987)) {
                    return true;
                }
            }
            return false;
        }

        public int hashCode() {
            return this.f4985.hashCode() ^ this.f4987.hashCode();
        }

        @Override // p145.AbstractC2765
        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public boolean mo5441() {
            if (this.f4986) {
                return this.f4985.mo5441();
            }
            return this.f4985.mo5441() && this.f4987.mo5784();
        }

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public final int m5442(long j) {
            int iMo5786 = this.f4987.mo5786(j);
            long j2 = iMo5786;
            if (((j + j2) ^ j) >= 0 || (j ^ j2) < 0) {
                return iMo5786;
            }
            throw new java.lang.ArithmeticException("Adding time zone offset caused overflow");
        }

        @Override // p145.AbstractC2765
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public long mo5443(long j, int i) {
            int iM5442 = m5442(j);
            long jMo5443 = this.f4985.mo5443(j + ((long) iM5442), i);
            if (!this.f4986) {
                iM5442 = m5445(jMo5443);
            }
            return jMo5443 - ((long) iM5442);
        }

        @Override // p145.AbstractC2765
        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public long mo5444() {
            return this.f4985.mo5444();
        }

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public final int m5445(long j) {
            int iMo5809 = this.f4987.mo5809(j);
            long j2 = iMo5809;
            if (((j - j2) ^ j) >= 0 || (j ^ j2) >= 0) {
                return iMo5809;
            }
            throw new java.lang.ArithmeticException("Subtracting time zone offset caused overflow");
        }

        @Override // p145.AbstractC2765
        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public long mo5446(long j, long j2) {
            int iM5442 = m5442(j);
            long jMo5446 = this.f4985.mo5446(j + ((long) iM5442), j2);
            if (!this.f4986) {
                iM5442 = m5445(jMo5446);
            }
            return jMo5446 - ((long) iM5442);
        }
    }

    /* JADX INFO: renamed from: ᐫ.わ$Ⲩ, reason: contains not printable characters */
    public static final class C1149 extends p042.AbstractC1217 {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public final p145.AbstractC2765 f4988;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final p145.AbstractC2774 f4989;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final boolean f4990;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public final p145.AbstractC2765 f4991;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final p145.AbstractC2779 f4992;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final p145.AbstractC2765 f4993;

        public C1149(p145.AbstractC2774 abstractC2774, p145.AbstractC2779 abstractC2779, p145.AbstractC2765 abstractC2765, p145.AbstractC2765 abstractC2766, p145.AbstractC2765 abstractC2767) {
            super(abstractC2774.mo5724());
            if (!abstractC2774.mo5726()) {
                throw new java.lang.IllegalArgumentException();
            }
            this.f4989 = abstractC2774;
            this.f4992 = abstractC2779;
            this.f4993 = abstractC2765;
            this.f4990 = p031.C1147.m5437(abstractC2765);
            this.f4991 = abstractC2766;
            this.f4988 = abstractC2767;
        }

        public boolean equals(java.lang.Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj instanceof p031.C1147.C1149) {
                p031.C1147.C1149 c1149 = (p031.C1147.C1149) obj;
                if (this.f4989.equals(c1149.f4989) && this.f4992.equals(c1149.f4992) && this.f4993.equals(c1149.f4993) && this.f4991.equals(c1149.f4991)) {
                    return true;
                }
            }
            return false;
        }

        public int hashCode() {
            return this.f4989.hashCode() ^ this.f4992.hashCode();
        }

        @Override // p042.AbstractC1217, p145.AbstractC2774
        /* JADX INFO: renamed from: ϖ */
        public long mo5351(long j, int i) {
            long jMo5351 = this.f4989.mo5351(this.f4992.m9865(j), i);
            long jM9863 = this.f4992.m9863(jMo5351, false, j);
            if (mo5327(jM9863) == i) {
                return jM9863;
            }
            p145.C2782 c2782 = new p145.C2782(jMo5351, this.f4992.m9860());
            p145.C2787 c2787 = new p145.C2787(this.f4989.mo5724(), java.lang.Integer.valueOf(i), c2782.getMessage());
            c2787.initCause(c2782);
            throw c2787;
        }

        @Override // p145.AbstractC2774
        /* JADX INFO: renamed from: ฝ */
        public boolean mo5353() {
            return this.f4989.mo5353();
        }

        @Override // p145.AbstractC2774
        /* JADX INFO: renamed from: ᔫ */
        public final p145.AbstractC2765 mo5326() {
            return this.f4991;
        }

        @Override // p042.AbstractC1217, p145.AbstractC2774
        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public final p145.AbstractC2765 mo5447() {
            return this.f4993;
        }

        @Override // p042.AbstractC1217, p145.AbstractC2774
        /* JADX INFO: renamed from: ᡋ */
        public int mo5327(long j) {
            return this.f4989.mo5327(this.f4992.m9865(j));
        }

        @Override // p042.AbstractC1217, p145.AbstractC2774
        /* JADX INFO: renamed from: Ṝ */
        public long mo5328(long j) {
            if (this.f4990) {
                long jM5448 = m5448(j);
                return this.f4989.mo5328(j + jM5448) - jM5448;
            }
            return this.f4992.m9863(this.f4989.mo5328(this.f4992.m9865(j)), false, j);
        }

        @Override // p042.AbstractC1217, p145.AbstractC2774
        /* JADX INFO: renamed from: ⰼ */
        public java.lang.String mo5358(int i, java.util.Locale locale) {
            return this.f4989.mo5358(i, locale);
        }

        @Override // p042.AbstractC1217, p145.AbstractC2774
        /* JADX INFO: renamed from: ⱍ */
        public java.lang.String mo5359(int i, java.util.Locale locale) {
            return this.f4989.mo5359(i, locale);
        }

        @Override // p042.AbstractC1217, p145.AbstractC2774
        /* JADX INFO: renamed from: Ⲩ */
        public long mo5352(long j, int i) {
            if (this.f4990) {
                long jM5448 = m5448(j);
                return this.f4989.mo5352(j + jM5448, i) - jM5448;
            }
            return this.f4992.m9863(this.f4989.mo5352(this.f4992.m9865(j), i), false, j);
        }

        /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
        public final int m5448(long j) {
            int iMo5786 = this.f4992.mo5786(j);
            long j2 = iMo5786;
            if (((j + j2) ^ j) >= 0 || (j ^ j2) < 0) {
                return iMo5786;
            }
            throw new java.lang.ArithmeticException("Adding time zone offset caused overflow");
        }

        @Override // p042.AbstractC1217, p145.AbstractC2774
        /* JADX INFO: renamed from: 㧷 */
        public long mo5330(long j) {
            return this.f4989.mo5330(this.f4992.m9865(j));
        }

        @Override // p042.AbstractC1217, p145.AbstractC2774
        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public java.lang.String mo5449(long j, java.util.Locale locale) {
            return this.f4989.mo5449(this.f4992.m9865(j), locale);
        }

        @Override // p042.AbstractC1217, p145.AbstractC2774
        /* JADX INFO: renamed from: 㬸 */
        public long mo5331(long j) {
            if (this.f4990) {
                long jM5448 = m5448(j);
                return this.f4989.mo5331(j + jM5448) - jM5448;
            }
            return this.f4992.m9863(this.f4989.mo5331(this.f4992.m9865(j)), false, j);
        }

        @Override // p042.AbstractC1217, p145.AbstractC2774
        /* JADX INFO: renamed from: 㭈 */
        public int mo5360(java.util.Locale locale) {
            return this.f4989.mo5360(locale);
        }

        @Override // p042.AbstractC1217, p145.AbstractC2774
        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public java.lang.String mo5450(long j, java.util.Locale locale) {
            return this.f4989.mo5450(this.f4992.m9865(j), locale);
        }

        @Override // p042.AbstractC1217, p145.AbstractC2774
        /* JADX INFO: renamed from: 㿊 */
        public int mo5333() {
            return this.f4989.mo5333();
        }

        @Override // p042.AbstractC1217, p145.AbstractC2774
        /* JADX INFO: renamed from: 䅗 */
        public boolean mo5355(long j) {
            return this.f4989.mo5355(this.f4992.m9865(j));
        }

        @Override // p042.AbstractC1217, p145.AbstractC2774
        /* JADX INFO: renamed from: 䅮 */
        public final p145.AbstractC2765 mo5356() {
            return this.f4988;
        }

        @Override // p145.AbstractC2774
        /* JADX INFO: renamed from: 䆛 */
        public int mo5334() {
            return this.f4989.mo5334();
        }

        @Override // p042.AbstractC1217, p145.AbstractC2774
        /* JADX INFO: renamed from: 䇄 */
        public long mo5429(long j, java.lang.String str, java.util.Locale locale) {
            return this.f4992.m9863(this.f4989.mo5429(this.f4992.m9865(j), str, locale), false, j);
        }
    }

    public C1147(p145.AbstractC2778 abstractC2778, p145.AbstractC2779 abstractC2779) {
        super(abstractC2778, abstractC2779);
    }

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public static p031.C1147 m5436(p145.AbstractC2778 abstractC2778, p145.AbstractC2779 abstractC2779) {
        if (abstractC2778 == null) {
            throw new java.lang.IllegalArgumentException("Must supply a chronology");
        }
        p145.AbstractC2778 abstractC2778Mo5347 = abstractC2778.mo5347();
        if (abstractC2778Mo5347 == null) {
            throw new java.lang.IllegalArgumentException("UTC chronology must not be null");
        }
        if (abstractC2779 != null) {
            return new p031.C1147(abstractC2778Mo5347, abstractC2779);
        }
        throw new java.lang.IllegalArgumentException("DateTimeZone must not be null");
    }

    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public static boolean m5437(p145.AbstractC2765 abstractC2765) {
        return abstractC2765 != null && abstractC2765.mo5444() < 43200000;
    }

    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof p031.C1147)) {
            return false;
        }
        p031.C1147 c1147 = (p031.C1147) obj;
        return m5432().equals(c1147.m5432()) && mo5349().equals(c1147.mo5349());
    }

    public int hashCode() {
        return (mo5349().hashCode() * 11) + 326565 + (m5432().hashCode() * 7);
    }

    public java.lang.String toString() {
        return "ZonedChronology[" + m5432() + ", " + mo5349().m9860() + ']';
    }

    @Override // p031.AbstractC1145
    /* JADX INFO: renamed from: ࡗ */
    public void mo5339(p031.AbstractC1145.C1146 c1146) {
        java.util.HashMap<java.lang.Object, java.lang.Object> map = new java.util.HashMap<>();
        c1146.f4978 = m5440(c1146.f4978, map);
        c1146.f4974 = m5440(c1146.f4974, map);
        c1146.f4981 = m5440(c1146.f4981, map);
        c1146.f4959 = m5440(c1146.f4959, map);
        c1146.f4951 = m5440(c1146.f4951, map);
        c1146.f4972 = m5440(c1146.f4972, map);
        c1146.f4964 = m5440(c1146.f4964, map);
        c1146.f4984 = m5440(c1146.f4984, map);
        c1146.f4976 = m5440(c1146.f4976, map);
        c1146.f4963 = m5440(c1146.f4963, map);
        c1146.f4961 = m5440(c1146.f4961, map);
        c1146.f4966 = m5440(c1146.f4966, map);
        c1146.f4979 = m5439(c1146.f4979, map);
        c1146.f4975 = m5439(c1146.f4975, map);
        c1146.f4969 = m5439(c1146.f4969, map);
        c1146.f4958 = m5439(c1146.f4958, map);
        c1146.f4971 = m5439(c1146.f4971, map);
        c1146.f4956 = m5439(c1146.f4956, map);
        c1146.f4952 = m5439(c1146.f4952, map);
        c1146.f4950 = m5439(c1146.f4950, map);
        c1146.f4968 = m5439(c1146.f4968, map);
        c1146.f4983 = m5439(c1146.f4983, map);
        c1146.f4977 = m5439(c1146.f4977, map);
        c1146.f4955 = m5439(c1146.f4955, map);
        c1146.f4982 = m5439(c1146.f4982, map);
        c1146.f4960 = m5439(c1146.f4960, map);
        c1146.f4957 = m5439(c1146.f4957, map);
        c1146.f4953 = m5439(c1146.f4953, map);
        c1146.f4980 = m5439(c1146.f4980, map);
        c1146.f4954 = m5439(c1146.f4954, map);
        c1146.f4967 = m5439(c1146.f4967, map);
        c1146.f4973 = m5439(c1146.f4973, map);
        c1146.f4970 = m5439(c1146.f4970, map);
        c1146.f4962 = m5439(c1146.f4962, map);
        c1146.f4965 = m5439(c1146.f4965, map);
    }

    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public final long m5438(long j) {
        if (j == Long.MAX_VALUE) {
            return Long.MAX_VALUE;
        }
        if (j == Long.MIN_VALUE) {
            return Long.MIN_VALUE;
        }
        p145.AbstractC2779 abstractC2779Mo5349 = mo5349();
        int iMo5809 = abstractC2779Mo5349.mo5809(j);
        long j2 = j - ((long) iMo5809);
        if (j > 604800000 && j2 < 0) {
            return Long.MAX_VALUE;
        }
        if (j < -604800000 && j2 > 0) {
            return Long.MIN_VALUE;
        }
        if (iMo5809 == abstractC2779Mo5349.mo5786(j2)) {
            return j2;
        }
        throw new p145.C2782(j, abstractC2779Mo5349.m9860());
    }

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public final p145.AbstractC2774 m5439(p145.AbstractC2774 abstractC2774, java.util.HashMap<java.lang.Object, java.lang.Object> map) {
        if (abstractC2774 == null || !abstractC2774.mo5726()) {
            return abstractC2774;
        }
        if (map.containsKey(abstractC2774)) {
            return (p145.AbstractC2774) map.get(abstractC2774);
        }
        p031.C1147.C1149 c1149 = new p031.C1147.C1149(abstractC2774, mo5349(), m5440(abstractC2774.mo5447(), map), m5440(abstractC2774.mo5326(), map), m5440(abstractC2774.mo5356(), map));
        map.put(abstractC2774, c1149);
        return c1149;
    }

    @Override // p145.AbstractC2778
    /* JADX INFO: renamed from: ᯤ */
    public p145.AbstractC2778 mo5342(p145.AbstractC2779 abstractC2779) {
        if (abstractC2779 == null) {
            abstractC2779 = p145.AbstractC2779.m9851();
        }
        if (abstractC2779 == m5430()) {
            return this;
        }
        return abstractC2779 == p145.AbstractC2779.f11846 ? m5432() : new p031.C1147(m5432(), abstractC2779);
    }

    @Override // p145.AbstractC2778
    /* JADX INFO: renamed from: 㨒 */
    public p145.AbstractC2778 mo5347() {
        return m5432();
    }

    @Override // p031.AbstractC1145, p031.AbstractC1140, p145.AbstractC2778
    /* JADX INFO: renamed from: 㭈 */
    public long mo5388(long j, int i, int i2, int i3, int i4) {
        return m5438(m5432().mo5388(((long) mo5349().mo5786(j)) + j, i, i2, i3, i4));
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public final p145.AbstractC2765 m5440(p145.AbstractC2765 abstractC2765, java.util.HashMap<java.lang.Object, java.lang.Object> map) {
        if (abstractC2765 == null || !abstractC2765.mo5729()) {
            return abstractC2765;
        }
        if (map.containsKey(abstractC2765)) {
            return (p145.AbstractC2765) map.get(abstractC2765);
        }
        p031.C1147.C1148 c1148 = new p031.C1147.C1148(abstractC2765, mo5349());
        map.put(abstractC2765, c1148);
        return c1148;
    }

    @Override // p031.AbstractC1145, p145.AbstractC2778
    /* JADX INFO: renamed from: 㿊 */
    public p145.AbstractC2779 mo5349() {
        return (p145.AbstractC2779) m5430();
    }
}
