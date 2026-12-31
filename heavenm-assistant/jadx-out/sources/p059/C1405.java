package p059;

/* JADX INFO: renamed from: ᮋ.䆛, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1405 {

    /* JADX INFO: renamed from: ᮋ.䆛$ᡋ, reason: contains not printable characters */
    public static abstract class AbstractC1406 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static final p059.C1405.AbstractC1406 f6461;

        /* JADX INFO: renamed from: ᮋ.䆛$ᡋ$ᡋ, reason: contains not printable characters */
        public class C1407 extends p059.C1405.AbstractC1406 {
            public C1407() {
                super();
            }

            @Override // p059.C1405.AbstractC1406
            /* JADX INFO: renamed from: Ⲩ */
            public boolean mo6270(java.lang.reflect.AccessibleObject accessibleObject, java.lang.Object obj) {
                return true;
            }
        }

        /* JADX INFO: renamed from: ᮋ.䆛$ᡋ$Ⲩ, reason: contains not printable characters */
        public class C1408 extends p059.C1405.AbstractC1406 {

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public final /* synthetic */ java.lang.reflect.Method f6462;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C1408(java.lang.reflect.Method method) {
                super();
                this.f6462 = method;
            }

            @Override // p059.C1405.AbstractC1406
            /* JADX INFO: renamed from: Ⲩ */
            public boolean mo6270(java.lang.reflect.AccessibleObject accessibleObject, java.lang.Object obj) {
                try {
                    return ((java.lang.Boolean) this.f6462.invoke(accessibleObject, obj)).booleanValue();
                } catch (java.lang.Exception e) {
                    throw new java.lang.RuntimeException("Failed invoking canAccess", e);
                }
            }
        }

        static {
            p059.C1405.AbstractC1406 c1408;
            if (p059.C1410.m6272()) {
                try {
                    c1408 = new p059.C1405.AbstractC1406.C1408(java.lang.reflect.AccessibleObject.class.getDeclaredMethod("canAccess", java.lang.Object.class));
                } catch (java.lang.NoSuchMethodException unused) {
                    c1408 = null;
                }
            } else {
                c1408 = null;
            }
            if (c1408 == null) {
                c1408 = new p059.C1405.AbstractC1406.C1407();
            }
            f6461 = c1408;
        }

        public AbstractC1406() {
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public abstract boolean mo6270(java.lang.reflect.AccessibleObject accessibleObject, java.lang.Object obj);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p105.InterfaceC2199.EnumC2200 m6268(java.util.List<p105.InterfaceC2199> list, java.lang.Class<?> cls) {
        java.util.Iterator<p105.InterfaceC2199> it = list.iterator();
        while (it.hasNext()) {
            p105.InterfaceC2199.EnumC2200 enumC2200M7940 = it.next().m7940(cls);
            if (enumC2200M7940 != p105.InterfaceC2199.EnumC2200.INDECISIVE) {
                return enumC2200M7940;
            }
        }
        return p105.InterfaceC2199.EnumC2200.ALLOW;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static boolean m6269(java.lang.reflect.AccessibleObject accessibleObject, java.lang.Object obj) {
        return p059.C1405.AbstractC1406.f6461.mo6270(accessibleObject, obj);
    }
}
