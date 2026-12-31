package p059;

/* JADX INFO: renamed from: ᮋ.㿊, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1403 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static <T> java.lang.Class<T> m6266(java.lang.Class<T> cls) {
        if (cls == java.lang.Integer.TYPE) {
            return java.lang.Integer.class;
        }
        if (cls == java.lang.Float.TYPE) {
            return java.lang.Float.class;
        }
        if (cls == java.lang.Byte.TYPE) {
            return java.lang.Byte.class;
        }
        if (cls == java.lang.Double.TYPE) {
            return java.lang.Double.class;
        }
        if (cls == java.lang.Long.TYPE) {
            return java.lang.Long.class;
        }
        if (cls == java.lang.Character.TYPE) {
            return java.lang.Character.class;
        }
        if (cls == java.lang.Boolean.TYPE) {
            return java.lang.Boolean.class;
        }
        if (cls == java.lang.Short.TYPE) {
            return java.lang.Short.class;
        }
        return cls == java.lang.Void.TYPE ? java.lang.Void.class : cls;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static boolean m6267(java.lang.reflect.Type type) {
        return (type instanceof java.lang.Class) && ((java.lang.Class) type).isPrimitive();
    }
}
