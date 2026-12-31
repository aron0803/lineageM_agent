package p145;

/* JADX INFO: renamed from: 䊋.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2775 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static volatile p145.C2775.InterfaceC2777 f11843;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final java.util.concurrent.atomic.AtomicReference<java.util.Map<java.lang.String, p145.AbstractC2779>> f11844;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final p145.C2775.InterfaceC2777 f11845;

    /* JADX INFO: renamed from: 䊋.ⱍ$ᡋ, reason: contains not printable characters */
    public static class C2776 implements p145.C2775.InterfaceC2777 {
        @Override // p145.C2775.InterfaceC2777
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public long mo9842() {
            return java.lang.System.currentTimeMillis();
        }
    }

    /* JADX INFO: renamed from: 䊋.ⱍ$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC2777 {
        /* JADX INFO: renamed from: Ⲩ */
        long mo9842();
    }

    static {
        p145.C2775.C2776 c2776 = new p145.C2775.C2776();
        f11845 = c2776;
        f11843 = c2776;
        f11844 = new java.util.concurrent.atomic.AtomicReference<>();
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static final p145.AbstractC2779 m9833(p145.AbstractC2779 abstractC2779) {
        return abstractC2779 == null ? p145.AbstractC2779.m9851() : abstractC2779;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static void m9834(java.util.Map<java.lang.String, p145.AbstractC2779> map, java.lang.String str, java.lang.String str2) {
        try {
            map.put(str, p145.AbstractC2779.m9849(str2));
        } catch (java.lang.RuntimeException unused) {
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final long m9835() {
        return f11843.mo9842();
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final p145.AbstractC2778 m9836(p145.AbstractC2778 abstractC2778) {
        return abstractC2778 == null ? p031.C1154.m5455() : abstractC2778;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final p145.AbstractC2778 m9837(p145.InterfaceC2766 interfaceC2766) {
        if (interfaceC2766 == null) {
            return p031.C1154.m5455();
        }
        p145.AbstractC2778 chronology = interfaceC2766.getChronology();
        return chronology == null ? p031.C1154.m5455() : chronology;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.util.Map<java.lang.String, p145.AbstractC2779> m9838() {
        java.util.LinkedHashMap linkedHashMap = new java.util.LinkedHashMap();
        p145.AbstractC2779 abstractC2779 = p145.AbstractC2779.f11846;
        linkedHashMap.put("UT", abstractC2779);
        linkedHashMap.put("UTC", abstractC2779);
        linkedHashMap.put("GMT", abstractC2779);
        m9834(linkedHashMap, "EST", "America/New_York");
        m9834(linkedHashMap, "EDT", "America/New_York");
        m9834(linkedHashMap, "CST", "America/Chicago");
        m9834(linkedHashMap, "CDT", "America/Chicago");
        m9834(linkedHashMap, "MST", "America/Denver");
        m9834(linkedHashMap, "MDT", "America/Denver");
        m9834(linkedHashMap, "PST", "America/Los_Angeles");
        m9834(linkedHashMap, "PDT", "America/Los_Angeles");
        return java.util.Collections.unmodifiableMap(linkedHashMap);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static final long m9839(p145.InterfaceC2766 interfaceC2766) {
        return interfaceC2766 == null ? m9835() : interfaceC2766.mo7964();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final java.text.DateFormatSymbols m9840(java.util.Locale locale) {
        try {
            return (java.text.DateFormatSymbols) java.text.DateFormatSymbols.class.getMethod("getInstance", java.util.Locale.class).invoke(null, locale);
        } catch (java.lang.Exception unused) {
            return new java.text.DateFormatSymbols(locale);
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final java.util.Map<java.lang.String, p145.AbstractC2779> m9841() {
        java.util.concurrent.atomic.AtomicReference<java.util.Map<java.lang.String, p145.AbstractC2779>> atomicReference = f11844;
        java.util.Map<java.lang.String, p145.AbstractC2779> mapM9838 = atomicReference.get();
        if (mapM9838 == null) {
            mapM9838 = m9838();
            if (!p145.C2789.m9902(atomicReference, null, mapM9838)) {
                return atomicReference.get();
            }
        }
        return mapM9838;
    }
}
