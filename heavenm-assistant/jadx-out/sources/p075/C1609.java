package p075;

/* JADX INFO: renamed from: ⰱ.ᜩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1609 extends p105.AbstractC2162<java.lang.Object> {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final p105.InterfaceC2207 f8296 = m6788(p105.EnumC2188.f10348);

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p105.InterfaceC2167 f8297;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p105.C2181 f8298;

    /* JADX INFO: renamed from: ⰱ.ᜩ$ᡋ, reason: contains not printable characters */
    public static /* synthetic */ class C1610 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static final /* synthetic */ int[] f8299;

        static {
            int[] iArr = new int[p054.EnumC1323.values().length];
            f8299 = iArr;
            try {
                iArr[p054.EnumC1323.BEGIN_ARRAY.ordinal()] = 1;
            } catch (java.lang.NoSuchFieldError unused) {
            }
            try {
                f8299[p054.EnumC1323.BEGIN_OBJECT.ordinal()] = 2;
            } catch (java.lang.NoSuchFieldError unused2) {
            }
            try {
                f8299[p054.EnumC1323.STRING.ordinal()] = 3;
            } catch (java.lang.NoSuchFieldError unused3) {
            }
            try {
                f8299[p054.EnumC1323.NUMBER.ordinal()] = 4;
            } catch (java.lang.NoSuchFieldError unused4) {
            }
            try {
                f8299[p054.EnumC1323.BOOLEAN.ordinal()] = 5;
            } catch (java.lang.NoSuchFieldError unused5) {
            }
            try {
                f8299[p054.EnumC1323.NULL.ordinal()] = 6;
            } catch (java.lang.NoSuchFieldError unused6) {
            }
        }
    }

    /* JADX INFO: renamed from: ⰱ.ᜩ$Ⲩ, reason: contains not printable characters */
    public class C1611 implements p105.InterfaceC2207 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ p105.InterfaceC2167 f8300;

        public C1611(p105.InterfaceC2167 interfaceC2167) {
            this.f8300 = interfaceC2167;
        }

        @Override // p105.InterfaceC2207
        /* JADX INFO: renamed from: Ⲩ */
        public <T> p105.AbstractC2162<T> mo4966(p105.C2181 c2181, p083.C1735<T> c1735) {
            p075.C1609.C1611 c1611 = null;
            if (c1735.m7082() == java.lang.Object.class) {
                return new p075.C1609(c2181, this.f8300, c1611);
            }
            return null;
        }
    }

    public /* synthetic */ C1609(p105.C2181 c2181, p105.InterfaceC2167 interfaceC2167, p075.C1609.C1611 c1611) {
        this(c2181, interfaceC2167);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    private static p105.InterfaceC2207 m6788(p105.InterfaceC2167 interfaceC2167) {
        return new p075.C1609.C1611(interfaceC2167);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static p105.InterfaceC2207 m6789(p105.InterfaceC2167 interfaceC2167) {
        return interfaceC2167 == p105.EnumC2188.f10348 ? f8296 : m6788(interfaceC2167);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final java.lang.Object m6790(p054.C1325 c1325, p054.EnumC1323 enumC1323) throws java.io.IOException {
        int i = p075.C1609.C1610.f8299[enumC1323.ordinal()];
        if (i == 1) {
            c1325.m6106();
            return new java.util.ArrayList();
        }
        if (i != 2) {
            return null;
        }
        c1325.m6094();
        return new p059.C1353();
    }

    @Override // p105.AbstractC2162
    /* JADX INFO: renamed from: ᡋ */
    public java.lang.Object mo4962(p054.C1325 c1325) throws java.io.IOException {
        p054.EnumC1323 enumC1323M6109 = c1325.m6109();
        java.lang.Object objM6790 = m6790(c1325, enumC1323M6109);
        if (objM6790 == null) {
            return m6791(c1325, enumC1323M6109);
        }
        java.util.ArrayDeque arrayDeque = new java.util.ArrayDeque();
        while (true) {
            if (c1325.m6114()) {
                java.lang.String strM6088 = objM6790 instanceof java.util.Map ? c1325.m6088() : null;
                p054.EnumC1323 enumC1323M61010 = c1325.m6109();
                java.lang.Object objM6791 = m6790(c1325, enumC1323M61010);
                boolean z = objM6791 != null;
                if (objM6791 == null) {
                    objM6791 = m6791(c1325, enumC1323M61010);
                }
                if (objM6790 instanceof java.util.List) {
                    ((java.util.List) objM6790).add(objM6791);
                } else {
                    ((java.util.Map) objM6790).put(strM6088, objM6791);
                }
                if (z) {
                    arrayDeque.addLast(objM6790);
                    objM6790 = objM6791;
                }
            } else {
                if (objM6790 instanceof java.util.List) {
                    c1325.m6117();
                } else {
                    c1325.m6092();
                }
                if (arrayDeque.isEmpty()) {
                    return objM6790;
                }
                objM6790 = arrayDeque.removeLast();
            }
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final java.lang.Object m6791(p054.C1325 c1325, p054.EnumC1323 enumC1323) {
        int i = p075.C1609.C1610.f8299[enumC1323.ordinal()];
        if (i == 3) {
            return c1325.m6087();
        }
        if (i == 4) {
            return this.f8297.mo7892(c1325);
        }
        if (i == 5) {
            return java.lang.Boolean.valueOf(c1325.m6110());
        }
        if (i == 6) {
            c1325.m6101();
            return null;
        }
        throw new java.lang.IllegalStateException("Unexpected token: " + enumC1323);
    }

    @Override // p105.AbstractC2162
    /* JADX INFO: renamed from: 㷘 */
    public void mo4964(p054.C1324 c1324, java.lang.Object obj) throws java.io.IOException {
        if (obj == null) {
            c1324.mo6068();
            return;
        }
        p105.AbstractC2162 abstractC2162M7917 = this.f8298.m7917(obj.getClass());
        if (!(abstractC2162M7917 instanceof p075.C1609)) {
            abstractC2162M7917.mo4964(c1324, obj);
        } else {
            c1324.mo6055();
            c1324.mo6078();
        }
    }

    public C1609(p105.C2181 c2181, p105.InterfaceC2167 interfaceC2167) {
        this.f8298 = c2181;
        this.f8297 = interfaceC2167;
    }
}
