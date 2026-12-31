package p145;

/* JADX INFO: renamed from: 䊋.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC2779 implements java.io.Serializable {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.String f11850;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final p145.AbstractC2779 f11846 = p145.C2767.f11820;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final java.util.concurrent.atomic.AtomicReference<p043.InterfaceC1237> f11848 = new java.util.concurrent.atomic.AtomicReference<>();

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final java.util.concurrent.atomic.AtomicReference<p043.InterfaceC1242> f11849 = new java.util.concurrent.atomic.AtomicReference<>();

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final java.util.concurrent.atomic.AtomicReference<p145.AbstractC2779> f11847 = new java.util.concurrent.atomic.AtomicReference<>();

    public AbstractC2779(java.lang.String str) {
        if (str == null) {
            throw new java.lang.IllegalArgumentException("Id must not be null");
        }
        this.f11850 = str;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static p145.AbstractC2779 m9843(java.util.TimeZone timeZone) {
        char cCharAt;
        if (timeZone == null) {
            return m9851();
        }
        java.lang.String id = timeZone.getID();
        if (id == null) {
            throw new java.lang.IllegalArgumentException("The TimeZone id must not be null");
        }
        if (id.equals("UTC")) {
            return f11846;
        }
        java.lang.String strM9854 = m9854(id);
        p043.InterfaceC1237 interfaceC1237M9850 = m9850();
        p145.AbstractC2779 abstractC2779Mo5769 = strM9854 != null ? interfaceC1237M9850.mo5769(strM9854) : null;
        if (abstractC2779Mo5769 == null) {
            abstractC2779Mo5769 = interfaceC1237M9850.mo5769(id);
        }
        if (abstractC2779Mo5769 != null) {
            return abstractC2779Mo5769;
        }
        if (strM9854 != null || (!id.startsWith("GMT+") && !id.startsWith("GMT-"))) {
            throw new java.lang.IllegalArgumentException("The datetime zone id '" + id + "' is not recognised");
        }
        java.lang.String strSubstring = id.substring(3);
        if (strSubstring.length() > 2 && (cCharAt = strSubstring.charAt(1)) > '9' && java.lang.Character.isDigit(cCharAt)) {
            strSubstring = m9852(strSubstring);
        }
        int iM9856 = m9856(strSubstring);
        return ((long) iM9856) == 0 ? f11846 : m9847(m9845(iM9856), iM9856);
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public static p043.InterfaceC1242 m9844() {
        java.util.concurrent.atomic.AtomicReference<p043.InterfaceC1242> atomicReference = f11849;
        p043.InterfaceC1242 interfaceC1242M9853 = atomicReference.get();
        if (interfaceC1242M9853 == null) {
            interfaceC1242M9853 = m9853();
            if (!p145.C2789.m9902(atomicReference, null, interfaceC1242M9853)) {
                return atomicReference.get();
            }
        }
        return interfaceC1242M9853;
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public static java.lang.String m9845(int i) {
        java.lang.StringBuffer stringBuffer = new java.lang.StringBuffer();
        if (i >= 0) {
            stringBuffer.append('+');
        } else {
            stringBuffer.append('-');
            i = -i;
        }
        int i2 = i / 3600000;
        p111.C2248.m8068(stringBuffer, i2, 2);
        int i3 = i - (i2 * 3600000);
        int i4 = i3 / 60000;
        stringBuffer.append(':');
        p111.C2248.m8068(stringBuffer, i4, 2);
        int i5 = i3 - (i4 * 60000);
        if (i5 == 0) {
            return stringBuffer.toString();
        }
        int i6 = i5 / 1000;
        stringBuffer.append(':');
        p111.C2248.m8068(stringBuffer, i6, 2);
        int i7 = i5 - (i6 * 1000);
        if (i7 == 0) {
            return stringBuffer.toString();
        }
        stringBuffer.append('.');
        p111.C2248.m8068(stringBuffer, i7, 3);
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static java.util.Set<java.lang.String> m9846() {
        return m9850().mo5767();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static p145.AbstractC2779 m9847(java.lang.String str, int i) {
        return i == 0 ? f11846 : new p043.C1241(str, null, i, i);
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public static p043.InterfaceC1237 m9848(p043.InterfaceC1237 interfaceC1237) {
        java.util.Set<java.lang.String> setMo5767 = interfaceC1237.mo5767();
        if (setMo5767 == null || setMo5767.size() == 0) {
            throw new java.lang.IllegalArgumentException("The provider doesn't have any available ids");
        }
        if (!setMo5767.contains("UTC")) {
            throw new java.lang.IllegalArgumentException("The provider doesn't support UTC");
        }
        if (f11846.equals(interfaceC1237.mo5769("UTC"))) {
            return interfaceC1237;
        }
        throw new java.lang.IllegalArgumentException("Invalid UTC zone provided");
    }

    @org.joda.convert.FromString
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static p145.AbstractC2779 m9849(java.lang.String str) {
        java.lang.String strSubstring;
        if (str == null) {
            return m9851();
        }
        if (str.equals("UTC")) {
            return f11846;
        }
        p145.AbstractC2779 abstractC2779Mo5769 = m9850().mo5769(str);
        if (abstractC2779Mo5769 != null) {
            return abstractC2779Mo5769;
        }
        if (str.equals("UT") || str.equals("GMT") || str.equals("Z")) {
            return f11846;
        }
        if (str.startsWith("UTC+") || str.startsWith("UTC-") || str.startsWith("GMT+") || str.startsWith("GMT-")) {
            strSubstring = str.substring(3);
        } else {
            strSubstring = (str.startsWith("UT+") || str.startsWith("UT-")) ? str.substring(2) : str;
        }
        if (strSubstring.startsWith("+") || strSubstring.startsWith("-")) {
            int iM9856 = m9856(strSubstring);
            return ((long) iM9856) == 0 ? f11846 : m9847(m9845(iM9856), iM9856);
        }
        throw new java.lang.IllegalArgumentException("The datetime zone id '" + str + "' is not recognised");
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public static p043.InterfaceC1237 m9850() {
        java.util.concurrent.atomic.AtomicReference<p043.InterfaceC1237> atomicReference = f11848;
        p043.InterfaceC1237 interfaceC1237M9855 = atomicReference.get();
        if (interfaceC1237M9855 == null) {
            interfaceC1237M9855 = m9855();
            if (!p145.C2789.m9902(atomicReference, null, interfaceC1237M9855)) {
                return atomicReference.get();
            }
        }
        return interfaceC1237M9855;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static p145.AbstractC2779 m9851() {
        p145.AbstractC2779 abstractC2779M9843 = f11847.get();
        if (abstractC2779M9843 != null) {
            return abstractC2779M9843;
        }
        try {
            java.lang.String property = java.lang.System.getProperty("org.joda.time.DateTimeZone.Timezone");
            if (property != null) {
                abstractC2779M9843 = m9849(property);
            }
        } catch (java.lang.RuntimeException unused) {
        }
        if (abstractC2779M9843 == null) {
            try {
                abstractC2779M9843 = m9843(java.util.TimeZone.getDefault());
            } catch (java.lang.IllegalArgumentException unused2) {
            }
        }
        if (abstractC2779M9843 == null) {
            abstractC2779M9843 = f11846;
        }
        java.util.concurrent.atomic.AtomicReference<p145.AbstractC2779> atomicReference = f11847;
        return !p145.C2789.m9902(atomicReference, null, abstractC2779M9843) ? atomicReference.get() : abstractC2779M9843;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.lang.String m9852(java.lang.String str) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder(str);
        for (int i = 0; i < sb.length(); i++) {
            int iDigit = java.lang.Character.digit(sb.charAt(i), 10);
            if (iDigit >= 0) {
                sb.setCharAt(i, (char) (iDigit + 48));
            }
        }
        return sb.toString();
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static p043.InterfaceC1242 m9853() {
        p043.InterfaceC1242 interfaceC1242 = null;
        try {
            java.lang.String property = java.lang.System.getProperty("org.joda.time.DateTimeZone.NameProvider");
            if (property != null) {
                try {
                    java.lang.Class<?> cls = java.lang.Class.forName(property, false, p145.AbstractC2779.class.getClassLoader());
                    if (!p043.InterfaceC1242.class.isAssignableFrom(cls)) {
                        throw new java.lang.IllegalArgumentException("System property referred to class that does not implement " + p043.InterfaceC1242.class);
                    }
                    interfaceC1242 = (p043.InterfaceC1242) cls.asSubclass(p043.InterfaceC1242.class).getConstructor(null).newInstance(null);
                } catch (java.lang.Exception e) {
                    throw new java.lang.RuntimeException(e);
                }
            }
        } catch (java.lang.SecurityException unused) {
        }
        return interfaceC1242 == null ? new p043.C1236() : interfaceC1242;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static java.lang.String m9854(java.lang.String str) {
        return p145.AbstractC2779.C2780.f11852.get(str);
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public static p043.InterfaceC1237 m9855() {
        try {
            java.lang.String property = java.lang.System.getProperty("org.joda.time.DateTimeZone.Provider");
            if (property != null) {
                try {
                    java.lang.Class<?> cls = java.lang.Class.forName(property, false, p145.AbstractC2779.class.getClassLoader());
                    if (p043.InterfaceC1237.class.isAssignableFrom(cls)) {
                        return m9848((p043.InterfaceC1237) cls.asSubclass(p043.InterfaceC1237.class).getConstructor(null).newInstance(null));
                    }
                    throw new java.lang.IllegalArgumentException("System property referred to class that does not implement " + p043.InterfaceC1237.class);
                } catch (java.lang.Exception e) {
                    throw new java.lang.RuntimeException(e);
                }
            }
        } catch (java.lang.SecurityException unused) {
        }
        try {
            java.lang.String property2 = java.lang.System.getProperty("org.joda.time.DateTimeZone.Folder");
            if (property2 != null) {
                try {
                    return m9848(new p043.C1229(new java.io.File(property2)));
                } catch (java.lang.Exception e2) {
                    throw new java.lang.RuntimeException(e2);
                }
            }
        } catch (java.lang.SecurityException unused2) {
        }
        try {
            return m9848(new p043.C1229("org/joda/time/tz/data"));
        } catch (java.lang.Exception e3) {
            e3.printStackTrace();
            return new p043.C1240();
        }
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public static int m9856(java.lang.String str) {
        return -((int) p145.AbstractC2779.C2780.f11851.m8083(str));
    }

    public abstract boolean equals(java.lang.Object obj);

    public int hashCode() {
        return m9860().hashCode() + 57;
    }

    public java.lang.String toString() {
        return m9860();
    }

    /* JADX INFO: renamed from: ϖ */
    public abstract long mo5783(long j);

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public boolean m9857(long j) {
        return mo5786(j) == mo5785(j);
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public java.lang.String m9858(long j, java.util.Locale locale) {
        if (locale == null) {
            locale = java.util.Locale.getDefault();
        }
        java.lang.String strMo5788 = mo5788(j);
        if (strMo5788 == null) {
            return this.f11850;
        }
        p043.InterfaceC1242 interfaceC1242M9844 = m9844();
        java.lang.String strM5801 = interfaceC1242M9844 instanceof p043.C1236 ? ((p043.C1236) interfaceC1242M9844).m5801(locale, this.f11850, strMo5788, m9857(j)) : interfaceC1242M9844.mo5799(locale, this.f11850, strMo5788);
        return strM5801 != null ? strM5801 : m9845(mo5786(j));
    }

    /* JADX INFO: renamed from: ᐂ */
    public abstract boolean mo5784();

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public long m9859(p145.AbstractC2779 abstractC2779, long j) {
        if (abstractC2779 == null) {
            abstractC2779 = m9851();
        }
        p145.AbstractC2779 abstractC27710 = abstractC2779;
        return abstractC27710 == this ? j : abstractC27710.m9863(m9865(j), false, j);
    }

    @org.joda.convert.ToString
    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public final java.lang.String m9860() {
        return this.f11850;
    }

    /* JADX WARN: Code duplicated, block: B:19:0x003d  */
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public long m9861(long j, boolean z) {
        int iMo5786 = mo5786(j);
        long j2 = j - ((long) iMo5786);
        int iMo5787 = mo5786(j2);
        if (iMo5786 == iMo5787 || (!z && iMo5786 >= 0)) {
            iMo5786 = iMo5787;
        } else {
            long jMo5783 = mo5783(j2);
            if (jMo5783 == j2) {
                jMo5783 = Long.MAX_VALUE;
            }
            long j3 = j - ((long) iMo5787);
            long jMo5784 = mo5783(j3);
            if (jMo5783 == (jMo5784 != j3 ? jMo5784 : Long.MAX_VALUE)) {
                iMo5786 = iMo5787;
            } else if (z) {
                throw new p145.C2782(j, m9860());
            }
        }
        long j4 = iMo5786;
        long j5 = j - j4;
        if ((j ^ j5) >= 0 || (j ^ j4) >= 0) {
            return j5;
        }
        throw new java.lang.ArithmeticException("Subtracting time zone offset caused overflow");
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public java.lang.String m9862(long j, java.util.Locale locale) {
        if (locale == null) {
            locale = java.util.Locale.getDefault();
        }
        java.lang.String strMo5788 = mo5788(j);
        if (strMo5788 == null) {
            return this.f11850;
        }
        p043.InterfaceC1242 interfaceC1242M9844 = m9844();
        java.lang.String strM5800 = interfaceC1242M9844 instanceof p043.C1236 ? ((p043.C1236) interfaceC1242M9844).m5800(locale, this.f11850, strMo5788, m9857(j)) : interfaceC1242M9844.mo5796(locale, this.f11850, strMo5788);
        return strM5800 != null ? strM5800 : m9845(mo5786(j));
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public long m9863(long j, boolean z, long j2) {
        int iMo5786 = mo5786(j2);
        long j3 = j - ((long) iMo5786);
        return mo5786(j3) == iMo5786 ? j3 : m9861(j, z);
    }

    /* JADX INFO: renamed from: ⲏ */
    public abstract int mo5785(long j);

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public long m9864(long j, boolean z) {
        long j2 = j - 10800000;
        long jMo5786 = mo5786(j2);
        long jMo5787 = mo5786(10800000 + j);
        if (jMo5786 <= jMo5787) {
            return j;
        }
        long j3 = jMo5786 - jMo5787;
        long jMo5783 = mo5783(j2);
        long j4 = jMo5783 - j3;
        long j5 = jMo5783 + j3;
        if (j < j4 || j >= j5) {
            return j;
        }
        if (j - j4 >= j3) {
            return z ? j : j - j3;
        }
        return z ? j + j3 : j;
    }

    /* JADX INFO: renamed from: わ */
    public abstract int mo5786(long j);

    /* JADX INFO: renamed from: 㧷 */
    public int mo5809(long j) {
        int iMo5786 = mo5786(j);
        long j2 = j - ((long) iMo5786);
        int iMo5787 = mo5786(j2);
        if (iMo5786 != iMo5787) {
            if (iMo5786 - iMo5787 < 0) {
                long jMo5783 = mo5783(j2);
                if (jMo5783 == j2) {
                    jMo5783 = Long.MAX_VALUE;
                }
                long j3 = j - ((long) iMo5787);
                long jMo5784 = mo5783(j3);
                if (jMo5783 != (jMo5784 != j3 ? jMo5784 : Long.MAX_VALUE)) {
                    return iMo5786;
                }
            }
        } else if (iMo5786 >= 0) {
            long jMo5787 = mo5787(j2);
            if (jMo5787 < j2) {
                int iMo5788 = mo5786(jMo5787);
                if (j2 - jMo5787 <= iMo5788 - iMo5786) {
                    return iMo5788;
                }
            }
        }
        return iMo5787;
    }

    /* JADX INFO: renamed from: 㾾 */
    public abstract long mo5787(long j);

    /* JADX INFO: renamed from: 䅗 */
    public abstract java.lang.String mo5788(long j);

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public long m9865(long j) {
        long jMo5786 = mo5786(j);
        long j2 = j + jMo5786;
        if ((j ^ j2) >= 0 || (j ^ jMo5786) < 0) {
            return j2;
        }
        throw new java.lang.ArithmeticException("Adding time zone offset caused overflow");
    }

    /* JADX INFO: renamed from: 䊋.㫗$Ⲩ, reason: contains not printable characters */
    public static final class C2780 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static final java.util.Map<java.lang.String, java.lang.String> f11852 = m9866();

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static final p111.C2249 f11851 = m9867();

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static java.util.Map<java.lang.String, java.lang.String> m9866() {
            java.util.HashMap map = new java.util.HashMap();
            map.put("GMT", "UTC");
            map.put("WET", "WET");
            map.put("CET", "CET");
            map.put("MET", "CET");
            map.put("ECT", "CET");
            map.put("EET", "EET");
            map.put("MIT", "Pacific/Apia");
            map.put("HST", "Pacific/Honolulu");
            map.put("AST", "America/Anchorage");
            map.put("PST", "America/Los_Angeles");
            map.put("MST", "America/Denver");
            map.put("PNT", "America/Phoenix");
            map.put("CST", "America/Chicago");
            map.put("EST", "America/New_York");
            map.put("IET", "America/Indiana/Indianapolis");
            map.put("PRT", "America/Puerto_Rico");
            map.put("CNT", "America/St_Johns");
            map.put("AGT", "America/Argentina/Buenos_Aires");
            map.put("BET", "America/Sao_Paulo");
            map.put("ART", "Africa/Cairo");
            map.put("CAT", "Africa/Harare");
            map.put("EAT", "Africa/Addis_Ababa");
            map.put("NET", "Asia/Yerevan");
            map.put("PLT", "Asia/Karachi");
            map.put("IST", "Asia/Kolkata");
            map.put("BST", "Asia/Dhaka");
            map.put("VST", "Asia/Ho_Chi_Minh");
            map.put("CTT", "Asia/Shanghai");
            map.put("JST", "Asia/Tokyo");
            map.put("ACT", "Australia/Darwin");
            map.put("AET", "Australia/Sydney");
            map.put("SST", "Pacific/Guadalcanal");
            map.put("NST", "Pacific/Auckland");
            return java.util.Collections.unmodifiableMap(map);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static p111.C2249 m9867() {
            return new p111.C2250().m8102(null, true, 2, 4).m8125().m8086(new p145.AbstractC2779.C2780.C2781());
        }

        /* JADX INFO: renamed from: 䊋.㫗$Ⲩ$Ⲩ, reason: contains not printable characters */
        public static class C2781 extends p031.AbstractC1140 {
            public java.lang.String toString() {
                return p145.AbstractC2779.C2780.C2781.class.getName();
            }

            @Override // p145.AbstractC2778
            /* JADX INFO: renamed from: 㿊 */
            public p145.AbstractC2779 mo5349() {
                return null;
            }

            @Override // p145.AbstractC2778
            /* JADX INFO: renamed from: 㨒 */
            public p145.AbstractC2778 mo5347() {
                return this;
            }

            @Override // p145.AbstractC2778
            /* JADX INFO: renamed from: ᯤ */
            public p145.AbstractC2778 mo5342(p145.AbstractC2779 abstractC2779) {
                return this;
            }
        }
    }
}
