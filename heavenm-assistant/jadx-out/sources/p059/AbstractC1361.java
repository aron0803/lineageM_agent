package p059;

/* JADX INFO: renamed from: ᮋ.ܓ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC1361 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final p059.AbstractC1361 f6407 = m6213();

    /* JADX INFO: renamed from: ᮋ.ܓ$ᡋ, reason: contains not printable characters */
    public class C1362 extends p059.AbstractC1361 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.reflect.Method f6408;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ int f6409;

        public C1362(java.lang.reflect.Method method, int i) {
            this.f6408 = method;
            this.f6409 = i;
        }

        @Override // p059.AbstractC1361
        /* JADX INFO: renamed from: 㷘 */
        public <T> T mo6215(java.lang.Class<T> cls) {
            p059.AbstractC1361.m6212(cls);
            return (T) this.f6408.invoke(null, cls, java.lang.Integer.valueOf(this.f6409));
        }
    }

    /* JADX INFO: renamed from: ᮋ.ܓ$ⰼ, reason: contains not printable characters */
    public class C1363 extends p059.AbstractC1361 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.reflect.Method f6410;

        public C1363(java.lang.reflect.Method method) {
            this.f6410 = method;
        }

        @Override // p059.AbstractC1361
        /* JADX INFO: renamed from: 㷘 */
        public <T> T mo6215(java.lang.Class<T> cls) {
            p059.AbstractC1361.m6212(cls);
            return (T) this.f6410.invoke(null, cls, java.lang.Object.class);
        }
    }

    /* JADX INFO: renamed from: ᮋ.ܓ$Ⲩ, reason: contains not printable characters */
    public class C1364 extends p059.AbstractC1361 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.reflect.Method f6411;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.Object f6412;

        public C1364(java.lang.reflect.Method method, java.lang.Object obj) {
            this.f6411 = method;
            this.f6412 = obj;
        }

        @Override // p059.AbstractC1361
        /* JADX INFO: renamed from: 㷘 */
        public <T> T mo6215(java.lang.Class<T> cls) {
            p059.AbstractC1361.m6212(cls);
            return (T) this.f6411.invoke(this.f6412, cls);
        }
    }

    /* JADX INFO: renamed from: ᮋ.ܓ$㷘, reason: contains not printable characters */
    public class C1365 extends p059.AbstractC1361 {
        @Override // p059.AbstractC1361
        /* JADX INFO: renamed from: 㷘 */
        public <T> T mo6215(java.lang.Class<T> cls) {
            throw new java.lang.UnsupportedOperationException("Cannot allocate " + cls + ". Usage of JDK sun.misc.Unsafe is enabled, but it could not be used. Make sure your runtime is configured correctly.");
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m6212(java.lang.Class<?> cls) {
        java.lang.String strM6247 = p059.C1376.m6247(cls);
        if (strM6247 == null) {
            return;
        }
        throw new java.lang.AssertionError("UnsafeAllocator is used for non-instantiable type: " + strM6247);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static p059.AbstractC1361 m6213() {
        try {
            try {
                try {
                    java.lang.Class<?> cls = java.lang.Class.forName("sun.misc.Unsafe");
                    java.lang.reflect.Field declaredField = cls.getDeclaredField("theUnsafe");
                    declaredField.setAccessible(true);
                    return new p059.AbstractC1361.C1364(cls.getMethod("allocateInstance", java.lang.Class.class), declaredField.get(null));
                } catch (java.lang.Exception unused) {
                    return new p059.AbstractC1361.C1365();
                }
            } catch (java.lang.Exception unused2) {
                java.lang.reflect.Method declaredMethod = java.io.ObjectInputStream.class.getDeclaredMethod("newInstance", java.lang.Class.class, java.lang.Class.class);
                declaredMethod.setAccessible(true);
                return new p059.AbstractC1361.C1363(declaredMethod);
            }
        } catch (java.lang.Exception unused3) {
            java.lang.reflect.Method declaredMethod2 = java.io.ObjectStreamClass.class.getDeclaredMethod("getConstructorId", java.lang.Class.class);
            declaredMethod2.setAccessible(true);
            int iIntValue = ((java.lang.Integer) declaredMethod2.invoke(null, java.lang.Object.class)).intValue();
            java.lang.reflect.Method declaredMethod3 = java.io.ObjectStreamClass.class.getDeclaredMethod("newInstance", java.lang.Class.class, java.lang.Integer.TYPE);
            declaredMethod3.setAccessible(true);
            return new p059.AbstractC1361.C1362(declaredMethod3, iIntValue);
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public abstract <T> T mo6215(java.lang.Class<T> cls);
}
