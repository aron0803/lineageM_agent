package p079;

/* JADX INFO: renamed from: ⲏ.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1696 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.lang.ThreadLocal<android.util.TypedValue> f8885 = new java.lang.ThreadLocal<>();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final java.util.WeakHashMap<p079.C1696.C1698, android.util.SparseArray<p079.C1696.C1697>> f8883 = new java.util.WeakHashMap<>(0);

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final java.lang.Object f8884 = new java.lang.Object();

    /* JADX INFO: renamed from: ⲏ.ⱍ$ᡋ, reason: contains not printable characters */
    public static class C1697 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final android.content.res.Configuration f8886;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.content.res.ColorStateList f8887;

        public C1697(android.content.res.ColorStateList colorStateList, android.content.res.Configuration configuration) {
            this.f8887 = colorStateList;
            this.f8886 = configuration;
        }
    }

    /* JADX INFO: renamed from: ⲏ.ⱍ$ⰼ, reason: contains not printable characters */
    public static final class C1698 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final android.content.res.Resources.Theme f8888;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.content.res.Resources f8889;

        public C1698(android.content.res.Resources resources, android.content.res.Resources.Theme theme) {
            this.f8889 = resources;
            this.f8888 = theme;
        }

        public boolean equals(java.lang.Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj != null && p079.C1696.C1698.class == obj.getClass()) {
                p079.C1696.C1698 c1698 = (p079.C1696.C1698) obj;
                if (this.f8889.equals(c1698.f8889) && p132.C2590.m9314(this.f8888, c1698.f8888)) {
                    return true;
                }
            }
            return false;
        }

        public int hashCode() {
            return p132.C2590.m9312(this.f8889, this.f8888);
        }
    }

    /* JADX INFO: renamed from: ⲏ.ⱍ$Ⲩ, reason: contains not printable characters */
    public static class C1699 {
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static android.content.res.ColorStateList m6952(android.content.res.Resources resources, int i, android.content.res.Resources.Theme theme) {
            return resources.getColorStateList(i, theme);
        }
    }

    /* JADX INFO: renamed from: ⲏ.ⱍ$㷘, reason: contains not printable characters */
    public static abstract class AbstractC1700 {

        /* JADX INFO: renamed from: ⲏ.ⱍ$㷘$ᡋ, reason: contains not printable characters */
        public class RunnableC1701 implements java.lang.Runnable {

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public final /* synthetic */ int f8890;

            public RunnableC1701(int i) {
                this.f8890 = i;
            }

            @Override // java.lang.Runnable
            public void run() {
                p079.C1696.AbstractC1700.this.mo6194(this.f8890);
            }
        }

        /* JADX INFO: renamed from: ⲏ.ⱍ$㷘$Ⲩ, reason: contains not printable characters */
        public class RunnableC1702 implements java.lang.Runnable {

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public final /* synthetic */ android.graphics.Typeface f8892;

            public RunnableC1702(android.graphics.Typeface typeface) {
                this.f8892 = typeface;
            }

            @Override // java.lang.Runnable
            public void run() {
                p079.C1696.AbstractC1700.this.mo6195(this.f8892);
            }
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static android.os.Handler m6953(android.os.Handler handler) {
            return handler == null ? new android.os.Handler(android.os.Looper.getMainLooper()) : handler;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final void m6954(android.graphics.Typeface typeface, android.os.Handler handler) {
            m6953(handler).post(new p079.C1696.AbstractC1700.RunnableC1702(typeface));
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final void m6955(int i, android.os.Handler handler) {
            m6953(handler).post(new p079.C1696.AbstractC1700.RunnableC1701(i));
        }

        /* JADX INFO: renamed from: 㷘 */
        public abstract void mo6194(int i);

        /* JADX INFO: renamed from: 䊌 */
        public abstract void mo6195(android.graphics.Typeface typeface);
    }

    /* JADX INFO: renamed from: ⲏ.ⱍ$䊌, reason: contains not printable characters */
    public static final class C1703 {

        /* JADX INFO: renamed from: ⲏ.ⱍ$䊌$ᡋ, reason: contains not printable characters */
        public static class C1704 {
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
            public static void m6957(android.content.res.Resources.Theme theme) {
                theme.rebase();
            }
        }

        /* JADX INFO: renamed from: ⲏ.ⱍ$䊌$Ⲩ, reason: contains not printable characters */
        public static class C1705 {

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public static java.lang.reflect.Method f8894;

            /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
            public static boolean f8895;

            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
            public static final java.lang.Object f8896 = new java.lang.Object();

            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
            public static void m6958(android.content.res.Resources.Theme theme) {
                synchronized (f8896) {
                    if (!f8895) {
                        try {
                            java.lang.reflect.Method declaredMethod = android.content.res.Resources.Theme.class.getDeclaredMethod("rebase", null);
                            f8894 = declaredMethod;
                            declaredMethod.setAccessible(true);
                        } catch (java.lang.NoSuchMethodException unused) {
                        }
                        f8895 = true;
                    }
                    java.lang.reflect.Method method = f8894;
                    if (method != null) {
                        try {
                            method.invoke(theme, null);
                        } catch (java.lang.IllegalAccessException | java.lang.reflect.InvocationTargetException unused2) {
                            f8894 = null;
                        }
                    }
                }
            }
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static void m6956(android.content.res.Resources.Theme theme) {
            if (android.os.Build.VERSION.SDK_INT >= 29) {
                p079.C1696.C1703.C1704.m6957(theme);
            } else {
                p079.C1696.C1703.C1705.m6958(theme);
            }
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static void m6939(android.content.Context context, int i, p079.C1696.AbstractC1700 abstractC1700, android.os.Handler handler) {
        p132.C2588.m9306(abstractC1700);
        if (context.isRestricted()) {
            abstractC1700.m6955(-4, handler);
        } else {
            m6948(context, i, new android.util.TypedValue(), 0, abstractC1700, handler, false, false);
        }
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static android.util.TypedValue m6940() {
        java.lang.ThreadLocal<android.util.TypedValue> threadLocal = f8885;
        android.util.TypedValue typedValue = threadLocal.get();
        if (typedValue != null) {
            return typedValue;
        }
        android.util.TypedValue typedValue2 = new android.util.TypedValue();
        threadLocal.set(typedValue2);
        return typedValue2;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static android.content.res.ColorStateList m6941(p079.C1696.C1698 c1698, int i) {
        p079.C1696.C1697 c1697;
        synchronized (f8884) {
            try {
                android.util.SparseArray<p079.C1696.C1697> sparseArray = f8883.get(c1698);
                if (sparseArray != null && sparseArray.size() > 0 && (c1697 = sparseArray.get(i)) != null) {
                    if (c1697.f8886.equals(c1698.f8889.getConfiguration())) {
                        return c1697.f8887;
                    }
                    sparseArray.remove(i);
                }
                return null;
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static android.content.res.ColorStateList m6942(android.content.res.Resources resources, int i, android.content.res.Resources.Theme theme) {
        p079.C1696.C1698 c1698 = new p079.C1696.C1698(resources, theme);
        android.content.res.ColorStateList colorStateListM6941 = m6941(c1698, i);
        if (colorStateListM6941 != null) {
            return colorStateListM6941;
        }
        android.content.res.ColorStateList colorStateListM6949 = m6949(resources, i, theme);
        if (colorStateListM6949 == null) {
            return p079.C1696.C1699.m6952(resources, i, theme);
        }
        m6944(c1698, i, colorStateListM6949);
        return colorStateListM6949;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static android.graphics.Typeface m6943(android.content.Context context, int i) {
        if (context.isRestricted()) {
            return null;
        }
        return m6948(context, i, new android.util.TypedValue(), 0, null, null, false, false);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m6944(p079.C1696.C1698 c1698, int i, android.content.res.ColorStateList colorStateList) {
        synchronized (f8884) {
            try {
                java.util.WeakHashMap<p079.C1696.C1698, android.util.SparseArray<p079.C1696.C1697>> weakHashMap = f8883;
                android.util.SparseArray<p079.C1696.C1697> sparseArray = weakHashMap.get(c1698);
                if (sparseArray == null) {
                    sparseArray = new android.util.SparseArray<>();
                    weakHashMap.put(c1698, sparseArray);
                }
                sparseArray.append(i, new p079.C1696.C1697(colorStateList, c1698.f8889.getConfiguration()));
            } catch (java.lang.Throwable th) {
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static android.graphics.Typeface m6945(android.content.Context context, int i, android.util.TypedValue typedValue, int i2, p079.C1696.AbstractC1700 abstractC1700) {
        if (context.isRestricted()) {
            return null;
        }
        return m6948(context, i, typedValue, i2, abstractC1700, null, true, false);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static boolean m6946(android.content.res.Resources resources, int i) {
        android.util.TypedValue typedValueM6940 = m6940();
        resources.getValue(i, typedValueM6940, true);
        int i2 = typedValueM6940.type;
        return i2 >= 28 && i2 <= 31;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static android.graphics.drawable.Drawable m6947(android.content.res.Resources resources, int i, android.content.res.Resources.Theme theme) {
        return resources.getDrawable(i, theme);
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static android.graphics.Typeface m6948(android.content.Context context, int i, android.util.TypedValue typedValue, int i2, p079.C1696.AbstractC1700 abstractC1700, android.os.Handler handler, boolean z, boolean z2) {
        android.content.res.Resources resources = context.getResources();
        resources.getValue(i, typedValue, true);
        android.graphics.Typeface typefaceM6950 = m6950(context, resources, typedValue, i, i2, abstractC1700, handler, z, z2);
        if (typefaceM6950 != null || abstractC1700 != null || z2) {
            return typefaceM6950;
        }
        throw new android.content.res.Resources.NotFoundException("Font resource ID #0x" + java.lang.Integer.toHexString(i) + " could not be retrieved.");
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static android.content.res.ColorStateList m6949(android.content.res.Resources resources, int i, android.content.res.Resources.Theme theme) {
        if (m6946(resources, i)) {
            return null;
        }
        try {
            return p079.C1695.m6935(resources, resources.getXml(i), theme);
        } catch (java.lang.Exception unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public static android.graphics.Typeface m6950(android.content.Context context, android.content.res.Resources resources, android.util.TypedValue typedValue, int i, int i2, p079.C1696.AbstractC1700 abstractC1700, android.os.Handler handler, boolean z, boolean z2) {
        java.lang.CharSequence charSequence = typedValue.string;
        if (charSequence == null) {
            throw new android.content.res.Resources.NotFoundException("Resource \"" + resources.getResourceName(i) + "\" (" + java.lang.Integer.toHexString(i) + ") is not a Font: " + typedValue);
        }
        java.lang.String string = charSequence.toString();
        if (!string.startsWith("res/")) {
            if (abstractC1700 != null) {
                abstractC1700.m6955(-3, handler);
            }
            return null;
        }
        android.graphics.Typeface typefaceM5240 = p029.C1100.m5240(resources, i, i2);
        if (typefaceM5240 != null) {
            if (abstractC1700 != null) {
                abstractC1700.m6954(typefaceM5240, handler);
            }
            return typefaceM5240;
        }
        if (z2) {
            return null;
        }
        try {
            if (string.toLowerCase().endsWith(".xml")) {
                p079.C1708.InterfaceC1711 interfaceC1711M6977 = p079.C1708.m6977(resources.getXml(i), resources);
                if (interfaceC1711M6977 != null) {
                    return p029.C1100.m5239(context, interfaceC1711M6977, resources, i, i2, abstractC1700, handler, z);
                }
                if (abstractC1700 != null) {
                    abstractC1700.m6955(-3, handler);
                }
                return null;
            }
            android.graphics.Typeface typefaceM5243 = p029.C1100.m5243(context, resources, i, string, i2);
            if (abstractC1700 != null) {
                if (typefaceM5243 != null) {
                    abstractC1700.m6954(typefaceM5243, handler);
                    return typefaceM5243;
                }
                abstractC1700.m6955(-3, handler);
            }
            return typefaceM5243;
        } catch (java.io.IOException | org.xmlpull.v1.XmlPullParserException unused) {
            if (abstractC1700 != null) {
                abstractC1700.m6955(-3, handler);
            }
            return null;
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static android.graphics.drawable.Drawable m6951(android.content.res.Resources resources, int i, int i2, android.content.res.Resources.Theme theme) {
        return resources.getDrawableForDensity(i, i2, theme);
    }
}
