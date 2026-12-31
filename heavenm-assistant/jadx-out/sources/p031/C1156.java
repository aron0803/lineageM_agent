package p031;

/* JADX INFO: renamed from: ᐫ.䆛, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1156 {

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public static java.util.concurrent.ConcurrentMap<java.util.Locale, p031.C1156> f5003 = new java.util.concurrent.ConcurrentHashMap();

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final java.util.TreeMap<java.lang.String, java.lang.Integer> f5004;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public final int f5005;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final java.util.TreeMap<java.lang.String, java.lang.Integer> f5006;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public final int f5007;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.String[] f5008;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.lang.String[] f5009;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final java.lang.String[] f5010;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.String[] f5011;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final java.util.TreeMap<java.lang.String, java.lang.Integer> f5012;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final int f5013;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final java.lang.String[] f5014;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final int f5015;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final int f5016;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final int f5017;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final java.lang.String[] f5018;

    public C1156(java.util.Locale locale) {
        java.text.DateFormatSymbols dateFormatSymbolsM9840 = p145.C2775.m9840(locale);
        this.f5011 = dateFormatSymbolsM9840.getEras();
        this.f5008 = m5462(dateFormatSymbolsM9840.getWeekdays());
        this.f5009 = m5462(dateFormatSymbolsM9840.getShortWeekdays());
        this.f5014 = m5463(dateFormatSymbolsM9840.getMonths());
        this.f5018 = m5463(dateFormatSymbolsM9840.getShortMonths());
        this.f5010 = dateFormatSymbolsM9840.getAmPmStrings();
        java.lang.Integer[] numArr = new java.lang.Integer[13];
        for (int i = 0; i < 13; i++) {
            numArr[i] = java.lang.Integer.valueOf(i);
        }
        java.util.Comparator comparator = java.lang.String.CASE_INSENSITIVE_ORDER;
        java.util.TreeMap<java.lang.String, java.lang.Integer> treeMap = new java.util.TreeMap<>((java.util.Comparator<? super java.lang.String>) comparator);
        this.f5012 = treeMap;
        m5460(treeMap, this.f5011, numArr);
        if ("en".equals(locale.getLanguage())) {
            treeMap.put("BCE", numArr[0]);
            treeMap.put("CE", numArr[1]);
        }
        java.util.TreeMap<java.lang.String, java.lang.Integer> treeMap2 = new java.util.TreeMap<>((java.util.Comparator<? super java.lang.String>) comparator);
        this.f5004 = treeMap2;
        m5460(treeMap2, this.f5008, numArr);
        m5460(treeMap2, this.f5009, numArr);
        m5461(treeMap2, 1, 7, numArr);
        java.util.TreeMap<java.lang.String, java.lang.Integer> treeMap3 = new java.util.TreeMap<>((java.util.Comparator<? super java.lang.String>) comparator);
        this.f5006 = treeMap3;
        m5460(treeMap3, this.f5014, numArr);
        m5460(treeMap3, this.f5018, numArr);
        m5461(treeMap3, 1, 12, numArr);
        this.f5016 = m5459(this.f5011);
        this.f5013 = m5459(this.f5008);
        this.f5015 = m5459(this.f5009);
        this.f5017 = m5459(this.f5014);
        this.f5007 = m5459(this.f5018);
        this.f5005 = m5459(this.f5010);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static p031.C1156 m5458(java.util.Locale locale) {
        p031.C1156 c1156PutIfAbsent;
        if (locale == null) {
            locale = java.util.Locale.getDefault();
        }
        p031.C1156 c1156 = f5003.get(locale);
        return (c1156 != null || (c1156PutIfAbsent = f5003.putIfAbsent(locale, (c1156 = new p031.C1156(locale)))) == null) ? c1156 : c1156PutIfAbsent;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public static int m5459(java.lang.String[] strArr) {
        int length;
        int length2 = strArr.length;
        int i = 0;
        while (true) {
            length2--;
            if (length2 < 0) {
                return i;
            }
            java.lang.String str = strArr[length2];
            if (str != null && (length = str.length()) > i) {
                i = length;
            }
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m5460(java.util.TreeMap<java.lang.String, java.lang.Integer> treeMap, java.lang.String[] strArr, java.lang.Integer[] numArr) {
        int length = strArr.length;
        while (true) {
            length--;
            if (length < 0) {
                return;
            }
            java.lang.String str = strArr[length];
            if (str != null) {
                treeMap.put(str, numArr[length]);
            }
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m5461(java.util.TreeMap<java.lang.String, java.lang.Integer> treeMap, int i, int i2, java.lang.Integer[] numArr) {
        while (i <= i2) {
            treeMap.put(java.lang.String.valueOf(i).intern(), numArr[i]);
            i++;
        }
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public static java.lang.String[] m5462(java.lang.String[] strArr) {
        java.lang.String[] strArr2 = new java.lang.String[8];
        int i = 1;
        while (i < 8) {
            strArr2[i] = strArr[i < 7 ? i + 1 : 1];
            i++;
        }
        return strArr2;
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public static java.lang.String[] m5463(java.lang.String[] strArr) {
        java.lang.String[] strArr2 = new java.lang.String[13];
        for (int i = 1; i < 13; i++) {
            strArr2[i] = strArr[i - 1];
        }
        return strArr2;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public int m5464(java.lang.String str) {
        java.lang.Integer num = this.f5006.get(str);
        if (num != null) {
            return num.intValue();
        }
        throw new p145.C2787(p145.AbstractC2783.m9882(), str);
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public java.lang.String m5465(int i) {
        return this.f5014[i];
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int m5466() {
        return this.f5013;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public java.lang.String m5467(int i) {
        return this.f5010[i];
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int m5468(java.lang.String str) {
        java.lang.Integer num = this.f5004.get(str);
        if (num != null) {
            return num.intValue();
        }
        throw new p145.C2787(p145.AbstractC2783.m9891(), str);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int m5469(java.lang.String str) {
        java.lang.Integer num = this.f5012.get(str);
        if (num != null) {
            return num.intValue();
        }
        throw new p145.C2787(p145.AbstractC2783.m9884(), str);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public java.lang.String m5470(int i) {
        return this.f5011[i];
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int m5471() {
        return this.f5005;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.lang.String m5472(int i) {
        return this.f5009[i];
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public int m5473() {
        return this.f5017;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public java.lang.String m5474(int i) {
        return this.f5018[i];
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public int m5475() {
        return this.f5016;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public int m5476(java.lang.String str) {
        java.lang.String[] strArr = this.f5010;
        int length = strArr.length;
        do {
            length--;
            if (length < 0) {
                throw new p145.C2787(p145.AbstractC2783.m9887(), str);
            }
        } while (!strArr[length].equalsIgnoreCase(str));
        return length;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.lang.String m5477(int i) {
        return this.f5008[i];
    }
}
