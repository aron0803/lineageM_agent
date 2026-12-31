package p029;

/* JADX INFO: renamed from: ᐂ.䆛, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1112 extends p029.C1110 {
    @Override // p029.C1110
    /* JADX INFO: renamed from: Խ */
    public android.graphics.Typeface mo5264(java.lang.Object obj) {
        try {
            java.lang.Object objNewInstance = java.lang.reflect.Array.newInstance(this.f4828, 1);
            java.lang.reflect.Array.set(objNewInstance, 0, obj);
            return (android.graphics.Typeface) this.f4832.invoke(null, objNewInstance, "sans-serif", -1, -1);
        } catch (java.lang.IllegalAccessException | java.lang.reflect.InvocationTargetException e) {
            throw new java.lang.RuntimeException(e);
        }
    }

    @Override // p029.C1110
    /* JADX INFO: renamed from: 㧷 */
    public java.lang.reflect.Method mo5272(java.lang.Class<?> cls) throws java.lang.NoSuchMethodException {
        java.lang.Class<?> cls2 = java.lang.reflect.Array.newInstance(cls, 1).getClass();
        java.lang.Class cls3 = java.lang.Integer.TYPE;
        java.lang.reflect.Method declaredMethod = android.graphics.Typeface.class.getDeclaredMethod("createFromFamiliesWithDefault", cls2, java.lang.String.class, cls3, cls3);
        declaredMethod.setAccessible(true);
        return declaredMethod;
    }
}
