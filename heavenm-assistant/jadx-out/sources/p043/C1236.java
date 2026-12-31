package p043;

/* JADX INFO: renamed from: ᘼ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1236 implements p043.InterfaceC1242 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.util.HashMap<java.util.Locale, java.util.Map<java.lang.String, java.util.Map<java.lang.String, java.lang.Object>>> f5214 = m5797();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.util.HashMap<java.util.Locale, java.util.Map<java.lang.String, java.util.Map<java.lang.Boolean, java.lang.Object>>> f5213 = m5797();

    @Override // p043.InterfaceC1242
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public java.lang.String mo5796(java.util.Locale locale, java.lang.String str, java.lang.String str2) {
        java.lang.String[] strArrM5802 = m5802(locale, str, str2);
        if (strArrM5802 == null) {
            return null;
        }
        return strArrM5802[0];
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.util.HashMap m5797() {
        return new java.util.HashMap(7);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final synchronized java.lang.String[] m5798(java.util.Locale locale, java.lang.String str, java.lang.String str2, boolean z) {
        java.lang.String[] strArr;
        java.lang.String[] strArr2 = null;
        if (locale == null || str == null || str2 == null) {
            return null;
        }
        try {
            if (str.startsWith("Etc/")) {
                str = str.substring(4);
            }
            java.util.Map<java.lang.String, java.util.Map<java.lang.Boolean, java.lang.Object>> map = this.f5213.get(locale);
            if (map == null) {
                java.util.HashMap<java.util.Locale, java.util.Map<java.lang.String, java.util.Map<java.lang.Boolean, java.lang.Object>>> map2 = this.f5213;
                java.util.HashMap mapM5797 = m5797();
                map2.put(locale, mapM5797);
                map = mapM5797;
            }
            java.util.Map<java.lang.Boolean, java.lang.Object> mapM5798 = map.get(str);
            if (mapM5798 == null) {
                mapM5798 = m5797();
                map.put(str, mapM5798);
                java.lang.String[][] zoneStrings = p145.C2775.m9840(java.util.Locale.ENGLISH).getZoneStrings();
                int length = zoneStrings.length;
                int i = 0;
                while (true) {
                    if (i >= length) {
                        strArr = null;
                        break;
                    }
                    strArr = zoneStrings[i];
                    if (strArr != null && strArr.length >= 5 && str.equals(strArr[0])) {
                        break;
                    }
                    i++;
                }
                for (java.lang.String[] strArr3 : p145.C2775.m9840(locale).getZoneStrings()) {
                    if (strArr3 != null && strArr3.length >= 5 && str.equals(strArr3[0])) {
                        strArr2 = strArr3;
                        break;
                    }
                }
                if (strArr != null && strArr2 != null) {
                    mapM5798.put(java.lang.Boolean.TRUE, new java.lang.String[]{strArr2[2], strArr2[1]});
                    mapM5798.put(java.lang.Boolean.FALSE, new java.lang.String[]{strArr2[4], strArr2[3]});
                }
            }
            return (java.lang.String[]) mapM5798.get(java.lang.Boolean.valueOf(z));
        } catch (java.lang.Throwable th) {
            throw th;
        }
    }

    @Override // p043.InterfaceC1242
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.lang.String mo5799(java.util.Locale locale, java.lang.String str, java.lang.String str2) {
        java.lang.String[] strArrM5802 = m5802(locale, str, str2);
        if (strArrM5802 == null) {
            return null;
        }
        return strArrM5802[1];
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public java.lang.String m5800(java.util.Locale locale, java.lang.String str, java.lang.String str2, boolean z) {
        java.lang.String[] strArrM5798 = m5798(locale, str, str2, z);
        if (strArrM5798 == null) {
            return null;
        }
        return strArrM5798[0];
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public java.lang.String m5801(java.util.Locale locale, java.lang.String str, java.lang.String str2, boolean z) {
        java.lang.String[] strArrM5798 = m5798(locale, str, str2, z);
        if (strArrM5798 == null) {
            return null;
        }
        return strArrM5798[1];
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final synchronized java.lang.String[] m5802(java.util.Locale locale, java.lang.String str, java.lang.String str2) {
        java.lang.String[] strArr;
        java.lang.String[] strArr2 = null;
        if (locale == null || str == null || str2 == null) {
            return null;
        }
        try {
            java.util.Map map = this.f5214.get(locale);
            if (map == null) {
                java.util.HashMap<java.util.Locale, java.util.Map<java.lang.String, java.util.Map<java.lang.String, java.lang.Object>>> map2 = this.f5214;
                java.util.HashMap mapM5797 = m5797();
                map2.put(locale, mapM5797);
                map = mapM5797;
            }
            java.util.Map mapM5798 = (java.util.Map) map.get(str);
            if (mapM5798 == null) {
                mapM5798 = m5797();
                map.put(str, mapM5798);
                java.lang.String[][] zoneStrings = p145.C2775.m9840(java.util.Locale.ENGLISH).getZoneStrings();
                int length = zoneStrings.length;
                int i = 0;
                while (true) {
                    if (i >= length) {
                        strArr = null;
                        break;
                    }
                    strArr = zoneStrings[i];
                    if (strArr != null && strArr.length >= 5 && str.equals(strArr[0])) {
                        break;
                    }
                    i++;
                }
                for (java.lang.String[] strArr3 : p145.C2775.m9840(locale).getZoneStrings()) {
                    if (strArr3 != null && strArr3.length >= 5 && str.equals(strArr3[0])) {
                        strArr2 = strArr3;
                        break;
                    }
                }
                if (strArr != null && strArr2 != null) {
                    mapM5798.put(strArr[2], new java.lang.String[]{strArr2[2], strArr2[1]});
                    if (strArr[2].equals(strArr[4])) {
                        mapM5798.put(strArr[4] + "-Summer", new java.lang.String[]{strArr2[4], strArr2[3]});
                    } else {
                        mapM5798.put(strArr[4], new java.lang.String[]{strArr2[4], strArr2[3]});
                    }
                }
            }
            return (java.lang.String[]) mapM5798.get(str2);
        } catch (java.lang.Throwable th) {
            throw th;
        }
    }
}
