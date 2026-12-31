package p029;

/* JADX INFO: renamed from: ᐂ.㿊, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1110 extends p029.C1111 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final java.lang.reflect.Constructor<?> f4826;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final java.lang.reflect.Method f4827;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final java.lang.Class<?> f4828;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final java.lang.reflect.Method f4829;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final java.lang.reflect.Method f4830;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final java.lang.reflect.Method f4831;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final java.lang.reflect.Method f4832;

    public C1110() {
        java.lang.Class<?> clsM5273;
        java.lang.reflect.Constructor<?> constructorM5269;
        java.lang.reflect.Method methodM5266;
        java.lang.reflect.Method methodM5271;
        java.lang.reflect.Method methodM5270;
        java.lang.reflect.Method methodM5276;
        java.lang.reflect.Method methodMo5272;
        try {
            clsM5273 = m5273();
            constructorM5269 = m5269(clsM5273);
            methodM5266 = m5266(clsM5273);
            methodM5271 = m5271(clsM5273);
            methodM5270 = m5270(clsM5273);
            methodM5276 = m5276(clsM5273);
            methodMo5272 = mo5272(clsM5273);
        } catch (java.lang.ClassNotFoundException | java.lang.NoSuchMethodException unused) {
            clsM5273 = null;
            constructorM5269 = null;
            methodM5266 = null;
            methodM5271 = null;
            methodM5270 = null;
            methodM5276 = null;
            methodMo5272 = null;
        }
        this.f4828 = clsM5273;
        this.f4826 = constructorM5269;
        this.f4827 = methodM5266;
        this.f4831 = methodM5271;
        this.f4829 = methodM5270;
        this.f4830 = methodM5276;
        this.f4832 = methodMo5272;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public android.graphics.Typeface mo5264(java.lang.Object obj) {
        try {
            java.lang.Object objNewInstance = java.lang.reflect.Array.newInstance(this.f4828, 1);
            java.lang.reflect.Array.set(objNewInstance, 0, obj);
            return (android.graphics.Typeface) this.f4832.invoke(null, objNewInstance, -1, -1);
        } catch (java.lang.IllegalAccessException | java.lang.reflect.InvocationTargetException unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final boolean m5265() {
        return this.f4827 != null;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public java.lang.reflect.Method m5266(java.lang.Class<?> cls) {
        java.lang.Class cls2 = java.lang.Boolean.TYPE;
        java.lang.Class cls3 = java.lang.Integer.TYPE;
        return cls.getMethod("addFontFromAssetManager", android.content.res.AssetManager.class, java.lang.String.class, cls3, cls2, cls3, cls3, cls3, android.graphics.fonts.FontVariationAxis[].class);
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public final boolean m5267(java.lang.Object obj) {
        try {
            return ((java.lang.Boolean) this.f4829.invoke(obj, null)).booleanValue();
        } catch (java.lang.IllegalAccessException | java.lang.reflect.InvocationTargetException unused) {
            return false;
        }
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public final boolean m5268(java.lang.Object obj, java.nio.ByteBuffer byteBuffer, int i, int i2, int i3) {
        try {
            return ((java.lang.Boolean) this.f4831.invoke(obj, byteBuffer, java.lang.Integer.valueOf(i), null, java.lang.Integer.valueOf(i2), java.lang.Integer.valueOf(i3))).booleanValue();
        } catch (java.lang.IllegalAccessException | java.lang.reflect.InvocationTargetException unused) {
            return false;
        }
    }

    @Override // p029.C1111, p029.C1097
    /* JADX INFO: renamed from: ᡋ */
    public android.graphics.Typeface mo5229(android.content.Context context, android.os.CancellationSignal cancellationSignal, p021.C1004.C1005[] c1005Arr, int i) {
        android.graphics.Typeface typefaceMo5264;
        java.lang.Object obj;
        if (c1005Arr.length < 1) {
            return null;
        }
        if (!m5265()) {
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
                    android.graphics.Typeface typefaceBuild = new android.graphics.Typeface.Builder(parcelFileDescriptorOpenFileDescriptor.getFileDescriptor()).setWeight(c1005Mo5231.m4933()).setItalic(c1005Mo5231.m4931()).build();
                    parcelFileDescriptorOpenFileDescriptor.close();
                    return typefaceBuild;
                } catch (java.lang.Throwable th) {
                    try {
                        parcelFileDescriptorOpenFileDescriptor.close();
                        throw th;
                    } catch (java.lang.Throwable th2) {
                        th.addSuppressed(th2);
                        throw th;
                    }
                }
            } catch (java.io.IOException unused) {
                return null;
            }
        }
        java.util.Map<android.net.Uri, java.nio.ByteBuffer> mapM5220 = p029.C1096.m5220(context, c1005Arr, cancellationSignal);
        java.lang.Object objM5274 = m5274();
        if (objM5274 == null) {
            return null;
        }
        int length = c1005Arr.length;
        int i2 = 0;
        boolean z = false;
        while (i2 < length) {
            p021.C1004.C1005 c1005 = c1005Arr[i2];
            java.nio.ByteBuffer byteBuffer = mapM5220.get(c1005.m4932());
            if (byteBuffer == null) {
                obj = objM5274;
            } else {
                boolean zM5268 = m5268(objM5274, byteBuffer, c1005.m4930(), c1005.m4933(), c1005.m4931() ? 1 : 0);
                obj = objM5274;
                if (!zM5268) {
                    m5275(obj);
                    return null;
                }
                z = true;
            }
            i2++;
            objM5274 = obj;
            z = z;
        }
        java.lang.Object obj2 = objM5274;
        if (!z) {
            m5275(obj2);
            return null;
        }
        if (m5267(obj2) && (typefaceMo5264 = mo5264(obj2)) != null) {
            return android.graphics.Typeface.create(typefaceMo5264, i);
        }
        return null;
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public java.lang.reflect.Constructor<?> m5269(java.lang.Class<?> cls) {
        return cls.getConstructor(null);
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public java.lang.reflect.Method m5270(java.lang.Class<?> cls) {
        return cls.getMethod("freeze", null);
    }

    @Override // p029.C1111, p029.C1097
    /* JADX INFO: renamed from: Ⲩ */
    public android.graphics.Typeface mo5232(android.content.Context context, p079.C1708.C1709 c1709, android.content.res.Resources resources, int i) {
        if (!m5265()) {
            return super.mo5232(context, c1709, resources, i);
        }
        java.lang.Object objM5274 = m5274();
        if (objM5274 == null) {
            return null;
        }
        p079.C1708.C1710[] c1710ArrM6984 = c1709.m6984();
        int length = c1710ArrM6984.length;
        int i2 = 0;
        while (i2 < length) {
            p079.C1708.C1710 c1710 = c1710ArrM6984[i2];
            android.content.Context context2 = context;
            if (!m5277(context2, objM5274, c1710.m6988(), c1710.m6986(), c1710.m6990(), c1710.m6987() ? 1 : 0, android.graphics.fonts.FontVariationAxis.fromFontVariationSettings(c1710.m6989()))) {
                m5275(objM5274);
                return null;
            }
            i2++;
            context = context2;
        }
        if (m5267(objM5274)) {
            return mo5264(objM5274);
        }
        return null;
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public java.lang.reflect.Method m5271(java.lang.Class<?> cls) {
        java.lang.Class cls2 = java.lang.Integer.TYPE;
        return cls.getMethod("addFontFromBuffer", java.nio.ByteBuffer.class, cls2, android.graphics.fonts.FontVariationAxis[].class, cls2, cls2);
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public java.lang.reflect.Method mo5272(java.lang.Class<?> cls) throws java.lang.NoSuchMethodException {
        java.lang.Class<?> cls2 = java.lang.reflect.Array.newInstance(cls, 1).getClass();
        java.lang.Class cls3 = java.lang.Integer.TYPE;
        java.lang.reflect.Method declaredMethod = android.graphics.Typeface.class.getDeclaredMethod("createFromFamiliesWithDefault", cls2, cls3, cls3);
        declaredMethod.setAccessible(true);
        return declaredMethod;
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public java.lang.Class<?> m5273() {
        return java.lang.Class.forName("android.graphics.FontFamily");
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final java.lang.Object m5274() {
        try {
            return this.f4826.newInstance(null);
        } catch (java.lang.IllegalAccessException | java.lang.InstantiationException | java.lang.reflect.InvocationTargetException unused) {
            return null;
        }
    }

    @Override // p029.C1097
    /* JADX INFO: renamed from: 㷘 */
    public android.graphics.Typeface mo5233(android.content.Context context, android.content.res.Resources resources, int i, java.lang.String str, int i2) {
        if (!m5265()) {
            return super.mo5233(context, resources, i, str, i2);
        }
        java.lang.Object objM5274 = m5274();
        if (objM5274 == null) {
            return null;
        }
        if (!m5277(context, objM5274, str, 0, -1, -1, null)) {
            m5275(objM5274);
            return null;
        }
        if (m5267(objM5274)) {
            return mo5264(objM5274);
        }
        return null;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final void m5275(java.lang.Object obj) {
        try {
            this.f4830.invoke(obj, null);
        } catch (java.lang.IllegalAccessException | java.lang.reflect.InvocationTargetException unused) {
        }
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public java.lang.reflect.Method m5276(java.lang.Class<?> cls) {
        return cls.getMethod("abortCreation", null);
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final boolean m5277(android.content.Context context, java.lang.Object obj, java.lang.String str, int i, int i2, int i3, android.graphics.fonts.FontVariationAxis[] fontVariationAxisArr) {
        try {
            return ((java.lang.Boolean) this.f4827.invoke(obj, context.getAssets(), str, 0, java.lang.Boolean.FALSE, java.lang.Integer.valueOf(i), java.lang.Integer.valueOf(i2), java.lang.Integer.valueOf(i3), fontVariationAxisArr)).booleanValue();
        } catch (java.lang.IllegalAccessException | java.lang.reflect.InvocationTargetException unused) {
            return false;
        }
    }
}
