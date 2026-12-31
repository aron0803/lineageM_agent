package p075;

/* JADX INFO: renamed from: ⰱ.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1663 implements p105.InterfaceC2207 {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final p105.InterfaceC2207 f8391;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final p105.InterfaceC2207 f8392;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p059.C1376 f8393;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.util.concurrent.ConcurrentMap<java.lang.Class<?>, p105.InterfaceC2207> f8394 = new java.util.concurrent.ConcurrentHashMap();

    /* JADX INFO: renamed from: ⰱ.㷘$ᡋ, reason: contains not printable characters */
    public static class C1664 implements p105.InterfaceC2207 {
        private C1664() {
        }

        @Override // p105.InterfaceC2207
        /* JADX INFO: renamed from: Ⲩ */
        public <T> p105.AbstractC2162<T> mo4966(p105.C2181 c2181, p083.C1735<T> c1735) {
            throw new java.lang.AssertionError("Factory should not be used");
        }
    }

    static {
        f8391 = new p075.C1663.C1664();
        f8392 = new p075.C1663.C1664();
    }

    public C1663(p059.C1376 c1376) {
        this.f8393 = c1376;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.lang.Object m6870(p059.C1376 c1376, java.lang.Class<?> cls) {
        return c1376.m6250(p083.C1735.m7080(cls)).mo6252();
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static p106.InterfaceC2209 m6871(java.lang.Class<?> cls) {
        return (p106.InterfaceC2209) cls.getAnnotation(p106.InterfaceC2209.class);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final p105.InterfaceC2207 m6872(java.lang.Class<?> cls, p105.InterfaceC2207 interfaceC2207) {
        p105.InterfaceC2207 interfaceC2207PutIfAbsent = this.f8394.putIfAbsent(cls, interfaceC2207);
        return interfaceC2207PutIfAbsent != null ? interfaceC2207PutIfAbsent : interfaceC2207;
    }

    @Override // p105.InterfaceC2207
    /* JADX INFO: renamed from: Ⲩ */
    public <T> p105.AbstractC2162<T> mo4966(p105.C2181 c2181, p083.C1735<T> c1735) {
        p106.InterfaceC2209 interfaceC2209M6871 = m6871(c1735.m7082());
        if (interfaceC2209M6871 == null) {
            return null;
        }
        return (p105.AbstractC2162<T>) m6873(this.f8393, c2181, c1735, interfaceC2209M6871, true);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p105.AbstractC2162<?> m6873(p059.C1376 c1376, p105.C2181 c2181, p083.C1735<?> c1735, p106.InterfaceC2209 interfaceC2209, boolean z) {
        p105.AbstractC2162<?> abstractC2162Mo4966;
        java.lang.Object objM6870 = m6870(c1376, interfaceC2209.value());
        boolean zNullSafe = interfaceC2209.nullSafe();
        if (objM6870 instanceof p105.AbstractC2162) {
            abstractC2162Mo4966 = (p105.AbstractC2162) objM6870;
        } else if (objM6870 instanceof p105.InterfaceC2207) {
            p105.InterfaceC2207 interfaceC2207M6872 = (p105.InterfaceC2207) objM6870;
            if (z) {
                interfaceC2207M6872 = m6872(c1735.m7082(), interfaceC2207M6872);
            }
            abstractC2162Mo4966 = interfaceC2207M6872.mo4966(c2181, c1735);
        } else {
            boolean z2 = objM6870 instanceof p105.InterfaceC2166;
            if (!z2 && !(objM6870 instanceof p105.InterfaceC2205)) {
                throw new java.lang.IllegalArgumentException("Invalid attempt to bind an instance of " + objM6870.getClass().getName() + " as a @JsonAdapter for " + c1735.toString() + ". @JsonAdapter value must be a TypeAdapter, TypeAdapterFactory, JsonSerializer or JsonDeserializer.");
            }
            p075.C1666 c1666 = new p075.C1666(z2 ? (p105.InterfaceC2166) objM6870 : null, objM6870 instanceof p105.InterfaceC2205 ? (p105.InterfaceC2205) objM6870 : null, c2181, c1735, z ? f8391 : f8392, zNullSafe);
            zNullSafe = false;
            abstractC2162Mo4966 = c1666;
        }
        return (abstractC2162Mo4966 == null || !zNullSafe) ? abstractC2162Mo4966 : abstractC2162Mo4966.m7879();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean m6874(p083.C1735<?> c1735, p105.InterfaceC2207 interfaceC2207) {
        java.util.Objects.requireNonNull(c1735);
        java.util.Objects.requireNonNull(interfaceC2207);
        if (interfaceC2207 == f8391) {
            return true;
        }
        java.lang.Class<? super java.lang.Object> clsM7082 = c1735.m7082();
        p105.InterfaceC2207 interfaceC2208 = this.f8394.get(clsM7082);
        if (interfaceC2208 != null) {
            return interfaceC2208 == interfaceC2207;
        }
        p106.InterfaceC2209 interfaceC2209M6871 = m6871(clsM7082);
        if (interfaceC2209M6871 == null) {
            return false;
        }
        java.lang.Class<?> clsValue = interfaceC2209M6871.value();
        return p105.InterfaceC2207.class.isAssignableFrom(clsValue) && m6872(clsM7082, (p105.InterfaceC2207) m6870(this.f8393, clsValue)) == interfaceC2207;
    }
}
