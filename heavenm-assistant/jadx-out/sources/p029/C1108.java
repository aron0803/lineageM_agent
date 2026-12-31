package p029;

/* JADX INFO: renamed from: ᐂ.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1108 extends p029.C1097 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final java.lang.Class<?> f4822;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final java.lang.reflect.Constructor<?> f4823;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final java.lang.reflect.Method f4824;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final java.lang.reflect.Method f4825;

    static {
        java.lang.Class<?> cls;
        java.lang.reflect.Method method;
        java.lang.reflect.Method method2;
        java.lang.reflect.Constructor<?> constructor = null;
        try {
            cls = java.lang.Class.forName("android.graphics.FontFamily");
            java.lang.reflect.Constructor<?> constructor2 = cls.getConstructor(null);
            java.lang.Class cls2 = java.lang.Integer.TYPE;
            method2 = cls.getMethod("addFontWeightStyle", java.nio.ByteBuffer.class, cls2, java.util.List.class, cls2, java.lang.Boolean.TYPE);
            method = android.graphics.Typeface.class.getMethod("createFromFamiliesWithDefault", java.lang.reflect.Array.newInstance(cls, 1).getClass());
            constructor = constructor2;
        } catch (java.lang.ClassNotFoundException | java.lang.NoSuchMethodException unused) {
            cls = null;
            method = null;
            method2 = null;
        }
        f4823 = constructor;
        f4822 = cls;
        f4824 = method2;
        f4825 = method;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    private static android.graphics.Typeface m5259(java.lang.Object obj) {
        try {
            java.lang.Object objNewInstance = java.lang.reflect.Array.newInstance(f4822, 1);
            java.lang.reflect.Array.set(objNewInstance, 0, obj);
            return (android.graphics.Typeface) f4825.invoke(null, objNewInstance);
        } catch (java.lang.IllegalAccessException | java.lang.reflect.InvocationTargetException unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static boolean m5260() {
        return f4824 != null;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static boolean m5261(java.lang.Object obj, java.nio.ByteBuffer byteBuffer, int i, int i2, boolean z) {
        try {
            return ((java.lang.Boolean) f4824.invoke(obj, byteBuffer, java.lang.Integer.valueOf(i), null, java.lang.Integer.valueOf(i2), java.lang.Boolean.valueOf(z))).booleanValue();
        } catch (java.lang.IllegalAccessException | java.lang.reflect.InvocationTargetException unused) {
            return false;
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    private static java.lang.Object m5262() {
        try {
            return f4823.newInstance(null);
        } catch (java.lang.IllegalAccessException | java.lang.InstantiationException | java.lang.reflect.InvocationTargetException unused) {
            return null;
        }
    }

    @Override // p029.C1097
    /* JADX INFO: renamed from: ᡋ */
    public android.graphics.Typeface mo5229(android.content.Context context, android.os.CancellationSignal cancellationSignal, p021.C1004.C1005[] c1005Arr, int i) {
        java.lang.Object objM5262 = m5262();
        if (objM5262 == null) {
            return null;
        }
        p137.C2615 c2615 = new p137.C2615();
        for (p021.C1004.C1005 c1005 : c1005Arr) {
            android.net.Uri uriM4932 = c1005.m4932();
            java.nio.ByteBuffer byteBufferM5223 = (java.nio.ByteBuffer) c2615.get(uriM4932);
            if (byteBufferM5223 == null) {
                byteBufferM5223 = p029.C1096.m5223(context, cancellationSignal, uriM4932);
                c2615.put(uriM4932, byteBufferM5223);
            }
            if (byteBufferM5223 == null || !m5261(objM5262, byteBufferM5223, c1005.m4930(), c1005.m4933(), c1005.m4931())) {
                return null;
            }
        }
        android.graphics.Typeface typefaceM5259 = m5259(objM5262);
        if (typefaceM5259 == null) {
            return null;
        }
        return android.graphics.Typeface.create(typefaceM5259, i);
    }

    @Override // p029.C1097
    /* JADX INFO: renamed from: Ⲩ */
    public android.graphics.Typeface mo5232(android.content.Context context, p079.C1708.C1709 c1709, android.content.res.Resources resources, int i) {
        java.lang.Object objM5262 = m5262();
        if (objM5262 == null) {
            return null;
        }
        for (p079.C1708.C1710 c1710 : c1709.m6984()) {
            java.nio.ByteBuffer byteBufferM5221 = p029.C1096.m5221(context, resources, c1710.m6985());
            if (byteBufferM5221 == null || !m5261(objM5262, byteBufferM5221, c1710.m6986(), c1710.m6990(), c1710.m6987())) {
                return null;
            }
        }
        return m5259(objM5262);
    }
}
