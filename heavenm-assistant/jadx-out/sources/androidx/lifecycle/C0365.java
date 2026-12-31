package androidx.lifecycle;

/* JADX INFO: renamed from: androidx.lifecycle.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
@java.lang.Deprecated
public final class C0365 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static androidx.lifecycle.C0365 f1467 = new androidx.lifecycle.C0365();

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.util.Map<java.lang.Class<?>, androidx.lifecycle.C0365.C0367> f1469 = new java.util.HashMap();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.util.Map<java.lang.Class<?>, java.lang.Boolean> f1468 = new java.util.HashMap();

    /* JADX INFO: renamed from: androidx.lifecycle.Ⲩ$ᡋ, reason: contains not printable characters */
    @java.lang.Deprecated
    public static final class C0366 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.lang.reflect.Method f1470;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final int f1471;

        public C0366(int i, java.lang.reflect.Method method) {
            this.f1471 = i;
            this.f1470 = method;
            method.setAccessible(true);
        }

        public boolean equals(java.lang.Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof androidx.lifecycle.C0365.C0366)) {
                return false;
            }
            androidx.lifecycle.C0365.C0366 c0366 = (androidx.lifecycle.C0365.C0366) obj;
            return this.f1471 == c0366.f1471 && this.f1470.getName().equals(c0366.f1470.getName());
        }

        public int hashCode() {
            return (this.f1471 * 31) + this.f1470.getName().hashCode();
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m1568(androidx.lifecycle.InterfaceC0380 interfaceC0380, androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361, java.lang.Object obj) {
            try {
                int i = this.f1471;
                if (i == 0) {
                    this.f1470.invoke(obj, null);
                } else if (i == 1) {
                    this.f1470.invoke(obj, interfaceC0380);
                } else {
                    if (i != 2) {
                        return;
                    }
                    this.f1470.invoke(obj, interfaceC0380, enumC0361);
                }
            } catch (java.lang.IllegalAccessException e) {
                throw new java.lang.RuntimeException(e);
            } catch (java.lang.reflect.InvocationTargetException e2) {
                throw new java.lang.RuntimeException("Failed to call observer method", e2.getCause());
            }
        }
    }

    /* JADX INFO: renamed from: androidx.lifecycle.Ⲩ$Ⲩ, reason: contains not printable characters */
    @java.lang.Deprecated
    public static class C0367 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.util.Map<androidx.lifecycle.C0365.C0366, androidx.lifecycle.AbstractC0360.EnumC0361> f1472;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.util.Map<androidx.lifecycle.AbstractC0360.EnumC0361, java.util.List<androidx.lifecycle.C0365.C0366>> f1473 = new java.util.HashMap();

        public C0367(java.util.Map<androidx.lifecycle.C0365.C0366, androidx.lifecycle.AbstractC0360.EnumC0361> map) {
            this.f1472 = map;
            for (java.util.Map.Entry<androidx.lifecycle.C0365.C0366, androidx.lifecycle.AbstractC0360.EnumC0361> entry : map.entrySet()) {
                androidx.lifecycle.AbstractC0360.EnumC0361 value = entry.getValue();
                java.util.List<androidx.lifecycle.C0365.C0366> arrayList = this.f1473.get(value);
                if (arrayList == null) {
                    arrayList = new java.util.ArrayList<>();
                    this.f1473.put(value, arrayList);
                }
                arrayList.add(entry.getKey());
            }
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static void m1569(java.util.List<androidx.lifecycle.C0365.C0366> list, androidx.lifecycle.InterfaceC0380 interfaceC0380, androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361, java.lang.Object obj) {
            if (list != null) {
                for (int size = list.size() - 1; size >= 0; size--) {
                    list.get(size).m1568(interfaceC0380, enumC0361, obj);
                }
            }
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m1570(androidx.lifecycle.InterfaceC0380 interfaceC0380, androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361, java.lang.Object obj) {
            m1569(this.f1473.get(enumC0361), interfaceC0380, enumC0361, obj);
            m1569(this.f1473.get(androidx.lifecycle.AbstractC0360.EnumC0361.ON_ANY), interfaceC0380, enumC0361, obj);
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.reflect.Method[] m1563(java.lang.Class<?> cls) {
        try {
            return cls.getDeclaredMethods();
        } catch (java.lang.NoClassDefFoundError e) {
            throw new java.lang.IllegalArgumentException("The observer class has some methods that use newer APIs which are not available in the current OS version. Lifecycles cannot access even other methods so you should make sure that your observer classes only access framework classes that are available in your min API level OR use lifecycle:compiler annotation processor.", e);
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public androidx.lifecycle.C0365.C0367 m1564(java.lang.Class<?> cls) {
        androidx.lifecycle.C0365.C0367 c0367 = this.f1469.get(cls);
        return c0367 != null ? c0367 : m1565(cls, null);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final androidx.lifecycle.C0365.C0367 m1565(java.lang.Class<?> cls, java.lang.reflect.Method[] methodArr) {
        int i;
        androidx.lifecycle.C0365.C0367 c0367M1564;
        java.lang.Class<? super java.lang.Object> superclass = cls.getSuperclass();
        java.util.HashMap map = new java.util.HashMap();
        if (superclass != null && (c0367M1564 = m1564(superclass)) != null) {
            map.putAll(c0367M1564.f1472);
        }
        for (java.lang.Class<?> cls2 : cls.getInterfaces()) {
            for (java.util.Map.Entry<androidx.lifecycle.C0365.C0366, androidx.lifecycle.AbstractC0360.EnumC0361> entry : m1564(cls2).f1472.entrySet()) {
                m1567(map, entry.getKey(), entry.getValue(), cls);
            }
        }
        if (methodArr == null) {
            methodArr = m1563(cls);
        }
        boolean z = false;
        for (java.lang.reflect.Method method : methodArr) {
            androidx.lifecycle.InterfaceC0379 interfaceC0379 = (androidx.lifecycle.InterfaceC0379) method.getAnnotation(androidx.lifecycle.InterfaceC0379.class);
            if (interfaceC0379 != null) {
                java.lang.Class<?>[] parameterTypes = method.getParameterTypes();
                if (parameterTypes.length <= 0) {
                    i = 0;
                } else {
                    if (!parameterTypes[0].isAssignableFrom(androidx.lifecycle.InterfaceC0380.class)) {
                        throw new java.lang.IllegalArgumentException("invalid parameter type. Must be one and instanceof LifecycleOwner");
                    }
                    i = 1;
                }
                androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361Value = interfaceC0379.value();
                if (parameterTypes.length > 1) {
                    if (!parameterTypes[1].isAssignableFrom(androidx.lifecycle.AbstractC0360.EnumC0361.class)) {
                        throw new java.lang.IllegalArgumentException("invalid parameter type. second arg must be an event");
                    }
                    if (enumC0361Value != androidx.lifecycle.AbstractC0360.EnumC0361.ON_ANY) {
                        throw new java.lang.IllegalArgumentException("Second arg is supported only for ON_ANY value");
                    }
                    i = 2;
                }
                if (parameterTypes.length > 2) {
                    throw new java.lang.IllegalArgumentException("cannot have more than 2 params");
                }
                m1567(map, new androidx.lifecycle.C0365.C0366(i, method), enumC0361Value, cls);
                z = true;
            }
        }
        androidx.lifecycle.C0365.C0367 c0367 = new androidx.lifecycle.C0365.C0367(map);
        this.f1469.put(cls, c0367);
        this.f1468.put(cls, java.lang.Boolean.valueOf(z));
        return c0367;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean m1566(java.lang.Class<?> cls) {
        java.lang.Boolean bool = this.f1468.get(cls);
        if (bool != null) {
            return bool.booleanValue();
        }
        java.lang.reflect.Method[] methodArrM1563 = m1563(cls);
        for (java.lang.reflect.Method method : methodArrM1563) {
            if (((androidx.lifecycle.InterfaceC0379) method.getAnnotation(androidx.lifecycle.InterfaceC0379.class)) != null) {
                m1565(cls, methodArrM1563);
                return true;
            }
        }
        this.f1468.put(cls, java.lang.Boolean.FALSE);
        return false;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final void m1567(java.util.Map<androidx.lifecycle.C0365.C0366, androidx.lifecycle.AbstractC0360.EnumC0361> map, androidx.lifecycle.C0365.C0366 c0366, androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361, java.lang.Class<?> cls) {
        androidx.lifecycle.AbstractC0360.EnumC0361 enumC0362 = map.get(c0366);
        if (enumC0362 == null || enumC0361 == enumC0362) {
            if (enumC0362 == null) {
                map.put(c0366, enumC0361);
                return;
            }
            return;
        }
        throw new java.lang.IllegalArgumentException("Method " + c0366.f1470.getName() + " in " + cls.getName() + " already declared with different @OnLifecycleEvent value: previous value " + enumC0362 + ", new value " + enumC0361);
    }
}
