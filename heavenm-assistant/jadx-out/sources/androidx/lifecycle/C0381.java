package androidx.lifecycle;

/* JADX INFO: renamed from: androidx.lifecycle.䆛, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0381 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.util.Map<java.lang.Class<?>, java.lang.Integer> f1489 = new java.util.HashMap();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.util.Map<java.lang.Class<?>, java.util.List<java.lang.reflect.Constructor<? extends androidx.lifecycle.InterfaceC0383>>> f1488 = new java.util.HashMap();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.lang.reflect.Constructor<? extends androidx.lifecycle.InterfaceC0383> m1598(java.lang.Class<?> cls) {
        try {
            java.lang.Package r0 = cls.getPackage();
            java.lang.String canonicalName = cls.getCanonicalName();
            java.lang.String name = r0 != null ? r0.getName() : "";
            if (!name.isEmpty()) {
                canonicalName = canonicalName.substring(name.length() + 1);
            }
            java.lang.String strM1599 = m1599(canonicalName);
            if (!name.isEmpty()) {
                strM1599 = name + "." + strM1599;
            }
            java.lang.reflect.Constructor declaredConstructor = java.lang.Class.forName(strM1599).getDeclaredConstructor(cls);
            if (!declaredConstructor.isAccessible()) {
                declaredConstructor.setAccessible(true);
            }
            return declaredConstructor;
        } catch (java.lang.ClassNotFoundException unused) {
            return null;
        } catch (java.lang.NoSuchMethodException e) {
            throw new java.lang.RuntimeException(e);
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.lang.String m1599(java.lang.String str) {
        return str.replace(".", "_") + "_LifecycleAdapter";
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static androidx.lifecycle.InterfaceC0343 m1600(java.lang.Object obj) {
        boolean z = obj instanceof androidx.lifecycle.InterfaceC0343;
        boolean z2 = obj instanceof androidx.lifecycle.InterfaceC0377;
        if (z && z2) {
            return new androidx.lifecycle.FullLifecycleObserverAdapter((androidx.lifecycle.InterfaceC0377) obj, (androidx.lifecycle.InterfaceC0343) obj);
        }
        if (z2) {
            return new androidx.lifecycle.FullLifecycleObserverAdapter((androidx.lifecycle.InterfaceC0377) obj, null);
        }
        if (z) {
            return (androidx.lifecycle.InterfaceC0343) obj;
        }
        java.lang.Class<?> cls = obj.getClass();
        if (m1603(cls) != 2) {
            return new androidx.lifecycle.ReflectiveGenericLifecycleObserver(obj);
        }
        java.util.List<java.lang.reflect.Constructor<? extends androidx.lifecycle.InterfaceC0383>> list = f1488.get(cls);
        if (list.size() == 1) {
            return new androidx.lifecycle.SingleGeneratedAdapterObserver(m1601(list.get(0), obj));
        }
        androidx.lifecycle.InterfaceC0383[] interfaceC0383Arr = new androidx.lifecycle.InterfaceC0383[list.size()];
        for (int i = 0; i < list.size(); i++) {
            interfaceC0383Arr[i] = m1601(list.get(i), obj);
        }
        return new androidx.lifecycle.CompositeGeneratedAdaptersObserver(interfaceC0383Arr);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static androidx.lifecycle.InterfaceC0383 m1601(java.lang.reflect.Constructor<? extends androidx.lifecycle.InterfaceC0383> constructor, java.lang.Object obj) {
        try {
            return constructor.newInstance(obj);
        } catch (java.lang.IllegalAccessException e) {
            throw new java.lang.RuntimeException(e);
        } catch (java.lang.InstantiationException e2) {
            throw new java.lang.RuntimeException(e2);
        } catch (java.lang.reflect.InvocationTargetException e3) {
            throw new java.lang.RuntimeException(e3);
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static int m1602(java.lang.Class<?> cls) {
        java.util.ArrayList arrayList;
        if (cls.getCanonicalName() == null) {
            return 1;
        }
        java.lang.reflect.Constructor<? extends androidx.lifecycle.InterfaceC0383> constructorM1598 = m1598(cls);
        if (constructorM1598 != null) {
            f1488.put(cls, java.util.Collections.singletonList(constructorM1598));
            return 2;
        }
        if (androidx.lifecycle.C0365.f1467.m1566(cls)) {
            return 1;
        }
        java.lang.Class<? super java.lang.Object> superclass = cls.getSuperclass();
        if (!m1604(superclass)) {
            arrayList = null;
        } else {
            if (m1603(superclass) == 1) {
                return 1;
            }
            arrayList = new java.util.ArrayList(f1488.get(superclass));
        }
        for (java.lang.Class<?> cls2 : cls.getInterfaces()) {
            if (m1604(cls2)) {
                if (m1603(cls2) == 1) {
                    return 1;
                }
                if (arrayList == null) {
                    arrayList = new java.util.ArrayList();
                }
                arrayList.addAll(f1488.get(cls2));
            }
        }
        if (arrayList == null) {
            return 1;
        }
        f1488.put(cls, arrayList);
        return 2;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static int m1603(java.lang.Class<?> cls) {
        java.lang.Integer num = f1489.get(cls);
        if (num != null) {
            return num.intValue();
        }
        int iM1602 = m1602(cls);
        f1489.put(cls, java.lang.Integer.valueOf(iM1602));
        return iM1602;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static boolean m1604(java.lang.Class<?> cls) {
        return cls != null && androidx.lifecycle.InterfaceC0352.class.isAssignableFrom(cls);
    }
}
