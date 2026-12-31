package p029;

/* JADX INFO: renamed from: ᐂ.䅮, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1111 extends p029.C1097 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.lang.Class<?> f4833 = null;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.lang.reflect.Constructor<?> f4834 = null;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static boolean f4835 = false;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.lang.reflect.Method f4836;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static java.lang.reflect.Method f4837;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    private static android.graphics.Typeface m5278(java.lang.Object obj) throws java.lang.NoSuchMethodException {
        m5281();
        try {
            java.lang.Object objNewInstance = java.lang.reflect.Array.newInstance(f4833, 1);
            java.lang.reflect.Array.set(objNewInstance, 0, obj);
            return (android.graphics.Typeface) f4837.invoke(null, objNewInstance);
        } catch (java.lang.IllegalAccessException | java.lang.reflect.InvocationTargetException e) {
            throw new java.lang.RuntimeException(e);
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static boolean m5279(java.lang.Object obj, java.lang.String str, int i, boolean z) throws java.lang.NoSuchMethodException {
        m5281();
        try {
            return ((java.lang.Boolean) f4836.invoke(obj, str, java.lang.Integer.valueOf(i), java.lang.Boolean.valueOf(z))).booleanValue();
        } catch (java.lang.IllegalAccessException | java.lang.reflect.InvocationTargetException e) {
            throw new java.lang.RuntimeException(e);
        }
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    private static java.lang.Object m5280() throws java.lang.NoSuchMethodException {
        m5281();
        try {
            return f4834.newInstance(null);
        } catch (java.lang.IllegalAccessException | java.lang.InstantiationException | java.lang.reflect.InvocationTargetException e) {
            throw new java.lang.RuntimeException(e);
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static void m5281() throws java.lang.NoSuchMethodException {
        java.lang.reflect.Method method;
        java.lang.Class<?> cls;
        java.lang.reflect.Method method2;
        if (f4835) {
            return;
        }
        f4835 = true;
        java.lang.reflect.Constructor<?> constructor = null;
        try {
            cls = java.lang.Class.forName("android.graphics.FontFamily");
            java.lang.reflect.Constructor<?> constructor2 = cls.getConstructor(null);
            method2 = cls.getMethod("addFontWeightStyle", java.lang.String.class, java.lang.Integer.TYPE, java.lang.Boolean.TYPE);
            method = android.graphics.Typeface.class.getMethod("createFromFamiliesWithDefault", java.lang.reflect.Array.newInstance(cls, 1).getClass());
            constructor = constructor2;
        } catch (java.lang.ClassNotFoundException | java.lang.NoSuchMethodException unused) {
            method = null;
            cls = null;
            method2 = null;
        }
        f4834 = constructor;
        f4833 = cls;
        f4836 = method2;
        f4837 = method;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final java.io.File m5282(android.os.ParcelFileDescriptor parcelFileDescriptor) {
        try {
            java.lang.String str = android.system.Os.readlink("/proc/self/fd/" + parcelFileDescriptor.getFd());
            if (android.system.OsConstants.S_ISREG(android.system.Os.stat(str).st_mode)) {
                return new java.io.File(str);
            }
        } catch (android.system.ErrnoException unused) {
        }
        return null;
    }

    @Override // p029.C1097
    /* JADX INFO: renamed from: ᡋ */
    public android.graphics.Typeface mo5229(android.content.Context context, android.os.CancellationSignal cancellationSignal, p021.C1004.C1005[] c1005Arr, int i) {
        android.graphics.Typeface typefaceM5230;
        if (c1005Arr.length < 1) {
            return null;
        }
        p021.C1004.C1005 c1005Mo5231 = mo5231(c1005Arr, i);
        try {
            android.os.ParcelFileDescriptor parcelFileDescriptorOpenFileDescriptor = context.getContentResolver().openFileDescriptor(c1005Mo5231.m4932(), "r", cancellationSignal);
            if (parcelFileDescriptorOpenFileDescriptor == null) {
                if (parcelFileDescriptorOpenFileDescriptor != null) {
                    parcelFileDescriptorOpenFileDescriptor.close();
                }
                return null;
            }
            try {
                java.io.File fileM5282 = m5282(parcelFileDescriptorOpenFileDescriptor);
                if (fileM5282 == null || !fileM5282.canRead()) {
                    java.io.FileInputStream fileInputStream = new java.io.FileInputStream(parcelFileDescriptorOpenFileDescriptor.getFileDescriptor());
                    try {
                        typefaceM5230 = super.m5230(context, fileInputStream);
                        fileInputStream.close();
                    } catch (java.lang.Throwable th) {
                        try {
                            fileInputStream.close();
                        } catch (java.lang.Throwable th2) {
                            th.addSuppressed(th2);
                        }
                        throw th;
                    }
                } else {
                    typefaceM5230 = android.graphics.Typeface.createFromFile(fileM5282);
                }
                parcelFileDescriptorOpenFileDescriptor.close();
                return typefaceM5230;
            } catch (java.lang.Throwable th3) {
                try {
                    parcelFileDescriptorOpenFileDescriptor.close();
                } catch (java.lang.Throwable th4) {
                    th3.addSuppressed(th4);
                }
                throw th3;
            }
        } catch (java.io.IOException unused) {
            return null;
        }
    }

    @Override // p029.C1097
    /* JADX INFO: renamed from: Ⲩ */
    public android.graphics.Typeface mo5232(android.content.Context context, p079.C1708.C1709 c1709, android.content.res.Resources resources, int i) throws java.lang.NoSuchMethodException {
        java.lang.Object objM5280 = m5280();
        for (p079.C1708.C1710 c1710 : c1709.m6984()) {
            java.io.File fileM5227 = p029.C1096.m5227(context);
            if (fileM5227 == null) {
                return null;
            }
            try {
                if (!p029.C1096.m5222(fileM5227, resources, c1710.m6985())) {
                    return null;
                }
                if (!m5279(objM5280, fileM5227.getPath(), c1710.m6990(), c1710.m6987())) {
                    return null;
                }
                fileM5227.delete();
            } catch (java.lang.RuntimeException unused) {
                return null;
            } finally {
                fileM5227.delete();
            }
        }
        return m5278(objM5280);
    }
}
